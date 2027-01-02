using System.Net;
using System.Net.Sockets;
using System.Text;
using Osmium.PluginSdk;

namespace Osmium.Plugins;

public sealed record Transfer(DateTimeOffset At, string Destination, int Sent, int Received, int Status);

internal sealed class NetworkBroker
{
    private const int MaxUpload = 16 * 1024, MaxDownload = 16 * 1024;
    private readonly Queue<long> _access = new();
    private readonly Queue<Transfer> _history = new();
    private readonly Lock _gate = new();
    private long _bytes;
    private int _day;

    internal Transfer[] History { get { lock (_gate) return _history.Reverse().ToArray(); } }

    internal static Uri Validate(PluginEndpoint endpoint)
    {
        if (endpoint.Url is not { Length: > 0 and <= 512 } ||
            !Uri.TryCreate(endpoint.Url, UriKind.Absolute, out var uri) ||
            uri.Scheme != Uri.UriSchemeHttps && !(uri.Scheme == Uri.UriSchemeHttp && endpoint.Scope == "loopback") ||
            uri.Port < 1 || uri.Fragment != "" || uri.UserInfo != "" || uri.Query != "" ||
            uri.HostNameType is not (UriHostNameType.Dns or UriHostNameType.IPv4 or UriHostNameType.IPv6) ||
            uri.OriginalString.Any(c => c is '\\' or '@' or '#' or '%' or '?' || c > 126 || c <= 32) ||
            uri.Host.EndsWith('.') || uri.AbsoluteUri != endpoint.Url)
            throw new InvalidDataException();
        if (IPAddress.TryParse(uri.IdnHost, out var literal))
            Package.Require(Allowed(literal, endpoint.Scope));
        else
        {
            if (endpoint.Scope == "loopback") Package.Require(uri.IdnHost == "localhost");
            if (endpoint.Scope == "public") Package.Require(uri.IdnHost.Contains('.') && !uri.IdnHost.EndsWith(".local", StringComparison.OrdinalIgnoreCase));
        }
        return uri;
    }

    private static bool Allowed(IPAddress address, string scope)
    {
        if (address.IsIPv4MappedToIPv6) address = address.MapToIPv4();
        if (IPAddress.IsLoopback(address)) return scope == "loopback";
        byte[] ip = address.GetAddressBytes();
        if (ip.Length == 4)
        {
            if (ip[0] is 0 or >= 224 || ip[0] == 169 && ip[1] == 254 ||
                ip[0] == 100 && ip[1] is >= 64 and <= 127 ||
                ip is [168, 63, 129, 16] or [192, 0, 0 or 2, _] or [192, 88, 99, _] or
                    [198, 18 or 19, _, _] or [198, 51, 100, _] or [203, 0, 113, _]) return false;
            bool lan = ip[0] == 10 || ip[0] == 172 && ip[1] is >= 16 and <= 31 || ip[0] == 192 && ip[1] == 168;
            return scope == (lan ? "lan" : "public");
        }
        if ((ip[0] & 0xfe) == 0xfc) return scope == "lan";
        return scope == "public" && (ip[0] & 0xe0) == 0x20 && !address.IsIPv6Teredo &&
            ip is not [0x20, 0x02, ..] and not [0x20, 0x01, 0x0d, 0xb8, ..];
    }

    private static async ValueTask<Stream> Connect(Uri uri, string scope, SocketsHttpConnectionContext context, CancellationToken token)
    {
        string host = context.DnsEndPoint.Host;
        Package.Require(host.Equals(uri.IdnHost, StringComparison.OrdinalIgnoreCase) && context.DnsEndPoint.Port == uri.Port);
        var addresses = await Dns.GetHostAddressesAsync(host, token).ConfigureAwait(false);
        Package.Require(addresses.Length is > 0 and <= 64 && addresses.All(a => Allowed(a, scope)));
        var socket = new Socket(SocketType.Stream, ProtocolType.Tcp);
        try
        {
            await socket.ConnectAsync(addresses, uri.Port, token).ConfigureAwait(false);
            Package.Require(socket.RemoteEndPoint is IPEndPoint peer && Allowed(peer.Address, scope));
            return new NetworkStream(socket, ownsSocket: true);
        }
        catch
        {
            socket.Dispose();
            throw;
        }
    }

    private void Record(string destination, int sent, int received, int status)
    {
        lock (_gate)
        {
            _bytes += sent + received;
            if (_history.Count == 50) _history.Dequeue();
            _history.Enqueue(new(DateTimeOffset.Now, destination, sent, received, status));
        }
    }

    internal NetworkReply Deny(PluginEndpoint? endpoint, string id)
    {
        Record(endpoint == null ? id : Validate(endpoint).Authority, 0, 0, 403);
        return new(id, 403, null);
    }

    internal async Task<NetworkReply> Send(PluginEndpoint endpoint, NetworkRequest request, CancellationToken token)
    {
        var uri = Validate(endpoint);
        byte[] body = Encoding.UTF8.GetBytes(request.Body ?? "");
        Package.Require(body.Length <= MaxUpload && (request.Body == null || endpoint.Method == "POST"));
        int sent = 0, received = 0, status = 0;
        try
        {
            lock (_gate)
            {
                int today = DateOnly.FromDateTime(DateTime.UtcNow).DayNumber;
                if (today != _day) { _day = today; _bytes = 0; }
                long now = Environment.TickCount64;
                while (_access.TryPeek(out var time) && now - time >= 60_000) _access.Dequeue();
                if (_access.Count >= 12 || _bytes + MaxUpload + MaxDownload > 16L * 1024 * 1024)
                    return new(endpoint.Id, status = 429, null);
                _access.Enqueue(now);
            }
            using var timeout = CancellationTokenSource.CreateLinkedTokenSource(token);
            timeout.CancelAfter(TimeSpan.FromSeconds(6));
            using var client = new HttpClient(new SocketsHttpHandler
            {
                AllowAutoRedirect = false,
                UseProxy = false,
                UseCookies = false,
                Credentials = null,
                MaxResponseHeadersLength = 16,
                ConnectCallback = (context, ct) => Connect(uri, endpoint.Scope, context, ct)
            });
            using var message = new HttpRequestMessage(new HttpMethod(endpoint.Method), uri);
            if (endpoint.Method == "POST")
            {
                message.Content = new ByteArrayContent(body);
                message.Content.Headers.ContentType = new("text/plain") { CharSet = "utf-8" };
                sent = body.Length;
            }
            using var response = await client.SendAsync(message, HttpCompletionOption.ResponseHeadersRead, timeout.Token).ConfigureAwait(false);
            status = (int)response.StatusCode;
            if (!response.IsSuccessStatusCode) return new(endpoint.Id, status, null);
            if (response.Content.Headers.ContentLength > MaxDownload) return new(endpoint.Id, status = 413, null);
            using var input = await response.Content.ReadAsStreamAsync(timeout.Token).ConfigureAwait(false);
            byte[] buffer = new byte[MaxDownload + 1];
            while (received < buffer.Length)
            {
                int n = await input.ReadAsync(buffer.AsMemory(received), timeout.Token).ConfigureAwait(false);
                if (n == 0) break;
                received += n;
            }
            if (received > MaxDownload) return new(endpoint.Id, status = 413, null);
            return new(endpoint.Id, status, Encoding.UTF8.GetString(buffer, 0, received));
        }
        catch (Exception) when (!token.IsCancellationRequested)
        {
            return new(endpoint.Id, status = 0, null);
        }
        finally
        {
            Record(uri.Authority, sent, received, status);
        }
    }
}
