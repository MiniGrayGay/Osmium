import { createHash, randomBytes } from 'node:crypto';
import { readFile } from 'node:fs/promises';

const repository = 'OsmiumRemote/Osmium';
const api = 'https://api.github.com/repos/' + repository;
const website = 'https://feedback.osmium.org.cn/feedback/github/workflow';
const author = 'github-actions[bot]';
const areas = new Map([
    ['windows','area-Win'], ['macos','area-Mac'], ['linux','area-Linux'], ['android','area-Android'],
    ['ios','area-iOS'], ['harmony','area-Harmony'], ['web','area-Web']
]);
const events = ['issues', 'pull_request_target', 'issue_comment'];
const deadline = Date.now() + 230000;

class Unavailable extends Error {
    constructor(code = 'unavailable') {
        super(code);
        this.code = code;
    }
}

function requireValue(value, reason = 'mismatch') {
    if (!value) throw new Unavailable(reason);
}

async function request(url, options = {}) {
    if (Date.now() >= deadline) throw new Unavailable();
    return fetch(url, { redirect: 'error', signal: AbortSignal.timeout(16000), ...options });
}

async function bridge(message) {
    const payload = Buffer.from(JSON.stringify({ ...message, nonce: randomBytes(16).toString('hex') })).toString('base64url');
    requireValue(payload.length <= 40000, 'large');
    const audience = 'urn:osmium:feedback:' + createHash('sha256').update(payload).digest('hex');
    const tokenUrl = new URL(process.env.ACTIONS_ID_TOKEN_REQUEST_URL);
    requireValue(tokenUrl.protocol === 'https:');
    tokenUrl.searchParams.set('audience', audience);
    const tokenResponse = await request(tokenUrl, {
        headers: { authorization: 'Bearer ' + process.env.ACTIONS_ID_TOKEN_REQUEST_TOKEN }
    });
    requireValue(tokenResponse.ok, 'unavailable');
    const { value } = await tokenResponse.json();
    requireValue(typeof value === 'string' && value.length < 8192, 'unavailable');
    const response = await request(website, {
        method: 'POST', headers: { 'content-type': 'application/json', accept: 'application/json' },
        body: JSON.stringify({ identity: value, payload })
    });
    if (!response.ok) {
        console.error('Feedback service returned HTTP %d during %s', response.status, message.op);
        throw new Unavailable();
    }
    requireValue(response.headers.get('content-type')?.includes('application/json'), 'unavailable');
    return response.json();
}

async function github(path, body) {
    const response = await request(api + path, {
        method: body ? 'POST' : 'GET',
        headers: {
            accept: 'application/vnd.github+json', 'user-agent': 'Osmium-Feedback',
            authorization: 'Bearer ' + process.env.GITHUB_TOKEN, 'content-type': 'application/json'
        },
        body: body ? JSON.stringify(body) : undefined
    });
    if (response.status === 404 || response.status === 410) throw new Unavailable('missing');
    if (response.status === 429 || response.headers.has('retry-after') ||
        (!response.ok && response.headers.get('x-ratelimit-remaining') === '0')) throw new Unavailable('throttled');
    if ([403, 422, 423].includes(response.status)) throw new Unavailable('restricted');
    if (!response.ok) throw new Unavailable();
    return response.json();
}

async function* list(path) {
    for (let page = 1; page <= 50; page++) {
        const batch = await github(path + (path.includes('?') ? '&' : '?') + 'per_page=100&page=' + page);
        requireValue(Array.isArray(batch), 'unavailable');
        for (const item of batch) yield item;
        if (batch.length < 100) return;
    }
    throw new Unavailable('large');
}

function seconds(date) {
    const stamp = Math.floor(Date.parse(date) / 1000);
    requireValue(Number.isSafeInteger(stamp) && stamp > 0);
    return stamp;
}

function target(item, kind, number) {
    const root = kind === 'pull' ? '/pull/' : '/issues/';
    requireValue(Number.isInteger(item.number) && item.number > 0 && (!number || number === item.number));
    requireValue(item.html_url === 'https://github.com/' + repository + root + item.number);
    requireValue(Number.isSafeInteger(item.id) && item.id > 0);
    if (kind === 'pull') requireValue(item.base?.repo?.full_name === repository);
    else requireValue(!item.pull_request && item.repository_url === api);
    return item;
}

function authored(item) {
    return item.user?.login === author && item.user?.type === 'Bot';
}

function issueLabels(issue) {
    requireValue(['issue','feature','improvement'].includes(issue?.category));
    const area = areas.get(issue.platform);
    requireValue(area || (issue.category !== 'issue' && issue.platform === 'general'));
    return [issue.category === 'issue' ? 'bug' : 'enhancement', 'triage', area].filter(Boolean);
}

async function confirmLabels(item, expected) {
    const missing = () => expected.filter(name => !item.labels.some(label => label.name === name));
    const additional = missing();
    if (additional.length) {
        item.labels = await github('/issues/' + item.number + '/labels', { labels: additional });
        requireValue(!missing().length, 'restricted');
    }
    return item;
}

async function findOrCreate(job) {
    requireValue(job.kind === 'issue' && job.issue?.body?.includes(job.marker));
    const labels = issueLabels(job.issue);
    const since = new Date((job.created - 300) * 1000).toISOString();
    const path = '/issues?state=all&sort=updated&since=' + encodeURIComponent(since);
    for await (const item of list(path)) {
        if (authored(item) && !item.pull_request && item.body?.includes(job.marker)) {
            return confirmLabels(target(item, 'issue'),labels);
        }
    }
    const result = await github('/issues', { title: job.issue.title, body: job.issue.body, labels });
    requireValue(authored(result));
    return confirmLabels(target(result, 'issue'),labels);
}

function message(item, kind) {
    if (!Number.isSafeInteger(item.id) || item.id < 1) throw new Unavailable('mismatch');
    const login = item.user?.login || 'ghost';
    const author = /^[a-z0-9_-]{1,64}(?:\[bot\])?$/i.test(login) ? login : 'ghost';
    let body = item.body || '';
    if (kind === 'review') {
        if (!item.submitted_at || item.state === 'PENDING') return null;
        const state = { APPROVED: '已批准', CHANGES_REQUESTED: '要求修改', COMMENTED: '已评论', DISMISSED: '已撤销审核' }[item.state];
        body = [state || '代码审核', body].filter(Boolean).join('\n');
    }
    if (kind === 'line' && item.path) body = [item.path + (item.line ? ' L' + item.line : ''), body].join('\n');
    if (!body.trim()) return null;
    const created = seconds(item.submitted_at || item.created_at);
    const updated = item.updated_at ? Math.max(created, seconds(item.updated_at)) : created;
    if (Buffer.byteLength(JSON.stringify(body)) > 23400) {
        body = Array.from(body).slice(0, 3600).join('') + '\n请前往GitHub查看完整内容。';
    }
    return { id: item.id, author, body, kind, created, updated };
}

async function synchronize(job) {
    const post = (op, data = {}) => bridge({ op, id: job.id, lease: job.lease, ...data });
    requireValue(['issue', 'pull'].includes(job.kind));
    requireValue(job.number === null || (Number.isInteger(job.number) && job.number > 0));
    const pull = job.kind === 'pull';
    const item = job.number
        ? target(await github((pull ? '/pulls/' : '/issues/') + job.number), job.kind, job.number)
        : await findOrCreate(job);
    requireValue(!job.remoteId || job.remoteId === item.id);
    const number = item.number;
    const stamp = seconds(item.updated_at);
    const state = pull && item.merged_at ? 'merged' : item.state === 'closed' ? 'closed' : item.draft ? 'draft' : 'open';
    const labels = item.labels.slice(0,100).map(({ name, color }) => ({ name, color }));
    const { tasks } = await post('resolve', { number, kind: job.kind, remoteId: item.id, state, title: item.title, labels });
    const full = job.full || job.updated !== stamp || tasks.length > 0;
    const delivered = new Map();
    if (full) {
        let batch = [];
        let size = 0;
        async function flush() {
            if (batch.length) await post('messages', { items: batch });
            batch = [];
            size = 0;
        }
        async function add(remote, kind) {
            if (authored(remote) && /https:\/\/feedback\.osmium\.org\.cn\/d\/\d+#sync-[0-9a-f]{32}/.test(remote.body || '')) {
                if (kind === 'comment') {
                    for (const task of tasks) if (remote.body.includes(task.marker)) delivered.set(task.id, remote.id);
                }
                return;
            }
            const entry = message(remote, kind);
            if (!entry) return;
            const length = Buffer.byteLength(JSON.stringify(entry)) + 1;
            if (size + length > 27000 || batch.length >= 50) await flush();
            batch.push(entry);
            size += length;
        }
        if (!job.issue) await add(item, 'description');
        for await (const entry of list('/issues/' + number + '/comments')) await add(entry, 'comment');
        if (pull) {
            for await (const entry of list('/pulls/' + number + '/reviews')) await add(entry, 'review');
            for await (const entry of list('/pulls/' + number + '/comments')) await add(entry, 'line');
        }
        await flush();
    }
    for (const task of tasks) {
        requireValue(typeof task.body === 'string' && task.body.includes(task.marker));
        if (!delivered.has(task.id)) {
            const comment = await github('/issues/' + number + '/comments', { body: task.body });
            requireValue(authored(comment) && comment.issue_url === api + '/issues/' + number && comment.body?.includes(task.marker));
            delivered.set(task.id, comment.id);
        }
        const comment = delivered.get(task.id);
        requireValue(Number.isSafeInteger(comment) && comment > 0);
        await post('sent', { task: task.id, comment });
    }
    await post('done', { full, updated: stamp });
}

async function run() {
    requireValue(process.env.GITHUB_REPOSITORY === repository && process.env.GITHUB_REF === 'refs/heads/master');
    let focus = 0;
    if (events.includes(process.env.GITHUB_EVENT_NAME)) {
        const event = JSON.parse(await readFile(process.env.GITHUB_EVENT_PATH, 'utf8'));
        focus = event.issue?.number || event.pull_request?.number;
        requireValue(Number.isSafeInteger(focus) && focus > 0);
    }
    const { jobs } = await bridge({ op: 'claim', focus });
    requireValue(Array.isArray(jobs) && jobs.length <= 12);
    let completed = 0;
    for (const job of jobs) {
        try {
            await synchronize(job);
            completed++;
        } catch (error) {
            const code = error instanceof Unavailable ? error.code : 'unavailable';
            await bridge({ op: 'fail', id: job.id, lease: job.lease, error: code });
            console.warn('Delivery pending (%s)', code);
        }
    }
    console.log('Feedback bridge online. Completed %d of %d jobs.', completed, jobs.length);
}

run().catch(() => {
    console.error('Cannot reach the authorized feedback bridge. Queued work is retained.');
    process.exitCode = 1;
});
