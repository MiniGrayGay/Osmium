import 'app_localizations.dart';

class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get serverPlanCert => '证书不受信任';

  @override
  String get serverPlanHostMismatch => '证书域名不匹配';

  @override
  String get serverPlanCertHelp =>
      '无法验证服务器证书（错误码-5）。校园网、单位网络或公共WiFi可能更换了证书。请先登录网络，检查系统时间和代理设置，或换用可信网络。';

  @override
  String get serverPlanMismatchHelp =>
      '服务器证书与域名不符（错误码-5）。校园网等网络的登录页可能拦截了连接。请先登录网络，检查DNS和代理设置，或换用可信网络。';

  @override
  String get serverPlanPortalHelp => '请先在系统网络设置中登录当前网络，再重试。';

  @override
  String get serverPlanNetworkHelp => '无法连接服务器。请重试或切换线路。';

  @override
  String get serverPlanTryAgain => '重试';

  @override
  String get serverPlanRestricted => '当前网络可能受限';

  @override
  String get serverPlanRestrictedBody => '当前网络可能无法使用国际加速。请先登录网络，或向网络管理员咨询。';

  @override
  String get serverPlanUnsafe => '无法确认连接是否安全。请检查系统时间和证书设置，或换用可信网络。';

  @override
  String get serverPlanVerify => '无法验证服务器响应';

  @override
  String get serverPlanRegionMismatch => 'IPv4和IPv6的网络出口位于不同地区。';

  @override
  String get serverPlanLimited => '受限网络模式';

  @override
  String get serverPlanRules => '复制直连域名';

  @override
  String get serverPlanClosed => '关闭';

  @override
  String get serverPlanUnknownDelay => '暂无数据';

  @override
  String get networkTestOpen => '开始诊断';

  @override
  String get networkTestTesting => '正在诊断网络';

  @override
  String get networkTestComplete => '诊断完成';

  @override
  String get networkTestRelaysRunning => '正在测试中转节点';

  @override
  String get networkTestChecks => '诊断项目';

  @override
  String get networkTestRetry => '重新诊断';

  @override
  String get networkTestCopy => '复制日志';

  @override
  String get networkTestCopied => '已复制';

  @override
  String get networkTestCopyFailed => '复制失败，请选择日志手动复制。';

  @override
  String get networkTestExpandAll => '全部展开';

  @override
  String get networkTestCollapseAll => '全部收起';

  @override
  String get networkTestExpand => '展开日志';

  @override
  String get networkTestCollapse => '收起日志';

  @override
  String get networkTestProblems => '部分项目存在异常';

  @override
  String get networkTestHelp => '请展开未通过的项目查看详情，检查网络或代理设置后重试。';

  @override
  String get networkTestRelayHelp => '部分中转节点连接不稳定。展开节点可查看详情。';

  @override
  String get networkTestAccess => '网络访问与权限';

  @override
  String get networkTestSignal => '信号强度';

  @override
  String get networkTestDns => 'DNS解析';

  @override
  String get networkTestSecurity => '安全连接';

  @override
  String get networkTestMainlandLatency => '大陆加速 - 延迟';

  @override
  String get networkTestInternationalLatency => '国际加速 - 延迟';

  @override
  String get networkTestMainlandHealth => '大陆加速 - 服务状态';

  @override
  String get networkTestInternationalHealth => '国际加速 - 服务状态';

  @override
  String get networkTestRelays => '候选中转节点';

  @override
  String get networkTestAllRelays => '全球中转节点';

  @override
  String get networkTestRunGlobal => '测试全球节点';

  @override
  String get networkTestRunCandidates => '仅测试候选节点';

  @override
  String get networkTestCandidate => '候选';

  @override
  String get networkTestStop => '停止测试';

  @override
  String get networkTestStopped => '已停止';

  @override
  String get networkTestConnected => '已连接';

  @override
  String get networkTestOffline => '未联网';

  @override
  String get networkTestPortal => '需网络认证';

  @override
  String get networkTestDenied => '无网络权限';

  @override
  String get networkTestUnknown => '系统未提供';

  @override
  String get networkTestUnknownRegion => '地区未知';

  @override
  String get networkTestWired => '不适用';

  @override
  String get networkTestPassed => '正常';

  @override
  String get networkTestPartial => '部分通过';

  @override
  String get networkTestFailed => '失败';

  @override
  String get networkTestCertificate => '证书异常 (-5)';

  @override
  String get networkTestAvailable => '可用';

  @override
  String get networkTestUnavailable => '不可用';

  @override
  String get networkTestNoReport => '未收到状态';

  @override
  String get networkTestRunning => '测试中';

  @override
  String get networkTestDisconnected => '未连接服务器';

  @override
  String get networkTestLogin => '请先登录';

  @override
  String get networkTestBusy => '请稍后重试';

  @override
  String get networkTestTimeout => '超时';

  @override
  String get networkTestNoNodes => '暂无可测试的节点';

  @override
  String get networkTestNodeOffline => '离线';

  @override
  String get networkTestIneligible => '暂不可测';

  @override
  String get networkTestPaused => '已暂停';

  @override
  String get networkTestLatency => 'ms';

  @override
  String get networkTestDbm => 'dBm';

  @override
  String get networkTestBars => '格';

  @override
  String get networkTestReachable => '可达';

  @override
  String get networkTestLoginHelp => '请先登录，再测试全球节点。';

  @override
  String get networkTestDisconnectedHelp => '无法获取中转节点。请在连接服务器后重试。';

  @override
  String get networkTestTestingLog => 'Waiting for results...';

  @override
  String get serverPlanTitle => '选择服务线路';

  @override
  String get serverPlanSubtitle => '两条线路共用同一个账号和设备列表，可在设置中切换。';

  @override
  String get serverPlanOptimized => '大陆加速';

  @override
  String get serverPlanInternational => '国际加速';

  @override
  String get serverPlanOptimizedDetail => '全球可用，针对中国大陆、香港和澳门优化。';

  @override
  String get serverPlanInternationalDetail => '针对台湾等亚太地区、美国西部和欧洲优化。';

  @override
  String get serverPlanSelect => '使用此线路';

  @override
  String get serverPlanCurrent => '正在使用';

  @override
  String get serverPlanChange => '切换线路';

  @override
  String get serverPlanCustom => '自定义地址';

  @override
  String get serverPlanCustomTitle => '自定义服务器';

  @override
  String get serverPlanPrivateWarning => '此服务器由第三方运营。请使用独立账号登录，不要使用官方账号的密码。';

  @override
  String get serverPlanIdentityError =>
      '无法确认服务器身份。请检查地址和系统时间，或联系管理员确认服务器版本和密钥。';

  @override
  String get serverPlanUseHttps => '使用HTTPS';

  @override
  String get serverPlanHttpWarning =>
      'HTTP不会加密登录信息。网络中的其他人可能读取或篡改密码、验证码和设备信息。仅在可信网络中使用，切勿使用官方账号密码。';

  @override
  String get serverPlanCustomHint => '请输入自建服务器的域名或地址，可指定端口。';

  @override
  String get serverPlanInvalidAddress => '请检查服务器地址和端口。官方服务器仅支持HTTPS。';

  @override
  String get serverPlanTcpPing => 'TCPing';

  @override
  String get serverPlanPing => 'Ping';

  @override
  String get serverPlanEdgeRegion => 'CDN接入地区';

  @override
  String get serverPlanEdgeCandidate => 'CDN候选节点';

  @override
  String get serverPlanEdgeIndirect => '当前线路未提供公网节点地址';

  @override
  String get serverPlanEdgeUnverified => '未能验证CDN节点，请重试';

  @override
  String get serverPlanPingNoReply => '无应答';

  @override
  String get serverPlanMetricUnavailable => '未测得';

  @override
  String get serverPlanResponse => 'API响应';

  @override
  String get serverPlanChecking => '正在比较线路';

  @override
  String get serverPlanCheckingShort => '连接中';

  @override
  String get serverPlanRetry => '重新比较';

  @override
  String get serverPlanDetails => '网络诊断';

  @override
  String get serverPlanHide => '收起诊断';

  @override
  String get serverPlanCopy => '复制结果';

  @override
  String get serverPlanCopied => '已复制';

  @override
  String get serverPlanSamples => '成功请求';

  @override
  String get serverPlanFirst => '首次响应';

  @override
  String get serverPlanLocal => '当前网络地区';

  @override
  String get serverPlanGateway => '线路出口地区';

  @override
  String get serverPlanMainland => '中国大陆';

  @override
  String get serverPlanHongKongMacau => '香港或澳门';

  @override
  String get serverPlanTaiwan => '台湾';

  @override
  String get serverPlanOther => '其他地区';

  @override
  String get serverPlanUnknown => '未知';

  @override
  String get serverPlanDns => '域名解析失败';

  @override
  String get serverPlanTimeout => '连接超时';

  @override
  String get serverPlanTls => '证书或安全连接异常';

  @override
  String get serverPlanRedirect => '网络可能需要登录';

  @override
  String get serverPlanDenied => '请求受限';

  @override
  String get serverPlanService => '服务暂不可用';

  @override
  String get serverPlanNetwork => '连接失败';

  @override
  String get serverPlanInvalid => '响应异常';

  @override
  String get serverPlanOffline => '两条线路都无法连接。可以重试，也可以先保存选择。';

  @override
  String get serverPlanSplit => '两条线路的出口地区不同，可能与代理分流有关。';

  @override
  String get serverPlanWarnIntl => '仍要使用国际加速吗？';

  @override
  String get serverPlanWarnIntlBody => '在中国大陆使用国际加速时，登录可能较慢，连接也可能不稳定。';

  @override
  String get serverPlanWarnProxy => '连接可能绕行';

  @override
  String get serverPlanWarnProxyBody =>
      '这条线路可能经境外绕行。如果你使用了分流代理，请将api.osmium.org.cn设为直连后重试。';

  @override
  String get serverPlanWarnSlow => '这条线路响应较慢';

  @override
  String get serverPlanWarnSlowBody => '登录或加载设备列表可能需要更长时间。';

  @override
  String get serverPlanWarnUnavailable => '暂时无法连接';

  @override
  String get serverPlanWarnUnavailableBody => '可切换线路，也可以先保存选择，稍后重试。';

  @override
  String get serverPlanProceed => '继续使用';

  @override
  String get serverPlanBack => '返回选择';

  @override
  String get serverPlanCancel => '取消';

  @override
  String get serverPlanSaveError => '无法保存线路设置，请重试。';

  @override
  String get serverPlanBusy => '请先结束远控，再切换线路。';

  @override
  String get serverPlanSummary => '服务线路';

  @override
  String get serverPlanMs => '毫秒';

  @override
  String get sessionSignOut => '结束后注销系统账户';

  @override
  String get sessionSignOutConfirm =>
      '从本次起，每次结束远控时都会尝试注销这台电脑的系统账号。打开的程序将关闭，未保存的内容可能丢失。是否开启？';

  @override
  String get sessionSignOutUnavailable => '当前连接不支持结束后注销';

  @override
  String get sessionSignOutPending => '正在等待被控电脑确认，请稍后再断开。';

  @override
  String get sessionSignOutFailed => '未能注销系统账户，请检查本机的系统权限。';

  @override
  String get allowSessionClipboard => '允许远控共享剪贴板';

  @override
  String get sessionClipboardScope =>
      '控制本机作为主控端和被控端时的剪贴板共享。关闭后停止同步文字、图片和文件粘贴，保留各设备偏好。独立文件传输不受影响。';

  @override
  String get sessionClipboardLocked => '被控期间只能关闭共享。结束远控后可以重新开启。';

  @override
  String get cloudProviderLabel => '云计算服务由：';

  @override
  String get cloudProviderLambda => 'Λ Lambda';

  @override
  String get cloudProviderAnd => '和';

  @override
  String get cloudProviderAliyun => 'Aliyun提供';

  @override
  String get hardwareKeyTitle => '硬件密钥';

  @override
  String get hardwareKeyCreate => '添加硬件密钥';

  @override
  String get hardwareKeySignIn => '使用硬件密钥登录';

  @override
  String get hardwareKeyPick => '选择硬件密钥';

  @override
  String get hardwareKeyLabel => '密钥名称';

  @override
  String get hardwareKeyCreateHelp => '输入登录密码后，按系统提示在这台设备上创建密钥。';

  @override
  String get hardwareKeyNoLocal => '此设备还没有可用密钥。请先用其他方式登录，在账号与安全中添加硬件密钥。';

  @override
  String get hardwareKeyFailed => '硬件密钥验证未完成。请检查设备是否支持并已设置系统锁屏，或使用其他登录方式。';

  @override
  String get hardwareKeyAdded => '硬件密钥已添加，可用于快捷登录。';

  @override
  String get hardwareKeyNameLimit => '请输入不超过40个字符的密钥名称。';

  @override
  String get termAdmin => '申请管理员权限';

  @override
  String get termAdminHost => '在当前终端申请管理员权限';

  @override
  String get termAdminPrompt =>
      '主控端请求在当前终端使用管理员权限。只在信任对方时允许。仍须通过系统授权，输入exit可返回普通终端。';

  @override
  String get termAdminInfo =>
      '授权后将继续使用当前终端。Windows需在被控电脑上确认系统授权，macOS及Linux按终端提示操作。输入exit可返回普通终端。';

  @override
  String get termAdminDenied => '未获得系统授权或对方设备不支持此操作。';

  @override
  String get termAdminRequested => '已发起授权，请按系统提示操作。';

  @override
  String get termLeftKey => '←';

  @override
  String get termRightKey => '→';

  @override
  String get termUpKey => '↑';

  @override
  String get termDownKey => '↓';

  @override
  String get termTitle => '终端';

  @override
  String get termList => '终端列表';

  @override
  String get termLocal => '本机终端';

  @override
  String get termNew => '新建终端';

  @override
  String get termRefresh => '刷新';

  @override
  String get termOpen => '打开';

  @override
  String get termDetach => '保留并返回';

  @override
  String get termTerminate => '终止';

  @override
  String get termEndConfirm => '终止后，终端及其中运行的任务将立即结束，无法恢复。';

  @override
  String get termCancel => '取消';

  @override
  String get termOK => '确定';

  @override
  String get termEmpty => '暂无终端';

  @override
  String get termLoading => '正在获取终端列表';

  @override
  String get termDefault => '默认终端';

  @override
  String get termPowerShell => 'PowerShell';

  @override
  String get termCmd => '命令提示符';

  @override
  String get termShell => '系统Shell';

  @override
  String get termGit => 'Git终端';

  @override
  String get termGitBash => 'Git Bash';

  @override
  String get termAttached => '使用中';

  @override
  String get termIdle => '已保留';

  @override
  String get termUnavailable => '终端暂不可用，请确认已启用加密和输入控制。';

  @override
  String get termDenied => '被控端未允许这次终端操作。';

  @override
  String get termBusy => '终端正在使用或已达到数量上限。';

  @override
  String get termWait => '等待被控端确认';

  @override
  String get termEnded => '当前终端已断开。';

  @override
  String get termTimeout => '等待确认超时，请重试。';

  @override
  String get termOld => '对方版本仅支持单次终端连接。关闭窗口将结束这个终端。';

  @override
  String get termIdleTime => '终端闲置时长';

  @override
  String get termIdleInfo => '断开后，终端闲置多久自动关闭？可设为1至10080分钟，默认1440分钟。';

  @override
  String get termMinutes => '分钟';

  @override
  String get termHours => '小时';

  @override
  String get termSeconds => '秒';

  @override
  String get termRetained => '断开后自动结束的闲置时长';

  @override
  String get termElapsed => '运行时长';

  @override
  String get termLeft => '剩余';

  @override
  String get termManage => '管理终端';

  @override
  String get termBack => '返回列表';

  @override
  String get termKeys => '快捷操作';

  @override
  String get termCopy => '复制选中内容';

  @override
  String get termPaste => '粘贴';

  @override
  String get termPasteConfirm => '剪贴板包含换行或控制字符，粘贴可能立即执行命令。是否继续？';

  @override
  String get termClear => '清空屏幕';

  @override
  String get termInterrupt => '中断';

  @override
  String get termUp => '上一条命令';

  @override
  String get termDown => '下一条命令';

  @override
  String get termFind => '查找';

  @override
  String get termZoomIn => '放大字体';

  @override
  String get termZoomOut => '缩小字体';

  @override
  String get termResetFont => '恢复字号';

  @override
  String get termKeyboard => '键盘';

  @override
  String get termExpired => '此终端已结束，请刷新列表。';

  @override
  String get termDefaultInfo => '优先使用PowerShell，不可用时使用cmd。';

  @override
  String get termQuick => '常用按键';

  @override
  String get termAuth =>
      '允许对方管理这台电脑的终端吗？断开后，终端会继续运行，直到闲置超时。只有通过身份验证的同账号设备再次连接时才可免确认。';

  @override
  String get termLocalInfo => '管理当前电脑保留的终端。主动终止会结束其中运行的任务。';

  @override
  String get termMore => '更多操作';

  @override
  String get termCtrl => 'Ctrl';

  @override
  String get termAlt => 'Alt';

  @override
  String get termTab => 'Tab';

  @override
  String get termEsc => 'Esc';

  @override
  String get termHome => 'Home';

  @override
  String get termEnd => 'End';

  @override
  String get termEnter => '回车';

  @override
  String get termSwitch => '切换终端';

  @override
  String get termTooLong => '粘贴内容超过128KiB，请分段粘贴。';

  @override
  String get termSession => '终端会话';

  @override
  String get termLocalOnly => '请在这台电脑上管理终端。';

  @override
  String get inkMode => '标注';

  @override
  String get inkPencil => '铅笔';

  @override
  String get inkWatercolor => '水彩笔';

  @override
  String get inkCrayon => '蜡笔';

  @override
  String get inkArrow => '箭头';

  @override
  String get inkRectangle => '矩形';

  @override
  String get inkOval => '椭圆';

  @override
  String get inkErase => '橡皮擦';

  @override
  String get inkUndo => '撤销';

  @override
  String get inkRedo => '重做';

  @override
  String get inkColor => '颜色';

  @override
  String get inkWidth => '粗细';

  @override
  String get inkClear => '清空标注';

  @override
  String get inkClose => '结束标注';

  @override
  String get inkShared => '被控端可见';

  @override
  String get inkPrivate => '仅自己可见';

  @override
  String get inkThrough => '穿透操作';

  @override
  String get inkDraw => '继续绘制';

  @override
  String get inkMove => '移动工具栏';

  @override
  String get inkTools => '画笔和形状';

  @override
  String get inkLocalOnly => '标注暂时只在本机显示';

  @override
  String get steamAccount => '登录或切换Steam账号';

  @override
  String get steamSwitch => '选择账号并启动';

  @override
  String get steamGuest =>
      '将在目标电脑上打开Steam账号选择器，必要时会重启空闲的Steam。仅在可信电脑上临时登录。选择“添加账号”，取消勾选“记住我”，再用Steam手机应用扫码。断开远控不会退出Steam账号，请在结束前手动退出。';

  @override
  String get steamLibrary => 'Steam游戏库';

  @override
  String get steamLibraryHint => '查看Windows设备上已安装的Steam游戏和软件';

  @override
  String get steamSearch => '搜索名称或Steam应用ID';

  @override
  String get steamRefresh => '重新扫描';

  @override
  String get steamInstalled => '已安装';

  @override
  String get steamAdded => '已添加';

  @override
  String get steamSelect => '选择应用';

  @override
  String get steamAdd => '添加到快捷启动';

  @override
  String get steamEmpty => '没有找到符合条件的已安装应用。';

  @override
  String get steamPartial => '有部分库无法访问，已显示其余应用。';

  @override
  String get steamMissing => '未找到Steam，请先在目标电脑上安装。';

  @override
  String get steamGameMissing => '目标电脑上没有找到该应用，请重新扫描Steam库。';

  @override
  String get steamOfflineHost => '设备离线，暂时无法读取Steam库。';

  @override
  String get steamNotSupported => '请将目标Windows电脑上的Osmium更新至支持Steam库的版本。';

  @override
  String get steamUnavailable => '暂时无法读取Steam数据，请稍后重试。';

  @override
  String get steamDisabled => '请在目标Windows电脑上开启快捷启动，并确认登录了相同账户。';

  @override
  String get steamBusy => 'Steam中已有程序运行或正在更新，请先在目标电脑上处理，再切换模式。';

  @override
  String get steamRestart => '无法安全切换Steam模式，请在目标电脑上正常退出Steam后重试。';

  @override
  String get accountPickerTitle => '切换账号';

  @override
  String get accountPickerAdd => '添加账号';

  @override
  String get accountPickerCurrent => '当前账号';

  @override
  String get accountPickerSwitch => '切换';

  @override
  String get accountPickerRemove => '从本机移除';

  @override
  String get accountPickerForget => '移除后需重新登录此账号，不会注销账号或删除云端数据。';

  @override
  String get accountPickerFailed => '无法验证账号或保存登录信息，请稍后重试。';

  @override
  String get accountPickerBusy => '请先结束远控或正在进行的账号操作。';

  @override
  String get accountPickerExpired => '登录已失效，请重新登录。';

  @override
  String get accountPickerNoEmail => '未绑定邮箱';

  @override
  String get accountPickerEmpty => '本机没有保存其他账号。';

  @override
  String get steamOfflineUnavailable => '未确认Steam已进入离线模式。请先在目标电脑上登录并完成游戏更新。';

  @override
  String get steamInvalidClient => '未能验证Steam客户端的Valve签名，已取消启动。';

  @override
  String get steamTitle => 'Steam启动方式';

  @override
  String get steamGlobal => '全局启动方式';

  @override
  String get steamSpecific => '此应用的启动方式';

  @override
  String get steamInherit => '跟随全局设置';

  @override
  String get steamAsk => '每次询问';

  @override
  String get steamOnline => '在线启动';

  @override
  String get steamOffline => '离线启动';

  @override
  String get steamRemember => '记住此应用的选择';

  @override
  String get steamNote => '切换模式可能需要重启Steam。离线启动需要提前登录并完成更新，部分应用仍需联网验证。';

  @override
  String get steamPolicyHint => '同一账户的所有设备共享。单个应用的设置优先于全局设置。';

  @override
  String get steamSettings => 'Steam启动设置';

  @override
  String get steamOverrides => '单独设置的应用';

  @override
  String get steamSaveFailed => '无法同步Steam启动设置，请稍后重试。';

  @override
  String get steamChoose => '选择启动方式';

  @override
  String get steamConfirm => '确认';

  @override
  String get steamCancel => '取消';

  @override
  String get steamBack => '返回';

  @override
  String get steamNext => '下一页';

  @override
  String get steamPrevious => '上一页';

  @override
  String get steamManage => '管理';

  @override
  String get steamLaunch => '启动';

  @override
  String get steamPublisher => '发行商';

  @override
  String get steamVersion => '文件版本';

  @override
  String get steamBuild => 'Steam构建号';

  @override
  String get steamSize => '安装大小';

  @override
  String get steamId => '应用ID';

  @override
  String get steamAbout => '简介';

  @override
  String get steamCommunity => '社区中心';

  @override
  String get steamWorkshop => '创意工坊';

  @override
  String get steamOpenWorkshop => '在Steam中打开工坊';

  @override
  String get steamNoWorkshop => '此应用不支持Steam创意工坊';

  @override
  String get steamNoDescription => '暂时无法获取商店简介，仍可尝试启动。';

  @override
  String get steamUnknown => '暂无数据';

  @override
  String get steamAuthHint => '如需登录或选择启动项，请在目标电脑的Steam窗口中完成。';

  @override
  String get steamTarget => '目标电脑';

  @override
  String get steamNoHost => '没有在线且已开启快捷启动的Windows电脑。';

  @override
  String get steamLoading => '正在读取Steam库';

  @override
  String get steamOpenError => '无法打开链接，请稍后重试。';

  @override
  String get steamDetails => '查看详情';

  @override
  String get steamAlreadyAdded => '此应用已添加到这台电脑的快捷启动。';

  @override
  String get steamSaved => '已保存';

  @override
  String get crashReporting => '发送错误和崩溃报告';

  @override
  String get crashReportingHint =>
      '登录后向管理员上报账户UID、登录方式、异常原文、调用栈和运行环境。关闭后清除待发送的报告。';

  @override
  String get crashReportingFailed => '无法保存上报设置，请检查本地存储权限。';

  @override
  String get factorPassword => '登录密码';

  @override
  String get factorOtp => '身份验证器的6位验证码';

  @override
  String get factorFailed => '验证未完成，请稍后重试。';

  @override
  String get factorPhoneTitle => '手机确认登录';

  @override
  String get factorPhoneDenied => '此次登录已被拒绝。';

  @override
  String get factorPhoneExpired => '确认请求已过期，请重新发起登录。';

  @override
  String get factorPhoneDisable => '关闭手机确认';

  @override
  String get factorPhoneDisabled => '手机确认已关闭。';

  @override
  String get factorPhoneConfirm => '确认';

  @override
  String get factorPhoneSeconds => '剩余时间';

  @override
  String get factorPhoneUseCode => '使用身份验证器';

  @override
  String get hardwareKeyCancel => '取消';

  @override
  String get hardwareKeyLinuxHint =>
      '请连接一把支持FIDO2的安全密钥。按需输入密钥PIN并触摸密钥，内置指纹验证可留空。';

  @override
  String get hardwareKeyLinuxPin => '安全密钥PIN（可选）';

  @override
  String get hardwareKeyLinuxFailed =>
      '无法使用安全密钥。请确认系统已安装libfido2，只连接一把支持用户验证的FIDO2密钥，再重试。';

  @override
  String get factorPhoneSend => '发送到手机确认';

  @override
  String get factorPhoneInstructions => '在已绑定手机上打开Osmium，核对登录设备后输入以下数字并确认。';

  @override
  String get factorPhoneWaiting => '正在等待手机确认';

  @override
  String get factorEmailSend => '获取邮箱验证码';

  @override
  String get factorEmailCode => '邮箱验证码';

  @override
  String get factorEmailSent => '请输入以下邮箱对应的6位验证码';

  @override
  String get factorEmailRetry => '重新获取邮箱验证码';

  @override
  String get factorEmailWrong => '邮箱验证码无效或已过期。';

  @override
  String get factorEmailExisting => '使用已有的邮箱验证码';

  @override
  String get factorPhoneSetupOnMobile => '请在手机端的账号与安全中绑定一台手机。';

  @override
  String get factorPhoneManage => '管理手机确认';

  @override
  String get feedbackTitle => '问题反馈';

  @override
  String get feedbackSuggest => '功能建议';

  @override
  String get feedbackNew => '填写反馈';

  @override
  String get feedbackMine => '我的反馈';

  @override
  String get feedbackUpdate => '补充原帖';

  @override
  String get feedbackUpload => '上传并继续';

  @override
  String get feedbackLatest => '一键上传最近一次日志';

  @override
  String get feedbackLocal => '本地远控日志（最多6条，合计10MB）';

  @override
  String get feedbackHint =>
      '继续后将上传所选会话的完整日志，仅你和管理员可见。日志会隐藏公网IP，保留内网IP和其他内容。你可以在反馈页预览日志，再附到新帖或已有帖子。';

  @override
  String get feedbackSizeExceeded => '所选日志合计超过10MB，请减少选择后重试。';

  @override
  String get feedbackLegacy => '早期日志，账户未核实';

  @override
  String get feedbackHost => '被控端';

  @override
  String get feedbackController => '主控端';

  @override
  String get feedbackEmpty => '本机还没有可用的远控日志，可直接填写反馈。';

  @override
  String get feedbackManual => '可在反馈页登录Osmium账号。如需附上本地日志，请先在应用中登录官方服务器。';

  @override
  String get feedbackOpenFailed => '无法打开反馈页。请重试，或手动登录后提交不含日志的反馈。';

  @override
  String get feedbackWeb => '手动登录';

  @override
  String get feedbackReadFailed => '无法读取本地日志。你仍可以直接填写反馈。';

  @override
  String get superScreen => '超级屏';

  @override
  String get superScreenStart => '开启超级屏';

  @override
  String get superScreenAdjust => '调整超级屏';

  @override
  String get superScreenExit => '退出超级屏';

  @override
  String get superScreenHint =>
      '开启后仅使用虚拟屏，被控电脑的实体屏将黑屏。调整规格时可能短暂亮屏，退出或断开后恢复原布局。仅限同账号。支持30-240 Hz，4K最高144 Hz。';

  @override
  String get superScreenLocal => '本机屏幕';

  @override
  String get superScreenPreset => '选择预设或在下方自定义';

  @override
  String get superScreenInvalid =>
      '请输入320-3840之间的偶数像素，短边最多2160。刷新率为30-240 Hz，总像素速率最高为4K 144 Hz。';

  @override
  String get aBXYFaceSwapActive => '已启用A/B - X/Y键值互换';

  @override
  String get about => '关于';

  @override
  String get absoluteMouseMode => '绝对鼠标模式';

  @override
  String get accessCode => '请输入远控代码';

  @override
  String get accessCodeLabel => '远控代码';

  @override
  String get accessDeniedWhileReadingTheTargetFolder => '无权访问目标计算机上的该目录';

  @override
  String get accessSecurity => '访问与安全';

  @override
  String get accessibility => '辅助功能';

  @override
  String get accessibilityPermissionHint => '请在「系统设置」的「辅助功能」中允许Osmium控制键鼠。';

  @override
  String accessibleFoldersHint(Object folders) {
    return '可访问目录：$folders 及其子目录。';
  }

  @override
  String get accessibleRootHint => '访问范围包括根目录和挂载的外置盘，部分系统虚拟目录除外。';

  @override
  String get account => '账户管理';

  @override
  String accountActionPrompt(Object action) {
    return '$action账户？';
  }

  @override
  String get accountEmail => '账户邮箱';

  @override
  String get accountLinkedElsewhere => '该账号已绑定其他Osmium账号';

  @override
  String get accountLockedHint => '该账户当前处于安全锁定状态，请先解锁';

  @override
  String get accountRequiredForSession => '仅已登录且状态正常的账户可发起远程控制，被控无需登录';

  @override
  String get accountSecurity => '账户与安全';

  @override
  String get accountSecurityLock => '账户安全锁';

  @override
  String get accountServiceUnavailable => '无法连接账户服务';

  @override
  String get actionCancel => '取消';

  @override
  String get actionConfirm => '确定';

  @override
  String get actionContinue => '继续';

  @override
  String get actionDelete => '删除';

  @override
  String get actionFailedTryAgain => '操作失败，请重试';

  @override
  String get actionOk => '好';

  @override
  String get actionRemove => '移除';

  @override
  String get actionRetry => '重试';

  @override
  String get actionSave => '保存';

  @override
  String get active => ' (生效中)';

  @override
  String get activeLabel => '状态正常';

  @override
  String get activityMonitor => '活动监视器';

  @override
  String get add => '添加';

  @override
  String get addAndManage => '添加与管理';

  @override
  String get addApp => '添加程序';

  @override
  String get addDisplay => '添加扩展屏';

  @override
  String get addFolder => '添加目录';

  @override
  String get addMapping => '添加端口映射';

  @override
  String get addPermissionHint => '点击权限列表下方的 + 添加应用；屏幕录制授权后需要重新启动Osmium才会生效。';

  @override
  String get addQuickLaunchApp => '添加快速启动程序';

  @override
  String get addRule => '添加规则';

  @override
  String get advancedOptions => '高级选项';

  @override
  String get afterEachSession => '每次会话结束后刷新';

  @override
  String get allComputers => '全部计算机';

  @override
  String get allow => '允许';

  @override
  String get allowCaptureSettingsDuringSession => '被控时允许修改采集设置';

  @override
  String get allowControllerFileTransfers => '允许主控端使用文件传输';

  @override
  String get allowFileTransfersBetweenMyDevices => '允许同账号设备传输文件';

  @override
  String get allowKeyboardAndMouseControl => '授权键鼠控制';

  @override
  String get allowScreenRecording => '授权屏幕录制';

  @override
  String get macPermissionHelp => '已开启仍未生效？';

  @override
  String get macPermissionRepairHint =>
      '在「系统设置」的「隐私与安全性」中，录屏请选择「录屏与系统录音」，键鼠控制请选择「辅助功能」。\n\n已开启的权限可能属于其他副本。如果修改过应用或重新签名，请先将原版签名应用安装到「应用程序」。点「-」移除旧的Osmium条目，再点「+」添加当前应用并开启权限。完全退出所有副本后，重新打开刚授权的应用。';

  @override
  String get macPermissionInstallHint =>
      '请先将Osmium复制到「应用程序」，退出当前副本，再从「应用程序」打开并授权。';

  @override
  String get revealCurrentApp => '在访达中显示当前应用';

  @override
  String get allowLabel => '允许接入';

  @override
  String get allowMapping => '允许映射';

  @override
  String get allowMyDevicesToAccessThisFolder => '允许同账号设备访问此目录';

  @override
  String get allowOpenAtLoginInSystemSettings => '需在系统设置中允许登录时打开';

  @override
  String get allowPortMapping => '允许端口映射？';

  @override
  String get allowPrivacyScreen => '允许隐私屏';

  @override
  String get allowQuickLaunch => '允许快速启动程序';

  @override
  String get allowRemoteAssist => '允许他人远程协助';

  @override
  String get allowRemoteInputControl => '允许远端键鼠与手柄操作';

  @override
  String get allowRemotePowerControlFromSameAccount => '允许同账户设备远程开关机/重启';

  @override
  String get allowRemoteShellAssistance => '允许远程Shell协助？';

  @override
  String get allowViewingOnly => '允许仅观看';

  @override
  String get alternateSignInHint => '可以继续使用邮箱、扫码或登录密钥。';

  @override
  String get appReadyForRemoteControl => '程序窗口已抵达前台，正在启动远程控制…';

  @override
  String get appUpgradeRequired => '当前客户端版本已停用，请更新到最新版本';

  @override
  String get appearance => '外观主题';

  @override
  String get audio => '声音';

  @override
  String get audioInput => '音频与输入';

  @override
  String get audioOn => '声音开启';

  @override
  String get audioPermissions => '声音与权限';

  @override
  String get authenticatingFileChannel => '正在认证文件通道';

  @override
  String get authorizationExpired => '授权已过期';

  @override
  String get authorizationTimedOutPleaseTryAgain => '登录授权已超时，请重试';

  @override
  String get authorizationWasnTCompletedPleaseTryAgain => '授权未完成，请重试';

  @override
  String get authorizeRemoteAccess => '授权远程连接';

  @override
  String get authorizeRemoteAccess1PermissionNeeded => '授权远程连接（还需 1 项权限）';

  @override
  String get authorizeRemoteAccess2PermissionsNeeded => '授权远程连接（还需 2 项权限）';

  @override
  String get auto => '自动';

  @override
  String get autoAdjustBitrate => '自动匹配推荐码率';

  @override
  String get autoGeneratedOrCustomUsername => '自动生成或手动输入名称';

  @override
  String get autoLabel => '自动选择';

  @override
  String automaticOrByteRange(Object min, Object max) {
    return '0 为自动，或输入 $min–$max 字节';
  }

  @override
  String get automationPermissionHint =>
      '请在系统设置的自动化权限中允许Osmium控制System Events。';

  @override
  String get av1HardwareUnsupported => '此Mac不支持AV1 硬件解码，请在设置中切换编码格式';

  @override
  String get av1Unavailable => 'AV1（不可用）';

  @override
  String get avatar => '用户头像';

  @override
  String get avatarChangeCooldown => '头像刚修改过，请稍后再试';

  @override
  String avatarRetry(Object remaining) {
    return '请在$remaining后再修改头像';
  }

  @override
  String get avatarReviewApproved => '头像已通过审核并更新。';

  @override
  String get avatarReviewRejected => '头像未通过审核，请查看消息中心。';

  @override
  String get avatarReviewRejectedBody =>
      '你提交的头像未通过审核，原头像已保留。请选择符合社区规范的清晰静态图片，在账户设置中重新上传。';

  @override
  String get avatarReviewRejectedTitle => '头像未通过审核';

  @override
  String get avatarReviewUnavailable => '头像审核暂时不可用，请稍后重新上传。';

  @override
  String get avatarSizeOrFormatError => '头像图片无效或超出大小限制';

  @override
  String get avatarZoom => '头像缩放';

  @override
  String get back => '返回';

  @override
  String get beingControlled => '本地被控中';

  @override
  String get blacklistedByHost => '被控端账户已将您拉黑，无法发起远程控制';

  @override
  String blankUsesDefault(Object defaultValue) {
    return '留空使用默认 ($defaultValue)';
  }

  @override
  String get block => '拉黑';

  @override
  String get blockController => '拉黑控制方…';

  @override
  String get blockTheCurrentController => '拉黑当前控制方？';

  @override
  String get blocklist => '黑名单';

  @override
  String get blocklistIsEmpty => '黑名单为空';

  @override
  String get bossKey => '老板键';

  @override
  String get bossKeyCaptureHint => '请按下快捷键组合…';

  @override
  String get bossKeyConflict => '与内置会话快捷键冲突';

  @override
  String get bossKeyInvalid => '请使用修饰键配合A-Z、0-9 或F1-F24';

  @override
  String get bossKeyRegisterFailed => '无法注册该快捷键，请更换其他组合';

  @override
  String get bossKeyResetDefault => '恢复默认';

  @override
  String get bossKeyShortcutTitle => '设置老板键';

  @override
  String get bounceDockIconOnConnection => '连接时在程序坞提醒';

  @override
  String get browserVerificationHint => '在浏览器中完成验证后，Osmium会继续登录。';

  @override
  String get buttonA => 'A键';

  @override
  String get buttonB => 'B键';

  @override
  String get buttonX => 'X键';

  @override
  String get buttonY => 'Y键';

  @override
  String get bypassLocalProxy => '绕过本地代理';

  @override
  String byteCount(Object count) {
    return '$count 字节';
  }

  @override
  String get canTFindOsmiumInTheList => '列表中找不到Osmium？';

  @override
  String get canTStartTheMicrophone => '无法启动麦克风';

  @override
  String get cancel => '取消监听';

  @override
  String get cancelLabel => '取消连接';

  @override
  String get cannotAccessThisFolderChooseAnotherFolder => '无法访问此目录，请再选择一个目录。';

  @override
  String get cannotConnectToThisDeviceItself => '不能连接本机自身';

  @override
  String get cannotEstablishAnEncryptedFileChannel => '无法建立加密文件通道';

  @override
  String get cannotReadFolder => '无法读取该目录';

  @override
  String get captureEncoding => '采集与编码';

  @override
  String get captureGamepadInBackground => '窗口失焦时保持手柄输入';

  @override
  String get captureLocalCursor => '采集本地鼠标指针';

  @override
  String get capturePolicy => '采集参数';

  @override
  String get captureSecurity => '采集与安全';

  @override
  String get captureSystemKeys => '捕获系统快捷键';

  @override
  String get change => '修改';

  @override
  String get changeAvatar => '更换头像';

  @override
  String get changeEmail => '更换邮箱';

  @override
  String get changeImage => '更换图片';

  @override
  String characterLimit(Object max) {
    return '最多$max个字符';
  }

  @override
  String get checkForUpdates => '检查更新';

  @override
  String get checkRemoteAccessAgain => '重新检查远程连接';

  @override
  String get checkTheSignInDetailsBeforeConfirming => '请先核对登录信息后再确认';

  @override
  String get checking => '正在检查…';

  @override
  String get chooseADeviceToUseAsADisplay => '选择要作为扩展屏的设备';

  @override
  String get chooseAJpgPngOrBmpImageUp => '无法导入图片。请选择不超过 64 MB的JPG、PNG或BMP。';

  @override
  String get chooseAppOrFolder => '请先选择或输入目标目录及程序路径';

  @override
  String get chooseFolder => '选择目录';

  @override
  String get chooseImage => '选择图片';

  @override
  String get chooseSaveLocation => '选择保存位置';

  @override
  String get clear => '清除记录';

  @override
  String get clearBinding => '清除该键';

  @override
  String get clearRecentConnections => '清除最近连接记录？';

  @override
  String get clientUpdateRequired => '需要更新客户端';

  @override
  String get clipboard => '剪贴板';

  @override
  String get clipboardFileDirection => '剪贴板文件方向';

  @override
  String get clipboardLimitMib => '剪贴板大小上限（MiB）';

  @override
  String clipboardReadyToPaste(Object name) {
    return '文件：$name 已准备好粘贴';
  }

  @override
  String get clipboardSizeLimit => '剪贴板大小上限';

  @override
  String get clipboardSync => '剪贴板同步状态';

  @override
  String get clipboardSyncCanceled => '剪贴板同步已取消';

  @override
  String get clipboardSyncDenied => '被控端未允许同步剪贴板';

  @override
  String get clipboardSyncDisabled => '剪贴板已关闭';

  @override
  String get clipboardSyncEnabled => '剪贴板同步已开启';

  @override
  String get clipboardSyncFailed => '剪贴板同步失败';

  @override
  String get clipboardSyncHint => '文本、图片等非文件内容超出上限后无法粘贴。';

  @override
  String get clipboardSyncPaused => '剪贴板同步已暂停';

  @override
  String get clipboardSyncPending => '本机已开启，对端未确认';

  @override
  String clipboardSyncStatusLabel(Object prefix) {
    return '$prefix显示剪贴板同步状态';
  }

  @override
  String get clipboardSyncedFromHost => '剪贴板已从被控端同步';

  @override
  String get clipboardSyncedToHost => '剪贴板已同步至被控端';

  @override
  String get clipboardTooLargeToPaste => '剪贴板过大，无法粘贴';

  @override
  String get clipboardTransferFailed => '剪贴板未同步';

  @override
  String get closeAndDisconnect => '关闭并断开';

  @override
  String get closeRemoteWindowPrompt => '关闭窗口会断开这条远程连接。';

  @override
  String get closeTheFileTransferWindowAndTryAgain => '无法打开文件传输窗口，请关闭后重试。';

  @override
  String get closeTheRemoteWindow => '关闭远控窗口？';

  @override
  String get cloudRelayConnectionTimedOut => '云端中继连接超时';

  @override
  String get cloudRelayOnly => '仅使用云端中继';

  @override
  String get code => '验证码：';

  @override
  String get codeConfirmation => '验证码 + 本机确认';

  @override
  String get commandKeyMapping => 'Command键映射';

  @override
  String get compact => '简洁';

  @override
  String get completeYourAccountSecuritySetup => '请完善账号安全信息';

  @override
  String get confirm => '确认添加';

  @override
  String get confirmBeforeClosingARemoteWindow => '关闭远控窗口前确认';

  @override
  String get confirmPassword => '确认密码';

  @override
  String get confirmPasswordLabel => '确认账户密码';

  @override
  String get confirmRecoveryEmail => '确认保密邮箱';

  @override
  String get confirmSignInOnYourPhone => '请在手机端确认登录';

  @override
  String get confirmUpload => '确认并上传';

  @override
  String get confirmationTimedOut => '等待确认超时。';

  @override
  String get connect => '连接';

  @override
  String get connectADeviceToAddAMapping => '连接设备后可添加端口映射规则。';

  @override
  String get connectAsDisplay => '作为扩展屏连接';

  @override
  String get connectDevice => '开始协助';

  @override
  String get connectToADeviceToEnableMappings => '先连接设备，再启用映射。';

  @override
  String get connected => '已连接';

  @override
  String connectedCount(Object count) {
    return '已连接 $count 块';
  }

  @override
  String get connecting => ' - 正在连接…';

  @override
  String get connectingLabel => '正在连接…';

  @override
  String connectingTo(Object device) {
    return '正在连接 - $device';
  }

  @override
  String get connectingToTheCloudRelay => '正在连接云端中继';

  @override
  String connectionException(Object error) {
    return '连接异常: $error';
  }

  @override
  String get connectionFailed => '连接失败';

  @override
  String get connectionLost => '连接已断开';

  @override
  String get connectionPromptsOff => '已关闭接入确认弹窗';

  @override
  String get connectionPromptsOn => '已开启接入确认弹窗';

  @override
  String connectionRejectedReason(Object reason) {
    return '连接被拒绝 - $reason';
  }

  @override
  String get ipv6Direct => 'IPv6直连';

  @override
  String get ipv6DirectHint => '双方都开启后，新连接才可使用IPv6直连。默认使用IPv4 P2P，局域网始终使用IPv4。';

  @override
  String get conservativeNatPunch => '保守打洞模式';

  @override
  String get constantFrameRateHint => '画面静止时也按目标帧率发送。';

  @override
  String get contactingTheHost => '正在联络目标主机';

  @override
  String get continueLabel => '下一步';

  @override
  String get controlling => '控制中';

  @override
  String get controlCenter => '控制中心';

  @override
  String get controlPartnerDevice => '远控伙伴设备';

  @override
  String get controlThisDevice => '远程控制本机';

  @override
  String get controller => '选择控制器';

  @override
  String controllerAndHost(Object controller, Object host) {
    return '$controller正在远控$host';
  }

  @override
  String get controllerBehavior => '手柄控制行为';

  @override
  String get controllerHostOnly => '仅主控端 → 被控端';

  @override
  String get copied => '已复制 ✓';

  @override
  String get copyAndPasteBothWays => '双向复制粘贴';

  @override
  String get copyClose => '复制并关闭';

  @override
  String get copyDeviceId => '复制识别码';

  @override
  String get copySetupKey => '复制设定密钥';

  @override
  String get copyShare => '复制并分享';

  @override
  String get couldNotChangeThisMacosSetting => '无法更改这项macOS设置。';

  @override
  String get couldNotCheckForUpdates => '无法检查更新';

  @override
  String get couldNotConnectToCloudRelay => '云端中继连接失败';

  @override
  String get couldNotConnectToTheRemoteDevice => '无法建立远程控制连接。';

  @override
  String get couldNotGenerateQrCode => '无法生成二维码';

  @override
  String get couldNotGetTheTwoStepVerificationKey => '无法获取两步验证密钥';

  @override
  String get couldNotLoadHistory => '无法获取记录';

  @override
  String get couldNotLoadTheNativeEngine => '无法加载远控组件。请重新打开Osmium后再试。';

  @override
  String get couldNotOpenBrowser => '无法打开浏览器';

  @override
  String get couldNotOpenFileTransfer => '无法打开文件传输窗口';

  @override
  String get couldNotOpenSessionWindow => '无法打开远控窗口';

  @override
  String get couldNotOpenSystemSettings => '无法打开系统设置';

  @override
  String get couldNotOpenTheFolderPicker => '无法打开目录选择窗口。';

  @override
  String get couldNotOpenTheLink => '无法打开链接';

  @override
  String get couldNotReadAppVersion => '无法读取软件版本';

  @override
  String get couldNotReadHostPermissionsTryAgain => '暂时无法读取受控权限，请重试。';

  @override
  String get couldNotReadImage => '无法读取图片';

  @override
  String get couldNotReadImageChooseADifferentImage => '无法读取所选图片，请更换其他图片重试';

  @override
  String get couldNotSignOutThisDevice => '退出设备失败';

  @override
  String get couldNotStartLinking => '无法发起绑定';

  @override
  String get couldNotStartTheExtendedDisplayStream => '主机端启动扩展屏幕串流失败';

  @override
  String get couldnTCreateTheLoginKey => '创建登录密钥失败';

  @override
  String get couldnTFindTheAccount => '查找账号失败';

  @override
  String get couldnTGetTheLoginKey => '获取登录密钥失败';

  @override
  String get couldnTLoadLinkedPlatformAccounts => '获取第三方账号绑定信息失败';

  @override
  String get couldnTLoadQuickLaunchApps => '获取快速启动列表失败';

  @override
  String get couldnTLoadTheAccount => '获取账号信息失败';

  @override
  String get couldnTLoadTheDeviceList => '获取设备列表失败';

  @override
  String get couldnTRemoveTheLoginKey => '移除登录密钥失败';

  @override
  String get couldnTRemoveTheRecoveryEmail => '移除保密邮箱失败';

  @override
  String get couldnTSend => '发送失败';

  @override
  String get couldnTSendTheCode => '发送验证码失败';

  @override
  String get couldnTSetThePassword => '设置密码失败';

  @override
  String get couldnTStartLinkingPleaseTryAgain => '发起绑定失败，请重试';

  @override
  String get couldnTStartTheSignInPleaseTryAgain => '发起登录失败，请重试';

  @override
  String get couldnTUnlinkPleaseTryAgain => '解除绑定失败，请重试';

  @override
  String get couldnTUpdateTheEmail => '更新邮箱失败';

  @override
  String get couldnTUpdateTheProfile => '更新资料失败';

  @override
  String get couldnTUpdateTheRecoveryEmail => '更新保密邮箱失败';

  @override
  String get create => '新建';

  @override
  String get createAccount => '注册新账户';

  @override
  String get cropAvatar => '裁切头像';

  @override
  String get cropAvatarReset => '重置';

  @override
  String get cropAvatarRotate => '旋转';

  @override
  String get currentEmail => '当前邮箱';

  @override
  String get custom => '自定义';

  @override
  String get customFrameRate => '自定义帧率';

  @override
  String get customResolution => '自定义分辨率';

  @override
  String customResolutionLabel(Object width, Object height) {
    return '自定义 - $width×$height';
  }

  @override
  String get dPadDown => '方向键 ↓';

  @override
  String get dPadLeft => '方向键 ←';

  @override
  String get dPadRight => '方向键 →';

  @override
  String get dPadUp => '方向键 ↑';

  @override
  String get dailySessionLimit => '当日远控次数已达安全验证阈值，请先完成人机验证';

  @override
  String get dark => '深色';

  @override
  String defaultServerName(Object server) {
    return '默认官方服 ($server)';
  }

  @override
  String get deleteAccount => '注销账户';

  @override
  String deleteItemPrompt(Object name) {
    return '删除「$name」？';
  }

  @override
  String get deny => '拒绝';

  @override
  String get destinationExistsOrFolderChanged => '目标文件已存在或目录已改变';

  @override
  String get destinationFolderChanged => '目标目录已改变';

  @override
  String get detailsMode => '详细';

  @override
  String get detectedNetworkAdapter => '已识别物理网卡';

  @override
  String get device => '设备';

  @override
  String get deviceAnnotationsSaveFailed => '保存失败，请稍后重试';

  @override
  String get deviceConfirmationTimedOut => '等待目标设备确认超时';

  @override
  String get deviceDisplayName => '本机显示名称';

  @override
  String deviceFingerprint(Object fingerprint) {
    return '设备指纹  $fingerprint';
  }

  @override
  String get deviceId => '本设备ID';

  @override
  String get deviceIdConflictPleaseTryAgain => '设备ID发生冲突，请重试';

  @override
  String get deviceNameUpdated => '设备名称已更新';

  @override
  String get deviceNote => '设备备注';

  @override
  String get deviceOperationFailed => '操作未能完成，请检查网络与目标计算机状态后重试';

  @override
  String get deviceRemoved => '设备已移除';

  @override
  String get deviceSignedOut => '设备已退出账户';

  @override
  String get deviceStatusChangedRefreshAndTryAgain => '设备状态已变化，请刷新后重试。';

  @override
  String get deviceTagBlue => '蓝色';

  @override
  String get deviceTagColor => '标签颜色';

  @override
  String get deviceTagGreen => '绿色';

  @override
  String get deviceTagNone => '默认颜色';

  @override
  String get deviceTagOrange => '橙色';

  @override
  String get deviceTagPurple => '紫色';

  @override
  String get deviceTagRed => '红色';

  @override
  String get deviceUnavailable => '设备当前不可用';

  @override
  String get devices => '设备管理';

  @override
  String directAndRelayFailed(Object directError, Object relayError) {
    return '连接失败（$directError，$relayError）';
  }

  @override
  String directConnectionRetry(Object attempt, Object total) {
    return '直连通道重试中（第$attempt/$total次）...';
  }

  @override
  String get directP2PConnectionFailed => '直连/P2P尝试失败';

  @override
  String get directVideoUdpPacketSize => '直连视频UDP包大小';

  @override
  String get directoryListingExpired => '远程目录已改变或列表已过期，请刷新';

  @override
  String get disablePrivacyScreen => '关闭隐私屏';

  @override
  String get disabled => '未开启';

  @override
  String get disconnect => '断开';

  @override
  String get disconnectAndBlockHint => '这会断开当前远控，并阻止对方账号控制你账号下的设备。';

  @override
  String get disconnectDisplay => '断开扩展屏';

  @override
  String get disconnectLabel => '断开远程连接';

  @override
  String get disconnectRemoteControl => '断开远控';

  @override
  String get displayAlreadyConnected => '该设备已作为扩展屏连接';

  @override
  String displayAlreadyConnectedLabel(Object device) {
    return '「$device」已作为扩展屏连接';
  }

  @override
  String get displayDeviceBusy => '目标设备当前正忙，无法作为扩展屏';

  @override
  String get displayInvitationDeclined => '对方已拒绝作为扩展屏连接';

  @override
  String displayInviteAccepted(Object device) {
    return '「$device」已接受，正在建立扩展屏…';
  }

  @override
  String displayInviteFailed(Object error) {
    return '邀请失败：$error';
  }

  @override
  String displayInviteSent(Object device) {
    return '已向「$device」发送扩展屏邀请，请在目标设备确认…';
  }

  @override
  String get displayMenu => '显示器';

  @override
  String get displayName => '显示名称';

  @override
  String get displayNameChangeCooldown => '名称刚修改过，请稍后再试';

  @override
  String displayNameRetry(Object remaining) {
    return '请在$remaining后再修改名称';
  }

  @override
  String get displaySettings => '系统显示设置';

  @override
  String get download => '下载';

  @override
  String get downloadComplete => '下载完成';

  @override
  String get downloadIncompleteOrFileAlreadyExists => '下载未完成或目标文件已存在';

  @override
  String get dragToRepositionScrollOrSlideToZoom => '拖动调整位置，滚轮或滑块缩放';

  @override
  String get drives => '磁盘列表';

  @override
  String get duplicateFilename => '文件名重复';

  @override
  String durationHours(Object hours) {
    return '$hours小时';
  }

  @override
  String durationHoursMinutes(Object hours, Object minutes) {
    return '$hours小时$minutes分钟';
  }

  @override
  String durationMinutes(Object minutes) {
    return '$minutes分钟';
  }

  @override
  String durationMinutesSeconds(Object minutes, Object seconds) {
    return '$minutes分$seconds秒';
  }

  @override
  String durationSeconds(Object seconds) {
    return '$seconds秒';
  }

  @override
  String get edit => '编辑';

  @override
  String get editDeviceAnnotations => '备注和颜色标签';

  @override
  String get editMapping => '编辑端口映射';

  @override
  String get editMappingText => '编辑映射文本';

  @override
  String get editText => '编辑文本';

  @override
  String get email => '邮箱';

  @override
  String get emailAddress => '电子邮箱';

  @override
  String get emailAddressDoesNotMatch => '邮箱地址不匹配';

  @override
  String emailChangeCooldown(Object remaining) {
    return '邮箱每24小时最多更换一次，请在$remaining后重试';
  }

  @override
  String get emailChangeLimit => '邮箱每24小时最多更换一次，请稍后再试';

  @override
  String get emailNotLinked => '未绑定邮箱';

  @override
  String get emailVerificationCode => '邮箱验证码';

  @override
  String get emailCodeSpamHint => '选择收码验证后，若未收到邮件，请检查垃圾箱。';

  @override
  String get enable2Fa => '开启2FA';

  @override
  String get enableClipboardFilePastingByDefault => '默认开启剪贴板文件粘贴';

  @override
  String get enableFixedSecurityCode => '启用固定安全代码';

  @override
  String enableGamepadMapping(Object mapping) {
    return '启用映射$mapping';
  }

  @override
  String get enableInput => '启用输入';

  @override
  String get enableMicrophoneMayPlayOnHost => '开启麦克风（可能在被控端播放）';

  @override
  String get enablePrivacyScreen => '开启隐私屏';

  @override
  String get enableSharedClipboardByDefault => '默认开启共享剪贴板';

  @override
  String get enableTargetFileTransfer =>
      '请在目标设备上开启独立文件传输。若已开启，请确认目标设备和服务器支持在关闭远程控制时传输文件。';

  @override
  String get enableWindowsFileTransfer =>
      '目标设备未开启独立文件传输，请在目标Windows的「设置 → 独立文件传输」中开启。';

  @override
  String get encoderMode => '编码器模式';

  @override
  String get encodingScaleHint => '仅限制串流编码尺寸上限，超出时等比缩小，不会改变显示器物理分辨率';

  @override
  String get encodingSizeHint => '串流编码尺寸上限，超出时等比缩小，不会修改远端显示器分辨率';

  @override
  String get encryptedTransport => '加密传输';

  @override
  String get encryptionScopeHint => '服务器要求加密时，关闭此选项仍会加密连接。';

  @override
  String get engineIsnTReady => '引擎未就绪';

  @override
  String get enter065535 => '请输入 0–65535';

  @override
  String get enter6DigitCode => '请输入6位数字验证码';

  @override
  String get enterAFolderOrApplicationPathExeApp => '输入文件夹或应用路径（.exe、.app）';

  @override
  String get enterANameAValidHostAndPorts => '填写名称、有效的目标地址和 1～65535 范围内的端口。';

  @override
  String get enterAValidEmailAddress => '请输入有效的邮箱';

  @override
  String get enterAnAbsoluteLocalFolderPath => '请输入本机绝对目录路径';

  @override
  String get enterAnotherDeviceS9DigitId => '请输入其他设备的 9 位设备ID';

  @override
  String get enterAtLeast8Characters => '请输入至少8位密码';

  @override
  String get enterDeviceId => '请输入设备ID';

  @override
  String get enterEmailAddress => '请输入邮箱地址';

  @override
  String enterFpsRange(Object min, Object max) {
    return '请输入$min–$max FPS';
  }

  @override
  String get enterLoginKeyStartingWithOsmk => '输入osmk_开头的登录密钥';

  @override
  String get enterPassword => '请输入密码';

  @override
  String enterRangeFromOne(Object max) {
    return '请输入 1–$max';
  }

  @override
  String get enterRecoveryEmail => '请输入保密邮箱';

  @override
  String get enterText => '输入文本';

  @override
  String get enterTextLabel => '输入文本…';

  @override
  String get enterThe6DigitEmailCode => '请输入6位邮箱验证码';

  @override
  String get enterTheCodeFromYourAuthenticator => '输入验证器中显示的验证码';

  @override
  String get enterYourLoginKey => '请输入登录密钥';

  @override
  String get escReleasesTheMouse => 'Esc释放鼠标';

  @override
  String get establishingADirectConnection => '正在建立网络直连';

  @override
  String get exitFullscreen => '退出全屏';

  @override
  String get exitPrivacyModeShortcut => '本机按 ⌃⌥⇧P可退出隐私屏并断开连接。';

  @override
  String get extendThisScreen => '作为本机扩展屏';

  @override
  String get extendedDisplay => '扩展显示器';

  @override
  String get extendedDisplayChange => '更改';

  @override
  String get extendedDisplaySameAccount => '无线扩展显示器仅支持同一账号下的设备使用';

  @override
  String get externalQr => ' - 外部扫码';

  @override
  String get failedToInitializeTheTransport => '网络传输初始化失败';

  @override
  String get failedToInitializeTheVideoCanvas => '无法显示远程画面，请重新连接。';

  @override
  String get failedToStartTheDecoder => '解码会话启动失败';

  @override
  String get fileAccess => '文件访问';

  @override
  String get fileAccessRevoked => '文件传输授权已撤销';

  @override
  String get fileAlreadyExistsChooseAnotherLocalFolder => '本机已有同名文件，请先选择其它目录。';

  @override
  String get fileChangedBeforeTransfer => '文件在传输前发生变化';

  @override
  String get fileChannelConnected => '文件通道已连接';

  @override
  String get fileChannelDisconnected => '文件通道已断开';

  @override
  String get fileDirectConnectionFailed => '无法建立P2P直连。文件传输仅支持P2P。';

  @override
  String get fileOperationTimedOut => '等待文件操作超时';

  @override
  String get fileProviderSettingsHint =>
      '在“登录项与扩展”中启用Osmium文件提供程序，即可在访达中查看传输进度。';

  @override
  String get fileReadyToPaste => '文件已准备好粘贴';

  @override
  String get fileSaveConflict => '无法保存文件，目标已存在或磁盘不可用';

  @override
  String get fileTooLarge => '文件过大';

  @override
  String get fileTransfer => '文件传输';

  @override
  String get fileTransferComplete => '文件传输完成';

  @override
  String get fileTransferDisconnected => '文件传输连接已断开';

  @override
  String get fileTransferFailed => '文件传输失败';

  @override
  String fileTransferTitle(Object device) {
    return '文件传输 - $device';
  }

  @override
  String get fixedCodeLengthHint => '固定安全代码至少需要4位字符';

  @override
  String get fixedFrameRate => '固定帧率传输';

  @override
  String get fixedSecurityCode => '使用固定安全代码';

  @override
  String get fixedSecurityCodeLabel => '固定安全代码';

  @override
  String get folderPath => '目录路径';

  @override
  String get folderUnavailable => '目录不可用';

  @override
  String get frameRateLimit => '帧率上限';

  @override
  String get fullControl => '键鼠可控';

  @override
  String get fullscreen => '全屏';

  @override
  String get fullscreenLabel => '全屏视图';

  @override
  String gamepadBindingAssigned(Object button, Object target) {
    return '已将 [$button] 绑定到$target';
  }

  @override
  String gamepadBindingCleared(Object button) {
    return '已清除 [$button] 的绑定';
  }

  @override
  String gamepadListening(Object button) {
    return '正在监听 [$button] — 请按下物理手柄按键或拨动摇杆...';
  }

  @override
  String get gamepadMapper => '手柄映射';

  @override
  String get gamepadTestHint => '点击手柄图中的任意按键或摇杆即可开始自定义映射';

  @override
  String get general => '常规';

  @override
  String get generate => '随机生成';

  @override
  String get generatedMapping => '映射配置预览';

  @override
  String get grantAccess => '去授权';

  @override
  String get grantFileAccess => '授权文件访问';

  @override
  String get grantMicrophoneAccess => '请授予麦克风权限';

  @override
  String get granted => '已授权';

  @override
  String get guide => 'Guide主页键';

  @override
  String get hardwareEncoderUnavailable => '被控端硬件编码不可用，请改用自动编码或检查显卡驱动';

  @override
  String get hardwareEncoding => '硬件编码';

  @override
  String get hdrStreaming => 'HDR串流';

  @override
  String get hdrStreamingHint => '被控端开启HDR时启用 10-bit PQ串流并自动色调映射';

  @override
  String get hideCode => '隐藏验证码';

  @override
  String get hidePerformanceStats => '隐藏性能统计';

  @override
  String get holdStartForGamepadMouse => '长按Start键启用手柄鼠标';

  @override
  String hostCodecUnsupported(Object codec) {
    return '被控端不支持当前 $codec 编码模式';
  }

  @override
  String get hostControllerOnly => '仅被控端 → 主控端';

  @override
  String get hostDirectVideoUdpPacketSize => '被控端直连视频UDP包大小';

  @override
  String hostEncoderInitFailed(Object codec) {
    return '被控端 $codec 视频编码器初始化失败';
  }

  @override
  String get hostEncoderStopped => '被控端视频编码已停止响应，已结束本次连接，请重新连接';

  @override
  String hostEncoderUnavailable(Object codec) {
    return '被控端不支持或无法启动 $codec 硬件编码，请切换编码格式或改用自动编码';
  }

  @override
  String get hostEncryptionMismatch => '加密传输设置不一致，需被控端与主控端同时开启或关闭';

  @override
  String get hostEndedTheSession => '被控端已主动断开连接';

  @override
  String get hostEngineUnavailable => '受控引擎不可用。';

  @override
  String get hostPermissionsExpired => '受控权限已失效，请点击「授权远程连接」。';

  @override
  String get hostScreenCaptureInitializationFailed => '被控端屏幕采集初始化失败';

  @override
  String get hostTimedOut => '主机响应超时';

  @override
  String get hostTransferPermissionHint => '目标设备未开启独立文件传输，请在目标设备的设置中检查授权。';

  @override
  String get hostVideoEncoderInitializationFailed => '被控端视频编码器初始化失败';

  @override
  String get hostVirtualAudioDriverIsUnavailable => '被控端虚拟音频驱动未就绪，无法启用';

  @override
  String get hostingRequiresMacos123OrLater => '受控需要macOS 12.3 或更新版本。';

  @override
  String get imagesMustBe20MbOrSmaller => '图片不得超过 20 MB';

  @override
  String get inProgress => '进行中';

  @override
  String get inReview => '审核中';

  @override
  String get inUse => '被控中';

  @override
  String get incoming => '被控';

  @override
  String get incomingConnectionAlerts => '被控连接提醒';

  @override
  String incomingConnectionPrompt(
    Object device,
    Object deviceId,
    Object action,
    Object ip,
  ) {
    return '设备 \"$device\" - $deviceId请求$action。\n来源IP: $ip\n\n是否允许建立连接？';
  }

  @override
  String get incomingRemoteControlRequest => '收到远程控制请求';

  @override
  String get incompatibleRemoteVersions => '两台设备的Osmium版本不兼容，请更新两端的Osmium后重试。';

  @override
  String get incorrect2FaCodePleaseTryAgain => '动态验证码不正确，请重试';

  @override
  String get incorrectAccessCode => '远控代码不正确，对方拒绝接入';

  @override
  String get incorrectCode => '验证码不正确';

  @override
  String get incorrectEmailOrPassword => '邮箱或密码错误';

  @override
  String get inputControlNotAllowed => '目标设备尚未授权键鼠控制';

  @override
  String get interfaceLanguage => '界面语言';

  @override
  String get invalidAccessCode => '访问码无效';

  @override
  String get invalidAuthorizationSession => '无效的授权会话';

  @override
  String get invalidDeviceId => '目标设备识别码无效';

  @override
  String get invalidOrRevokedLoginKey => '登录密钥无效或已移除';

  @override
  String get invalidQrSession => '无效的扫码会话';

  @override
  String get invalidResumeRequest => '无效的续传请求';

  @override
  String get invalidServerAddress => '请输入有效的服务器地址，或留空使用默认官方服。';

  @override
  String get invalidSessionOrAccessDenied => '登录状态无效或无权操作该设备';

  @override
  String get invalidSignInQrCode => '登录二维码不存在或已失效';

  @override
  String invertedAxis(Object axis) {
    return '$axis（反向）';
  }

  @override
  String get inviting => '邀请中…';

  @override
  String itemCount(Object count) {
    return '$count 个项目';
  }

  @override
  String get keyGenerationFailed => '密钥生成失败';

  @override
  String get keyNegotiationFailed => '密钥协商失败';

  @override
  String get keyboardAndMouse => '键鼠控制';

  @override
  String get keyboardMousePermissionHint => '请在系统弹窗中同时允许键盘和鼠标控制。';

  @override
  String get lanAddress => '电脑的局域网IPv4地址';

  @override
  String get lanAllow => '配对码一致，允许配对';

  @override
  String get lanAllowControl => '允许局域网设备控制本机';

  @override
  String get lanAuthorized => '已授权的主控设备';

  @override
  String get lanBusy => '设备忙，请稍后重试。';

  @override
  String get lanPairingRateLimited => '配对请求过于频繁，请稍后重试。';

  @override
  String get lanInvalidPairingCode => '配对二维码已失效，请重新扫描电脑上显示的二维码。';

  @override
  String get lanConnected => '局域网已连接';

  @override
  String get lanConnecting => '正在建立局域网直连';

  @override
  String get lanControlHint => '开启后，附近设备可请求配对。核对配对码并允许后才能连接。';

  @override
  String get lanDenied => '配对或连接已取消。';

  @override
  String get lanDirectHint => '未发现，可尝试直连';

  @override
  String get lanDisconnected => '局域网连接已断开';

  @override
  String get lanEnableHostFirst => '请先开启本机远程控制并完成系统授权。';

  @override
  String get lanForgetHint => '下次连接需要重新配对。';

  @override
  String get lanFull => '配对列表已满，请移除不再使用的设备。';

  @override
  String get lanHostOnly => '仅允许控制本机';

  @override
  String get lanShowPairingQr => '手机扫码配对';

  @override
  String get lanHidePairingQr => '收起二维码';

  @override
  String get lanPairingQrHint =>
      '用同一局域网内的手机打开Osmium扫一扫。扫码即授权配对，请仅向可信设备展示。二维码每分钟刷新，使用一次或收起后失效。';

  @override
  String get lanPairingQrNoNetwork => '未找到可用的局域网IPv4地址，请连接局域网。';

  @override
  String get lanIdentityMismatch => '设备证书不匹配，请核实对方设备身份。';

  @override
  String get lanIncoming => '收到局域网配对请求';

  @override
  String get lanIncomingHint => '配对后，此设备可通过局域网访问本机。仅当主控端显示相同的配对码时才允许。';

  @override
  String get lanInvalidAddress => '请使用同一局域网内的IPv4地址，端口范围为1024至65535。';

  @override
  String get lanMedia => '无法建立加密的局域网串流。';

  @override
  String get lanNearbyAndPaired => '附近和已配对的电脑';

  @override
  String get lanNoPeers => '未发现电脑，请在对方电脑上开启局域网控制，或手动输入局域网地址。';

  @override
  String get lanNotPaired => '未配对';

  @override
  String get lanPair => '配对';

  @override
  String get lanPairClosed => '请在旧版被控电脑上允许新设备配对，或更新客户端。';

  @override
  String get lanPort => '端口';

  @override
  String get lanProbe => '探测';

  @override
  String get lanReject => '取消配对';

  @override
  String get lanRevoke => '撤销授权';

  @override
  String get lanRevoked => '设备未授权，请移除旧配对后重新配对。';

  @override
  String get lanSaved => '已配对';

  @override
  String get lanScanning => '正在探测';

  @override
  String get lanSearch => '重新探测';

  @override
  String get lanSearchFailed => '搜索失败。请检查本地网络权限和网络连接。';

  @override
  String get lanStorage => '无法读取或保存配对信息，请检查系统密钥存储。';

  @override
  String get lanSuccess => '配对成功';

  @override
  String get lanTimeout => '局域网请求超时。';

  @override
  String get lanUnavailable => '连接失败，请检查本地网络权限和对方的局域网设置。';

  @override
  String get lanVerify => '等待电脑确认配对';

  @override
  String get lanVerifyHint => '请在被控电脑上核对配对码并允许。配对码不一致时请取消。';

  @override
  String get lanVerifying => '正在验证局域网设备';

  @override
  String get lanWaiting => '正在等待已配对设备回到局域网…';

  @override
  String get languageName => '简体中文';

  @override
  String get languageSystem => '跟随系统';

  @override
  String largeFolderLimit(Object count) {
    return '目录较大，最多显示 $count 项';
  }

  @override
  String get lastActiveTime => '最近活跃时间';

  @override
  String get lastLoginIp => '最近登录IP';

  @override
  String get launchAtStartup => '开机自动启动';

  @override
  String get launchAtStartupDescription => '登录系统后自动启动Osmium。';

  @override
  String get launchExitedEarly => '程序在窗口打开前已退出。';

  @override
  String get launchLocally => '直接在本机启动';

  @override
  String get launchRemoteControl => '启动并远程控制';

  @override
  String get launchTargetNotFound => '目标目录中未找到有效的可执行二进制文件';

  @override
  String get launchVerifying => '正在校验目标设备在线状态、权限与程序目录…';

  @override
  String get launchWaitingForWindow => '校验通过，正在启动程序并等待窗口抵达前台…';

  @override
  String get launchWindowTimeout => '等待程序窗口抵达前台超时，请检查目标计算机状态';

  @override
  String launchingApp(Object app) {
    return '正在启动$app';
  }

  @override
  String get layoutExchangeMore => '下一页';

  @override
  String get layoutExchangePrevious => '上一页';

  @override
  String get layoutIconRejectedBody =>
      '你提交的按键方案图标未通过审核，本次更改未发布。请在发布记录中更换符合社区规范的图标后重新提交。';

  @override
  String get layoutIconRejectedTitle => '按键方案图标未通过审核';

  @override
  String get layoutShareMessageTitle => '收到新的键位方案';

  @override
  String get layoutShareSender => '分享者';

  @override
  String get leftBumperLb => 'LB左肩键';

  @override
  String get leftStickClickL3 => 'L3左摇杆按下';

  @override
  String get leftStickXAxis => '左摇杆X轴';

  @override
  String get leftStickYAxis => '左摇杆Y轴';

  @override
  String get leftTriggerLt => 'LT左扳机';

  @override
  String get light => '浅色';

  @override
  String get limitFrameRateAndBitrate => '限制帧率和码率';

  @override
  String get link => '绑定';

  @override
  String get linkEmail => '绑定邮箱';

  @override
  String get linkEmailAndPasswordHint => '请先绑定邮箱并设置登录密码后再进行此操作';

  @override
  String get linked => '已绑定';

  @override
  String get linkedAccountsLoadFailed => '暂未能获取第三方平台绑定状态，请稍后重试';

  @override
  String get linkingIncomplete => '绑定未完成';

  @override
  String linuxDecoderResolutionLimit(Object width, Object height) {
    return '原分辨率超过Linux解码上限，已按 $width×$height 请求串流';
  }

  @override
  String get linuxDisplayRequirements =>
      '当前桌面缺少远程控制支持。请使用X11 或支持远程控制门户的Wayland桌面。';

  @override
  String loadMoreCount(Object count) {
    return '加载更多（已显示 $count 项）';
  }

  @override
  String get loadingApps => '正在加载程序列表…';

  @override
  String get loadingLinkedAccounts => '正在获取第三方平台绑定状态…';

  @override
  String get local => '本机';

  @override
  String localDeviceLabel(Object device) {
    return '$device（本机）';
  }

  @override
  String get localListenerClosed => '本地监听已关闭。';

  @override
  String get localListenerFailed => '本地监听失败。';

  @override
  String get localNetworkDevices => '局域网设备';

  @override
  String get localPort => '本地端口';

  @override
  String get localPortListenFailed => '无法监听本地端口，请检查端口是否已被占用。';

  @override
  String get lock => '锁定';

  @override
  String get lockAccount => '锁定账户';

  @override
  String get lockAppWindowWhileControlled => '被控期间锁定应用窗口';

  @override
  String get lockLabel => '锁屏';

  @override
  String get lockMouse => '锁定鼠标';

  @override
  String get lockOnDisconnectHint => '被控串流结束后锁定本机屏幕，需要Osmium的辅助功能权限。';

  @override
  String get lockScreenAfterAnIncomingStreamEnds => '串流结束后自动锁屏';

  @override
  String get locked => '已锁定';

  @override
  String get loggedInDevices => '已登录设备';

  @override
  String get loginHistoryPastYear => '近1年登录记录';

  @override
  String get loginKey => '登录密钥';

  @override
  String get loginPassword => '登录密码';

  @override
  String get loginPasswordAlreadySet => '当前账号已设置登录密码';

  @override
  String get manageBlacklist => '管理黑名单';

  @override
  String get manageKeys => '管理密钥';

  @override
  String get manualOnly => '仅手动刷新';

  @override
  String get mappingPairHint => '请用逗号分隔「输出:输入」，输出不能重复。';

  @override
  String get maximumCaptureFrameRate => '最大采集帧率';

  @override
  String get maximumCaptureResolution => '最大采集分辨率';

  @override
  String get maximumLimitOf10LoginKeysReached => '登录密钥数量已达上限（最多10个）';

  @override
  String get maximumQuickLaunchAppLimitReached100Apps =>
      '已达到快速启动程序数量上限（最多100个）';

  @override
  String get maximumVideoBitrate => '最大视频码率';

  @override
  String get menuStart => 'Menu菜单键';

  @override
  String get messageCenter => '消息中心';

  @override
  String get messageCenterDelete => '删除消息';

  @override
  String get messageCenterDeleteBody => '这条消息将从你的云端消息中心和所有已登录设备中移除，无法恢复。';

  @override
  String get messageCenterDeleteFailed => '未能删除消息，请刷新后重试。';

  @override
  String get messageCenterDeleteSignIn => '请先登录再删除消息。';

  @override
  String get messageCenterDeleteTitle => '永久删除这条消息？';

  @override
  String get messageCenterEmpty => '暂无消息';

  @override
  String get messageCenterLoadFailed => '消息加载失败，请重试。';

  @override
  String get messageCenterMarkAllRead => '一键已读';

  @override
  String get messageCenterMore => '加载更多';

  @override
  String get messageNoEmail => '未绑定邮箱';

  @override
  String get microphone => '麦克风';

  @override
  String get microphonePassthrough => '麦克风直通';

  @override
  String get min4Characters => '至少4位字符';

  @override
  String get missingLoginCredentials => '登录凭证缺失';

  @override
  String get missingSignInCredentialsPleaseTryAgain => '登录凭证缺失，请重试';

  @override
  String get more => '更多';

  @override
  String get mouseInput => '鼠标与操控';

  @override
  String get multiControllerSupport => '支持多手柄接入';

  @override
  String get muteHostFailed => '被控端静音切换失败，请重试';

  @override
  String get muteHostSpeakers => '静音被控端扬声器';

  @override
  String get muteHostSpeakersOnConnection => '连接时静音被控端扬声器';

  @override
  String get muteWhenUnfocused => '失焦静音';

  @override
  String get muted => '声音关闭';

  @override
  String get mutedLabel => '静音';

  @override
  String get myDevice => '本机设备';

  @override
  String get myDevices => '我的设备';

  @override
  String get name => '名称';

  @override
  String get navigationBack => '上一步';

  @override
  String get network => '网络';

  @override
  String get networkOsd => '网络监测浮层';

  @override
  String get networkOsdLarge => '大';

  @override
  String get networkOsdMedium => '中';

  @override
  String get networkOsdSize => '网络浮层尺寸';

  @override
  String get networkOsdSmall => '小';

  @override
  String osdSignalProtocol(String protocol) {
    return '信令$protocol';
  }

  @override
  String osdRelayProtocol(String protocol) {
    return '中继$protocol';
  }

  @override
  String get networkOsdTitle => '网络';

  @override
  String osdLossPercent(Object percent) {
    return '丢包 $percent%';
  }

  @override
  String get osdPositionLocked => '锁定浮层位置';

  @override
  String get osdPositionReset => '重置浮层位置';

  @override
  String get performanceOverlay => '性能浮层';

  @override
  String get networkAdapterWakeEnvironment => '网卡与唤醒环境';

  @override
  String networkException(Object error) {
    return '网络连接失败: $error';
  }

  @override
  String get networkInterrupted => '网络连接已中断';

  @override
  String get networkReconnecting => '网络已中断，正在重新连接…';

  @override
  String get newLoginKey => '新建登录密钥';

  @override
  String get newPassword => '新密码';

  @override
  String get newPasswordLabel => '设置新密码';

  @override
  String newVersionAvailable(Object version) {
    return '发现新版本 $version';
  }

  @override
  String get noAccountFoundForThisEmailAddress => '未找到该邮箱对应的账户';

  @override
  String get noAppsAddedYet => '尚未添加任何程序';

  @override
  String get noControllerDetected => '未连接手柄';

  @override
  String get noDisplaysAvailable => '暂无可用扩展屏设备';

  @override
  String get noDownloadLinkAvailable => '当前没有可用的下载链接。';

  @override
  String get noFoldersAvailable => '当前没有可用目录。';

  @override
  String get noLoginKeys => '暂无登录密钥';

  @override
  String get noLoginRecordsInThePastYear => '最近1年内暂无登录记录';

  @override
  String get noRecentConnections => '暂无历史连接记录';

  @override
  String get noRecoveryEmailSet => '未设置保密邮箱';

  @override
  String get noRemoteControlRecordsInThePastYear => '最近1年内暂无远控记录';

  @override
  String get noVideoReceived => '未收到串流画面，请检查网络或切换视频编码后重试';

  @override
  String get notConnectedToSignalingYetTryAgainShortly => '暂时无法连接服务器，请稍后重试。';

  @override
  String get notGranted => '未授权';

  @override
  String get notLinked => '未绑定';

  @override
  String get notSet => '未设置';

  @override
  String get notSignedIn => '尚未登录账户';

  @override
  String get notSignedInLabel => '未登录';

  @override
  String noteCharacterLimit(Object max) {
    return '备注最多$max个字符';
  }

  @override
  String get off => '关闭';

  @override
  String get offLabel => '已关闭';

  @override
  String get offline => '离线';

  @override
  String get onStartupAndAfterSessions => '每次启动及会话结束后刷新';

  @override
  String get onTheMacHostChooseAFolderUnder =>
      '目标设备未授权独立文件传输，请在目标Mac的「采集与安全 → 文件访问」中选择目录，并启用独立文件传输。';

  @override
  String get online => '在线';

  @override
  String get onlyRegularFilesCanBeUploaded => '只能上传普通文件';

  @override
  String get open => '打开';

  @override
  String get openLabel => '进入';

  @override
  String get openRemoteAssist => '打开远程协助';

  @override
  String get openSystemSettings => '打开系统设置';

  @override
  String get openVerificationPage => '打开验证页面';

  @override
  String get operatingSystem => '操作系统';

  @override
  String get operationFailed => '操作失败';

  @override
  String get option0ForAuto => '0：自动';

  @override
  String get option2FaSessionExpiredPleaseSignInAgain => '两步验证已超时，请重新登录';

  @override
  String get option6DigitCode => '动态验证码';

  @override
  String get option6DigitVerificationCode => '6位数字验证码';

  @override
  String get orContinueWith => '其他登录方式';

  @override
  String get outgoing => '主控';

  @override
  String get p2PDirect => 'P2P直连';

  @override
  String get parentFolder => '上一级目录';

  @override
  String get partialFileExpired => '临时文件已过期';

  @override
  String get partnerDeviceId => '伙伴的设备ID';

  @override
  String get password => '账户密码';

  @override
  String get passwordLabel => '验证密码';

  @override
  String get passwordMatchesAccount => '密码不能与用户名或邮箱相同';

  @override
  String get passwordMustBeBetween8And128Characters => '密码长度需在8至128位之间';

  @override
  String passwordResetCooldown(Object remaining) {
    return '密码每24小时最多重置一次，请在$remaining后重试';
  }

  @override
  String get passwordResetFailed => '重置密码失败';

  @override
  String get passwordResetLimit => '密码每24小时最多重置一次，请稍后再试';

  @override
  String get passwordResetSuccess => '密码重置成功，请使用新密码登录';

  @override
  String get passwordsDoNotMatch => '两次密码输入不一致';

  @override
  String get passwordsDoNotMatchLabel => '两次输入的密码不一致';

  @override
  String get pasteFilesInFinder => '访达文件粘贴';

  @override
  String get peerResponseTimeout => '等待被控端确认超时';

  @override
  String get permanentlyDeleteAccount => '永久注销账户？';

  @override
  String get physicalKeyboardShortcutsEnabled => '已开启';

  @override
  String get pickExecutable => '该目录包含多个可执行程序，请选择要启动的程序';

  @override
  String get playHostAudio => '播放被控端声音';

  @override
  String get playMicrophoneAudioOnHost => '在被控端播放麦克风';

  @override
  String get pleaseEnterAValidEmailAddress => '请输入有效的电子邮箱地址';

  @override
  String get pleaseEnterAValidUsername => '请输入有效的用户名称';

  @override
  String get pleaseEnterThe6DigitAuthenticatorCode => '请输入6位数字动态验证码';

  @override
  String get pleaseLinkAnEmailAddressFirst => '请先绑定邮箱';

  @override
  String portAccessPrompt(Object device, Object target) {
    return '设备「$device」请求通过本机访问 $target。';
  }

  @override
  String get portEnabled => '已启用';

  @override
  String get portMapping => '端口映射';

  @override
  String get portMappingRequirements => '需要已加密、可控制的远程会话才能启用映射。';

  @override
  String get portMappingUnavailable => '被控端暂时无法启用此映射。';

  @override
  String get portMappingUnsupported => '对端不支持端口映射，或当前传输通道不可用。';

  @override
  String get portPending => '等待确认';

  @override
  String get portRuleAlreadyExists => '此设备已有使用该本地端口的规则。';

  @override
  String get powerCommandRateLimit => '电源操作过于频繁，请稍候几秒后再试';

  @override
  String get powerRestart => '远程重启';

  @override
  String get powerTargetOffline => '目标电脑当前离线，无法执行关机或重启';

  @override
  String get preferredDisplay => '首选显示器';

  @override
  String get preparingFileTransfer => '正在准备文件传输…';

  @override
  String get preparingRemoteConnection => '正在准备远程连接…';

  @override
  String get preventSleepWhileStreaming => '串流时防止睡眠';

  @override
  String nativeDisplayResolution(
    Object width,
    Object height,
    Object refreshRate,
  ) {
    return '原生 $width×$height @ ${refreshRate}Hz';
  }

  @override
  String get primary => ' (主)';

  @override
  String get primaryDisplay => '主显示器';

  @override
  String get privacyScreen => '隐私屏';

  @override
  String get privacyScreenWallpaper => '隐私屏壁纸';

  @override
  String get probingForADirectConnection => '正在探测网络直连';

  @override
  String get profileSecurity => '个人资料与安全';

  @override
  String get profileUpdated => '个人资料已更新';

  @override
  String get qr => ' - 扫码';

  @override
  String get qrCodeExpired => '二维码已失效';

  @override
  String get qrCodeExpiredLabel => '二维码已过期，请在电脑端刷新后重扫';

  @override
  String get qrCodeSignIn => '扫码登录';

  @override
  String get qrCodeSignatureCheckFailed => '二维码签名校验失败';

  @override
  String get qrSignInFailedRefreshTheCode => '扫码登录失败，请刷新二维码';

  @override
  String get qrSignInHint => '请确保同一账号下的手机或平板已打开Osmium并处于在线状态。';

  @override
  String get qrSignInLocked => '账号已锁定，无法授权扫码登录';

  @override
  String get quality => '画质';

  @override
  String get quickLaunch => '快速启动';

  @override
  String get quickLaunchFailed => '启动失败，请检查网络与目标计算机状态后重试';

  @override
  String get quickLaunchIsDisabledOnTheTargetComputer => '目标计算机未开启快速启动功能';

  @override
  String get quickLaunchNoDevices =>
      '当前没有在线且已开启快速启动功能的同账户计算机。你可以先开启上方允许快速启动程序开关，或在其他电脑的设置中开启。';

  @override
  String get quickLaunchSignIn => '请先登录同一账户后再使用快速启动';

  @override
  String get reEnterPassword => '请再次输入密码';

  @override
  String get received => '已接收';

  @override
  String receivedFilesCount(Object count) {
    return '已接收$count个文件';
  }

  @override
  String get receiverFailedToSaveFile => '接收端未能保存文件';

  @override
  String get recentConnections => '最近连接';

  @override
  String recommendedBitrate(Object mbps) {
    return '推荐$mbps Mbps';
  }

  @override
  String reconnectCooldown(Object seconds) {
    return '操作过于频繁，请等待$seconds秒后再试';
  }

  @override
  String get reconnectDevice => '重新连接设备';

  @override
  String get recoveryEmail => '保密邮箱';

  @override
  String get recoveryEmailChangeLimit => '保密邮箱每24小时仅可修改一次';

  @override
  String get recoveryEmailCode => '恢复邮箱验证码';

  @override
  String get recoveryEmailMustDifferFromPrimaryEmail => '保密邮箱不能与主邮箱相同';

  @override
  String recoveryEmailRetry(Object remaining) {
    return '请在$remaining后再修改保密邮箱';
  }

  @override
  String get reduceProbeTrafficHint => '路由器易断流或卡顿时开启，降低P2P探测并发';

  @override
  String get refresh => '刷新';

  @override
  String get refreshCode => '刷新验证码';

  @override
  String get refreshDevicesAfterFailure => '操作失败，请刷新设备列表后重试。';

  @override
  String get refreshFolder => '刷新目录';

  @override
  String get refreshLabel => '刷新二维码';

  @override
  String get refreshRemoteFolderHint => '远程目录已改变或列表无效，请刷新';

  @override
  String get refreshingSignInState => '正在刷新登录状态';

  @override
  String get registerSignIn => '完成注册并登录';

  @override
  String get relay => '中继';

  @override
  String relayQueuePosition(Object position, Object total) {
    return '中继满载，排队第 $position 位，共 $total 人';
  }

  @override
  String get releaseMouse => '释放鼠标';

  @override
  String get rememberRemoteAccessPermission => '记住远程控制授权';

  @override
  String get remoteAccessUnavailableCheckAgain => '远程控制暂不可用，请重新检查。';

  @override
  String get remoteAssist => '远程协助';

  @override
  String get remoteClipboardUnchanged => '未发送到远端剪贴板';

  @override
  String remoteCommandSent(Object command) {
    return '已发送$command指令';
  }

  @override
  String get remoteControl => '远程控制';

  @override
  String get remoteControlBlacklist => '远控黑名单';

  @override
  String get remoteControlDisabled => '目标计算机未允许远程控制';

  @override
  String get remoteDevice => '远程设备';

  @override
  String get remoteDirectoryMissing => '目标计算机上不存在该目录，请检查路径是否正确';

  @override
  String get remoteFileLimitReached => '远程文件列表已达显示上限';

  @override
  String get remoteHistoryPastYear => '近1年远控记录';

  @override
  String remotePermissionsRequired(Object count, Object permissions) {
    return '授权远程连接（还需 $count 项权限 - $permissions）';
  }

  @override
  String get remotePower => '远程开关机';

  @override
  String get remotePowerActionFailed => '远程电源操作失败';

  @override
  String get remotePowerCanTBeAppliedToThisDevice => '无法对当前设备执行远程电源操作';

  @override
  String get remotePowerDisabled => '目标电脑未开启远程开关机功能';

  @override
  String remotePowerFailure(Object reason) {
    return '远程电源操作失败($reason)';
  }

  @override
  String get remotePowerLocked => '账号已锁定，无法执行远程电源操作';

  @override
  String get remotePowerSameAccount => '仅支持对同账户电脑设备执行远程电源操作';

  @override
  String get remotePowerSignIn => '请先登录同一账户后再执行远程电源操作';

  @override
  String get remotePowerUnsupported => '目标设备暂不支持远程开关机，或尚未获取到网卡MAC地址';

  @override
  String get remoteUpdate => '远程更新';

  @override
  String get remoteUpdateBusy => '目标设备正在使用中，请等设备空闲后重试。';

  @override
  String get remoteUpdateCurrent => '目标设备已是最新可用版本。';

  @override
  String get remoteUpdateFailed => '未能启动远程更新，请稍后重试。';

  @override
  String remoteUpdatePrompt(Object device) {
    return '让$device检查并安装最新可用版本？更新期间，该设备会暂时离线。';
  }

  @override
  String get remoteUpdateStarted => '目标设备已启动更新。';

  @override
  String get remoteUpdateUnavailable => '目标设备已离线或暂不支持远程更新。';

  @override
  String get remoteUpdateUnconfirmed => '未收到目标设备的确认，请稍后查看设备状态。';

  @override
  String get remoteUser => '远控用户';

  @override
  String get remoteWakeNotes => '远程开机使用说明';

  @override
  String get removalFailed => '移除失败';

  @override
  String get remove2Fa => '移除2FA';

  @override
  String get removeDevice => '移除设备';

  @override
  String get removeFromBlocklist => '从黑名单中移除？';

  @override
  String removeItemPrompt(Object name) {
    return '移除「$name」？';
  }

  @override
  String get removeQuickLaunchApp => '删除快速启动项';

  @override
  String removeQuickLaunchPrompt(Object app) {
    return '确定要移除$app吗？该操作不会删除目标计算机上的程序文件。';
  }

  @override
  String get removeRecoveryEmail => '移除恢复邮箱？';

  @override
  String get rename => '重命名';

  @override
  String get renameDevice => '重命名设备';

  @override
  String get renameFailed => '重命名失败';

  @override
  String requestFailure(Object reason) {
    return '请求失败($reason)';
  }

  @override
  String get requestingCloudRelay => '正在申请云端中继';

  @override
  String get resend => '重新获取';

  @override
  String get resetPassword => '找回与重置密码';

  @override
  String get resetPasswordLabel => '确认重置密码';

  @override
  String get resetToBlack => '恢复黑屏';

  @override
  String get resetToStandardControllerLayout => '已恢复标准手柄默认布局';

  @override
  String get resolution => '分辨率';

  @override
  String get resolutionLimitHint => '超过Linux解码上限，请将总像素数降至 16,777,216 以内';

  @override
  String get restart => '重启';

  @override
  String restartCommandSent(Object device, Object seconds) {
    return '已向「$device」发送远程重启指令，目标电脑将在约$seconds秒后重启。';
  }

  @override
  String get restore => '恢复';

  @override
  String get restoreAccessibilityHint => '自动锁屏暂不可用，请恢复Osmium的辅助功能权限。';

  @override
  String get restoreDefaults => '恢复默认布局';

  @override
  String get restoreHostSpeakers => '恢复被控端扬声器';

  @override
  String get restoreTheDefaultLayout => '恢复默认布局？';

  @override
  String resumeConnectionTo(Object target) {
    return '恢复上次中断的连接 - $target';
  }

  @override
  String get resumeEnterCode => '请重新输入远控代码';

  @override
  String get resumeTransferFailed => '无法继续上次的传输';

  @override
  String get reuseHostPermissions => '再次开启远控时优先使用已有权限';

  @override
  String get reverseControlPrompt => '无法连接到本机当前的主控设备，请先断开该会话。';

  @override
  String get reverseScrollDirection => '反转鼠标滚轮';

  @override
  String get revoke => '撤销';

  @override
  String get revokeLoginKey => '撤销登录密钥？';

  @override
  String get rightBumperRb => 'RB右肩键';

  @override
  String get rightStickClickR3 => 'R3右摇杆按下';

  @override
  String get rightStickXAxis => '右摇杆X轴';

  @override
  String get rightStickYAxis => '右摇杆Y轴';

  @override
  String get rightTriggerRt => 'RT右扳机';

  @override
  String get sameAccount => '同账号';

  @override
  String get sameAccountControlOnly => '仅限登录同一账户的设备可操作目标计算机';

  @override
  String get saveLoginKey => '保存登录密钥';

  @override
  String get scanWithOsmiumMobileApp => '请使用手机端Osmium扫码';

  @override
  String get scannedCompleteVerificationOnPhone => '已扫码，请在手机端完成安全验证';

  @override
  String get screenCaptureTimedOut => '屏幕采集超时。';

  @override
  String get screenLockFailed => '未能自动锁屏，请检查Osmium的辅助功能权限。';

  @override
  String get screenLocked => '当前已锁屏';

  @override
  String get screenRecording => '屏幕录制';

  @override
  String get screenRecordingPermissionHint => '请先在系统设置中授予Osmium屏幕录制权限';

  @override
  String get screenRecordingSettingsHint =>
      '当前这份Osmium尚未获得录屏权限。若「录屏与系统录音」已开启，请完全退出后重新打开，或查看授权帮助。';

  @override
  String get screenSharing => '屏幕共享';

  @override
  String get screenSharingCancelled => '已取消共享授权。点击「授权远程连接」可以重新申请。';

  @override
  String get screenSharingFailed => '无法共享屏幕，请检查显示器连接、屏幕录制和辅助功能权限。';

  @override
  String get screenSharingStopped => '屏幕共享已中止，请检查授权或重新开启「允许远程控制」。';

  @override
  String screenSharingWith(Object controller) {
    return '正在共享屏幕 - $controller';
  }

  @override
  String get secureAccountHint => '在“我的”中绑定邮箱并设置登录密码后，即可使用远程开关机。';

  @override
  String get securityCheckCancelled => '已取消安全人机验证';

  @override
  String get securityVerification => '安全验证';

  @override
  String get selectPc => '选择计算机';

  @override
  String get sendClipboard => '发送剪贴板';

  @override
  String get sendCodeAndContinue => '获取验证码并继续';

  @override
  String get sendFile => '发送文件';

  @override
  String get sendInvite => '发送邀请';

  @override
  String get sent => '已发送';

  @override
  String get sentToRemoteClipboard => '已发送到远端剪贴板';

  @override
  String get serverUnreachableTitle => '无法连接服务器';

  @override
  String get serviceTemporarilyUnavailable => '服务暂不可用，请稍后重试';

  @override
  String get sessionAccount => '登录与账号';

  @override
  String get sessionActionsPaused => '本机正在受控，远程操作已暂停';

  @override
  String sessionConnected(Object device) {
    return '已连接 - $device';
  }

  @override
  String get sessionEncryptionMismatch => '加密设置不一致：主机和控制器必须同时启用或关闭加密传输';

  @override
  String get sessionEnded => '会话已结束';

  @override
  String get sessionExpiredPleaseSignInAgain => '登录状态已失效，请重新登录';

  @override
  String get sessionExpiredPleaseTryAgain => '验证已过期，请重试';

  @override
  String get sessionLoadFailed => '远控窗口未能取得连接资料，请关闭后重新连接。';

  @override
  String get sessionNoLongerActive => '远控已结束或控制方已变化，请查看当前会话。';

  @override
  String get sessionResponseTimeout => '未收到操作结果，请确认当前会话状态。';

  @override
  String get sessionStartUnavailable => '本机当前无法发起远程控制';

  @override
  String get sessionWindowAlreadyOpen => '该设备的远控窗口已打开';

  @override
  String get setEmail => '设置邮箱';

  @override
  String get setPassword => '设置密码';

  @override
  String get setRecoveryEmail => '设置恢复邮箱';

  @override
  String get setUpTwoStepVerification => '设置两步验证';

  @override
  String get settings => '设置';

  @override
  String shareDeviceCredentials(Object deviceId, Object accessCode) {
    return 'Osmium设备ID: $deviceId | 远控代码: $accessCode';
  }

  @override
  String get sharedFoldersHint =>
      '同账号设备可按系统权限浏览、上传和下载文件。手动开启后，即使关闭远程控制也可传输文件。关闭此开关会断开现有独立文件连接并阻止新连接。';

  @override
  String sharedLayoutDescription(Object layout) {
    return '对方向你分享了键位方案“$layout”。';
  }

  @override
  String get sharingThisPc => '本机被控中';

  @override
  String get showCode => '显示验证码';

  @override
  String get showMenuBarIcon => '在菜单栏显示图标';

  @override
  String get showNotificationOnConnection => '连接时显示系统通知';

  @override
  String get showPerformanceHudByDefault => '默认显示性能监控悬浮窗';

  @override
  String get showPerformanceStats => '显示性能统计';

  @override
  String get showSameAccountDevicesInSidebar => '在侧边栏显示同账户设备';

  @override
  String showSidebarItem(Object item) {
    return '$item 侧边栏显示';
  }

  @override
  String get showThisDeviceInSidebar => '在侧边栏显示本机设备';

  @override
  String get shutDown => '关机';

  @override
  String get shutDownLabel => '远程关机';

  @override
  String shutdownCommandSent(Object device, Object seconds) {
    return '已向「$device」发送远程关机指令，目标电脑将在约$seconds秒后关机。';
  }

  @override
  String get sidebar => '侧边栏显示';

  @override
  String get signIn => '前往登录';

  @override
  String get signInCancelled => '已取消本次扫码登录';

  @override
  String get signInFailed => '登录失败';

  @override
  String get signInLabel => '登录现有账户';

  @override
  String get signInMethodAlreadyLinked => '当前账号已绑定该平台';

  @override
  String get signInMethodUnavailable => '暂不支持该登录方式，请稍后再试或使用邮箱登录';

  @override
  String get signInNow => '立即登录';

  @override
  String get signInRequired => '请先登录账户';

  @override
  String get signInToInitiateRemoteControl => '请先登录后发起远程控制';

  @override
  String get signInToTheSameAccountToEnable => '请先登录同一账号，再开启文件传输';

  @override
  String get signInToTheSameAccountToUse => '需要登录同一账号后才能使用无线扩展显示器';

  @override
  String get signInToUseWirelessDisplays => '请先登录账户后再使用无线扩展显示器';

  @override
  String get signInToYourOsmiumAccountFirst => '请先登录Osmium账号';

  @override
  String get signInWasNotCompletedPleaseTryAgain => '登录授权未完成，请重试';

  @override
  String get signInWithLoginKey => '使用登录密钥登录';

  @override
  String get signInWithTheSameAccountOnMobile =>
      '请在30天内用同一账户打开手机端的我的-键位工坊-收件箱，或Windows端的键位模板-管理模板-收件箱。检查按键后点击确认接收。';

  @override
  String get signOut => '退出登录';

  @override
  String get signOutLabel => '退出设备';

  @override
  String get signOutOfThisAccount => '退出当前账户？';

  @override
  String signOutPrompt(Object account) {
    return '退出「$account」？';
  }

  @override
  String get signalingDisconnectedPleaseTryAgain => '与服务器的连接已断开，请重试。';

  @override
  String get signalingIsnTAvailableTryAgainShortly => '暂时无法连接服务器，请稍后重试。';

  @override
  String get signalingServer => '信令服务器';

  @override
  String get signalingServerDisconnected => '未连接服务器';

  @override
  String get signalingUnavailable => '无法连接服务器，请检查网络后重试。';

  @override
  String get signalingUnavailableTryAgain => '无法连接服务器，请重试。';

  @override
  String get signedInAccountDevices => '同账户已登录设备';

  @override
  String get signingIn => '正在登录…';

  @override
  String get softwareEncoding => '软件编码';

  @override
  String get softwareUpdate => '软件更新';

  @override
  String get sourceFileChanged => '源文件已改变';

  @override
  String get sourceFileChangedRefreshAndTryAgain => '源文件已经改变，请刷新后重试';

  @override
  String get standaloneFileTransfer => '独立文件传输';

  @override
  String get standaloneTransfersRequireTheSameAccount => '独立文件传输只支持同账号设备';

  @override
  String get standardMode => '标准';

  @override
  String startFolder(Object path) {
    return '起始目录：$path';
  }

  @override
  String get startRemoteAssist => '开始远程协助';

  @override
  String get startRemoteControl => '开始远控';

  @override
  String get startViewing => '开始观看';

  @override
  String get startingHardwareLowLatencyDecoding => '正在启动硬件低延迟解码';

  @override
  String get startingVideoDecoder => '正在启动视频解码';

  @override
  String stepProgress(Object current, Object total) {
    return '步骤$current / $total';
  }

  @override
  String get streamAuthenticationFailed => '流媒体鉴权失败';

  @override
  String streamStats(Object lossPercent, Object decodeMillis) {
    return '丢包 $lossPercent%  -  解码 $decodeMillis ms';
  }

  @override
  String get streamSystemAudio => '传输系统声音';

  @override
  String get streamWindowMode => '串流窗口模式';

  @override
  String get stunPort => 'STUN端口';

  @override
  String get swapABAndXYFaceButtons => '交换手柄A/B与X/Y按键';

  @override
  String get smartMouseMode => '智能鼠标';

  @override
  String get swapMouseButtons => '交换鼠标左右键';

  @override
  String switchingDisplay(Object display) {
    return '正在切换显示器$display';
  }

  @override
  String get syncThisClipboard => '允许同步本机剪贴板';

  @override
  String get syncingClipboard => '正在同步剪贴板';

  @override
  String get systemScreenPickerHint => '请在系统弹窗中选择要共享的屏幕。';

  @override
  String get systemService => '无人值守系统服务';

  @override
  String get systemServiceActionFailed => '更新系统服务失败';

  @override
  String get systemServiceActive => '已安装';

  @override
  String get systemServiceCredentialHint => '请登录账号或启用固定安全码，以便开机登录前连接';

  @override
  String get systemServiceDescription =>
      '开机或注销后，Osmium会在后台运行，可远程连接到macOS登录界面。启用FileVault时，需先解锁磁盘。';

  @override
  String get systemServiceInactive => '未安装';

  @override
  String get systemServiceInstall => '安装';

  @override
  String get systemServiceInstalledToast => '已安装系统服务';

  @override
  String get systemServiceMoveToApplications => '请先将Osmium移至「应用程序」文件夹';

  @override
  String get systemServiceNeedsRepair => '需修复';

  @override
  String get systemServiceNeedsRepairHint => '服务路径与当前应用不一致，需要修复';

  @override
  String get systemServiceReinstall => '重新安装';

  @override
  String get systemServiceRepair => '修复';

  @override
  String get systemServiceUninstall => '卸载';

  @override
  String get systemServiceUninstallMessage => '卸载后将无法在macOS开机登录前远程连接本机';

  @override
  String get systemServiceUninstallTitle => '卸载系统服务？';

  @override
  String get systemServiceUninstalledToast => '已卸载系统服务';

  @override
  String get systemSettings => '系统设置';

  @override
  String get targetAddress => '目标地址';

  @override
  String get targetAlreadyControlled => '目标设备正在被其他设备远程控制';

  @override
  String get targetComputerDoesNotBelongToYourAccount => '目标设备不属于当前登录账户，无法操作';

  @override
  String get targetComputerIsCurrentlyOffline => '目标计算机当前离线，无法校验并启动程序';

  @override
  String get targetConnectionTimeout => '连接超时，请确认目标设备在线';

  @override
  String get targetDeviceHasDisabledRemoteControl => '目标设备已关闭允许远程控制';

  @override
  String get targetOffline => '目标设备已离线';

  @override
  String get targetPort => '目标端口';

  @override
  String get targetSessionBusy => '目标计算机当前正在进行其他远程会话，请稍后再试';

  @override
  String get taskManager => '任务管理器';

  @override
  String get temporaryCode => '临时验证码直连';

  @override
  String get temporaryCodeRefreshPolicy => '临时代码刷新策略';

  @override
  String terminalAccessPrompt(Object device) {
    return '设备$device请求打开本机终端。允许后，对方可使用本机用户的权限执行命令。';
  }

  @override
  String get theAccountIsLockedUnlockItFirst => '账号已锁定，请先解锁';

  @override
  String get theCodeExpiredRequestANewOne => '验证码已过期，请重新获取';

  @override
  String get theDeviceDidNotAcceptTheFileChannel => '目标设备未接受文件通道';

  @override
  String get theDeviceIsBusyWithAnotherFile => '目标设备正在处理其它文件';

  @override
  String get theHostDeclinedTheConnection => '目标主机拒绝连接';

  @override
  String get theHostRefusedTheTransfer => '主机拒绝接收';

  @override
  String get theMailServerTimedOutTryAgainLater => '等待邮件服务器响应超时，请稍后重试';

  @override
  String get theOtherSideDeclinedThisConnection => '对方已拒绝本次连接';

  @override
  String get theQrCodeChangedPleaseScanAgain => '该二维码状态已变更，请重新扫码';

  @override
  String get theRemoteDeviceDeclinedThisMapping => '被控端拒绝了此映射。';

  @override
  String get theTargetDeviceDidNotAuthorizeThisAction => '目标设备未授权此操作';

  @override
  String get theTargetDeviceIsCurrentlyOffline => '目标设备当前不在线';

  @override
  String get themeColorReset => '恢复默认';

  @override
  String get thirdPartySignInAccounts => '第三方平台绑定';

  @override
  String get thirdPartySignInIsTemporarilyUnavailable => '暂时无法获取第三方登录方式';

  @override
  String get thisActionCannotBeUndone => '此操作无法撤销。';

  @override
  String get thisAppIsLocatedOnTheCurrentComputer =>
      '该程序位于当前计算机上，无法对本机发起远程控制。你可以在手机或其他登录同一账户的电脑上点击此图标以远程启动，或选择直接在本机打开。';

  @override
  String get thisDevice => '本设备';

  @override
  String get thisDeviceCannotHandleTheFilePath => '目标设备无法处理这个文件路径';

  @override
  String thisDeviceDetails(Object name, Object deviceId) {
    return '$name - $deviceId - 本机';
  }

  @override
  String get thisDeviceDoesNotSupportWirelessDisplays => '目标设备不支持无线扩展显示器功能';

  @override
  String get thisDeviceHasNoMappings => '这个设备还没有端口映射。';

  @override
  String thisDeviceLabel(Object device) {
    return '$device (本机)';
  }

  @override
  String get thisEmailAddressIsAlreadyRegistered => '该电子邮箱已被注册';

  @override
  String get thisEmailIsAlreadyInUse => '该邮箱已被使用';

  @override
  String get thisPcRemotePower => '本机远程开关机';

  @override
  String get thisServerDoesnTAcceptSignUpsYet => '此服务器暂未开放注册';

  @override
  String get thisServerHasnTConfiguredEmailDeliveryYet => '服务器暂未配置验证码邮件服务';

  @override
  String get thisSignInRequestWasCancelled => '该登录请求已取消';

  @override
  String timeoutCountdown(Object seconds) {
    return '距超时还有 $seconds 秒';
  }

  @override
  String get todaysRegistrationLimitHasBeenReached => '今日注册用户已达上限';

  @override
  String get toggleConfirmationPrompt => '切换接入确认弹窗';

  @override
  String get tooManyAttemptsTryAgainLater => '操作过于频繁，请稍后再试';

  @override
  String get tooManyIncorrectAttemptsTryAgainLater => '邮箱错误次数过多，请稍后再试';

  @override
  String get tooManyIncorrectCodesRequestANewOne => '验证码错误次数过多，请重新获取';

  @override
  String get tooManyItemsInFolder => '文件夹包含的项目过多';

  @override
  String get tooManyRequestsPleaseTryAgainShortly => '请求过于频繁，请稍后再试';

  @override
  String get tools => '工具';

  @override
  String get transferFailed => '传输失败';

  @override
  String get transferTimedOut => '传输超时';

  @override
  String get transferringClipboardFiles => '正在传输剪贴板文件';

  @override
  String get turnOffEndToEndEncryption => '关闭端到端加密？';

  @override
  String get turnOffMicrophone => '关闭麦克风';

  @override
  String get turnOffTwoStepVerification => '关闭两步验证？';

  @override
  String get twoFactorAuthentication2Fa => '两步验证（2FA）';

  @override
  String get unableToOpenTheDownloadLink => '无法打开下载链接';

  @override
  String get unexpectedVerificationDomain => '验证地址域名异常，已拒绝请求';

  @override
  String get unknown => '未知';

  @override
  String get unknownLocation => '未知位置';

  @override
  String get unlink => '解绑';

  @override
  String unlinkAccountPrompt(Object provider) {
    return '解除 $provider 绑定？';
  }

  @override
  String get unlock => '解锁';

  @override
  String get unlockAccount => '解锁账户';

  @override
  String get unlockUltraBitrate => '解锁超高码率上限';

  @override
  String get unmute => '取消静音';

  @override
  String get unsafeDestinationVolume => '目标磁盘不支持安全保存文件，请选择其它磁盘';

  @override
  String get unsafeFileDestination => '本机磁盘不支持安全保存文件，请选择其它磁盘';

  @override
  String get unsupportedEncoderConfig => '被控端不支持当前编码配置';

  @override
  String get unsupportedSignInMethod => '不支持该登录方式';

  @override
  String get up => '上一级';

  @override
  String get upToDate => '已是最新版本';

  @override
  String get update => '更新';

  @override
  String get upload => '上传';

  @override
  String get uploadComplete => '上传完成';

  @override
  String get uploadIncomplete => '上传未完成';

  @override
  String get useAsExtendedDisplay => '作为扩展显示器';

  @override
  String get useEvenDimensionsSuchAs19201080 => '请输入有效的偶数分辨率，如 1920×1080';

  @override
  String get username => '用户名称';

  @override
  String get verification => '邮箱验证';

  @override
  String verificationCodeSentTo(Object email) {
    return '请输入$email对应的6位验证码。';
  }

  @override
  String get verificationEmailFailed => '验证码邮件发送失败，请稍后重试';

  @override
  String get mailRejected => '邮件被收件服务器拒收，请核对邮箱地址或更换验证方式。';

  @override
  String get errorCodeReference => '错误码对照表';

  @override
  String get errorCodeReferenceOpen => '查看对照表';

  @override
  String get errorCodeReferenceUnavailable => '无法读取本地错误码对照表。';

  @override
  String get verificationExpired => '验证已失效';

  @override
  String get verificationExpiredPleaseTryAgain => '验证已失效，请重试';

  @override
  String get verificationFailed => '验证失败';

  @override
  String get verificationLabel => '验证方式：';

  @override
  String get verificationRateLimit => '验证码发送过于频繁，请稍后再试';

  @override
  String get verifySignIn => '验证并登录';

  @override
  String get verifyingTheSecurityKey => '正在验证安全密钥';

  @override
  String get version => '软件版本';

  @override
  String get video => '画面';

  @override
  String get videoBitrate => '视频码率';

  @override
  String get videoChangesHint => '允许调整画质、帧率和编码设置，下次连接生效。访问权限和安全设置仍需在断开后修改。';

  @override
  String get videoCodec => '视频编码格式';

  @override
  String get viewBack => 'View视图键';

  @override
  String get viewOnly => '仅查看';

  @override
  String get viewOnlyLabel => '仅观看';

  @override
  String get viewOnlyMode => '观看模式';

  @override
  String get viewOnlyReconnectForInput => '仅观看（请求输入需重连）';

  @override
  String get viewRequest => '收到观看请求';

  @override
  String get viewThisScreen => '观看本机屏幕';

  @override
  String get virtualAudioAttachFailed => '被控端虚拟音频设备挂载失败，请重试';

  @override
  String get virtualDisplayCreationFailed => '主机端创建虚拟扩展显示器失败，请重试';

  @override
  String virtualDisplayDetails(
    Object width,
    Object height,
    Object refreshRate,
    Object index,
    Object suffix,
  ) {
    return '$width × $height - $refreshRate Hz - 虚拟屏 #$index$suffix';
  }

  @override
  String get virtualDisplayRequirements => '主机端尚未安装虚拟扩展显示器驱动或未授予屏幕录制权限';

  @override
  String get virtualDisplaysRequireMacos123OrLater =>
      '当前macOS版本不支持虚拟扩展显示器（需要macOS 12.3 及以上）';

  @override
  String get visualControllerMapperLiveTester => '图形化按键映射与实时测试';

  @override
  String waitSeconds(Object seconds) {
    return '等待$seconds秒';
  }

  @override
  String get waitingForBrowserAuthorization => '等待浏览器授权';

  @override
  String get waitingForRelayPeer => '正在等待中继对端';

  @override
  String get waitingForSystemPermission => '正在等待系统授权…';

  @override
  String get waitingForTheOtherDeviceToPaste => '等待对方粘贴文件';

  @override
  String wakeAlreadyOnline(Object device) {
    return '「$device」当前已处于在线状态，无需唤醒。';
  }

  @override
  String get wakeOnLanRequirements => '网络唤醒需要有线网络，并在macOS系统设置中开启「唤醒以供网络访问」。';

  @override
  String get wakeUpWol => '远程开机';

  @override
  String wakeViaLan(Object device) {
    return '已通过本机局域网向「$device」发送远程开机信号。若不在同一Wi-Fi/局域网，需目标局域网内有同账号在线电脑协助唤醒。';
  }

  @override
  String wakeViaPeers(Object device, Object count) {
    return '已向「$device」发送远程开机信号（通过本机局域网及$count台在线设备协助唤醒），请等待15-60秒。';
  }

  @override
  String get waylandPortalHint => '无法开启Wayland屏幕共享。请检查当前桌面的远程控制门户，再重试。';

  @override
  String get dismissForSession => '本次不再提示';

  @override
  String get showNetworkQualityWarnings => '显示网络质量警告';

  @override
  String get weakNetworkNotice => '网络不稳定，画面和操作可能延迟';

  @override
  String get wechat => ' - 微信';

  @override
  String get wechatLabel => '微信';

  @override
  String get window => '窗口';

  @override
  String windowsFrameRateLimit(Object requested, Object limit) {
    return '串流帧率设为$requested帧/秒，超过被控Windows端的$limit帧/秒上限。';
  }

  @override
  String get wirelessDisplayEligibility => '仅支持将同账号下的手机、平板或macOS设备作为无线扩展显示器';

  @override
  String get wirelessDisplayInvitation => '收到无线扩展屏邀请';

  @override
  String wirelessDisplayInvite(Object device, Object deviceId) {
    return '同账号设备「$device」($deviceId) 邀请将此Mac作为无线扩展显示器。\n\n接受后将全屏或窗口显示该设备的扩展桌面，是否允许？';
  }

  @override
  String wirelessDisplayLimit(Object limit) {
    return '已达到最多 $limit 块无线扩展屏的上限';
  }

  @override
  String get wirelessDisplayLimitHint => '将同账号的手机或平板作为本机的无线扩展屏（最多 8 块）';

  @override
  String get wirelessExtendedDisplayConnected => '无线扩展显示器已连接';

  @override
  String get wirelessExtendedDisplays => '无线扩展显示器';

  @override
  String get working => '处理中…';

  @override
  String get youAcceptedThisLayout => '你已接收这份方案。';

  @override
  String get youCanTStartARemoteSessionOnThisDevice => '无法对当前设备发起远程控制';

  @override
  String get yourSignInCredentialsExpired => '登录凭证已失效';

  @override
  String get hostDisplaySettings => '被控端Windows显示设置';

  @override
  String get hostDisplayScale => '系统缩放比例';

  @override
  String get hostDisplayRefreshRate => '显示器刷新率';

  @override
  String get hostDisplayOrientation => '被控端显示方向';

  @override
  String get hostDisplayHdr => '系统HDR';

  @override
  String get hostDisplayUpdated => '已更新被控端显示设置';

  @override
  String get hostDisplayFailed => '无法更改被控端显示设置';

  @override
  String get rotateDefault => '默认方向';

  @override
  String get rotateClockwise => '顺时针90°';

  @override
  String get rotateHalfTurn => '旋转180°';

  @override
  String get rotateCounterclockwise => '逆时针90°';

  @override
  String get sessionVirtualDisplay => '虚拟屏幕';

  @override
  String get createVirtualDisplay => '创建虚拟屏幕';

  @override
  String get configureVirtualDisplay => '调整虚拟屏幕';

  @override
  String get removeVirtualDisplay => '关闭虚拟屏幕';

  @override
  String get virtualDisplayWidth => '宽度（像素）';

  @override
  String get virtualDisplayHeight => '高度（像素）';

  @override
  String get virtualDisplayRefresh => '刷新率（Hz）';

  @override
  String get virtualDisplayLimits => '最高 3840×2160、240 Hz。实际串流受被控端性能和连接条件限制。';

  @override
  String get virtualDisplayAdjustHint => '调整时会重新连接虚拟屏幕，Windows可能将已打开的应用移到其他屏幕。';

  @override
  String get virtualDisplayInvalidMode =>
      '宽和高都必须是至少 320 像素的偶数，长边最多 3840 像素，短边最多 2160 像素。刷新率须为 30 至 240 Hz的整数。';

  @override
  String get virtualDisplayDriverRequired => '请在被控Windows设备的设置中安装虚拟扩展显示器驱动后重试';

  @override
  String get virtualDisplayApplying => '正在设置虚拟屏幕…';

  @override
  String get virtualDisplayRemoving => '正在关闭虚拟屏幕…';

  @override
  String virtualDisplayReady(Object width, Object height, Object refreshRate) {
    return '虚拟屏幕已就绪，$width×$height，$refreshRate Hz';
  }

  @override
  String get virtualDisplayRemoved => '虚拟屏幕已关闭';

  @override
  String get virtualDisplayFailed => '被控设备未能应用虚拟屏幕更改';

  @override
  String get virtualDisplayStreamFailed => '虚拟屏幕串流启动失败，已切回其他显示器';

  @override
  String get virtualDisplayRestricted =>
      '只有两台设备登录同一账号且被控Windows设备已解锁时，才能操作虚拟屏幕';

  @override
  String get virtualDisplayTimedOut => '被控设备尚未确认虚拟屏幕更改，请先查看显示器列表再重试';

  @override
  String get mainBackground => '主窗口背景图';

  @override
  String get chooseBackground => '选择图片';

  @override
  String get changeBackground => '更换图片';

  @override
  String get backgroundFile => '选择本地图片';

  @override
  String get backgroundUrl => '使用图片链接';

  @override
  String get backgroundUrlHint => '输入以https:// 或http:// 开头的图片直链';

  @override
  String get backgroundRemove => '移除';

  @override
  String get backgroundError => '无法载入背景图，请检查图片或链接，文件大小不能超过 64 MB';

  @override
  String get backgroundDeleteError => '无法删除背景图副本，请检查文件权限后重试';

  @override
  String get backgroundAccent => '从背景图自动取色';

  @override
  String get backgroundAccentNeutral => '未提取到明显的颜色，继续使用原主题色';

  @override
  String get accentColor => '主题色';

  @override
  String get accentReset => '恢复默认';

  @override
  String get accentPresets => '预设颜色';

  @override
  String get accentHex => '十六进制色值';

  @override
  String get shellAssistance => 'Shell协助';

  @override
  String shellWindowTitle(Object device) {
    return '远程Shell - $device';
  }

  @override
  String get shellWaitingForApproval => '正在等待被控端确认远程Shell请求…';

  @override
  String shellConnected(Object device) {
    return '远程 - $device';
  }

  @override
  String get shellDisconnected => '远程Shell已断开';

  @override
  String get shellConnectionFailed => '打开远程Shell失败';

  @override
  String get shellTerminalLabel => '远程终端';

  @override
  String get shellErrorSessionEnded => '远程会话已结束';

  @override
  String get shellErrorUnavailable => '对端不支持Shell协助，或传输通道不可用';

  @override
  String get shellErrorDenied => '被控端拒绝了Shell协助';

  @override
  String get shellErrorBusy => '被控端暂时无法接受Shell协助';

  @override
  String get shellErrorApprovalTimeout => '等待被控端确认超时';

  @override
  String get shellCredentials => 'Shell登录凭据';

  @override
  String get shellManageCredentials => '管理';

  @override
  String get shellDeleteSelectedCredential => '删除所选存档';

  @override
  String get shellSelectedCredentialDeleted => '已删除所选存档';

  @override
  String get shellCredentialDeleteFailed => '删除失败';

  @override
  String get shellCloudCredential => '云端';

  @override
  String get shellLocalCredential => '本机';

  @override
  String get shellCloudLoadFailed => '无法加载云端存档';

  @override
  String get shellNoCredentials => '暂无存档';

  @override
  String get actionClose => '关闭';

  @override
  String get layoutsTitle => '键位模板';

  @override
  String get layoutsManage => '管理模板';

  @override
  String get layoutsMy => '我的模板';

  @override
  String get layoutsInbox => '收件箱';

  @override
  String get layoutsMarket => '模板商城';

  @override
  String get layoutsMine => '发布记录';

  @override
  String get layoutsGame => '搜索游戏';

  @override
  String get layoutsAllGames => '全部游戏';

  @override
  String get layoutsSearch => '搜索名称或ID';

  @override
  String get layoutsSearchButton => '搜索';

  @override
  String get layoutsName => '模板名称';

  @override
  String get layoutsSelectButton => '选择按键';

  @override
  String layoutsButtonChoice(Object index, Object label) {
    return '$index - $label';
  }

  @override
  String get layoutsButtonName => '按键名称';

  @override
  String get layoutsButtonNameInvalid => '按键名称应为1至32个字符。';

  @override
  String get layoutsButtonTextRejected => '按键文本未通过审核，请修改后重试。';

  @override
  String get layoutsBack => '返回列表';

  @override
  String get layoutsDelete => '删除模板';

  @override
  String get layoutsDeletePrompt => '从账户中删除此模板？';

  @override
  String get layoutsPublished => '已发布';

  @override
  String get layoutsRejected => '未通过审核';

  @override
  String get layoutsIconPending => '图标审核中，审核通过后自动发布。';

  @override
  String get layoutsIconUnavailable => '图标审核暂时不可用，请稍后重新提交。';

  @override
  String get layoutsIconUpdateRejected => '新图标未通过审核，已保留原方案。';

  @override
  String get layoutsDeleteListing => '删除发布';

  @override
  String get layoutsDeleteListingPrompt => '删除已提交的公共方案？';

  @override
  String get layoutsListingDeleted => '公共方案已删除。';

  @override
  String get layoutsAccept => '确认接收';

  @override
  String get layoutsAcceptPrompt => '接收此键位模板并加入我的模板？';

  @override
  String get layoutsAdd => '加入我的模板';

  @override
  String get layoutsImported => '已加入我的模板。';

  @override
  String get layoutsEmpty => '没有匹配的模板';

  @override
  String get layoutsConflict => '模板已变更，请刷新后重试。';

  @override
  String layoutsIdentifier(Object id) {
    return '模板ID-$id';
  }

  @override
  String layoutsEngagement(Object game, Object uses, Object shares) {
    return '$game - $uses人使用 - $shares人接收分享';
  }

  @override
  String zeroOrRange(Object min, Object max) {
    return '请输入 0 或 $min–$max。';
  }

  @override
  String get lockPinMenu => '锁屏PIN…';

  @override
  String get lockPinTitle => 'Windows锁屏PIN';

  @override
  String get lockPinPausedHint => '上次自动解锁未完成，已暂停自动填写。重新保存PIN后恢复。';

  @override
  String get lockPinSavedHint => '已加密保存此设备的Windows锁屏PIN，锁屏时将自动填写。';

  @override
  String get lockPinEmptyHint => '仅加密保存在本机钥匙串中，用于同账号连接到已锁屏的Windows设备时自动解锁。';

  @override
  String get lockPinPlaceholder => '输入 4-127 位数字PIN';

  @override
  String get lockPinInvalid => '请输入 4-127 位纯数字PIN';

  @override
  String get lockPinRemoved => '已删除此设备的锁屏PIN';

  @override
  String get lockPinSaved => '已保存此设备的锁屏PIN';

  @override
  String get lockPinKeychainError => '无法访问本机钥匙串保存锁屏PIN';

  @override
  String get lockPinOpenInputFailed => '未能唤起Windows锁屏PIN输入框，请手动解锁';

  @override
  String get lockPinAutofillFailed => '自动填写锁屏PIN失败，请手动输入';

  @override
  String get lockPinAutofillPausedNotice => '上次自动解锁未完成，已暂停锁屏PIN自动填写，重新保存后恢复';

  @override
  String get lockPinStateUpdateFailed => '无法更新本机锁屏PIN状态';

  @override
  String get yuv444FallbackSuffix => ' (已回退 4:2:0)';

  @override
  String get yuv444FallbackToast => '当前解码器不支持YUV 4:4:4，已自动回退至YUV 4:2:0';

  @override
  String get yuv444Hint => '保留完整色度细节，文字与代码更锐利；需更高码率，解码器不支持时自动回退至 4:2:0';

  @override
  String get outputVolume => '输出音量';

  @override
  String nativeResolutionOption(Object width, Object height) {
    return '$width × $height（原生）';
  }

  @override
  String nativeFpsOption(Object fps) {
    return '$fps FPS（原生）';
  }

  @override
  String confirmTargetAction(Object action, Object target) {
    return '$action「$target」？';
  }

  @override
  String get listSeparator => '、';

  @override
  String get loginLinkConfirm => '使用浏览器中的登录链接登录？';

  @override
  String get uiQrExternal => '外部二维码登录';

  @override
  String uiQrLocation(String location) {
    return '位置：$location';
  }

  @override
  String uiQrDevice(String id) {
    return '设备：$id';
  }

  @override
  String get uiTrayShow => '显示Osmium';

  @override
  String get uiTrayQuit => '退出Osmium';

  @override
  String get uiShareFolder => '允许同账号设备访问此文件夹';

  @override
  String get uiFolderAllow => '允许';

  @override
  String get uiRemoteJoined => '收到远程控制连接';

  @override
  String uiRemoteFrom(String peer) {
    return '$peer已连接到这台Mac。';
  }

  @override
  String get uiPasteChoose => '选择粘贴位置';

  @override
  String get uiPasteHere => '粘贴到此处';

  @override
  String get uiPasteCancel => '取消';

  @override
  String get uiTextureFailure => '无法创建视频纹理';
}

class AppLocalizationsZhHk extends AppLocalizationsZh {
  AppLocalizationsZhHk() : super('zh_HK');

  @override
  String get serverPlanCert => '證書不受信任';

  @override
  String get serverPlanHostMismatch => '證書網域名稱不符';

  @override
  String get serverPlanCertHelp =>
      '無法驗證伺服器證書（錯誤碼-5）。校園、公司網絡或公共Wi-Fi可能更換了證書。請先登入網絡，檢查系統時間及代理設定，或改用可信的網絡。';

  @override
  String get serverPlanMismatchHelp =>
      '伺服器證書與網域名稱不符（錯誤碼-5）。校園等網絡的登入頁面可能攔截了連線。請先登入網絡，檢查DNS及代理設定，或改用可信的網絡。';

  @override
  String get serverPlanPortalHelp => '請先在系統的網絡設定中登入目前的網絡，然後再試。';

  @override
  String get serverPlanNetworkHelp => '無法連接伺服器。請再試或切換線路。';

  @override
  String get serverPlanTryAgain => '再試';

  @override
  String get serverPlanRestricted => '目前的網絡可能受限';

  @override
  String get serverPlanRestrictedBody => '目前的網絡可能無法使用國際加速。請先登入網絡或聯絡網絡管理員。';

  @override
  String get serverPlanUnsafe => '無法確認連線是否安全。請檢查系統時間及證書設定，或改用可信的網絡。';

  @override
  String get serverPlanVerify => '無法驗證伺服器回應';

  @override
  String get serverPlanRegionMismatch => 'IPv4和IPv6的網絡出口位於不同地區。';

  @override
  String get serverPlanLimited => '受限網絡模式';

  @override
  String get serverPlanRules => '複製直連網域名稱';

  @override
  String get serverPlanClosed => '關閉';

  @override
  String get serverPlanUnknownDelay => '暫無數據';

  @override
  String get networkTestOpen => '開始診斷';

  @override
  String get networkTestTesting => '正在診斷網絡';

  @override
  String get networkTestComplete => '診斷完成';

  @override
  String get networkTestRelaysRunning => '正在測試中繼節點';

  @override
  String get networkTestChecks => '診斷項目';

  @override
  String get networkTestRetry => '重新診斷';

  @override
  String get networkTestCopy => '複製日誌';

  @override
  String get networkTestCopied => '已複製';

  @override
  String get networkTestCopyFailed => '複製失敗，請選取日誌後手動複製。';

  @override
  String get networkTestExpandAll => '全部展開';

  @override
  String get networkTestCollapseAll => '全部收起';

  @override
  String get networkTestExpand => '展開日誌';

  @override
  String get networkTestCollapse => '收起日誌';

  @override
  String get networkTestProblems => '部分項目異常';

  @override
  String get networkTestHelp => '請展開未通過的項目查看詳情，檢查網絡或代理設定後再試。';

  @override
  String get networkTestRelayHelp => '部分中繼節點連線不穩定。展開節點可查看詳情。';

  @override
  String get networkTestAccess => '網絡存取及權限';

  @override
  String get networkTestSignal => '訊號強度';

  @override
  String get networkTestDns => 'DNS解析';

  @override
  String get networkTestSecurity => '安全連線';

  @override
  String get networkTestMainlandLatency => '大陸加速 - 延遲';

  @override
  String get networkTestInternationalLatency => '國際加速 - 延遲';

  @override
  String get networkTestMainlandHealth => '大陸加速 - 服務狀態';

  @override
  String get networkTestInternationalHealth => '國際加速 - 服務狀態';

  @override
  String get networkTestRelays => '候選中繼節點';

  @override
  String get networkTestAllRelays => '全球中繼節點';

  @override
  String get networkTestRunGlobal => '測試全球節點';

  @override
  String get networkTestRunCandidates => '只測試候選節點';

  @override
  String get networkTestCandidate => '候選';

  @override
  String get networkTestStop => '停止測試';

  @override
  String get networkTestStopped => '已停止';

  @override
  String get networkTestConnected => '已連線';

  @override
  String get networkTestOffline => '未連上網絡';

  @override
  String get networkTestPortal => '需要網絡驗證';

  @override
  String get networkTestDenied => '沒有網絡存取權限';

  @override
  String get networkTestUnknown => '系統未提供';

  @override
  String get networkTestUnknownRegion => '地區未知';

  @override
  String get networkTestWired => '不適用';

  @override
  String get networkTestPassed => '正常';

  @override
  String get networkTestPartial => '部分通過';

  @override
  String get networkTestFailed => '失敗';

  @override
  String get networkTestCertificate => '證書異常（-5）';

  @override
  String get networkTestAvailable => '可用';

  @override
  String get networkTestUnavailable => '無法使用';

  @override
  String get networkTestNoReport => '未收到狀態';

  @override
  String get networkTestRunning => '測試中';

  @override
  String get networkTestDisconnected => '未連接伺服器';

  @override
  String get networkTestLogin => '請先登入';

  @override
  String get networkTestBusy => '請稍後再試';

  @override
  String get networkTestTimeout => '逾時';

  @override
  String get networkTestNoNodes => '暫無可測試的節點';

  @override
  String get networkTestNodeOffline => '離線';

  @override
  String get networkTestIneligible => '暫時無法測試';

  @override
  String get networkTestPaused => '已暫停';

  @override
  String get networkTestLatency => 'ms';

  @override
  String get networkTestDbm => 'dBm';

  @override
  String get networkTestBars => '格';

  @override
  String get networkTestReachable => '可連接';

  @override
  String get networkTestLoginHelp => '請先登入，再測試全球節點。';

  @override
  String get networkTestDisconnectedHelp => '無法取得中繼節點。請連接伺服器後再試。';

  @override
  String get networkTestTestingLog => 'Waiting for results...';

  @override
  String get serverPlanTitle => '選擇服務線路';

  @override
  String get serverPlanSubtitle => '兩條線路共用同一帳戶及裝置清單，可在設定中切換。';

  @override
  String get serverPlanOptimized => '大陸加速';

  @override
  String get serverPlanInternational => '國際加速';

  @override
  String get serverPlanOptimizedDetail => '全球適用，特別為中國內地、香港及澳門優化。';

  @override
  String get serverPlanInternationalDetail => '針對台灣等亞太地區、美國西部及歐洲優化。';

  @override
  String get serverPlanSelect => '使用此線路';

  @override
  String get serverPlanCurrent => '使用中';

  @override
  String get serverPlanChange => '切換線路';

  @override
  String get serverPlanCustom => '自訂地址';

  @override
  String get serverPlanCustomTitle => '自訂伺服器';

  @override
  String get serverPlanPrivateWarning => '此伺服器由第三方營運。請使用獨立帳戶登入，切勿使用官方帳戶的密碼。';

  @override
  String get serverPlanIdentityError =>
      '無法確認伺服器身份。請檢查地址和系統時間，或聯絡管理員確認伺服器版本和密鑰。';

  @override
  String get serverPlanUseHttps => '使用HTTPS';

  @override
  String get serverPlanHttpWarning =>
      'HTTP不會加密登入資料。網絡中的其他人可能讀取或竄改密碼、驗證碼和裝置資料。請只在信任的網絡使用，切勿使用官方帳戶密碼。';

  @override
  String get serverPlanCustomHint => '輸入自設伺服器的網域名稱或地址，可指定連接埠。';

  @override
  String get serverPlanInvalidAddress => '請檢查伺服器地址及連接埠。官方伺服器只支援HTTPS。';

  @override
  String get serverPlanTcpPing => 'TCPing';

  @override
  String get serverPlanPing => 'Ping';

  @override
  String get serverPlanEdgeRegion => 'CDN接入地區';

  @override
  String get serverPlanEdgeCandidate => 'CDN候選節點';

  @override
  String get serverPlanEdgeIndirect => '目前線路未提供公網節點地址';

  @override
  String get serverPlanEdgeUnverified => '未能驗證CDN節點，請再試';

  @override
  String get serverPlanPingNoReply => '無回應';

  @override
  String get serverPlanMetricUnavailable => '未能量度';

  @override
  String get serverPlanResponse => 'API回應';

  @override
  String get serverPlanChecking => '正在比較線路';

  @override
  String get serverPlanCheckingShort => '連線中';

  @override
  String get serverPlanRetry => '重新比較';

  @override
  String get serverPlanDetails => '網絡診斷';

  @override
  String get serverPlanHide => '收起診斷';

  @override
  String get serverPlanCopy => '複製結果';

  @override
  String get serverPlanCopied => '已複製';

  @override
  String get serverPlanSamples => '成功的請求';

  @override
  String get serverPlanFirst => '首次回應';

  @override
  String get serverPlanLocal => '目前網絡地區';

  @override
  String get serverPlanGateway => '線路出口地區';

  @override
  String get serverPlanMainland => '中國內地';

  @override
  String get serverPlanHongKongMacau => '香港或澳門';

  @override
  String get serverPlanTaiwan => '台灣';

  @override
  String get serverPlanOther => '其他地區';

  @override
  String get serverPlanUnknown => '未知';

  @override
  String get serverPlanDns => '網域名稱解析失敗';

  @override
  String get serverPlanTimeout => '連線逾時';

  @override
  String get serverPlanTls => '證書或安全連線異常';

  @override
  String get serverPlanRedirect => '可能需要先登入網絡';

  @override
  String get serverPlanDenied => '請求受限';

  @override
  String get serverPlanService => '服務暫時無法使用';

  @override
  String get serverPlanNetwork => '連線失敗';

  @override
  String get serverPlanInvalid => '回應異常';

  @override
  String get serverPlanOffline => '兩條線路均無法連接。你可以再試或先儲存選擇。';

  @override
  String get serverPlanSplit => '兩條線路的出口地區不同，可能與代理分流有關。';

  @override
  String get serverPlanWarnIntl => '仍要使用國際加速嗎？';

  @override
  String get serverPlanWarnIntlBody => '在中國內地使用國際加速時，登入可能較慢，連線亦可能不穩定。';

  @override
  String get serverPlanWarnProxy => '連線可能繞道';

  @override
  String get serverPlanWarnProxyBody =>
      '此線路可能繞經境外。如使用分流代理，請將api.osmium.org.cn設為直連後再試。';

  @override
  String get serverPlanWarnSlow => '此線路回應較慢';

  @override
  String get serverPlanWarnSlowBody => '登入或載入裝置清單可能需要較長的時間。';

  @override
  String get serverPlanWarnUnavailable => '暫時無法連線';

  @override
  String get serverPlanWarnUnavailableBody => '可以切換線路，或先儲存選擇，稍後再試。';

  @override
  String get serverPlanProceed => '繼續使用';

  @override
  String get serverPlanBack => '返回選擇';

  @override
  String get serverPlanCancel => '取消';

  @override
  String get serverPlanSaveError => '無法儲存線路設定，請再試。';

  @override
  String get serverPlanBusy => '請先結束遙距控制，再切換線路。';

  @override
  String get serverPlanSummary => '服務線路';

  @override
  String get serverPlanMs => '毫秒';

  @override
  String get sessionSignOut => '結束後登出系統帳戶';

  @override
  String get sessionSignOutConfirm =>
      '從這次開始，每次遙距控制結束時都會嘗試登出這部電腦的系統帳戶。已開啟的程式將關閉，未儲存的內容可能會遺失。是否啟用？';

  @override
  String get sessionSignOutUnavailable => '目前的連線不支援結束後登出';

  @override
  String get sessionSignOutPending => '正在等候受控電腦確認，請稍後再斷開連線。';

  @override
  String get sessionSignOutFailed => '無法登出系統帳戶，請檢查本機的系統權限。';

  @override
  String get allowSessionClipboard => '允許遙距控制時共用剪貼板';

  @override
  String get sessionClipboardScope =>
      '管理本機作為主控端及受控端時的剪貼板共用。關閉後會停止同步文字、圖片和檔案貼上，並保留各裝置偏好。獨立檔案傳輸不受影響。';

  @override
  String get sessionClipboardLocked => '受控時只能關閉共用。結束遙距控制後即可重新開啟。';

  @override
  String get cloudProviderLabel => '雲端運算服務由';

  @override
  String get cloudProviderLambda => 'Λ Lambda';

  @override
  String get cloudProviderAnd => '及';

  @override
  String get cloudProviderAliyun => 'Aliyun提供';

  @override
  String get hardwareKeyTitle => '通行密鑰';

  @override
  String get hardwareKeyCreate => '新增通行密鑰';

  @override
  String get hardwareKeySignIn => '使用通行密鑰登入';

  @override
  String get hardwareKeyPick => '選擇硬件密鑰';

  @override
  String get hardwareKeyLabel => '密鑰名稱';

  @override
  String get hardwareKeyCreateHelp => '輸入登入密碼後，依照系統提示在這部裝置建立密鑰。';

  @override
  String get hardwareKeyNoLocal => '此裝置暫無可用密鑰。請先以其他方式登入，再到「帳戶及安全」新增硬件密鑰。';

  @override
  String get hardwareKeyFailed => '硬件密鑰驗證未完成。請確認裝置支援此功能且已設定螢幕鎖定，或改用其他方式登入。';

  @override
  String get hardwareKeyAdded => '已新增硬件密鑰，可用於快速登入。';

  @override
  String get hardwareKeyNameLimit => '密鑰名稱請勿超過40個字元。';

  @override
  String get termAdmin => '申請管理員權限';

  @override
  String get termAdminHost => '在目前的終端機申請管理員權限';

  @override
  String get termAdminPrompt =>
      '主控端要求在目前的終端機使用管理員權限。請只在信任對方時允許。仍須通過系統授權，輸入exit可返回一般終端機。';

  @override
  String get termAdminInfo =>
      '授權後將繼續使用目前的終端機。Windows須在受控電腦確認系統授權，macOS和Linux請依照終端機提示操作。輸入exit可返回一般終端機。';

  @override
  String get termAdminDenied => '未獲得系統授權，或對方裝置不支援此操作。';

  @override
  String get termAdminRequested => '已提出授權要求，請依照系統提示操作。';

  @override
  String get termLeftKey => '←';

  @override
  String get termRightKey => '→';

  @override
  String get termUpKey => '↑';

  @override
  String get termDownKey => '↓';

  @override
  String get termTitle => '終端機';

  @override
  String get termList => '終端機清單';

  @override
  String get termLocal => '本機終端機';

  @override
  String get termNew => '新增終端機';

  @override
  String get termRefresh => '重新整理';

  @override
  String get termOpen => '開啟';

  @override
  String get termDetach => '保留並返回';

  @override
  String get termTerminate => '終止';

  @override
  String get termEndConfirm => '終止後，終端機及其中執行的工作會立即結束，無法復原。';

  @override
  String get termCancel => '取消';

  @override
  String get termOK => '確定';

  @override
  String get termEmpty => '暫無終端機';

  @override
  String get termLoading => '正在取得終端機清單';

  @override
  String get termDefault => '預設終端機';

  @override
  String get termPowerShell => 'PowerShell';

  @override
  String get termCmd => '命令提示字元';

  @override
  String get termShell => '系統Shell';

  @override
  String get termGit => 'Git終端機';

  @override
  String get termGitBash => 'Git Bash';

  @override
  String get termAttached => '使用中';

  @override
  String get termIdle => '已保留';

  @override
  String get termUnavailable => '終端機暫時無法使用，請確認已開啟加密和輸入控制。';

  @override
  String get termDenied => '受控端未允許這次終端機操作。';

  @override
  String get termBusy => '終端機使用中或已達數量上限。';

  @override
  String get termWait => '等待受控端確認';

  @override
  String get termEnded => '目前的終端機已中斷連線。';

  @override
  String get termTimeout => '等待確認逾時，請再試。';

  @override
  String get termOld => '對方版本只支援單次終端機連線，關閉視窗會結束此終端機。';

  @override
  String get termIdleTime => '終端機閒置時間';

  @override
  String get termIdleInfo => '中斷連線後，終端機閒置多久會自動關閉？可設為1至10080分鐘，預設為1440分鐘。';

  @override
  String get termMinutes => '分鐘';

  @override
  String get termHours => '小時';

  @override
  String get termSeconds => '秒';

  @override
  String get termRetained => '中斷連線後自動結束的閒置時間';

  @override
  String get termElapsed => '運行時間';

  @override
  String get termLeft => '尚餘';

  @override
  String get termManage => '管理終端機';

  @override
  String get termBack => '返回清單';

  @override
  String get termKeys => '快捷操作';

  @override
  String get termCopy => '複製選取範圍';

  @override
  String get termPaste => '貼上';

  @override
  String get termPasteConfirm => '剪貼板含有換行或控制字元，貼上可能會立即執行命令。要繼續嗎？';

  @override
  String get termClear => '清除畫面';

  @override
  String get termInterrupt => '中斷';

  @override
  String get termUp => '上一個命令';

  @override
  String get termDown => '下一個命令';

  @override
  String get termFind => '尋找';

  @override
  String get termZoomIn => '放大字體';

  @override
  String get termZoomOut => '縮小字體';

  @override
  String get termResetFont => '還原字體大小';

  @override
  String get termKeyboard => '鍵盤';

  @override
  String get termExpired => '此終端機已結束，請重新整理清單。';

  @override
  String get termDefaultInfo => '優先使用PowerShell，無法使用時改用cmd。';

  @override
  String get termQuick => '常用按鍵';

  @override
  String get termAuth =>
      '要允許對方管理這部電腦的終端機嗎？中斷連線後，終端機會繼續執行直到閒置逾時。只通過身份驗證的同一帳戶裝置重新連線時可免確認。';

  @override
  String get termLocalInfo => '管理這部電腦保留的終端機。終止時會一併結束其中執行的工作。';

  @override
  String get termMore => '更多操作';

  @override
  String get termCtrl => 'Ctrl';

  @override
  String get termAlt => 'Alt';

  @override
  String get termTab => 'Tab';

  @override
  String get termEsc => 'Esc';

  @override
  String get termHome => 'Home';

  @override
  String get termEnd => 'End';

  @override
  String get termEnter => 'Enter鍵';

  @override
  String get termSwitch => '切換終端機';

  @override
  String get termTooLong => '貼上的內容超過128KiB，請分段貼上。';

  @override
  String get termSession => '終端機連線階段';

  @override
  String get termLocalOnly => '請在這部電腦上管理終端機。';

  @override
  String get inkMode => '標註';

  @override
  String get inkPencil => '鉛筆';

  @override
  String get inkWatercolor => '水彩筆';

  @override
  String get inkCrayon => '蠟筆';

  @override
  String get inkArrow => '箭頭';

  @override
  String get inkRectangle => '矩形';

  @override
  String get inkOval => '橢圓形';

  @override
  String get inkErase => '橡皮擦';

  @override
  String get inkUndo => '還原';

  @override
  String get inkRedo => '重做';

  @override
  String get inkColor => '顏色';

  @override
  String get inkWidth => '粗細';

  @override
  String get inkClear => '清除所有標註';

  @override
  String get inkClose => '結束標註';

  @override
  String get inkShared => '受控端可見';

  @override
  String get inkPrivate => '只自己可見';

  @override
  String get inkThrough => '穿透操作';

  @override
  String get inkDraw => '繼續繪製';

  @override
  String get inkMove => '移動工具列';

  @override
  String get inkTools => '筆刷和形狀';

  @override
  String get inkLocalOnly => '目前只在本機顯示標註';

  @override
  String get steamAccount => '登入或切換Steam帳戶';

  @override
  String get steamSwitch => '選擇帳戶並啟動';

  @override
  String get steamGuest =>
      '將在目標電腦開啟Steam帳戶選擇畫面，必要時會重新啟動閒置的Steam。請只在信任的電腦上暫時登入。選擇「新增帳戶」，取消勾選「記住我」，再用Steam手機應用程式掃碼。中斷遙距控制不會登出Steam，請在結束前手動登出。';

  @override
  String get steamLibrary => 'Steam遊戲庫';

  @override
  String get steamLibraryHint => '查看Windows裝置上已安裝的Steam遊戲和軟件';

  @override
  String get steamSearch => '搜尋名稱或Steam應用程式ID';

  @override
  String get steamRefresh => '重新掃描';

  @override
  String get steamInstalled => '已安裝';

  @override
  String get steamAdded => '已新增';

  @override
  String get steamSelect => '選擇應用程式';

  @override
  String get steamAdd => '新增至快速啟動';

  @override
  String get steamEmpty => '找不到符合條件的已安裝應用程式。';

  @override
  String get steamPartial => '無法存取部分遊戲庫，已顯示其他應用程式。';

  @override
  String get steamMissing => '找不到Steam，請先在目標電腦安裝。';

  @override
  String get steamGameMissing => '目標電腦上沒有此應用程式，請重新掃描Steam遊戲庫。';

  @override
  String get steamOfflineHost => '裝置已離線，暫時無法讀取Steam遊戲庫。';

  @override
  String get steamNotSupported => '請將目標Windows電腦的Osmium更新至支援Steam遊戲庫的版本。';

  @override
  String get steamUnavailable => '暫時無法讀取Steam資料，請稍後再試。';

  @override
  String get steamDisabled => '請在目標Windows電腦開啟快速啟動，並確認已登入同一帳戶。';

  @override
  String get steamBusy => 'Steam有程式正在執行或更新，請在目標電腦上處理後再切換模式。';

  @override
  String get steamRestart => '無法安全切換Steam模式，請在目標電腦上正常結束Steam後再試。';

  @override
  String get accountPickerTitle => '切換帳戶';

  @override
  String get accountPickerAdd => '新增帳戶';

  @override
  String get accountPickerCurrent => '目前的帳戶';

  @override
  String get accountPickerSwitch => '切換';

  @override
  String get accountPickerRemove => '從本機移除';

  @override
  String get accountPickerForget => '移除後須重新登入此帳戶，帳戶和雲端資料都會保留。';

  @override
  String get accountPickerFailed => '無法驗證帳戶或儲存登入資料，請稍後再試。';

  @override
  String get accountPickerBusy => '請先結束遙距控制或目前的帳戶操作。';

  @override
  String get accountPickerExpired => '登入已失效，請重新登入。';

  @override
  String get accountPickerNoEmail => '未綁定電郵';

  @override
  String get accountPickerEmpty => '本機沒有儲存其他帳戶。';

  @override
  String get steamOfflineUnavailable => '無法確認Steam已進入離線模式，請先在目標電腦登入並完成遊戲更新。';

  @override
  String get steamInvalidClient => '無法驗證Steam用戶端的Valve簽署，已取消啟動。';

  @override
  String get steamTitle => 'Steam啟動方式';

  @override
  String get steamGlobal => '全局啟動方式';

  @override
  String get steamSpecific => '此應用程式的啟動方式';

  @override
  String get steamInherit => '跟隨全域設定';

  @override
  String get steamAsk => '每次詢問';

  @override
  String get steamOnline => '在線啟動';

  @override
  String get steamOffline => '離線啟動';

  @override
  String get steamRemember => '記住此應用程式的選擇';

  @override
  String get steamNote => '切換模式可能須重新啟動Steam。離線啟動前請先登入並完成更新，部分應用程式仍須連網驗證。';

  @override
  String get steamPolicyHint => '同一帳戶的所有裝置共用此設定。個別應用程式的設定優先於全域設定。';

  @override
  String get steamSettings => 'Steam啟動設定';

  @override
  String get steamOverrides => '個別設定的應用程式';

  @override
  String get steamSaveFailed => '無法同步Steam啟動設定，請稍後再試。';

  @override
  String get steamChoose => '選擇啟動方式';

  @override
  String get steamConfirm => '確認';

  @override
  String get steamCancel => '取消';

  @override
  String get steamBack => '返回';

  @override
  String get steamNext => '下一頁';

  @override
  String get steamPrevious => '上一頁';

  @override
  String get steamManage => '管理';

  @override
  String get steamLaunch => '啟動';

  @override
  String get steamPublisher => '發行商';

  @override
  String get steamVersion => '檔案版本';

  @override
  String get steamBuild => 'Steam版本編號';

  @override
  String get steamSize => '安裝大小';

  @override
  String get steamId => '應用程式ID';

  @override
  String get steamAbout => '簡介';

  @override
  String get steamCommunity => '社群中心';

  @override
  String get steamWorkshop => '工作坊';

  @override
  String get steamOpenWorkshop => '在Steam開啟工作坊';

  @override
  String get steamNoWorkshop => '此應用程式不支援Steam工作坊';

  @override
  String get steamNoDescription => '暫時無法取得商店簡介，仍可嘗試啟動。';

  @override
  String get steamUnknown => '暫無數據';

  @override
  String get steamAuthHint => '如需登入或選擇啟動選項，請在目標電腦的Steam視窗操作。';

  @override
  String get steamTarget => '目標電腦';

  @override
  String get steamNoHost => '沒有已開啟快速啟動的在線Windows電腦。';

  @override
  String get steamLoading => '正在讀取Steam遊戲庫';

  @override
  String get steamOpenError => '無法開啟連結，請稍後再試。';

  @override
  String get steamDetails => '查看詳細資料';

  @override
  String get steamAlreadyAdded => '此應用程式已加入這部電腦的快速啟動。';

  @override
  String get steamSaved => '已儲存';

  @override
  String get crashReporting => '傳送錯誤及當機報告';

  @override
  String get crashReportingHint =>
      '登入後，會將帳戶UID、登入方式、例外原文、呼叫堆疊和執行環境傳送給管理員。關閉後會刪除待傳送的報告。';

  @override
  String get crashReportingFailed => '無法儲存回報設定，請檢查本機儲存權限。';

  @override
  String get factorPassword => '登入密碼';

  @override
  String get factorOtp => '驗證器中的6位數驗證碼';

  @override
  String get factorFailed => '驗證未完成，請稍後再試。';

  @override
  String get factorPhoneTitle => '使用手機確認登入';

  @override
  String get factorPhoneDenied => '已拒絕此次登入。';

  @override
  String get factorPhoneExpired => '確認要求已過期，請重新登入。';

  @override
  String get factorPhoneDisable => '關閉手機確認';

  @override
  String get factorPhoneDisabled => '已關閉手機確認。';

  @override
  String get factorPhoneConfirm => '確認';

  @override
  String get factorPhoneSeconds => '剩餘時間';

  @override
  String get factorPhoneUseCode => '使用驗證器應用程式';

  @override
  String get hardwareKeyCancel => '取消';

  @override
  String get hardwareKeyLinuxHint =>
      '請連接一把支援FIDO2的保安密鑰。按需要輸入PIN碼並輕觸密鑰，使用內置指紋驗證可留空。';

  @override
  String get hardwareKeyLinuxPin => '保安密鑰PIN碼（選填）';

  @override
  String get hardwareKeyLinuxFailed =>
      '無法使用保安密鑰。請確認已安裝libfido2，並只連接一把支援用戶驗證的FIDO2密鑰後再試。';

  @override
  String get factorPhoneSend => '傳送至手機確認';

  @override
  String get factorPhoneInstructions => '在已綁定的手機開啟Osmium，核對登入裝置，再輸入下方數字並確認。';

  @override
  String get factorPhoneWaiting => '等待手機確認';

  @override
  String get factorEmailSend => '以電郵接收驗證碼';

  @override
  String get factorEmailCode => '電郵驗證碼';

  @override
  String get factorEmailSent => '請輸入下列電郵地址的6位數驗證碼';

  @override
  String get factorEmailRetry => '重新發送電郵驗證碼';

  @override
  String get factorEmailWrong => '電郵驗證碼無效或已過期。';

  @override
  String get factorEmailExisting => '使用已收到的電郵驗證碼';

  @override
  String get factorPhoneSetupOnMobile => '請先在手機版的「帳戶及安全」綁定手機。';

  @override
  String get factorPhoneManage => '管理手機確認';

  @override
  String get feedbackTitle => '問題反饋';

  @override
  String get feedbackSuggest => '功能建議';

  @override
  String get feedbackNew => '填寫意見';

  @override
  String get feedbackMine => '我的反饋';

  @override
  String get feedbackUpdate => '補充原帖';

  @override
  String get feedbackUpload => '上載並繼續';

  @override
  String get feedbackLatest => '上載最近一次的日誌';

  @override
  String get feedbackLocal => '本機遙距控制日誌（最多6份，合共10MB）';

  @override
  String get feedbackHint =>
      '繼續後會上載所選連線的完整日誌，只有你和管理員可查看。日誌會隱藏公網IP，保留內網IP及其他內容。你可在反饋頁預覽，再附加至新帖或現有帖子。';

  @override
  String get feedbackSizeExceeded => '所選日誌合共超過10MB，請減少選取數量後再試。';

  @override
  String get feedbackLegacy => '早期日誌，帳戶未核實';

  @override
  String get feedbackHost => '受控端';

  @override
  String get feedbackController => '主控端';

  @override
  String get feedbackEmpty => '本機暫無遙距控制日誌，可直接填寫反饋。';

  @override
  String get feedbackManual => '可在反饋頁登入Osmium帳戶。如需附加本機日誌，請先在應用程式登入官方伺服器。';

  @override
  String get feedbackOpenFailed => '無法開啟反饋頁。請再試，或手動登入後提交不含日誌的反饋。';

  @override
  String get feedbackWeb => '手動登入';

  @override
  String get feedbackReadFailed => '無法讀取本機日誌，仍可直接填寫反饋。';

  @override
  String get superScreen => '超級螢幕';

  @override
  String get superScreenStart => '開啟超級螢幕';

  @override
  String get superScreenAdjust => '調整超級螢幕';

  @override
  String get superScreenExit => '離開超級螢幕';

  @override
  String get superScreenHint =>
      '開啟後只使用虛擬螢幕，受控電腦的實體螢幕會變黑。調整規格時螢幕可能短暫亮起，離開或中斷連線後會還原原本的配置。只限同一帳戶使用。支援30至240 Hz，4K最高144 Hz。';

  @override
  String get superScreenLocal => '本機螢幕';

  @override
  String get superScreenPreset => '選擇預設值或在下方自訂';

  @override
  String get superScreenInvalid =>
      '請輸入320至3840之間的偶數像素，短邊最多2160。更新頻率為30至240 Hz，總像素傳輸率不得超過4K 144 Hz。';

  @override
  String get aBXYFaceSwapActive => '已交換A/B及X/Y鍵';

  @override
  String get about => '關於';

  @override
  String get absoluteMouseMode => '滑鼠絕對座標模式';

  @override
  String get accessCode => '請輸入遙距控制碼';

  @override
  String get accessCodeLabel => '遙距控制碼';

  @override
  String get accessDeniedWhileReadingTheTargetFolder => '沒有權限存取目標電腦上的此資料夾';

  @override
  String get accessSecurity => '存取及安全';

  @override
  String get accessibility => '輔助使用';

  @override
  String get accessibilityPermissionHint => '請在「系統設定」的「輔助使用」允許Osmium控制鍵盤和滑鼠。';

  @override
  String accessibleFoldersHint(Object folders) {
    return '可存取的資料夾：$folders及其子資料夾。';
  }

  @override
  String get accessibleRootHint => '可存取根目錄和已掛載的外接磁碟，但不含部分系統虛擬目錄。';

  @override
  String get account => '帳戶管理';

  @override
  String accountActionPrompt(Object action) {
    return '要$action帳戶嗎？';
  }

  @override
  String get accountEmail => '帳戶電郵地址';

  @override
  String get accountLinkedElsewhere => '此帳戶已綁定其他Osmium帳戶';

  @override
  String get accountLockedHint => '此帳戶已鎖定，請先解除鎖定';

  @override
  String get accountRequiredForSession => '只已登入且狀態正常的帳戶可發起遙距控制，受控端無需登入';

  @override
  String get accountSecurity => '帳戶及安全';

  @override
  String get accountSecurityLock => '帳戶安全鎖';

  @override
  String get accountServiceUnavailable => '無法連接帳戶服務';

  @override
  String get actionCancel => '取消';

  @override
  String get actionConfirm => '確定';

  @override
  String get actionContinue => '繼續';

  @override
  String get actionDelete => '刪除';

  @override
  String get actionFailedTryAgain => '操作失敗，請再試';

  @override
  String get actionOk => '好';

  @override
  String get actionRemove => '移除';

  @override
  String get actionRetry => '再試';

  @override
  String get actionSave => '儲存';

  @override
  String get active => ' （生效中）';

  @override
  String get activeLabel => '狀態正常';

  @override
  String get activityMonitor => '活動監視器';

  @override
  String get add => '新增';

  @override
  String get addAndManage => '新增及管理';

  @override
  String get addApp => '新增程式';

  @override
  String get addDisplay => '新增延伸螢幕';

  @override
  String get addFolder => '新增資料夾';

  @override
  String get addMapping => '新增連接埠映射';

  @override
  String get addPermissionHint => '按權限清單下方的「+」新增應用程式。授予螢幕錄製權限後須重新啟動Osmium才會生效。';

  @override
  String get addQuickLaunchApp => '新增快速啟動程式';

  @override
  String get addRule => '新增規則';

  @override
  String get advancedOptions => '進階選項';

  @override
  String get afterEachSession => '每次連線結束後更新';

  @override
  String get allComputers => '所有電腦';

  @override
  String get allow => '允許';

  @override
  String get allowCaptureSettingsDuringSession => '受控時允許修改擷取設定';

  @override
  String get allowControllerFileTransfers => '允許主控端使用檔案傳輸';

  @override
  String get allowFileTransfersBetweenMyDevices => '允許同一帳戶的裝置傳輸檔案';

  @override
  String get allowKeyboardAndMouseControl => '允許鍵盤和滑鼠控制';

  @override
  String get allowScreenRecording => '允許螢幕錄製';

  @override
  String get macPermissionHelp => '已開啟仍未生效？';

  @override
  String get macPermissionRepairHint =>
      '在「系統設定」的「私隱與保安」中，錄製螢幕請選擇「螢幕與系統音訊錄製」，控制鍵盤和滑鼠請選擇「輔助使用」。\n\n權限可能已授予其他副本。如你曾修改或重新簽署應用程式，請先將原本簽署的版本安裝至「應用程式」。按「-」移除舊的Osmium項目，再按「+」加入目前的應用程式並開啟權限。完全結束所有副本後，重新開啟剛授權的應用程式。';

  @override
  String get macPermissionInstallHint =>
      '請先將Osmium複製到「應用程式」，結束目前的副本，再從「應用程式」開啟並授權。';

  @override
  String get revealCurrentApp => '在Finder中顯示目前的應用程式';

  @override
  String get allowLabel => '允許連線';

  @override
  String get allowMapping => '允許連接埠映射';

  @override
  String get allowMyDevicesToAccessThisFolder => '允許同一帳戶的裝置存取此資料夾';

  @override
  String get allowOpenAtLoginInSystemSettings => '請在系統設定中允許登入時開啟';

  @override
  String get allowPortMapping => '允許連接埠映射嗎？';

  @override
  String get allowPrivacyScreen => '允許使用私隱螢幕';

  @override
  String get allowQuickLaunch => '允許快速啟動程式';

  @override
  String get allowRemoteAssist => '允許其他人提供遙距協助';

  @override
  String get allowRemoteInputControl => '允許遙距操作鍵盤、滑鼠及遊戲手掣';

  @override
  String get allowRemotePowerControlFromSameAccount => '允許同一帳戶的裝置遙距開關機或重新啟動';

  @override
  String get allowRemoteShellAssistance => '允許遙距Shell協助嗎？';

  @override
  String get allowViewingOnly => '允許只供查看';

  @override
  String get alternateSignInHint => '仍可以使用電郵、掃碼或登入密鑰登入。';

  @override
  String get appReadyForRemoteControl => '程式視窗已移至前景，正在開始遙距控制…';

  @override
  String get appUpgradeRequired => '此用戶端版本已停用，請更新至最新版本';

  @override
  String get appearance => '外觀主題';

  @override
  String get audio => '聲音';

  @override
  String get audioInput => '音訊及輸入';

  @override
  String get audioOn => '已開啟聲音';

  @override
  String get audioPermissions => '聲音及權限';

  @override
  String get authenticatingFileChannel => '正在驗證檔案傳輸通道';

  @override
  String get authorizationExpired => '授權已過期';

  @override
  String get authorizationTimedOutPleaseTryAgain => '登入授權逾時，請再試';

  @override
  String get authorizationWasnTCompletedPleaseTryAgain => '授權未完成，請再試';

  @override
  String get authorizeRemoteAccess => '允許遙距連線';

  @override
  String get authorizeRemoteAccess1PermissionNeeded => '允許遙距連線（還需要1項權限）';

  @override
  String get authorizeRemoteAccess2PermissionsNeeded => '允許遙距連線（還需要2項權限）';

  @override
  String get auto => '自動';

  @override
  String get autoAdjustBitrate => '自動套用建議位元率';

  @override
  String get autoGeneratedOrCustomUsername => '自動產生或手動輸入名稱';

  @override
  String get autoLabel => '自動選擇';

  @override
  String automaticOrByteRange(Object min, Object max) {
    return '0為自動，或輸入$min至$max位元組';
  }

  @override
  String get automationPermissionHint =>
      '請在系統設定的「自動化」權限中允許Osmium控制System Events。';

  @override
  String get av1HardwareUnsupported => '這部Mac不支援AV1硬件解碼，請在設定中切換編碼格式';

  @override
  String get av1Unavailable => 'AV1（無法使用）';

  @override
  String get avatar => '用戶頭像';

  @override
  String get avatarChangeCooldown => '頭像剛更換過，請稍後再試';

  @override
  String avatarRetry(Object remaining) {
    return '請在$remaining後再更換頭像';
  }

  @override
  String get avatarReviewApproved => '頭像已通過審核並更新。';

  @override
  String get avatarReviewRejected => '頭像未通過審核，請查看訊息中心。';

  @override
  String get avatarReviewRejectedBody =>
      '你提交的頭像未通過審核，已保留原頭像。請選擇符合社群規範的清晰靜態圖片，在帳戶設定中重新上載。';

  @override
  String get avatarReviewRejectedTitle => '頭像未通過審核';

  @override
  String get avatarReviewUnavailable => '暫時無法審核頭像，請稍後重新上載。';

  @override
  String get avatarSizeOrFormatError => '頭像圖片無效或檔案過大';

  @override
  String get avatarZoom => '頭像縮放';

  @override
  String get back => '返回';

  @override
  String get beingControlled => '本機受控中';

  @override
  String get blacklistedByHost => '受控端帳戶已封鎖你，無法啟動遙距控制';

  @override
  String blankUsesDefault(Object defaultValue) {
    return '留空使用預設值（$defaultValue）';
  }

  @override
  String get block => '封鎖';

  @override
  String get blockController => '封鎖控制方…';

  @override
  String get blockTheCurrentController => '要封鎖目前的控制方嗎？';

  @override
  String get blocklist => '封鎖清單';

  @override
  String get blocklistIsEmpty => '封鎖清單是空的';

  @override
  String get bossKey => '快速隱藏鍵';

  @override
  String get bossKeyCaptureHint => '請按下快捷鍵組合…';

  @override
  String get bossKeyConflict => '跟內置連線快捷鍵衝突';

  @override
  String get bossKeyInvalid => '請將修飾鍵搭配A-Z、0-9或F1-F24使用';

  @override
  String get bossKeyRegisterFailed => '無法註冊此快捷鍵，請改用其他組合';

  @override
  String get bossKeyResetDefault => '恢復預設';

  @override
  String get bossKeyShortcutTitle => '設定快速隱藏鍵';

  @override
  String get bounceDockIconOnConnection => '連線時在Dock提醒';

  @override
  String get browserVerificationHint => '在瀏覽器完成驗證後，Osmium會繼續登入。';

  @override
  String get buttonA => 'A鍵';

  @override
  String get buttonB => 'B鍵';

  @override
  String get buttonX => 'X鍵';

  @override
  String get buttonY => 'Y鍵';

  @override
  String get bypassLocalProxy => '略過本機代理伺服器';

  @override
  String byteCount(Object count) {
    return '$count位元組';
  }

  @override
  String get canTFindOsmiumInTheList => '清單中找不到Osmium？';

  @override
  String get canTStartTheMicrophone => '無法啟動咪高峰';

  @override
  String get cancel => '取消等候輸入';

  @override
  String get cancelLabel => '取消連線';

  @override
  String get cannotAccessThisFolderChooseAnotherFolder => '無法存取此資料夾，請另選一個。';

  @override
  String get cannotConnectToThisDeviceItself => '無法連接本機';

  @override
  String get cannotEstablishAnEncryptedFileChannel => '無法建立加密檔案傳輸通道';

  @override
  String get cannotReadFolder => '無法讀取此資料夾';

  @override
  String get captureEncoding => '擷取及編碼';

  @override
  String get captureGamepadInBackground => '視窗失去焦點時繼續接收手掣輸入';

  @override
  String get captureLocalCursor => '擷取本機滑鼠游標';

  @override
  String get capturePolicy => '擷取設定';

  @override
  String get captureSecurity => '擷取與安全';

  @override
  String get captureSystemKeys => '擷取系統快捷鍵';

  @override
  String get change => '修改';

  @override
  String get changeAvatar => '更換頭像';

  @override
  String get changeEmail => '更換電郵地址';

  @override
  String get changeImage => '更換圖片';

  @override
  String characterLimit(Object max) {
    return '最多$max個字元';
  }

  @override
  String get checkForUpdates => '檢查更新';

  @override
  String get checkRemoteAccessAgain => '重新檢查遙距連線';

  @override
  String get checkTheSignInDetailsBeforeConfirming => '請先核對登入資料再確認';

  @override
  String get checking => '正在檢查…';

  @override
  String get chooseADeviceToUseAsADisplay => '選擇要作為延伸螢幕的裝置';

  @override
  String get chooseAJpgPngOrBmpImageUp => '無法匯入圖片。請選擇64 MB以內的JPG、PNG或BMP圖片。';

  @override
  String get chooseAppOrFolder => '請先選擇或輸入目標資料夾和程式路徑';

  @override
  String get chooseFolder => '選擇資料夾';

  @override
  String get chooseImage => '選取圖片';

  @override
  String get chooseSaveLocation => '選擇儲存位置';

  @override
  String get clear => '清除記錄';

  @override
  String get clearBinding => '清除此按鍵';

  @override
  String get clearRecentConnections => '要清除最近的連線記錄嗎？';

  @override
  String get clientUpdateRequired => '需要更新用戶端';

  @override
  String get clipboard => '剪貼簿';

  @override
  String get clipboardFileDirection => '剪貼板檔案傳輸方向';

  @override
  String get clipboardLimitMib => '剪貼板大小上限（MiB）';

  @override
  String clipboardReadyToPaste(Object name) {
    return '檔案$name已可貼上';
  }

  @override
  String get clipboardSizeLimit => '剪貼板大小上限';

  @override
  String get clipboardSync => '剪貼板同步狀態';

  @override
  String get clipboardSyncCanceled => '已取消剪貼板同步';

  @override
  String get clipboardSyncDenied => '受控端不允許同步剪貼板';

  @override
  String get clipboardSyncDisabled => '已關閉剪貼板';

  @override
  String get clipboardSyncEnabled => '已開啟剪貼板同步';

  @override
  String get clipboardSyncFailed => '剪貼板同步失敗';

  @override
  String get clipboardSyncHint => '文字、圖片等非檔案內容超過上限時無法貼上。';

  @override
  String get clipboardSyncPaused => '剪貼板同步已暫停';

  @override
  String get clipboardSyncPending => '本機已開啟，對方尚未確認';

  @override
  String clipboardSyncStatusLabel(Object prefix) {
    return '$prefix顯示剪貼板同步狀態';
  }

  @override
  String get clipboardSyncedFromHost => '已從受控端同步剪貼板';

  @override
  String get clipboardSyncedToHost => '已將剪貼板同步至受控端';

  @override
  String get clipboardTooLargeToPaste => '剪貼板內容過大，無法貼上';

  @override
  String get clipboardTransferFailed => '剪貼板尚未同步';

  @override
  String get closeAndDisconnect => '關閉並中斷連線';

  @override
  String get closeRemoteWindowPrompt => '關閉視窗會中斷此遙距連線。';

  @override
  String get closeTheFileTransferWindowAndTryAgain => '無法開啟檔案傳輸視窗，請關閉後再試。';

  @override
  String get closeTheRemoteWindow => '要關閉遙距控制視窗嗎？';

  @override
  String get cloudRelayConnectionTimedOut => '雲端中繼連線逾時';

  @override
  String get cloudRelayOnly => '只使用雲端中繼';

  @override
  String get code => '驗證碼：';

  @override
  String get codeConfirmation => '驗證碼 + 本機確認';

  @override
  String get commandKeyMapping => 'Command鍵映射';

  @override
  String get compact => '精簡';

  @override
  String get completeYourAccountSecuritySetup => '請完成帳戶安全設定';

  @override
  String get confirm => '確認新增';

  @override
  String get confirmBeforeClosingARemoteWindow => '關閉遙距控制視窗前先確認';

  @override
  String get confirmPassword => '確認密碼';

  @override
  String get confirmPasswordLabel => '確認帳戶密碼';

  @override
  String get confirmRecoveryEmail => '確認備用電郵';

  @override
  String get confirmSignInOnYourPhone => '請在手機上確認登入';

  @override
  String get confirmUpload => '確認並上載';

  @override
  String get confirmationTimedOut => '等待確認逾時。';

  @override
  String get connect => '連線';

  @override
  String get connectADeviceToAddAMapping => '連接裝置後即可新增連接埠映射規則。';

  @override
  String get connectAsDisplay => '作為延伸螢幕連線';

  @override
  String get connectDevice => '開始協助';

  @override
  String get connectToADeviceToEnableMappings => '請先連接裝置，再啟用連接埠映射。';

  @override
  String get connected => '已連線';

  @override
  String connectedCount(Object count) {
    return '已連接$count部';
  }

  @override
  String get connecting => ' - 正在連線…';

  @override
  String get connectingLabel => '正在連線…';

  @override
  String connectingTo(Object device) {
    return '正在連線 - $device';
  }

  @override
  String get connectingToTheCloudRelay => '正在連接雲端中繼';

  @override
  String connectionException(Object error) {
    return '連線異常：$error';
  }

  @override
  String get connectionFailed => '連線失敗';

  @override
  String get connectionLost => '連線已中斷';

  @override
  String get connectionPromptsOff => '已關閉連線確認對話框';

  @override
  String get connectionPromptsOn => '已開啟連線確認對話框';

  @override
  String connectionRejectedReason(Object reason) {
    return '連線遭拒 - $reason';
  }

  @override
  String get ipv6Direct => 'IPv6直連';

  @override
  String get ipv6DirectHint =>
      '雙方都啟用後，新連線才可使用IPv6直連。預設使用IPv4 P2P，區域網絡一律使用IPv4。';

  @override
  String get conservativeNatPunch => '保守打洞模式';

  @override
  String get constantFrameRateHint => '畫面靜止時亦會按目標幀率傳送。';

  @override
  String get contactingTheHost => '正在聯絡目標主機';

  @override
  String get continueLabel => '下一步';

  @override
  String get controlling => '控制中';

  @override
  String get controlCenter => '控制中心';

  @override
  String get controlPartnerDevice => '遙距控制對方裝置';

  @override
  String get controlThisDevice => '遙距控制本機';

  @override
  String get controller => '選擇控制器';

  @override
  String controllerAndHost(Object controller, Object host) {
    return '$controller正在遙距控制$host';
  }

  @override
  String get controllerBehavior => '遊戲手掣操控方式';

  @override
  String get controllerHostOnly => '只主控端 → 受控端';

  @override
  String get copied => '已複製 ✓';

  @override
  String get copyAndPasteBothWays => '雙向複製貼上';

  @override
  String get copyClose => '複製並關閉';

  @override
  String get copyDeviceId => '複製識別碼';

  @override
  String get copySetupKey => '複製設定密鑰';

  @override
  String get copyShare => '複製並分享';

  @override
  String get couldNotChangeThisMacosSetting => '無法更改這項macOS設定。';

  @override
  String get couldNotCheckForUpdates => '無法檢查更新';

  @override
  String get couldNotConnectToCloudRelay => '雲端中繼連線失敗';

  @override
  String get couldNotConnectToTheRemoteDevice => '無法建立遙距控制連線。';

  @override
  String get couldNotGenerateQrCode => '無法產生二維碼';

  @override
  String get couldNotGetTheTwoStepVerificationKey => '無法取得兩步驗證密鑰';

  @override
  String get couldNotLoadHistory => '無法取得記錄';

  @override
  String get couldNotLoadTheNativeEngine => '無法載入遙距控制元件。請重新開啟Osmium後再試。';

  @override
  String get couldNotOpenBrowser => '無法開啟瀏覽器';

  @override
  String get couldNotOpenFileTransfer => '無法開啟檔案傳輸視窗';

  @override
  String get couldNotOpenSessionWindow => '無法開啟遙距控制視窗';

  @override
  String get couldNotOpenSystemSettings => '無法開啟系統設定';

  @override
  String get couldNotOpenTheFolderPicker => '無法開啟資料夾選擇視窗。';

  @override
  String get couldNotOpenTheLink => '無法開啟連結';

  @override
  String get couldNotReadAppVersion => '無法讀取軟件版本';

  @override
  String get couldNotReadHostPermissionsTryAgain => '暫時無法取得受控權限，請再試。';

  @override
  String get couldNotReadImage => '無法讀取圖片';

  @override
  String get couldNotReadImageChooseADifferentImage => '無法讀取所選圖片，請改用其他圖片再試';

  @override
  String get couldNotSignOutThisDevice => '無法登出裝置';

  @override
  String get couldNotStartLinking => '無法開始綁定';

  @override
  String get couldNotStartTheExtendedDisplayStream => '主機無法開始串流延伸螢幕';

  @override
  String get couldnTCreateTheLoginKey => '無法建立登入密鑰';

  @override
  String get couldnTFindTheAccount => '找不到帳戶';

  @override
  String get couldnTGetTheLoginKey => '無法取得登入密鑰';

  @override
  String get couldnTLoadLinkedPlatformAccounts => '無法取得第三方帳戶的綁定資料';

  @override
  String get couldnTLoadQuickLaunchApps => '無法取得快速啟動清單';

  @override
  String get couldnTLoadTheAccount => '無法取得帳戶資料';

  @override
  String get couldnTLoadTheDeviceList => '無法取得裝置清單';

  @override
  String get couldnTRemoveTheLoginKey => '無法移除登入密鑰';

  @override
  String get couldnTRemoveTheRecoveryEmail => '無法移除備用電郵';

  @override
  String get couldnTSend => '傳送失敗';

  @override
  String get couldnTSendTheCode => '驗證碼傳送失敗';

  @override
  String get couldnTSetThePassword => '無法設定密碼';

  @override
  String get couldnTStartLinkingPleaseTryAgain => '無法開始綁定，請再試';

  @override
  String get couldnTStartTheSignInPleaseTryAgain => '無法開始登入，請再試';

  @override
  String get couldnTUnlinkPleaseTryAgain => '解除綁定失敗，請再試';

  @override
  String get couldnTUpdateTheEmail => '無法更新電郵地址';

  @override
  String get couldnTUpdateTheProfile => '無法更新個人資料';

  @override
  String get couldnTUpdateTheRecoveryEmail => '無法更新備用電郵';

  @override
  String get create => '新增';

  @override
  String get createAccount => '註冊新帳戶';

  @override
  String get cropAvatar => '裁切頭像';

  @override
  String get cropAvatarReset => '重設';

  @override
  String get cropAvatarRotate => '旋轉';

  @override
  String get currentEmail => '目前的電郵地址';

  @override
  String get custom => '自訂';

  @override
  String get customFrameRate => '自訂幀率';

  @override
  String get customResolution => '自訂解像度';

  @override
  String customResolutionLabel(Object width, Object height) {
    return '自訂 - $width×$height';
  }

  @override
  String get dPadDown => '方向鍵 ↓';

  @override
  String get dPadLeft => '方向鍵 ←';

  @override
  String get dPadRight => '方向鍵 →';

  @override
  String get dPadUp => '方向鍵 ↑';

  @override
  String get dailySessionLimit => '今日遙距控制次數已達安全驗證門檻，請先完成人機驗證';

  @override
  String get dark => '深色';

  @override
  String defaultServerName(Object server) {
    return '預設官方伺服器（$server）';
  }

  @override
  String get deleteAccount => '永久刪除帳戶';

  @override
  String deleteItemPrompt(Object name) {
    return '要刪除「$name」嗎？';
  }

  @override
  String get deny => '拒絕';

  @override
  String get destinationExistsOrFolderChanged => '目標檔案已存在或資料夾已更改';

  @override
  String get destinationFolderChanged => '目標資料夾已更改';

  @override
  String get detailsMode => '詳細';

  @override
  String get detectedNetworkAdapter => '已識別實體網絡卡';

  @override
  String get device => '裝置';

  @override
  String get deviceAnnotationsSaveFailed => '儲存失敗，請稍後再試';

  @override
  String get deviceConfirmationTimedOut => '等待目標裝置確認逾時';

  @override
  String get deviceDisplayName => '本機顯示名稱';

  @override
  String deviceFingerprint(Object fingerprint) {
    return '裝置指紋$fingerprint';
  }

  @override
  String get deviceId => '此裝置ID';

  @override
  String get deviceIdConflictPleaseTryAgain => '裝置ID衝突，請再試';

  @override
  String get deviceNameUpdated => '已更新裝置名稱';

  @override
  String get deviceNote => '裝置備註';

  @override
  String get deviceOperationFailed => '無法完成操作，請檢查網絡及目標電腦的狀態後再試';

  @override
  String get deviceRemoved => '已移除裝置';

  @override
  String get deviceSignedOut => '裝置已登出帳戶';

  @override
  String get deviceStatusChangedRefreshAndTryAgain => '裝置狀態已更改，請重新整理後再試。';

  @override
  String get deviceTagBlue => '藍色';

  @override
  String get deviceTagColor => '標籤顏色';

  @override
  String get deviceTagGreen => '綠色';

  @override
  String get deviceTagNone => '預設顏色';

  @override
  String get deviceTagOrange => '橙色';

  @override
  String get deviceTagPurple => '紫色';

  @override
  String get deviceTagRed => '紅色';

  @override
  String get deviceUnavailable => '裝置目前無法使用';

  @override
  String get devices => '裝置管理';

  @override
  String directAndRelayFailed(Object directError, Object relayError) {
    return '連線失敗（$directError，$relayError）';
  }

  @override
  String directConnectionRetry(Object attempt, Object total) {
    return '正在重新嘗試直連（$attempt/$total）…';
  }

  @override
  String get directP2PConnectionFailed => '直接連線/P2P連線失敗';

  @override
  String get directVideoUdpPacketSize => '直連視像UDP封包大小';

  @override
  String get directoryListingExpired => '遙距資料夾已更改或清單已過期，請重新整理';

  @override
  String get disablePrivacyScreen => '關閉私隱螢幕';

  @override
  String get disabled => '未開啟';

  @override
  String get disconnect => '斷開';

  @override
  String get disconnectAndBlockHint => '此操作會中斷目前的遙距控制，並阻止對方帳戶控制你帳戶下的裝置。';

  @override
  String get disconnectDisplay => '中斷延伸螢幕連線';

  @override
  String get disconnectLabel => '中斷遙距連線';

  @override
  String get disconnectRemoteControl => '中斷遙距控制';

  @override
  String get displayAlreadyConnected => '此裝置已作為延伸螢幕連線';

  @override
  String displayAlreadyConnectedLabel(Object device) {
    return '「$device」已作為延伸螢幕連線';
  }

  @override
  String get displayDeviceBusy => '目標裝置忙碌中，無法作為延伸螢幕';

  @override
  String get displayInvitationDeclined => '對方已拒絕作為延伸螢幕連線';

  @override
  String displayInviteAccepted(Object device) {
    return '「$device」已接受邀請，正在建立延伸螢幕…';
  }

  @override
  String displayInviteFailed(Object error) {
    return '邀請失敗：$error';
  }

  @override
  String displayInviteSent(Object device) {
    return '已傳送延伸螢幕邀請給「$device」，請在目標裝置確認…';
  }

  @override
  String get displayMenu => '顯示器';

  @override
  String get displayName => '顯示名稱';

  @override
  String get displayNameChangeCooldown => '名稱剛修改過，請稍後再試';

  @override
  String displayNameRetry(Object remaining) {
    return '請在$remaining後再修改名稱';
  }

  @override
  String get displaySettings => '系統顯示設定';

  @override
  String get download => '下載';

  @override
  String get downloadComplete => '下載完成';

  @override
  String get downloadIncompleteOrFileAlreadyExists => '下載未完成或目標檔案已存在';

  @override
  String get dragToRepositionScrollOrSlideToZoom => '拖動調整位置，使用滾輪或滑桿縮放';

  @override
  String get drives => '磁碟清單';

  @override
  String get duplicateFilename => '檔名重複';

  @override
  String durationHours(Object hours) {
    return '$hours小時';
  }

  @override
  String durationHoursMinutes(Object hours, Object minutes) {
    return '$hours小時$minutes分鐘';
  }

  @override
  String durationMinutes(Object minutes) {
    return '$minutes分鐘';
  }

  @override
  String durationMinutesSeconds(Object minutes, Object seconds) {
    return '$minutes分$seconds秒';
  }

  @override
  String durationSeconds(Object seconds) {
    return '$seconds秒';
  }

  @override
  String get edit => '編輯';

  @override
  String get editDeviceAnnotations => '備註和顏色標籤';

  @override
  String get editMapping => '編輯連接埠映射';

  @override
  String get editMappingText => '編輯映射文字';

  @override
  String get editText => '編輯文字';

  @override
  String get email => '電郵';

  @override
  String get emailAddress => '電郵';

  @override
  String get emailAddressDoesNotMatch => '電郵地址不符';

  @override
  String emailChangeCooldown(Object remaining) {
    return '每24小時只能更改一次電郵地址，請在$remaining後再試';
  }

  @override
  String get emailChangeLimit => '每24小時只能更改一次電郵地址，請稍後再試';

  @override
  String get emailNotLinked => '未綁定電郵';

  @override
  String get emailVerificationCode => '電郵驗證碼';

  @override
  String get emailCodeSpamHint => '如選擇收取驗證碼但未收到電郵，請查看垃圾郵件匣。';

  @override
  String get enable2Fa => '開啟2FA';

  @override
  String get enableClipboardFilePastingByDefault => '預設允許從剪貼板貼上檔案';

  @override
  String get enableFixedSecurityCode => '啟用固定安全碼';

  @override
  String enableGamepadMapping(Object mapping) {
    return '啟用連接埠映射$mapping';
  }

  @override
  String get enableInput => '啟用輸入';

  @override
  String get enableMicrophoneMayPlayOnHost => '開啟咪高峰（聲音可能在受控端播放）';

  @override
  String get enablePrivacyScreen => '開啟私隱螢幕';

  @override
  String get enableSharedClipboardByDefault => '預設開啟共用剪貼板';

  @override
  String get enableTargetFileTransfer =>
      '請在目標裝置開啟獨立檔案傳輸。若已開啟，請確認目標裝置和伺服器都支援在遙距控制關閉時傳輸檔案。';

  @override
  String get enableWindowsFileTransfer =>
      '目標裝置未開啟獨立檔案傳輸，請在目標Windows電腦的「設定 → 獨立檔案傳輸」開啟。';

  @override
  String get encoderMode => '編碼器模式';

  @override
  String get encodingScaleHint => '只限制串流編碼尺寸，超出時會按比例縮小，不會更改顯示器的實際解像度。';

  @override
  String get encodingSizeHint => '串流尺寸超出上限時會按比例縮小，不會更改遠端顯示器的解像度。';

  @override
  String get encryptedTransport => '加密傳輸';

  @override
  String get encryptionScopeHint => '伺服器要求加密時，即使關閉此選項，連線仍會加密。';

  @override
  String get engineIsnTReady => '引擎尚未就緒';

  @override
  String get enter065535 => '請輸入0至65535';

  @override
  String get enter6DigitCode => '請輸入6位數字驗證碼';

  @override
  String get enterAFolderOrApplicationPathExeApp => '輸入資料夾或應用程式路徑（.exe、.app）';

  @override
  String get enterANameAValidHostAndPorts => '請填寫名稱、有效的目標地址和1至65535之間的連接埠。';

  @override
  String get enterAValidEmailAddress => '請輸入有效的電郵地址';

  @override
  String get enterAnAbsoluteLocalFolderPath => '請輸入本機資料夾的絕對路徑';

  @override
  String get enterAnotherDeviceS9DigitId => '請輸入其他裝置的9位數裝置ID';

  @override
  String get enterAtLeast8Characters => '密碼至少須有8個字元';

  @override
  String get enterDeviceId => '請輸入裝置ID';

  @override
  String get enterEmailAddress => '電郵地址';

  @override
  String enterFpsRange(Object min, Object max) {
    return '請輸入$min至$max FPS';
  }

  @override
  String get enterLoginKeyStartingWithOsmk => '輸入以osmk_開頭的登入密鑰';

  @override
  String get enterPassword => '請輸入密碼';

  @override
  String enterRangeFromOne(Object max) {
    return '請輸入1至$max';
  }

  @override
  String get enterRecoveryEmail => '請輸入備用電郵';

  @override
  String get enterText => '輸入文字';

  @override
  String get enterTextLabel => '輸入文字…';

  @override
  String get enterThe6DigitEmailCode => '請輸入6位數電郵驗證碼';

  @override
  String get enterTheCodeFromYourAuthenticator => '輸入驗證器顯示的驗證碼';

  @override
  String get enterYourLoginKey => '請輸入登入密鑰';

  @override
  String get escReleasesTheMouse => '按Esc釋放滑鼠';

  @override
  String get establishingADirectConnection => '正在建立直接連線';

  @override
  String get exitFullscreen => '退出全螢幕';

  @override
  String get exitPrivacyModeShortcut => '在本機按⌃⌥⇧P可結束私隱螢幕並中斷連線。';

  @override
  String get extendThisScreen => '作為本機延伸螢幕';

  @override
  String get extendedDisplay => '延伸顯示器';

  @override
  String get extendedDisplayChange => '更改';

  @override
  String get extendedDisplaySameAccount => '無線延伸顯示器只支援同一帳戶的裝置';

  @override
  String get externalQr => ' - 外部掃碼';

  @override
  String get failedToInitializeTheTransport => '網絡傳輸初始化失敗';

  @override
  String get failedToInitializeTheVideoCanvas => '無法顯示遙距畫面，請重新連線。';

  @override
  String get failedToStartTheDecoder => '無法啟動解碼';

  @override
  String get fileAccess => '檔案存取';

  @override
  String get fileAccessRevoked => '檔案傳輸授權已撤銷';

  @override
  String get fileAlreadyExistsChooseAnotherLocalFolder => '本機已有同名檔案，請選擇其他資料夾。';

  @override
  String get fileChangedBeforeTransfer => '檔案在傳輸前已更改';

  @override
  String get fileChannelConnected => '檔案傳輸通道已連線';

  @override
  String get fileChannelDisconnected => '檔案傳輸通道已中斷';

  @override
  String get fileDirectConnectionFailed => '無法建立P2P直連。檔案傳輸只支援P2P。';

  @override
  String get fileOperationTimedOut => '等待檔案操作逾時';

  @override
  String get fileProviderSettingsHint =>
      '在「登入項目與延伸功能」啟用Osmium檔案供應商，即可在Finder查看傳輸進度。';

  @override
  String get fileReadyToPaste => '檔案已可貼上';

  @override
  String get fileSaveConflict => '無法儲存，檔案已存在或磁碟無法使用';

  @override
  String get fileTooLarge => '檔案過大';

  @override
  String get fileTransfer => '檔案傳輸';

  @override
  String get fileTransferComplete => '檔案傳輸完成';

  @override
  String get fileTransferDisconnected => '檔案傳輸連線已中斷';

  @override
  String get fileTransferFailed => '檔案傳輸失敗';

  @override
  String fileTransferTitle(Object device) {
    return '檔案傳輸 - $device';
  }

  @override
  String get fixedCodeLengthHint => '固定安全碼至少須有4個字元';

  @override
  String get fixedFrameRate => '以固定幀率傳送';

  @override
  String get fixedSecurityCode => '使用固定安全碼';

  @override
  String get fixedSecurityCodeLabel => '固定安全碼';

  @override
  String get folderPath => '資料夾路徑';

  @override
  String get folderUnavailable => '資料夾無法使用';

  @override
  String get frameRateLimit => '幀率上限';

  @override
  String get fullControl => '可用鍵盤及滑鼠操控';

  @override
  String get fullscreen => '全螢幕';

  @override
  String get fullscreenLabel => '全螢幕顯示';

  @override
  String gamepadBindingAssigned(Object button, Object target) {
    return '已將[$button]綁定至$target';
  }

  @override
  String gamepadBindingCleared(Object button) {
    return '已解除[$button]的綁定';
  }

  @override
  String gamepadListening(Object button) {
    return '正在等候[$button]輸入 - 請按實體手掣按鍵或撥動搖桿…';
  }

  @override
  String get gamepadMapper => '遊戲手掣映射';

  @override
  String get gamepadTestHint => '點選手掣圖中的按鍵或搖桿即可自訂映射。';

  @override
  String get general => '一般';

  @override
  String get generate => '隨機生成';

  @override
  String get generatedMapping => '按鍵映射預覽';

  @override
  String get grantAccess => '前往授權';

  @override
  String get grantFileAccess => '允許存取檔案';

  @override
  String get grantMicrophoneAccess => '請授予咪高峰權限';

  @override
  String get granted => '已授權';

  @override
  String get guide => 'Guide首頁鍵';

  @override
  String get hardwareEncoderUnavailable => '受控端無法使用硬件編碼，請改用自動編碼或檢查顯示卡驅動程式';

  @override
  String get hardwareEncoding => '硬件編碼';

  @override
  String get hdrStreaming => 'HDR串流';

  @override
  String get hdrStreamingHint => '受控端開啟HDR時使用10位元PQ串流及自動色調映射';

  @override
  String get hideCode => '隱藏驗證碼';

  @override
  String get hidePerformanceStats => '隱藏效能統計';

  @override
  String get holdStartForGamepadMouse => '長按Start鍵啟用手掣滑鼠';

  @override
  String hostCodecUnsupported(Object codec) {
    return '受控端不支援目前的$codec編碼模式';
  }

  @override
  String get hostControllerOnly => '只受控端 → 主控端';

  @override
  String get hostDirectVideoUdpPacketSize => '受控端直連視像UDP封包大小';

  @override
  String hostEncoderInitFailed(Object codec) {
    return '受控端的$codec視像編碼器初始化失敗';
  }

  @override
  String get hostEncoderStopped => '受控端視像編碼器停止回應，已結束本次連線。請重新連線';

  @override
  String hostEncoderUnavailable(Object codec) {
    return '受控端不支援或無法啟動$codec硬件編碼，請切換編碼格式或改用自動編碼';
  }

  @override
  String get hostEncryptionMismatch => '加密設定不符，請在主控端及受控端同時開啟或關閉加密。';

  @override
  String get hostEndedTheSession => '受控端已主動中斷連線';

  @override
  String get hostEngineUnavailable => '受控引擎無法使用。';

  @override
  String get hostPermissionsExpired => '受控權限已失效，請點選「允許遙距連線」。';

  @override
  String get hostScreenCaptureInitializationFailed => '受控端無法初始化螢幕擷取';

  @override
  String get hostTimedOut => '主機回應逾時';

  @override
  String get hostTransferPermissionHint => '目標裝置未開啟獨立檔案傳輸，請在該裝置設定中檢查授權。';

  @override
  String get hostVideoEncoderInitializationFailed => '受控端視像編碼器初始化失敗';

  @override
  String get hostVirtualAudioDriverIsUnavailable => '受控端的虛擬音訊驅動程式尚未就緒，無法啟用';

  @override
  String get hostingRequiresMacos123OrLater => '受控功能需要macOS 12.3或更新版本。';

  @override
  String get imagesMustBe20MbOrSmaller => '圖片不得超過20 MB';

  @override
  String get inProgress => '進行中';

  @override
  String get inReview => '審核中';

  @override
  String get inUse => '受控中';

  @override
  String get incoming => '受控';

  @override
  String get incomingConnectionAlerts => '受控連線提醒';

  @override
  String incomingConnectionPrompt(
    Object device,
    Object deviceId,
    Object action,
    Object ip,
  ) {
    return '裝置「$device」- $deviceId要求$action。\n來源IP：$ip\n\n要允許連線嗎？';
  }

  @override
  String get incomingRemoteControlRequest => '收到遙距控制請求';

  @override
  String get incompatibleRemoteVersions => '兩部裝置的Osmium版本不相容，請更新雙方的Osmium後再試。';

  @override
  String get incorrect2FaCodePleaseTryAgain => '動態驗證碼不正確，請再試';

  @override
  String get incorrectAccessCode => '遙距控制碼不正確，對方拒絕連線';

  @override
  String get incorrectCode => '驗證碼有誤';

  @override
  String get incorrectEmailOrPassword => '電郵地址或密碼有誤';

  @override
  String get inputControlNotAllowed => '受控端未允許鍵盤及滑鼠操作';

  @override
  String get interfaceLanguage => '介面語言';

  @override
  String get invalidAccessCode => '存取碼無效';

  @override
  String get invalidAuthorizationSession => '授權連線無效';

  @override
  String get invalidDeviceId => '目標裝置識別碼無效';

  @override
  String get invalidOrRevokedLoginKey => '登入密鑰無效或已移除';

  @override
  String get invalidQrSession => '掃碼連線無效';

  @override
  String get invalidResumeRequest => '續傳要求無效';

  @override
  String get invalidServerAddress => '請輸入有效的伺服器地址，或留空使用預設官方伺服器。';

  @override
  String get invalidSessionOrAccessDenied => '登入狀態無效，或無權操作此裝置';

  @override
  String get invalidSignInQrCode => '登入二維碼不存在或已失效';

  @override
  String invertedAxis(Object axis) {
    return '$axis（反向）';
  }

  @override
  String get inviting => '邀請中…';

  @override
  String itemCount(Object count) {
    return '$count個項目';
  }

  @override
  String get keyGenerationFailed => '密鑰產生失敗';

  @override
  String get keyNegotiationFailed => '密鑰協商失敗';

  @override
  String get keyboardAndMouse => '鍵盤和滑鼠控制';

  @override
  String get keyboardMousePermissionHint => '請在系統對話框中同時允許鍵盤和滑鼠控制。';

  @override
  String get lanAddress => '電腦的區域網絡IPv4地址';

  @override
  String get lanAllow => '配對碼相符，允許配對';

  @override
  String get lanAllowControl => '允許區域網絡裝置控制本機';

  @override
  String get lanAuthorized => '已授權的主控裝置';

  @override
  String get lanBusy => '裝置忙碌中，請稍後再試。';

  @override
  String get lanPairingRateLimited => '配對要求過於頻繁，請稍後再試。';

  @override
  String get lanInvalidPairingCode => '配對二維碼已失效，請重新掃描電腦顯示的二維碼。';

  @override
  String get lanConnected => '區域網絡已連線';

  @override
  String get lanConnecting => '正在建立區域網絡直連';

  @override
  String get lanControlHint => '開啟後，附近的裝置可要求配對。核對配對碼並允許後才能連線。';

  @override
  String get lanDenied => '已取消配對或連線。';

  @override
  String get lanDirectHint => '未找到，可嘗試直接連線';

  @override
  String get lanDisconnected => '區域網絡連線已中斷';

  @override
  String get lanEnableHostFirst => '請先開啟本機遙距控制並完成系統授權。';

  @override
  String get lanForgetHint => '下次連線時須重新配對。';

  @override
  String get lanFull => '配對清單已滿，請移除不再使用的裝置。';

  @override
  String get lanHostOnly => '只允許控制本機';

  @override
  String get lanShowPairingQr => '手機掃碼配對';

  @override
  String get lanHidePairingQr => '收起二維碼';

  @override
  String get lanPairingQrHint =>
      '請用同一區域網絡內的手機開啟Osmium掃描。掃碼即授權配對，只向可信任的裝置顯示。二維碼每分鐘更新，使用一次或收起後即失效。';

  @override
  String get lanPairingQrNoNetwork => '找不到可用的區域網絡IPv4地址，請連接區域網絡。';

  @override
  String get lanIdentityMismatch => '裝置證書不符，請核對對方裝置身份。';

  @override
  String get lanIncoming => '收到區域網絡配對要求';

  @override
  String get lanIncomingHint => '配對後，此裝置可透過區域網絡存取本機。請只在主控端顯示相同配對碼時允許。';

  @override
  String get lanInvalidAddress => '請使用同一區域網絡內的IPv4地址，連接埠範圍為1024至65535。';

  @override
  String get lanMedia => '無法建立加密的區域網絡串流。';

  @override
  String get lanNearbyAndPaired => '附近和已配對的電腦';

  @override
  String get lanNoPeers => '找不到電腦，請在對方電腦開啟區域網絡控制，或手動輸入區域網絡地址。';

  @override
  String get lanNotPaired => '未配對';

  @override
  String get lanPair => '配對';

  @override
  String get lanPairClosed => '請在舊版受控電腦允許新裝置配對，或更新用戶端。';

  @override
  String get lanPort => '連接埠';

  @override
  String get lanProbe => '探測';

  @override
  String get lanReject => '取消配對';

  @override
  String get lanRevoke => '撤銷授權';

  @override
  String get lanRevoked => '裝置未獲授權，請移除舊配對後重新配對。';

  @override
  String get lanSaved => '已配對';

  @override
  String get lanScanning => '正在探測';

  @override
  String get lanSearch => '重新探測';

  @override
  String get lanSearchFailed => '搜尋失敗，請檢查本機網絡權限和網絡連線。';

  @override
  String get lanStorage => '無法讀取或儲存配對資料，請檢查系統密鑰儲存區。';

  @override
  String get lanSuccess => '配對成功';

  @override
  String get lanTimeout => '區域網絡要求逾時。';

  @override
  String get lanUnavailable => '連線失敗，請檢查本機網絡權限和對方的區域網絡設定。';

  @override
  String get lanVerify => '等待電腦確認配對';

  @override
  String get lanVerifyHint => '請在受控電腦核對配對碼，確認相符後才允許。若不相符，請取消。';

  @override
  String get lanVerifying => '正在驗證區域網絡裝置';

  @override
  String get lanWaiting => '正在等候已配對裝置重新連上區域網絡…';

  @override
  String get languageName => '繁體中文（香港）';

  @override
  String get languageSystem => '系統預設';

  @override
  String largeFolderLimit(Object count) {
    return '資料夾較大，最多顯示$count項';
  }

  @override
  String get lastActiveTime => '上次活動時間';

  @override
  String get lastLoginIp => '最近登入IP';

  @override
  String get launchAtStartup => '開機時自動啟動';

  @override
  String get launchAtStartupDescription => '登入系統後自動啟動Osmium。';

  @override
  String get launchExitedEarly => '程式在視窗開啟前已結束。';

  @override
  String get launchLocally => '直接在本機啟動';

  @override
  String get launchRemoteControl => '啟動並遙距控制';

  @override
  String get launchTargetNotFound => '目標資料夾中沒有有效的可執行檔';

  @override
  String get launchVerifying => '正在確認目標裝置的連線狀態、權限及程式資料夾…';

  @override
  String get launchWaitingForWindow => '檢查完成，正在啟動程式並等待視窗移至前景…';

  @override
  String get launchWindowTimeout => '等待程式視窗移至前景逾時，請檢查目標電腦的狀態';

  @override
  String launchingApp(Object app) {
    return '正在啟動$app';
  }

  @override
  String get layoutExchangeMore => '下一頁';

  @override
  String get layoutExchangePrevious => '上一頁';

  @override
  String get layoutIconRejectedBody =>
      '你提交的按鍵配置圖標未通過審核，本次更改未發布。請在發布記錄中改用符合社群規範的圖標後重新提交。';

  @override
  String get layoutIconRejectedTitle => '按鍵配置圖標未通過審核';

  @override
  String get layoutShareMessageTitle => '收到新的按鍵配置';

  @override
  String get layoutShareSender => '分享者';

  @override
  String get leftBumperLb => 'LB左肩鍵';

  @override
  String get leftStickClickL3 => 'L3按下左搖桿';

  @override
  String get leftStickXAxis => '左搖桿X軸';

  @override
  String get leftStickYAxis => '左搖桿Y軸';

  @override
  String get leftTriggerLt => 'LT左扳機鍵';

  @override
  String get light => '淺色';

  @override
  String get limitFrameRateAndBitrate => '限制幀率和位元率';

  @override
  String get link => '綁定';

  @override
  String get linkEmail => '綁定電郵地址';

  @override
  String get linkEmailAndPasswordHint => '請先綁定電郵地址並設定登入密碼，再進行此操作';

  @override
  String get linked => '已綁定';

  @override
  String get linkedAccountsLoadFailed => '無法取得第三方平台的綁定狀態，請稍後再試';

  @override
  String get linkingIncomplete => '綁定未完成';

  @override
  String linuxDecoderResolutionLimit(Object width, Object height) {
    return '原始解像度超過Linux解碼上限，已改為要求$width×$height的串流';
  }

  @override
  String get linuxDisplayRequirements =>
      '目前的桌面不支援遙距控制，請使用X11或支援遙距控制入口的Wayland桌面。';

  @override
  String loadMoreCount(Object count) {
    return '載入更多（已顯示$count項）';
  }

  @override
  String get loadingApps => '正在載入程式清單…';

  @override
  String get loadingLinkedAccounts => '正在取得第三方平台的綁定狀態…';

  @override
  String get local => '本機';

  @override
  String localDeviceLabel(Object device) {
    return '$device（本機）';
  }

  @override
  String get localListenerClosed => '已停止本機監聽。';

  @override
  String get localListenerFailed => '本機監聽失敗。';

  @override
  String get localNetworkDevices => '區域網絡裝置';

  @override
  String get localPort => '本機連接埠';

  @override
  String get localPortListenFailed => '無法監聽本機連接埠，請檢查連接埠是否已被使用。';

  @override
  String get lock => '鎖定';

  @override
  String get lockAccount => '鎖定帳戶';

  @override
  String get lockAppWindowWhileControlled => '受控期間鎖定應用程式視窗';

  @override
  String get lockLabel => '鎖定螢幕';

  @override
  String get lockMouse => '鎖定滑鼠';

  @override
  String get lockOnDisconnectHint => '受控串流結束後鎖定本機螢幕，須授予Osmium輔助使用權限。';

  @override
  String get lockScreenAfterAnIncomingStreamEnds => '串流結束後自動鎖定螢幕';

  @override
  String get locked => '已鎖定';

  @override
  String get loggedInDevices => '已登入的裝置';

  @override
  String get loginHistoryPastYear => '近一年登入記錄';

  @override
  String get loginKey => '登入密鑰';

  @override
  String get loginPassword => '登入密碼';

  @override
  String get loginPasswordAlreadySet => '此帳戶已設定登入密碼';

  @override
  String get manageBlacklist => '管理封鎖清單';

  @override
  String get manageKeys => '管理密鑰';

  @override
  String get manualOnly => '只限手動更新';

  @override
  String get mappingPairHint => '請用逗號分隔「輸出:輸入」，輸出不得重複。';

  @override
  String get maximumCaptureFrameRate => '擷取幀率上限';

  @override
  String get maximumCaptureResolution => '擷取解像度上限';

  @override
  String get maximumLimitOf10LoginKeysReached => '登入密鑰已達上限（10個）';

  @override
  String get maximumQuickLaunchAppLimitReached100Apps => '快速啟動程式已達上限（100個）';

  @override
  String get maximumVideoBitrate => '視像位元率上限';

  @override
  String get menuStart => 'Menu選單鍵';

  @override
  String get messageCenter => '訊息中心';

  @override
  String get messageCenterDelete => '刪除訊息';

  @override
  String get messageCenterDeleteBody => '這則訊息將從你的雲端訊息中心和所有已登入的裝置移除，無法復原。';

  @override
  String get messageCenterDeleteFailed => '無法刪除訊息，請重新整理後再試。';

  @override
  String get messageCenterDeleteSignIn => '請先登入再刪除訊息。';

  @override
  String get messageCenterDeleteTitle => '要永久刪除這則訊息嗎？';

  @override
  String get messageCenterEmpty => '暫無訊息';

  @override
  String get messageCenterLoadFailed => '無法載入訊息，請再試。';

  @override
  String get messageCenterMarkAllRead => '全部標記為已讀';

  @override
  String get messageCenterMore => '載入更多';

  @override
  String get messageNoEmail => '未綁定電郵';

  @override
  String get microphone => '咪高峰';

  @override
  String get microphonePassthrough => '咪高峰直通';

  @override
  String get min4Characters => '至少4個字元';

  @override
  String get missingLoginCredentials => '缺少登入憑據';

  @override
  String get missingSignInCredentialsPleaseTryAgain => '缺少登入憑據，請再試';

  @override
  String get more => '更多';

  @override
  String get mouseInput => '滑鼠及操作';

  @override
  String get multiControllerSupport => '支援連接多個遊戲手掣';

  @override
  String get muteHostFailed => '無法切換受控端靜音狀態，請再試';

  @override
  String get muteHostSpeakers => '將受控端揚聲器靜音';

  @override
  String get muteHostSpeakersOnConnection => '連線時將受控端揚聲器靜音';

  @override
  String get muteWhenUnfocused => '視窗失去焦點時靜音';

  @override
  String get muted => '已關閉聲音';

  @override
  String get mutedLabel => '靜音';

  @override
  String get myDevice => '本機裝置';

  @override
  String get myDevices => '我的裝置';

  @override
  String get name => '名稱';

  @override
  String get navigationBack => '上一步';

  @override
  String get network => '網絡';

  @override
  String get networkOsd => '網絡監測浮層';

  @override
  String get networkOsdLarge => '大';

  @override
  String get networkOsdMedium => '中';

  @override
  String get networkOsdSize => '網絡浮層大小';

  @override
  String get networkOsdSmall => '小';

  @override
  String osdSignalProtocol(String protocol) {
    return '信令$protocol';
  }

  @override
  String osdRelayProtocol(String protocol) {
    return '中繼$protocol';
  }

  @override
  String get networkOsdTitle => '網絡';

  @override
  String osdLossPercent(Object percent) {
    return '封包遺失$percent%';
  }

  @override
  String get osdPositionLocked => '鎖定浮層位置';

  @override
  String get osdPositionReset => '重設浮層位置';

  @override
  String get performanceOverlay => '效能浮層';

  @override
  String get networkAdapterWakeEnvironment => '網絡卡及喚醒環境';

  @override
  String networkException(Object error) {
    return '網絡連線失敗：$error';
  }

  @override
  String get networkInterrupted => '網絡連線已中斷';

  @override
  String get networkReconnecting => '網絡連線中斷，正在重新連線…';

  @override
  String get newLoginKey => '新增登入密鑰';

  @override
  String get newPassword => '新密碼';

  @override
  String get newPasswordLabel => '設定新密碼';

  @override
  String newVersionAvailable(Object version) {
    return '有新版本$version';
  }

  @override
  String get noAccountFoundForThisEmailAddress => '找不到使用此電郵地址的帳戶';

  @override
  String get noAppsAddedYet => '尚未新增程式';

  @override
  String get noControllerDetected => '尚未連接手掣';

  @override
  String get noDisplaysAvailable => '暫無可用的延伸螢幕裝置';

  @override
  String get noDownloadLinkAvailable => '目前沒有可用的下載連結。';

  @override
  String get noFoldersAvailable => '目前沒有可用的資料夾。';

  @override
  String get noLoginKeys => '暫無登入密鑰';

  @override
  String get noLoginRecordsInThePastYear => '近一年內沒有登入記錄';

  @override
  String get noRecentConnections => '暫無連線記錄';

  @override
  String get noRecoveryEmailSet => '未設定備用電郵';

  @override
  String get noRemoteControlRecordsInThePastYear => '近一年內沒有遙距控制記錄';

  @override
  String get noVideoReceived => '未收到串流畫面，請檢查網絡或切換視像編碼後再試';

  @override
  String get notConnectedToSignalingYetTryAgainShortly => '暫時無法連接伺服器，請稍後再試。';

  @override
  String get notGranted => '未授權';

  @override
  String get notLinked => '未綁定';

  @override
  String get notSet => '尚未設定';

  @override
  String get notSignedIn => '尚未登入';

  @override
  String get notSignedInLabel => '未登入';

  @override
  String noteCharacterLimit(Object max) {
    return '備註最多$max個字元';
  }

  @override
  String get off => '關閉';

  @override
  String get offLabel => '已關閉';

  @override
  String get offline => '離線';

  @override
  String get onStartupAndAfterSessions => '每次啟動及連線結束後更新';

  @override
  String get onTheMacHostChooseAFolderUnder =>
      '目標裝置尚未允許獨立檔案傳輸，請在目標Mac的「擷取及安全 → 檔案存取」選擇資料夾並啟用獨立檔案傳輸。';

  @override
  String get online => '在線';

  @override
  String get onlyRegularFilesCanBeUploaded => '只能上載一般檔案';

  @override
  String get open => '開啟';

  @override
  String get openLabel => '進入';

  @override
  String get openRemoteAssist => '開啟遙距協助';

  @override
  String get openSystemSettings => '開啟系統設定';

  @override
  String get openVerificationPage => '開啟驗證頁面';

  @override
  String get operatingSystem => '操作系統';

  @override
  String get operationFailed => '操作失敗';

  @override
  String get option0ForAuto => '0：自動';

  @override
  String get option2FaSessionExpiredPleaseSignInAgain => '兩步驗證已逾時，請重新登入';

  @override
  String get option6DigitCode => '動態驗證碼';

  @override
  String get option6DigitVerificationCode => '6位數字驗證碼';

  @override
  String get orContinueWith => '其他登入方式';

  @override
  String get outgoing => '主控';

  @override
  String get p2PDirect => 'P2P直連';

  @override
  String get parentFolder => '上一層資料夾';

  @override
  String get partialFileExpired => '暫存檔已過期';

  @override
  String get partnerDeviceId => '對方的裝置ID';

  @override
  String get password => '帳戶密碼';

  @override
  String get passwordLabel => '驗證密碼';

  @override
  String get passwordMatchesAccount => '密碼不可及用戶名稱或電郵地址相同';

  @override
  String get passwordMustBeBetween8And128Characters => '密碼須為8至128個字元';

  @override
  String passwordResetCooldown(Object remaining) {
    return '每24小時只能重設一次密碼，請在$remaining後再試';
  }

  @override
  String get passwordResetFailed => '密碼重設失敗';

  @override
  String get passwordResetLimit => '每24小時只能重設一次密碼，請稍後再試';

  @override
  String get passwordResetSuccess => '密碼已重設，請用新密碼登入';

  @override
  String get passwordsDoNotMatch => '兩次輸入的密碼不一致';

  @override
  String get passwordsDoNotMatchLabel => '兩次輸入的密碼不一致';

  @override
  String get pasteFilesInFinder => '在Finder貼上檔案';

  @override
  String get peerResponseTimeout => '等待受控端確認逾時';

  @override
  String get permanentlyDeleteAccount => '要永久刪除帳戶嗎？';

  @override
  String get physicalKeyboardShortcutsEnabled => '已開啟';

  @override
  String get pickExecutable => '此資料夾包含多個可執行檔，請選擇要啟動的程式';

  @override
  String get playHostAudio => '播放受控端聲音';

  @override
  String get playMicrophoneAudioOnHost => '在受控端播放咪高峰聲音';

  @override
  String get pleaseEnterAValidEmailAddress => '請輸入有效的電郵地址';

  @override
  String get pleaseEnterAValidUsername => '請輸入有效的用戶名稱';

  @override
  String get pleaseEnterThe6DigitAuthenticatorCode => '請輸入6位數動態驗證碼';

  @override
  String get pleaseLinkAnEmailAddressFirst => '請先綁定電郵地址';

  @override
  String portAccessPrompt(Object device, Object target) {
    return '裝置「$device」要求透過本機存取$target。';
  }

  @override
  String get portEnabled => '已啟用';

  @override
  String get portMapping => '連接埠映射';

  @override
  String get portMappingRequirements => '須建立已加密且允許控制的遙距連線才能啟用連接埠映射。';

  @override
  String get portMappingUnavailable => '受控端暫時無法啟用此連接埠映射。';

  @override
  String get portMappingUnsupported => '對方不支援連接埠映射，或目前的傳輸通道無法使用。';

  @override
  String get portPending => '等待確認';

  @override
  String get portRuleAlreadyExists => '此裝置已有規則使用這個本機連接埠。';

  @override
  String get powerCommandRateLimit => '電源操作過於頻繁，請等幾秒再試';

  @override
  String get powerRestart => '遙距重新啟動';

  @override
  String get powerTargetOffline => '目標電腦離線，無法關機或重新啟動';

  @override
  String get preferredDisplay => '首選顯示器';

  @override
  String get preparingFileTransfer => '正在準備檔案傳輸…';

  @override
  String get preparingRemoteConnection => '正在準備遙距連線…';

  @override
  String get preventSleepWhileStreaming => '串流時防止進入睡眠';

  @override
  String nativeDisplayResolution(
    Object width,
    Object height,
    Object refreshRate,
  ) {
    return '原生$width×$height @ $refreshRate Hz';
  }

  @override
  String get primary => ' （主要）';

  @override
  String get primaryDisplay => '主要顯示器';

  @override
  String get privacyScreen => '私隱螢幕';

  @override
  String get privacyScreenWallpaper => '私隱螢幕背景';

  @override
  String get probingForADirectConnection => '正在檢查能否直接連線';

  @override
  String get profileSecurity => '個人資料及安全';

  @override
  String get profileUpdated => '已更新個人資料';

  @override
  String get qr => ' - 掃碼';

  @override
  String get qrCodeExpired => '二維碼已失效';

  @override
  String get qrCodeExpiredLabel => '二維碼已過期，請在電腦版重新整理後再掃描';

  @override
  String get qrCodeSignIn => '掃碼登入';

  @override
  String get qrCodeSignatureCheckFailed => '二維碼簽署驗證失敗';

  @override
  String get qrSignInFailedRefreshTheCode => '掃碼登入失敗，請重新整理二維碼';

  @override
  String get qrSignInHint => '請確認登入同一帳戶的手機或平板電腦已開啟Osmium且在線。';

  @override
  String get qrSignInLocked => '帳戶已鎖定，無法授權掃碼登入';

  @override
  String get quality => '畫質';

  @override
  String get quickLaunch => '快速啟動';

  @override
  String get quickLaunchFailed => '啟動失敗，請檢查網絡及目標電腦的狀態後再試';

  @override
  String get quickLaunchIsDisabledOnTheTargetComputer => '目標電腦尚未開啟快速啟動';

  @override
  String get quickLaunchNoDevices =>
      '目前沒有已開啟快速啟動的同一帳戶在線電腦。請開啟上方的「允許快速啟動程式」，或在其他電腦的設定中開啟。';

  @override
  String get quickLaunchSignIn => '請先登入同一帳戶，再使用快速啟動';

  @override
  String get reEnterPassword => '請再次輸入密碼';

  @override
  String get received => '已接收';

  @override
  String receivedFilesCount(Object count) {
    return '已接收$count個檔案';
  }

  @override
  String get receiverFailedToSaveFile => '接收端無法儲存檔案';

  @override
  String get recentConnections => '最近連線';

  @override
  String recommendedBitrate(Object mbps) {
    return '建議$mbps Mbps';
  }

  @override
  String reconnectCooldown(Object seconds) {
    return '操作過於頻繁，請等候$seconds秒再試';
  }

  @override
  String get reconnectDevice => '重新連接裝置';

  @override
  String get recoveryEmail => '備用電郵';

  @override
  String get recoveryEmailChangeLimit => '每24小時只可更改一次備用電郵';

  @override
  String get recoveryEmailCode => '備用電郵驗證碼';

  @override
  String get recoveryEmailMustDifferFromPrimaryEmail => '備用電郵不可與主要電郵相同';

  @override
  String recoveryEmailRetry(Object remaining) {
    return '請在$remaining後再更改備用電郵';
  }

  @override
  String get reduceProbeTrafficHint => '路由器容易斷線或卡頓時開啟，以減少同時進行的P2P探測。';

  @override
  String get refresh => '重新整理';

  @override
  String get refreshCode => '更新驗證碼';

  @override
  String get refreshDevicesAfterFailure => '操作失敗。請重新整理裝置清單後再試。';

  @override
  String get refreshFolder => '重新整理資料夾';

  @override
  String get refreshLabel => '更新二維碼';

  @override
  String get refreshRemoteFolderHint => '遙距資料夾已更改或清單無效，請重新整理';

  @override
  String get refreshingSignInState => '正在更新登入狀態';

  @override
  String get registerSignIn => '完成註冊並登入';

  @override
  String get relay => '中繼';

  @override
  String relayQueuePosition(Object position, Object total) {
    return '中繼已滿載，排第$position位，共$total人';
  }

  @override
  String get releaseMouse => '釋放滑鼠';

  @override
  String get rememberRemoteAccessPermission => '記住遙距控制授權';

  @override
  String get remoteAccessUnavailableCheckAgain => '遙距控制暫時無法使用，請重新檢查。';

  @override
  String get remoteAssist => '遙距協助';

  @override
  String get remoteClipboardUnchanged => '未傳送至遙距剪貼板';

  @override
  String remoteCommandSent(Object command) {
    return '已傳送$command指令';
  }

  @override
  String get remoteControl => '遙距控制';

  @override
  String get remoteControlBlacklist => '遙距控制封鎖清單';

  @override
  String get remoteControlDisabled => '目標電腦尚未允許遙距控制';

  @override
  String get remoteDevice => '遙距裝置';

  @override
  String get remoteDirectoryMissing => '目標電腦上沒有此資料夾，請檢查路徑';

  @override
  String get remoteFileLimitReached => '遙距檔案清單已達顯示上限';

  @override
  String get remoteHistoryPastYear => '近一年遙距控制記錄';

  @override
  String remotePermissionsRequired(Object count, Object permissions) {
    return '允許遙距連線（還需要$count項權限 - $permissions）';
  }

  @override
  String get remotePower => '遙距開關機';

  @override
  String get remotePowerActionFailed => '遙距電源操作失敗';

  @override
  String get remotePowerCanTBeAppliedToThisDevice => '無法對目前的裝置執行遙距電源操作';

  @override
  String get remotePowerDisabled => '目標電腦尚未開啟遙距開關機';

  @override
  String remotePowerFailure(Object reason) {
    return '遙距電源操作失敗（$reason）';
  }

  @override
  String get remotePowerLocked => '帳戶已鎖定，無法執行遙距電源操作';

  @override
  String get remotePowerSameAccount => '只支援對同一帳戶的電腦執行遙距電源操作';

  @override
  String get remotePowerSignIn => '請先登入同一帳戶，再執行遙距電源操作';

  @override
  String get remotePowerUnsupported => '目標裝置暫不支援遙距開關機，或尚未取得網絡卡MAC地址';

  @override
  String get remoteUpdate => '遙距更新';

  @override
  String get remoteUpdateBusy => '目標裝置使用中，請待裝置閒置後再試。';

  @override
  String get remoteUpdateCurrent => '目標裝置已是最新版本。';

  @override
  String get remoteUpdateFailed => '無法啟動遙距更新，請稍後再試。';

  @override
  String remoteUpdatePrompt(Object device) {
    return '要讓$device檢查並安裝最新版本嗎？更新期間裝置會暫時離線。';
  }

  @override
  String get remoteUpdateStarted => '目標裝置已開始更新。';

  @override
  String get remoteUpdateUnavailable => '目標裝置已離線或暫不支援遙距更新。';

  @override
  String get remoteUpdateUnconfirmed => '未收到目標裝置的回應，請稍後查看裝置狀態。';

  @override
  String get remoteUser => '遙距控制用戶';

  @override
  String get remoteWakeNotes => '遙距開機說明';

  @override
  String get removalFailed => '移除失敗';

  @override
  String get remove2Fa => '移除2FA';

  @override
  String get removeDevice => '移除裝置';

  @override
  String get removeFromBlocklist => '要從封鎖清單移除嗎？';

  @override
  String removeItemPrompt(Object name) {
    return '要移除「$name」嗎？';
  }

  @override
  String get removeQuickLaunchApp => '刪除快速啟動項目';

  @override
  String removeQuickLaunchPrompt(Object app) {
    return '確定要移除$app嗎？目標電腦上的程式檔案會保留。';
  }

  @override
  String get removeRecoveryEmail => '要移除備用電郵嗎？';

  @override
  String get rename => '重新命名';

  @override
  String get renameDevice => '裝置重新命名';

  @override
  String get renameFailed => '無法重新命名';

  @override
  String requestFailure(Object reason) {
    return '要求失敗（$reason）';
  }

  @override
  String get requestingCloudRelay => '正在申請雲端中繼';

  @override
  String get resend => '重新取得';

  @override
  String get resetPassword => '找回並重設密碼';

  @override
  String get resetPasswordLabel => '確認重設密碼';

  @override
  String get resetToBlack => '還原黑畫面';

  @override
  String get resetToStandardControllerLayout => '已還原標準手掣的預設配置';

  @override
  String get resolution => '解像度';

  @override
  String get resolutionLimitHint => '超過Linux解碼上限，請將總像素數降至16,777,216以內';

  @override
  String get restart => '重新啟動';

  @override
  String restartCommandSent(Object device, Object seconds) {
    return '已向「$device」傳送重新啟動指令，目標電腦將在約$seconds秒後重新啟動。';
  }

  @override
  String get restore => '還原';

  @override
  String get restoreAccessibilityHint => '自動鎖定螢幕暫時無法使用，請恢復Osmium的輔助使用權限。';

  @override
  String get restoreDefaults => '恢復預設配置';

  @override
  String get restoreHostSpeakers => '恢復受控端揚聲器音量';

  @override
  String get restoreTheDefaultLayout => '要還原預設配置嗎？';

  @override
  String resumeConnectionTo(Object target) {
    return '恢復上次中斷的連線 - $target';
  }

  @override
  String get resumeEnterCode => '請重新輸入遙距控制碼';

  @override
  String get resumeTransferFailed => '無法繼續上次的傳輸';

  @override
  String get reuseHostPermissions => '再次開啟遙距控制時優先使用現有權限';

  @override
  String get reverseControlPrompt => '無法連接正在控制本機的裝置，請先中斷目前的連線。';

  @override
  String get reverseScrollDirection => '反轉滑鼠滾輪方向';

  @override
  String get revoke => '還原';

  @override
  String get revokeLoginKey => '要撤銷登入密鑰嗎？';

  @override
  String get rightBumperRb => 'RB右肩鍵';

  @override
  String get rightStickClickR3 => 'R3按下右搖桿';

  @override
  String get rightStickXAxis => '右搖桿X軸';

  @override
  String get rightStickYAxis => '右搖桿Y軸';

  @override
  String get rightTriggerRt => 'RT右扳機鍵';

  @override
  String get sameAccount => '同一帳戶';

  @override
  String get sameAccountControlOnly => '只登入同一帳戶的裝置可操作目標電腦';

  @override
  String get saveLoginKey => '儲存登入密鑰';

  @override
  String get scanWithOsmiumMobileApp => '請使用手機版Osmium掃描二維碼';

  @override
  String get scannedCompleteVerificationOnPhone => '已掃描，請在手機上完成安全驗證';

  @override
  String get screenCaptureTimedOut => '螢幕擷取逾時。';

  @override
  String get screenLockFailed => '無法自動鎖定螢幕，請檢查Osmium的輔助使用權限。';

  @override
  String get screenLocked => '螢幕已鎖定';

  @override
  String get screenRecording => '螢幕錄製';

  @override
  String get screenRecordingPermissionHint => '請先在系統設定中授予Osmium螢幕錄製權限';

  @override
  String get screenRecordingSettingsHint =>
      '目前的Osmium副本尚未取得螢幕錄製權限。若已開啟「螢幕與系統音訊錄製」，請完全結束程式後重新開啟，或查看授權說明。';

  @override
  String get screenSharing => '螢幕共享';

  @override
  String get screenSharingCancelled => '已取消共享授權。按「允許遙距連線」即可重新申請。';

  @override
  String get screenSharingFailed => '無法共享螢幕，請檢查顯示器連線、螢幕錄製和輔助使用權限。';

  @override
  String get screenSharingStopped => '已停止螢幕共享，請檢查授權或重新開啟「允許遙距控制」。';

  @override
  String screenSharingWith(Object controller) {
    return '正在共享螢幕 - $controller';
  }

  @override
  String get secureAccountHint => '在「我的」綁定電郵地址並設定登入密碼後，即可使用遙距開關機。';

  @override
  String get securityCheckCancelled => '已取消人機驗證';

  @override
  String get securityVerification => '安全驗證';

  @override
  String get selectPc => '選擇電腦';

  @override
  String get sendClipboard => '傳送剪貼板內容';

  @override
  String get sendCodeAndContinue => '取得驗證碼並繼續';

  @override
  String get sendFile => '傳送檔案';

  @override
  String get sendInvite => '傳送邀請';

  @override
  String get sent => '已傳送';

  @override
  String get sentToRemoteClipboard => '已傳送至遙距剪貼板';

  @override
  String get serverUnreachableTitle => '無法連接伺服器';

  @override
  String get serviceTemporarilyUnavailable => '服務暫時無法使用，請稍後再試';

  @override
  String get sessionAccount => '登入及帳戶';

  @override
  String get sessionActionsPaused => '本機正被控制，遙距操作已暫停';

  @override
  String sessionConnected(Object device) {
    return '已連線 - $device';
  }

  @override
  String get sessionEncryptionMismatch => '加密設定不一致，主機和主控端必須同時開啟或關閉加密傳輸';

  @override
  String get sessionEnded => '工作階段已結束';

  @override
  String get sessionExpiredPleaseSignInAgain => '登入狀態已失效，請重新登入';

  @override
  String get sessionExpiredPleaseTryAgain => '驗證已過期，請再試';

  @override
  String get sessionLoadFailed => '遙距控制視窗無法取得連線資料，請關閉後重新連線。';

  @override
  String get sessionNoLongerActive => '遙距控制已結束或控制方已更改，請查看目前的工作階段。';

  @override
  String get sessionResponseTimeout => '未收到操作結果，請確認目前的工作階段狀態。';

  @override
  String get sessionStartUnavailable => '本機目前無法發起遙距控制';

  @override
  String get sessionWindowAlreadyOpen => '此裝置的遙距控制視窗已開啟';

  @override
  String get setEmail => '設定電郵地址';

  @override
  String get setPassword => '設定密碼';

  @override
  String get setRecoveryEmail => '設定備用電郵';

  @override
  String get setUpTwoStepVerification => '設定兩步驗證';

  @override
  String get settings => '設定';

  @override
  String shareDeviceCredentials(Object deviceId, Object accessCode) {
    return 'Osmium裝置ID：$deviceId - 遙距控制碼：$accessCode';
  }

  @override
  String get sharedFoldersHint =>
      '同一帳戶的裝置可在系統權限允許的範圍內瀏覽、上載和下載檔案。手動開啟後，即使關閉遙距控制也可傳輸檔案。關閉此選項會中斷現有的獨立檔案連線並禁止新連線。';

  @override
  String sharedLayoutDescription(Object layout) {
    return '對方向你分享了按鍵配置「$layout」。';
  }

  @override
  String get sharingThisPc => '本機受控中';

  @override
  String get showCode => '顯示驗證碼';

  @override
  String get showMenuBarIcon => '在選單列顯示圖標';

  @override
  String get showNotificationOnConnection => '連線時顯示系統通知';

  @override
  String get showPerformanceHudByDefault => '預設顯示效能監察浮動視窗';

  @override
  String get showPerformanceStats => '顯示效能統計';

  @override
  String get showSameAccountDevicesInSidebar => '在側欄顯示同一帳戶的裝置';

  @override
  String showSidebarItem(Object item) {
    return '$item在側欄顯示';
  }

  @override
  String get showThisDeviceInSidebar => '在側欄顯示本機';

  @override
  String get shutDown => '關機';

  @override
  String get shutDownLabel => '遙距關機';

  @override
  String shutdownCommandSent(Object device, Object seconds) {
    return '已向「$device」傳送關機指令，目標電腦將在約$seconds秒後關機。';
  }

  @override
  String get sidebar => '在側欄顯示';

  @override
  String get signIn => '前往登入';

  @override
  String get signInCancelled => '已取消這次掃碼登入';

  @override
  String get signInFailed => '登入失敗';

  @override
  String get signInLabel => '登入現有帳戶';

  @override
  String get signInMethodAlreadyLinked => '目前的帳戶已綁定此平台';

  @override
  String get signInMethodUnavailable => '目前不支援此登入方式，請稍後再試或使用電郵登入';

  @override
  String get signInNow => '立即登入';

  @override
  String get signInRequired => '請先登入帳戶';

  @override
  String get signInToInitiateRemoteControl => '請先登入再開始遙距控制';

  @override
  String get signInToTheSameAccountToEnable => '請先登入同一帳戶，再開啟檔案傳輸';

  @override
  String get signInToTheSameAccountToUse => '須登入同一帳戶才能使用無線延伸顯示器';

  @override
  String get signInToUseWirelessDisplays => '請先登入帳戶，再使用無線延伸顯示器';

  @override
  String get signInToYourOsmiumAccountFirst => '請先登入Osmium帳戶';

  @override
  String get signInWasNotCompletedPleaseTryAgain => '登入授權未完成，請再試';

  @override
  String get signInWithLoginKey => '使用登入密鑰登入';

  @override
  String get signInWithTheSameAccountOnMobile =>
      '請在30天內以同一帳戶開啟手機版的「我的 - 按鍵配置工坊 - 收件匣」或Windows版的「按鍵配置範本 - 管理範本 - 收件匣」。檢查按鍵後，點選「確認接收」。';

  @override
  String get signOut => '登出';

  @override
  String get signOutLabel => '登出裝置';

  @override
  String get signOutOfThisAccount => '要登出目前的帳戶嗎？';

  @override
  String signOutPrompt(Object account) {
    return '要登出「$account」嗎？';
  }

  @override
  String get signalingDisconnectedPleaseTryAgain => '伺服器連線已中斷，請再試。';

  @override
  String get signalingIsnTAvailableTryAgainShortly => '暫時無法連接伺服器，請稍後再試。';

  @override
  String get signalingServer => '信令伺服器';

  @override
  String get signalingServerDisconnected => '未連接伺服器';

  @override
  String get signalingUnavailable => '無法連接伺服器，請檢查網絡後再試。';

  @override
  String get signalingUnavailableTryAgain => '無法連接伺服器，請再試。';

  @override
  String get signedInAccountDevices => '已登入同一帳戶的裝置';

  @override
  String get signingIn => '正在登入…';

  @override
  String get softwareEncoding => '軟件編碼';

  @override
  String get softwareUpdate => '軟件更新';

  @override
  String get sourceFileChanged => '來源檔案已更改';

  @override
  String get sourceFileChangedRefreshAndTryAgain => '來源檔案已更改，請重新整理後再試';

  @override
  String get standaloneFileTransfer => '獨立檔案傳輸';

  @override
  String get standaloneTransfersRequireTheSameAccount => '獨立檔案傳輸只支援同一帳戶的裝置';

  @override
  String get standardMode => '標準';

  @override
  String startFolder(Object path) {
    return '起始資料夾：$path';
  }

  @override
  String get startRemoteAssist => '開始遙距協助';

  @override
  String get startRemoteControl => '開始遙距控制';

  @override
  String get startViewing => '開始觀看';

  @override
  String get startingHardwareLowLatencyDecoding => '正在啟動硬件低延遲解碼';

  @override
  String get startingVideoDecoder => '正在啟動視像解碼';

  @override
  String stepProgress(Object current, Object total) {
    return '步驟$current / $total';
  }

  @override
  String get streamAuthenticationFailed => '串流驗證失敗';

  @override
  String streamStats(Object lossPercent, Object decodeMillis) {
    return '封包遺失$lossPercent% - 解碼$decodeMillis ms';
  }

  @override
  String get streamSystemAudio => '傳送系統聲音';

  @override
  String get streamWindowMode => '串流視窗模式';

  @override
  String get stunPort => 'STUN連接埠';

  @override
  String get swapABAndXYFaceButtons => '交換遊戲手掣的A/B及X/Y鍵';

  @override
  String get smartMouseMode => '智能滑鼠';

  @override
  String get swapMouseButtons => '交換滑鼠左右鍵';

  @override
  String switchingDisplay(Object display) {
    return '正在切換至顯示器$display';
  }

  @override
  String get syncThisClipboard => '允許同步本機剪貼板';

  @override
  String get syncingClipboard => '正在同步剪貼板';

  @override
  String get systemScreenPickerHint => '請在系統對話框選擇要共享的螢幕。';

  @override
  String get systemService => '無人值守系統服務';

  @override
  String get systemServiceActionFailed => '無法更新系統服務';

  @override
  String get systemServiceActive => '已安裝';

  @override
  String get systemServiceCredentialHint => '請先登入帳戶或啟用固定安全碼，才能在開機登入前連線';

  @override
  String get systemServiceDescription =>
      '開機或登出後，Osmium會在背景執行，可遙距連線至macOS登入畫面。若已啟用FileVault，須先解鎖磁碟。';

  @override
  String get systemServiceInactive => '未安裝';

  @override
  String get systemServiceInstall => '安裝';

  @override
  String get systemServiceInstalledToast => '已安裝系統服務';

  @override
  String get systemServiceMoveToApplications => '請先將Osmium移至「應用程式」資料夾';

  @override
  String get systemServiceNeedsRepair => '需要修復';

  @override
  String get systemServiceNeedsRepairHint => '服務路徑跟目前的應用程式不符，需要修復';

  @override
  String get systemServiceReinstall => '重新安裝';

  @override
  String get systemServiceRepair => '修復';

  @override
  String get systemServiceUninstall => '解除安裝';

  @override
  String get systemServiceUninstallMessage => '解除安裝後，將無法在macOS開機登入前遙距連線至本機';

  @override
  String get systemServiceUninstallTitle => '要解除安裝系統服務嗎？';

  @override
  String get systemServiceUninstalledToast => '已解除安裝系統服務';

  @override
  String get systemSettings => '系統設定';

  @override
  String get targetAddress => '目標地址';

  @override
  String get targetAlreadyControlled => '目標裝置正由其他裝置遙距控制';

  @override
  String get targetComputerDoesNotBelongToYourAccount => '目標裝置不屬於目前登入的帳戶，無法操作';

  @override
  String get targetComputerIsCurrentlyOffline => '目標電腦目前離線，無法檢查及啟動程式';

  @override
  String get targetConnectionTimeout => '連線逾時，請確認目標裝置在線';

  @override
  String get targetDeviceHasDisabledRemoteControl => '目標裝置已關閉遙距控制';

  @override
  String get targetOffline => '目標裝置已離線';

  @override
  String get targetPort => '目標連接埠';

  @override
  String get targetSessionBusy => '目標電腦正在進行其他遙距連線，請稍後再試';

  @override
  String get taskManager => '工作管理員';

  @override
  String get temporaryCode => '以臨時驗證碼直接連線';

  @override
  String get temporaryCodeRefreshPolicy => '臨時碼更新方式';

  @override
  String terminalAccessPrompt(Object device) {
    return '裝置$device要求開啟本機終端機。允許後，對方可使用本機用戶的權限執行命令。';
  }

  @override
  String get theAccountIsLockedUnlockItFirst => '帳戶已鎖定，請先解除鎖定';

  @override
  String get theCodeExpiredRequestANewOne => '驗證碼已過期，請重新索取';

  @override
  String get theDeviceDidNotAcceptTheFileChannel => '目標裝置未接受檔案傳輸通道';

  @override
  String get theDeviceIsBusyWithAnotherFile => '目標裝置正在處理其他檔案';

  @override
  String get theHostDeclinedTheConnection => '目標主機拒絕連線';

  @override
  String get theHostRefusedTheTransfer => '主機拒絕接收';

  @override
  String get theMailServerTimedOutTryAgainLater => '郵件伺服器回應逾時，請稍後再試';

  @override
  String get theOtherSideDeclinedThisConnection => '對方已拒絕本次連線';

  @override
  String get theQrCodeChangedPleaseScanAgain => '二維碼狀態已更改，請重新掃描';

  @override
  String get theRemoteDeviceDeclinedThisMapping => '受控端已拒絕此連接埠映射。';

  @override
  String get theTargetDeviceDidNotAuthorizeThisAction => '目標裝置未授權此操作';

  @override
  String get theTargetDeviceIsCurrentlyOffline => '目標裝置目前離線';

  @override
  String get themeColorReset => '恢復預設';

  @override
  String get thirdPartySignInAccounts => '第三方平台綁定';

  @override
  String get thirdPartySignInIsTemporarilyUnavailable => '暫時無法取得第三方登入方式';

  @override
  String get thisActionCannotBeUndone => '此操作無法復原。';

  @override
  String get thisAppIsLocatedOnTheCurrentComputer =>
      '此程式位於本機，無法對本機發起遙距控制。可在登入同一帳戶的手機或其他電腦上點選此圖標遙距啟動，或直接在本機開啟。';

  @override
  String get thisDevice => '此裝置';

  @override
  String get thisDeviceCannotHandleTheFilePath => '目標裝置無法處理此檔案路徑';

  @override
  String thisDeviceDetails(Object name, Object deviceId) {
    return '$name - $deviceId - 本機';
  }

  @override
  String get thisDeviceDoesNotSupportWirelessDisplays => '目標裝置不支援無線延伸顯示器';

  @override
  String get thisDeviceHasNoMappings => '此裝置尚未設定連接埠映射。';

  @override
  String thisDeviceLabel(Object device) {
    return '$device（本機）';
  }

  @override
  String get thisEmailAddressIsAlreadyRegistered => '此電郵地址已註冊';

  @override
  String get thisEmailIsAlreadyInUse => '此電郵地址已有人使用';

  @override
  String get thisPcRemotePower => '本機遙距開關機';

  @override
  String get thisServerDoesnTAcceptSignUpsYet => '此伺服器尚未開放註冊';

  @override
  String get thisServerHasnTConfiguredEmailDeliveryYet => '伺服器尚未設定驗證碼電郵服務';

  @override
  String get thisSignInRequestWasCancelled => '此登入要求已取消';

  @override
  String timeoutCountdown(Object seconds) {
    return '逾時前尚餘$seconds秒';
  }

  @override
  String get todaysRegistrationLimitHasBeenReached => '今日註冊人數已達上限';

  @override
  String get toggleConfirmationPrompt => '切換連接確認視窗';

  @override
  String get tooManyAttemptsTryAgainLater => '操作過於頻繁，請稍後再試';

  @override
  String get tooManyIncorrectAttemptsTryAgainLater => '電郵地址輸入錯誤次數過多，請稍後再試';

  @override
  String get tooManyIncorrectCodesRequestANewOne => '驗證碼錯誤次數過多，請重新索取';

  @override
  String get tooManyItemsInFolder => '資料夾包含過多項目';

  @override
  String get tooManyRequestsPleaseTryAgainShortly => '請求過於頻繁，請稍後再試';

  @override
  String get tools => '工具';

  @override
  String get transferFailed => '傳輸失敗';

  @override
  String get transferTimedOut => '傳輸逾時';

  @override
  String get transferringClipboardFiles => '正在傳輸剪貼板中的檔案';

  @override
  String get turnOffEndToEndEncryption => '要關閉端對端加密嗎？';

  @override
  String get turnOffMicrophone => '關閉咪高峰';

  @override
  String get turnOffTwoStepVerification => '要關閉兩步驗證嗎？';

  @override
  String get twoFactorAuthentication2Fa => '兩步驗證（2FA）';

  @override
  String get unableToOpenTheDownloadLink => '無法開啟下載連結';

  @override
  String get unexpectedVerificationDomain => '驗證地址的網域名稱異常，已拒絕要求';

  @override
  String get unknown => '未知';

  @override
  String get unknownLocation => '位置不明';

  @override
  String get unlink => '解除綁定';

  @override
  String unlinkAccountPrompt(Object provider) {
    return '要解除$provider的綁定嗎？';
  }

  @override
  String get unlock => '解除鎖定';

  @override
  String get unlockAccount => '解除帳戶鎖定';

  @override
  String get unlockUltraBitrate => '解鎖超高位元率上限';

  @override
  String get unmute => '取消靜音';

  @override
  String get unsafeDestinationVolume => '目標磁碟不支援安全儲存檔案，請另選磁碟';

  @override
  String get unsafeFileDestination => '本機磁碟不支援安全儲存檔案，請另選磁碟';

  @override
  String get unsupportedEncoderConfig => '受控端不支援目前的編碼設定';

  @override
  String get unsupportedSignInMethod => '不支援此登入方式';

  @override
  String get up => '上一層';

  @override
  String get upToDate => '已是最新版本';

  @override
  String get update => '更新';

  @override
  String get upload => '上載';

  @override
  String get uploadComplete => '上載完成';

  @override
  String get uploadIncomplete => '上載未完成';

  @override
  String get useAsExtendedDisplay => '作為延伸顯示器';

  @override
  String get useEvenDimensionsSuchAs19201080 => '請輸入寬高均為偶數的有效解像度，例如1920×1080';

  @override
  String get username => '用戶名稱';

  @override
  String get verification => '電郵驗證';

  @override
  String verificationCodeSentTo(Object email) {
    return '請輸入$email的6位數驗證碼。';
  }

  @override
  String get verificationEmailFailed => '無法寄送驗證碼，請稍後再試';

  @override
  String get mailRejected => '收件伺服器拒收電郵，請核對地址或改用其他驗證方式。';

  @override
  String get errorCodeReference => '錯誤碼對照表';

  @override
  String get errorCodeReferenceOpen => '查看對照表';

  @override
  String get errorCodeReferenceUnavailable => '無法讀取本機錯誤碼對照表。';

  @override
  String get verificationExpired => '驗證已失效';

  @override
  String get verificationExpiredPleaseTryAgain => '驗證已失效，請再試';

  @override
  String get verificationFailed => '驗證失敗';

  @override
  String get verificationLabel => '驗證方式：';

  @override
  String get verificationRateLimit => '驗證碼發送次數過多，請稍後再試';

  @override
  String get verifySignIn => '驗證並登入';

  @override
  String get verifyingTheSecurityKey => '正在驗證保安密鑰';

  @override
  String get version => '軟件版本';

  @override
  String get video => '畫面';

  @override
  String get videoBitrate => '視像位元率';

  @override
  String get videoChangesHint => '可調整畫質、幀率和編碼設定，下次連線時生效。存取權限和安全設定仍須在中斷連線後才能修改。';

  @override
  String get videoCodec => '視像編碼格式';

  @override
  String get viewBack => 'View檢視鍵';

  @override
  String get viewOnly => '只供檢視';

  @override
  String get viewOnlyLabel => '只供觀看';

  @override
  String get viewOnlyMode => '觀看模式';

  @override
  String get viewOnlyReconnectForInput => '只供查看（要求輸入須重新連線）';

  @override
  String get viewRequest => '收到觀看要求';

  @override
  String get viewThisScreen => '觀看本機螢幕';

  @override
  String get virtualAudioAttachFailed => '無法掛接受控端的虛擬音訊裝置，請再試';

  @override
  String get virtualDisplayCreationFailed => '主機無法建立虛擬延伸顯示器，請再試';

  @override
  String virtualDisplayDetails(
    Object width,
    Object height,
    Object refreshRate,
    Object index,
    Object suffix,
  ) {
    return '$width × $height - $refreshRate Hz - 虛擬螢幕#$index$suffix';
  }

  @override
  String get virtualDisplayRequirements => '主機尚未安裝虛擬延伸顯示器驅動程式，或未授予螢幕錄製權限';

  @override
  String get virtualDisplaysRequireMacos123OrLater =>
      '目前的macOS版本不支援虛擬延伸顯示器（需要macOS 12.3以上）';

  @override
  String get visualControllerMapperLiveTester => '圖像化按鍵映射及即時測試';

  @override
  String waitSeconds(Object seconds) {
    return '請等候$seconds秒';
  }

  @override
  String get waitingForBrowserAuthorization => '等待瀏覽器授權';

  @override
  String get waitingForRelayPeer => '正在等候對方連接中繼';

  @override
  String get waitingForSystemPermission => '正在等待系統授權…';

  @override
  String get waitingForTheOtherDeviceToPaste => '等待對方貼上檔案';

  @override
  String wakeAlreadyOnline(Object device) {
    return '「$device」已在線，無需喚醒。';
  }

  @override
  String get wakeOnLanRequirements => '網絡喚醒需要有線網絡，並須在macOS系統設定中開啟「喚醒以供網絡取用」。';

  @override
  String get wakeUpWol => '遙距開機';

  @override
  String wakeViaLan(Object device) {
    return '已透過本機區域網絡向「$device」傳送喚醒訊號。若雙方不在同一Wi-Fi或區域網絡，須由目標區域網絡內登入同一帳戶的在線電腦協助喚醒。';
  }

  @override
  String wakeViaPeers(Object device, Object count) {
    return '已透過本機區域網絡和$count部在線裝置向「$device」傳送喚醒訊號，請等候15至60秒。';
  }

  @override
  String get waylandPortalHint => '無法開啟Wayland螢幕共享。請檢查目前桌面的遙距控制入口後再試。';

  @override
  String get dismissForSession => '今次不再提示';

  @override
  String get showNetworkQualityWarnings => '顯示網絡質素警告';

  @override
  String get weakNetworkNotice => '網絡不穩定，畫面和操作可能延遲';

  @override
  String get wechat => ' - 微信';

  @override
  String get wechatLabel => 'WeChat';

  @override
  String get window => '視窗';

  @override
  String windowsFrameRateLimit(Object requested, Object limit) {
    return '串流幀率設為每秒$requested幀，超過Windows受控端每秒$limit幀的上限。';
  }

  @override
  String get wirelessDisplayEligibility => '只支援將同一帳戶的手機、平板電腦或macOS裝置作為無線延伸顯示器';

  @override
  String get wirelessDisplayInvitation => '收到無線延伸螢幕邀請';

  @override
  String wirelessDisplayInvite(Object device, Object deviceId) {
    return '同一帳戶的裝置「$device」（$deviceId）邀請這部Mac作為無線延伸顯示器。\n\n接受後會以全螢幕或視窗顯示該裝置的延伸桌面。是否允許？';
  }

  @override
  String wirelessDisplayLimit(Object limit) {
    return '已達無線延伸螢幕上限（$limit部）';
  }

  @override
  String get wirelessDisplayLimitHint => '將同一帳戶的手機或平板電腦用作本機無線延伸螢幕（最多8部）';

  @override
  String get wirelessExtendedDisplayConnected => '已連接無線延伸顯示器';

  @override
  String get wirelessExtendedDisplays => '無線延伸顯示器';

  @override
  String get working => '處理中…';

  @override
  String get youAcceptedThisLayout => '你已接收這份配置。';

  @override
  String get youCanTStartARemoteSessionOnThisDevice => '無法對目前的裝置發起遙距控制';

  @override
  String get yourSignInCredentialsExpired => '登入憑據已失效';

  @override
  String get hostDisplaySettings => '受控端Windows顯示設定';

  @override
  String get hostDisplayScale => '系統縮放比例';

  @override
  String get hostDisplayRefreshRate => '顯示器刷新率';

  @override
  String get hostDisplayOrientation => '受控端顯示方向';

  @override
  String get hostDisplayHdr => '系統HDR';

  @override
  String get hostDisplayUpdated => '已更新受控端顯示設定';

  @override
  String get hostDisplayFailed => '無法更改受控端顯示設定';

  @override
  String get rotateDefault => '預設方向';

  @override
  String get rotateClockwise => '順時針90°';

  @override
  String get rotateHalfTurn => '旋轉180°';

  @override
  String get rotateCounterclockwise => '逆時針90°';

  @override
  String get sessionVirtualDisplay => '虛擬螢幕';

  @override
  String get createVirtualDisplay => '建立虛擬螢幕';

  @override
  String get configureVirtualDisplay => '調整虛擬螢幕';

  @override
  String get removeVirtualDisplay => '關閉虛擬螢幕';

  @override
  String get virtualDisplayWidth => '寬度（像素）';

  @override
  String get virtualDisplayHeight => '高度（像素）';

  @override
  String get virtualDisplayRefresh => '刷新率（Hz）';

  @override
  String get virtualDisplayLimits => '最高3840×2160、240 Hz。實際串流效果取決於受控端效能和連線狀況。';

  @override
  String get virtualDisplayAdjustHint =>
      '調整時會重新連接虛擬螢幕，Windows可能會將開啟中的應用程式移到其他螢幕。';

  @override
  String get virtualDisplayInvalidMode =>
      '寬高都必須是至少320像素的偶數，長邊最多3840像素，短邊最多2160像素。刷新率須為30至240 Hz的整數。';

  @override
  String get virtualDisplayDriverRequired =>
      '請先在受控Windows裝置的設定中安裝虛擬延伸顯示器驅動程式，再再試';

  @override
  String get virtualDisplayApplying => '正在設定虛擬螢幕…';

  @override
  String get virtualDisplayRemoving => '正在關閉虛擬螢幕…';

  @override
  String virtualDisplayReady(Object width, Object height, Object refreshRate) {
    return '虛擬螢幕已就緒，$width×$height，$refreshRate Hz';
  }

  @override
  String get virtualDisplayRemoved => '已關閉虛擬螢幕';

  @override
  String get virtualDisplayFailed => '受控裝置無法套用虛擬螢幕的更改';

  @override
  String get virtualDisplayStreamFailed => '無法開始串流虛擬螢幕，已切回其他顯示器';

  @override
  String get virtualDisplayRestricted => '兩部裝置須登入同一帳戶，且受控Windows裝置已解鎖，才能操作虛擬螢幕';

  @override
  String get virtualDisplayTimedOut => '受控裝置尚未確認虛擬螢幕的更改，請先查看顯示器清單再再試';

  @override
  String get mainBackground => '主視窗背景圖片';

  @override
  String get chooseBackground => '選取圖片';

  @override
  String get changeBackground => '更換圖片';

  @override
  String get backgroundFile => '選取本機圖片';

  @override
  String get backgroundUrl => '使用圖片連結';

  @override
  String get backgroundUrlHint => '輸入以https://或http://開頭的圖片直接連結';

  @override
  String get backgroundRemove => '移除';

  @override
  String get backgroundError => '無法載入背景圖片，請檢查圖片或連結。檔案不得超過64 MB';

  @override
  String get backgroundDeleteError => '無法刪除背景圖片副本，請檢查檔案權限後再試';

  @override
  String get backgroundAccent => '自動從背景圖片取色';

  @override
  String get backgroundAccentNeutral => '無法擷取明顯的顏色，已保留原主題色';

  @override
  String get accentColor => '主題色';

  @override
  String get accentReset => '恢復預設';

  @override
  String get accentPresets => '預設顏色';

  @override
  String get accentHex => '十六進制色碼';

  @override
  String get shellAssistance => 'Shell協助';

  @override
  String shellWindowTitle(Object device) {
    return '遙距Shell - $device';
  }

  @override
  String get shellWaitingForApproval => '正在等待受控端確認遙距Shell要求…';

  @override
  String shellConnected(Object device) {
    return '遙距 - $device';
  }

  @override
  String get shellDisconnected => '遙距Shell已中斷連線';

  @override
  String get shellConnectionFailed => '無法開啟遙距Shell';

  @override
  String get shellTerminalLabel => '遙距終端機';

  @override
  String get shellErrorSessionEnded => '遙距連線階段已結束';

  @override
  String get shellErrorUnavailable => '對方不支援Shell協助，或傳輸通道無法使用';

  @override
  String get shellErrorDenied => '受控端已拒絕Shell協助';

  @override
  String get shellErrorBusy => '受控端暫時無法接受Shell協助';

  @override
  String get shellErrorApprovalTimeout => '等待受控端確認逾時';

  @override
  String get shellCredentials => 'Shell登入憑據';

  @override
  String get shellManageCredentials => '管理';

  @override
  String get shellDeleteSelectedCredential => '刪除所選存檔';

  @override
  String get shellSelectedCredentialDeleted => '已刪除所選存檔';

  @override
  String get shellCredentialDeleteFailed => '刪除失敗';

  @override
  String get shellCloudCredential => '雲端';

  @override
  String get shellLocalCredential => '本機';

  @override
  String get shellCloudLoadFailed => '無法載入雲端存檔';

  @override
  String get shellNoCredentials => '暫無存檔';

  @override
  String get actionClose => '關閉';

  @override
  String get layoutsTitle => '按鍵配置範本';

  @override
  String get layoutsManage => '管理範本';

  @override
  String get layoutsMy => '我的範本';

  @override
  String get layoutsInbox => '收件匣';

  @override
  String get layoutsMarket => '範本商店';

  @override
  String get layoutsMine => '發佈記錄';

  @override
  String get layoutsGame => '搜尋遊戲';

  @override
  String get layoutsAllGames => '所有遊戲';

  @override
  String get layoutsSearch => '搜尋名稱或ID';

  @override
  String get layoutsSearchButton => '搜尋';

  @override
  String get layoutsName => '範本名稱';

  @override
  String get layoutsSelectButton => '選取按鍵';

  @override
  String layoutsButtonChoice(Object index, Object label) {
    return '$index - $label';
  }

  @override
  String get layoutsButtonName => '按鍵名稱';

  @override
  String get layoutsButtonNameInvalid => '按鍵名稱須為1至32個字元。';

  @override
  String get layoutsButtonTextRejected => '按鍵文字未通過審核，請修改後再試。';

  @override
  String get layoutsBack => '返回清單';

  @override
  String get layoutsDelete => '刪除範本';

  @override
  String get layoutsDeletePrompt => '要從帳戶刪除此範本嗎？';

  @override
  String get layoutsPublished => '已發佈';

  @override
  String get layoutsRejected => '未通過審核';

  @override
  String get layoutsIconPending => '圖標審核中，通過後會自動發布。';

  @override
  String get layoutsIconUnavailable => '暫時無法審核圖標，請稍後重新提交。';

  @override
  String get layoutsIconUpdateRejected => '新圖標未通過審核，已保留原本的配置。';

  @override
  String get layoutsDeleteListing => '刪除已發佈項目';

  @override
  String get layoutsDeleteListingPrompt => '要刪除已提交的公開配置嗎？';

  @override
  String get layoutsListingDeleted => '已刪除公開配置。';

  @override
  String get layoutsAccept => '確認接收';

  @override
  String get layoutsAcceptPrompt => '要接收此按鍵配置並加入「我的範本」嗎？';

  @override
  String get layoutsAdd => '加入我的範本';

  @override
  String get layoutsImported => '已加入「我的範本」。';

  @override
  String get layoutsEmpty => '找不到符合條件的範本';

  @override
  String get layoutsConflict => '範本已更改，請重新整理後再試。';

  @override
  String layoutsIdentifier(Object id) {
    return '範本ID - $id';
  }

  @override
  String layoutsEngagement(Object game, Object uses, Object shares) {
    return '$game - $uses人使用 - $shares人已接收';
  }

  @override
  String zeroOrRange(Object min, Object max) {
    return '請輸入0或$min至$max。';
  }

  @override
  String get lockPinMenu => '鎖定畫面PIN碼…';

  @override
  String get lockPinTitle => 'Windows鎖定畫面PIN碼';

  @override
  String get lockPinPausedHint => '上次自動解鎖未完成，已暫停自動填入。重新儲存PIN碼後即可恢復。';

  @override
  String get lockPinSavedHint => '已加密儲存此裝置的Windows鎖定畫面PIN碼，鎖定時會自動填入。';

  @override
  String get lockPinEmptyHint => '只加密儲存於本機鑰匙圈，連接已鎖定的同一帳戶Windows裝置時用於自動解鎖。';

  @override
  String get lockPinPlaceholder => '輸入4至127位數的PIN碼';

  @override
  String get lockPinInvalid => '請輸入4至127位純數字PIN碼';

  @override
  String get lockPinRemoved => '已刪除此裝置的鎖定畫面PIN碼';

  @override
  String get lockPinSaved => '已儲存此裝置的鎖定畫面PIN碼';

  @override
  String get lockPinKeychainError => '無法存取本機鑰匙圈來儲存鎖定畫面PIN碼';

  @override
  String get lockPinOpenInputFailed => '無法叫出Windows鎖定畫面的PIN碼輸入欄，請手動解鎖';

  @override
  String get lockPinAutofillFailed => '無法自動填入鎖定畫面PIN碼，請手動輸入';

  @override
  String get lockPinAutofillPausedNotice =>
      '上次自動解鎖未完成，已暫停自動填入鎖定畫面PIN碼，重新儲存後即可恢復';

  @override
  String get lockPinStateUpdateFailed => '無法更新本機鎖定畫面PIN碼狀態';

  @override
  String get yuv444FallbackSuffix => ' （已改用4:2:0）';

  @override
  String get yuv444FallbackToast => '目前的解碼器不支援YUV 4:4:4，已自動改用YUV 4:2:0';

  @override
  String get yuv444Hint => '保留完整色度細節，讓文字及程式碼更清晰。需要較高的位元率，解碼器不支援時會自動改用4:2:0';

  @override
  String get outputVolume => '輸出音量';

  @override
  String nativeResolutionOption(Object width, Object height) {
    return '$width × $height（原生）';
  }

  @override
  String nativeFpsOption(Object fps) {
    return '$fps FPS（原生）';
  }

  @override
  String confirmTargetAction(Object action, Object target) {
    return '$action「$target」？';
  }

  @override
  String get listSeparator => '、';

  @override
  String get loginLinkConfirm => '要透過瀏覽器中的登入連結登入嗎？';

  @override
  String get uiQrExternal => '外部二維碼登入';

  @override
  String uiQrLocation(String location) {
    return '位置：$location';
  }

  @override
  String uiQrDevice(String id) {
    return '裝置：$id';
  }

  @override
  String get uiTrayShow => '顯示Osmium';

  @override
  String get uiTrayQuit => '退出Osmium';

  @override
  String get uiShareFolder => '允許同一帳戶的裝置存取此資料夾';

  @override
  String get uiFolderAllow => '允許';

  @override
  String get uiRemoteJoined => '收到遙距控制連線';

  @override
  String uiRemoteFrom(String peer) {
    return '$peer已連接這部Mac。';
  }

  @override
  String get uiPasteChoose => '選擇貼上位置';

  @override
  String get uiPasteHere => '貼至此處';

  @override
  String get uiPasteCancel => '取消';

  @override
  String get uiTextureFailure => '無法建立視像紋理';
}

class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get serverPlanCert => '憑證不受信任';

  @override
  String get serverPlanHostMismatch => '憑證網域名稱不符';

  @override
  String get serverPlanCertHelp =>
      '無法驗證伺服器憑證（錯誤碼-5）。校園、公司網路或公共Wi-Fi可能已更換憑證。請先登入網路，檢查系統時間與代理設定，或改用信任的網路。';

  @override
  String get serverPlanMismatchHelp =>
      '伺服器憑證與網域名稱不符（錯誤碼-5）。校園網路等環境的登入頁面可能已攔截連線。請先登入網路，檢查DNS與代理設定，或改用信任的網路。';

  @override
  String get serverPlanPortalHelp => '請先在系統的網路設定中登入目前的網路，再試一次。';

  @override
  String get serverPlanNetworkHelp => '無法連線至伺服器。請重試或切換線路。';

  @override
  String get serverPlanTryAgain => '重試';

  @override
  String get serverPlanRestricted => '目前的網路可能受限';

  @override
  String get serverPlanRestrictedBody => '目前的網路可能無法使用國際加速。請先登入網路或洽詢網路管理員。';

  @override
  String get serverPlanUnsafe => '無法確認連線是否安全。請檢查系統時間與憑證設定，或改用信任的網路。';

  @override
  String get serverPlanVerify => '無法驗證伺服器回應';

  @override
  String get serverPlanRegionMismatch => 'IPv4和IPv6的網路出口位於不同地區。';

  @override
  String get serverPlanLimited => '受限網路模式';

  @override
  String get serverPlanRules => '複製直連網域名稱';

  @override
  String get serverPlanClosed => '關閉';

  @override
  String get serverPlanUnknownDelay => '尚無資料';

  @override
  String get networkTestOpen => '開始診斷';

  @override
  String get networkTestTesting => '正在診斷網路';

  @override
  String get networkTestComplete => '診斷完成';

  @override
  String get networkTestRelaysRunning => '正在測試中繼節點';

  @override
  String get networkTestChecks => '診斷項目';

  @override
  String get networkTestRetry => '重新診斷';

  @override
  String get networkTestCopy => '複製記錄';

  @override
  String get networkTestCopied => '已複製';

  @override
  String get networkTestCopyFailed => '複製失敗，請選取記錄後手動複製。';

  @override
  String get networkTestExpandAll => '全部展開';

  @override
  String get networkTestCollapseAll => '全部收合';

  @override
  String get networkTestExpand => '展開記錄';

  @override
  String get networkTestCollapse => '收合記錄';

  @override
  String get networkTestProblems => '部分項目異常';

  @override
  String get networkTestHelp => '請展開未通過的項目查看詳細資訊，檢查網路或代理設定後重試。';

  @override
  String get networkTestRelayHelp => '部分中繼節點連線不穩。展開節點可查看詳細資訊。';

  @override
  String get networkTestAccess => '網路存取與權限';

  @override
  String get networkTestSignal => '訊號強度';

  @override
  String get networkTestDns => 'DNS解析';

  @override
  String get networkTestSecurity => '安全連線';

  @override
  String get networkTestMainlandLatency => '中國大陸加速 - 延遲';

  @override
  String get networkTestInternationalLatency => '國際加速 - 延遲';

  @override
  String get networkTestMainlandHealth => '中國大陸加速 - 服務狀態';

  @override
  String get networkTestInternationalHealth => '國際加速 - 服務狀態';

  @override
  String get networkTestRelays => '候選中繼節點';

  @override
  String get networkTestAllRelays => '全球中繼節點';

  @override
  String get networkTestRunGlobal => '測試全球節點';

  @override
  String get networkTestRunCandidates => '僅測試候選節點';

  @override
  String get networkTestCandidate => '候選';

  @override
  String get networkTestStop => '停止測試';

  @override
  String get networkTestStopped => '已停止';

  @override
  String get networkTestConnected => '已連線';

  @override
  String get networkTestOffline => '未連上網路';

  @override
  String get networkTestPortal => '需要網路驗證';

  @override
  String get networkTestDenied => '沒有網路存取權限';

  @override
  String get networkTestUnknown => '系統未提供';

  @override
  String get networkTestUnknownRegion => '地區不明';

  @override
  String get networkTestWired => '不適用';

  @override
  String get networkTestPassed => '正常';

  @override
  String get networkTestPartial => '部分通過';

  @override
  String get networkTestFailed => '失敗';

  @override
  String get networkTestCertificate => '憑證異常（-5）';

  @override
  String get networkTestAvailable => '可用';

  @override
  String get networkTestUnavailable => '無法使用';

  @override
  String get networkTestNoReport => '未收到狀態';

  @override
  String get networkTestRunning => '測試中';

  @override
  String get networkTestDisconnected => '尚未連線至伺服器';

  @override
  String get networkTestLogin => '請先登入';

  @override
  String get networkTestBusy => '請稍後再試';

  @override
  String get networkTestTimeout => '逾時';

  @override
  String get networkTestNoNodes => '目前沒有可測試的節點';

  @override
  String get networkTestNodeOffline => '離線';

  @override
  String get networkTestIneligible => '暫時無法測試';

  @override
  String get networkTestPaused => '已暫停';

  @override
  String get networkTestLatency => 'ms';

  @override
  String get networkTestDbm => 'dBm';

  @override
  String get networkTestBars => '格';

  @override
  String get networkTestReachable => '可連線';

  @override
  String get networkTestLoginHelp => '請先登入，再測試全球節點。';

  @override
  String get networkTestDisconnectedHelp => '無法取得中繼節點。請連線至伺服器後重試。';

  @override
  String get networkTestTestingLog => 'Waiting for results...';

  @override
  String get serverPlanTitle => '選擇服務線路';

  @override
  String get serverPlanSubtitle => '兩條線路共用同一個帳號與裝置清單，可在設定中切換。';

  @override
  String get serverPlanOptimized => '中國大陸加速';

  @override
  String get serverPlanInternational => '國際加速';

  @override
  String get serverPlanOptimizedDetail => '全球皆可使用，特別為中國大陸、香港與澳門最佳化。';

  @override
  String get serverPlanInternationalDetail => '針對台灣等亞太地區、美國西部與歐洲最佳化。';

  @override
  String get serverPlanSelect => '使用此線路';

  @override
  String get serverPlanCurrent => '使用中';

  @override
  String get serverPlanChange => '切換線路';

  @override
  String get serverPlanCustom => '自訂位址';

  @override
  String get serverPlanCustomTitle => '自訂伺服器';

  @override
  String get serverPlanPrivateWarning => '此伺服器由第三方營運。請使用獨立帳號登入，切勿使用官方帳號的密碼。';

  @override
  String get serverPlanIdentityError =>
      '無法確認伺服器身分。請檢查位址和系統時間，或聯絡系統管理員確認伺服器版本和金鑰。';

  @override
  String get serverPlanUseHttps => '使用HTTPS';

  @override
  String get serverPlanHttpWarning =>
      'HTTP不會加密登入資訊。網路中的其他人可能讀取或竄改密碼、驗證碼和裝置資訊。請僅在信任的網路使用，切勿使用官方帳號密碼。';

  @override
  String get serverPlanCustomHint => '輸入自架伺服器的網域名稱或位址，可指定連接埠。';

  @override
  String get serverPlanInvalidAddress => '請檢查伺服器位址與連接埠。官方伺服器僅支援HTTPS。';

  @override
  String get serverPlanTcpPing => 'TCPing';

  @override
  String get serverPlanPing => 'Ping';

  @override
  String get serverPlanEdgeRegion => 'CDN接入地區';

  @override
  String get serverPlanEdgeCandidate => 'CDN候選節點';

  @override
  String get serverPlanEdgeIndirect => '目前線路未提供公網節點位址';

  @override
  String get serverPlanEdgeUnverified => '無法驗證CDN節點，請重試';

  @override
  String get serverPlanPingNoReply => '無回應';

  @override
  String get serverPlanMetricUnavailable => '無法測得';

  @override
  String get serverPlanResponse => 'API回應';

  @override
  String get serverPlanChecking => '正在比較線路';

  @override
  String get serverPlanCheckingShort => '連線中';

  @override
  String get serverPlanRetry => '重新比較';

  @override
  String get serverPlanDetails => '網路診斷';

  @override
  String get serverPlanHide => '收合診斷';

  @override
  String get serverPlanCopy => '複製結果';

  @override
  String get serverPlanCopied => '已複製';

  @override
  String get serverPlanSamples => '成功的要求';

  @override
  String get serverPlanFirst => '首次回應';

  @override
  String get serverPlanLocal => '目前網路地區';

  @override
  String get serverPlanGateway => '線路出口地區';

  @override
  String get serverPlanMainland => '中國大陸';

  @override
  String get serverPlanHongKongMacau => '香港或澳門';

  @override
  String get serverPlanTaiwan => '台灣';

  @override
  String get serverPlanOther => '其他地區';

  @override
  String get serverPlanUnknown => '不明';

  @override
  String get serverPlanDns => '網域名稱解析失敗';

  @override
  String get serverPlanTimeout => '連線逾時';

  @override
  String get serverPlanTls => '憑證或安全連線異常';

  @override
  String get serverPlanRedirect => '可能需要先登入網路';

  @override
  String get serverPlanDenied => '要求受限';

  @override
  String get serverPlanService => '服務暫時無法使用';

  @override
  String get serverPlanNetwork => '連線失敗';

  @override
  String get serverPlanInvalid => '回應異常';

  @override
  String get serverPlanOffline => '兩條線路都無法連線。您可以重試或先儲存選擇。';

  @override
  String get serverPlanSplit => '兩條線路的出口地區不同，可能與代理分流有關。';

  @override
  String get serverPlanWarnIntl => '仍要使用國際加速嗎？';

  @override
  String get serverPlanWarnIntlBody => '在中國大陸使用國際加速時，登入可能較慢，連線也可能不穩定。';

  @override
  String get serverPlanWarnProxy => '連線可能繞道';

  @override
  String get serverPlanWarnProxyBody =>
      '此線路可能繞經境外。若使用分流代理，請將api.osmium.org.cn設為直連後重試。';

  @override
  String get serverPlanWarnSlow => '此線路回應較慢';

  @override
  String get serverPlanWarnSlowBody => '登入或載入裝置清單可能需要較長的時間。';

  @override
  String get serverPlanWarnUnavailable => '暫時無法連線';

  @override
  String get serverPlanWarnUnavailableBody => '可以切換線路，或先儲存選擇，稍後再試。';

  @override
  String get serverPlanProceed => '繼續使用';

  @override
  String get serverPlanBack => '返回選擇';

  @override
  String get serverPlanCancel => '取消';

  @override
  String get serverPlanSaveError => '無法儲存線路設定，請重試。';

  @override
  String get serverPlanBusy => '請先結束遠端控制，再切換線路。';

  @override
  String get serverPlanSummary => '服務線路';

  @override
  String get serverPlanMs => '毫秒';

  @override
  String get sessionSignOut => '結束後登出系統帳號';

  @override
  String get sessionSignOutConfirm =>
      '從這次開始，每次遠端控制結束時都會嘗試登出這部電腦的系統帳號。已開啟的程式將關閉，未儲存的內容可能會遺失。是否啟用？';

  @override
  String get sessionSignOutUnavailable => '目前的連線不支援結束後登出';

  @override
  String get sessionSignOutPending => '請稍候，正在等候受控電腦確認。確認後再中斷連線。';

  @override
  String get sessionSignOutFailed => '無法登出系統帳號，請檢查本機的系統權限。';

  @override
  String get allowSessionClipboard => '允許遠端控制時共用剪貼簿';

  @override
  String get sessionClipboardScope =>
      '管理本機作為主控端及受控端時的剪貼簿共用。關閉後會停止同步文字、圖片和檔案貼上，並保留各裝置偏好。獨立檔案傳輸不受影響。';

  @override
  String get sessionClipboardLocked => '受控時只能關閉共用。結束遠端控制後即可重新開啟。';

  @override
  String get cloudProviderLabel => '雲端運算服務由';

  @override
  String get cloudProviderLambda => 'Λ Lambda';

  @override
  String get cloudProviderAnd => '與';

  @override
  String get cloudProviderAliyun => 'Aliyun提供';

  @override
  String get hardwareKeyTitle => '通行金鑰';

  @override
  String get hardwareKeyCreate => '新增通行金鑰';

  @override
  String get hardwareKeySignIn => '使用通行金鑰登入';

  @override
  String get hardwareKeyPick => '選擇硬體金鑰';

  @override
  String get hardwareKeyLabel => '金鑰名稱';

  @override
  String get hardwareKeyCreateHelp => '輸入登入密碼後，依照系統提示在這部裝置建立金鑰。';

  @override
  String get hardwareKeyNoLocal => '此裝置尚無可用金鑰。請先以其他方式登入，再到「帳號與安全性」新增硬體金鑰。';

  @override
  String get hardwareKeyFailed => '硬體金鑰驗證未完成。請確認裝置支援此功能且已設定螢幕鎖定，或改用其他方式登入。';

  @override
  String get hardwareKeyAdded => '已新增硬體金鑰，可用於快速登入。';

  @override
  String get hardwareKeyNameLimit => '金鑰名稱請勿超過40個字元。';

  @override
  String get termAdmin => '申請系統管理員權限';

  @override
  String get termAdminHost => '在目前的終端機申請系統管理員權限';

  @override
  String get termAdminPrompt =>
      '主控端要求在目前的終端機使用系統管理員權限。請僅在信任對方時允許。仍須通過系統授權，輸入exit可返回一般終端機。';

  @override
  String get termAdminInfo =>
      '授權後將繼續使用目前的終端機。Windows須在受控電腦確認系統授權，macOS和Linux請依照終端機提示操作。輸入exit可返回一般終端機。';

  @override
  String get termAdminDenied => '未獲得系統授權，或對方裝置不支援此操作。';

  @override
  String get termAdminRequested => '已提出授權要求，請依照系統提示操作。';

  @override
  String get termLeftKey => '←';

  @override
  String get termRightKey => '→';

  @override
  String get termUpKey => '↑';

  @override
  String get termDownKey => '↓';

  @override
  String get termTitle => '終端機';

  @override
  String get termList => '終端機清單';

  @override
  String get termLocal => '本機終端機';

  @override
  String get termNew => '新增終端機';

  @override
  String get termRefresh => '重新整理';

  @override
  String get termOpen => '開啟';

  @override
  String get termDetach => '保留並返回';

  @override
  String get termTerminate => '終止';

  @override
  String get termEndConfirm => '終止後，終端機及其中執行的工作會立即結束，無法復原。';

  @override
  String get termCancel => '取消';

  @override
  String get termOK => '確定';

  @override
  String get termEmpty => '尚無終端機';

  @override
  String get termLoading => '正在取得終端機清單';

  @override
  String get termDefault => '預設終端機';

  @override
  String get termPowerShell => 'PowerShell';

  @override
  String get termCmd => '命令提示字元';

  @override
  String get termShell => '系統Shell';

  @override
  String get termGit => 'Git終端機';

  @override
  String get termGitBash => 'Git Bash';

  @override
  String get termAttached => '使用中';

  @override
  String get termIdle => '已保留';

  @override
  String get termUnavailable => '終端機暫時無法使用，請確認已開啟加密和輸入控制。';

  @override
  String get termDenied => '受控端未允許這次終端機操作。';

  @override
  String get termBusy => '終端機使用中或已達數量上限。';

  @override
  String get termWait => '等待受控端確認';

  @override
  String get termEnded => '目前的終端機已中斷連線。';

  @override
  String get termTimeout => '等待確認逾時，請重試。';

  @override
  String get termOld => '對方版本僅支援單次終端機連線，關閉視窗會結束此終端機。';

  @override
  String get termIdleTime => '終端機閒置時間';

  @override
  String get termIdleInfo => '中斷連線後，終端機閒置多久會自動關閉？可設為1至10080分鐘，預設為1440分鐘。';

  @override
  String get termMinutes => '分鐘';

  @override
  String get termHours => '小時';

  @override
  String get termSeconds => '秒';

  @override
  String get termRetained => '中斷連線後自動結束的閒置時間';

  @override
  String get termElapsed => '執行時間';

  @override
  String get termLeft => '剩餘';

  @override
  String get termManage => '管理終端機';

  @override
  String get termBack => '返回清單';

  @override
  String get termKeys => '快速操作';

  @override
  String get termCopy => '複製選取範圍';

  @override
  String get termPaste => '貼上';

  @override
  String get termPasteConfirm => '剪貼簿含有換行或控制字元，貼上可能會立即執行命令。要繼續嗎？';

  @override
  String get termClear => '清除畫面';

  @override
  String get termInterrupt => '中斷';

  @override
  String get termUp => '上一個命令';

  @override
  String get termDown => '下一個命令';

  @override
  String get termFind => '尋找';

  @override
  String get termZoomIn => '放大字型';

  @override
  String get termZoomOut => '縮小字型';

  @override
  String get termResetFont => '還原字型大小';

  @override
  String get termKeyboard => '鍵盤';

  @override
  String get termExpired => '此終端機已結束，請重新整理清單。';

  @override
  String get termDefaultInfo => '優先使用PowerShell，無法使用時改用cmd。';

  @override
  String get termQuick => '常用按鍵';

  @override
  String get termAuth =>
      '要允許對方管理這部電腦的終端機嗎？中斷連線後，終端機會繼續執行直到閒置逾時。僅通過身分驗證的同一帳號裝置重新連線時可免確認。';

  @override
  String get termLocalInfo => '管理這部電腦保留的終端機。終止時會一併結束其中執行的工作。';

  @override
  String get termMore => '更多操作';

  @override
  String get termCtrl => 'Ctrl';

  @override
  String get termAlt => 'Alt';

  @override
  String get termTab => 'Tab';

  @override
  String get termEsc => 'Esc';

  @override
  String get termHome => 'Home';

  @override
  String get termEnd => 'End';

  @override
  String get termEnter => 'Enter鍵';

  @override
  String get termSwitch => '切換終端機';

  @override
  String get termTooLong => '貼上的內容超過128KiB，請分段貼上。';

  @override
  String get termSession => '終端機工作階段';

  @override
  String get termLocalOnly => '請在這部電腦上管理終端機。';

  @override
  String get inkMode => '標註';

  @override
  String get inkPencil => '鉛筆';

  @override
  String get inkWatercolor => '水彩筆';

  @override
  String get inkCrayon => '蠟筆';

  @override
  String get inkArrow => '箭頭';

  @override
  String get inkRectangle => '矩形';

  @override
  String get inkOval => '橢圓形';

  @override
  String get inkErase => '橡皮擦';

  @override
  String get inkUndo => '復原';

  @override
  String get inkRedo => '重做';

  @override
  String get inkColor => '顏色';

  @override
  String get inkWidth => '粗細';

  @override
  String get inkClear => '清除所有標註';

  @override
  String get inkClose => '結束標註';

  @override
  String get inkShared => '受控端可見';

  @override
  String get inkPrivate => '僅自己可見';

  @override
  String get inkThrough => '穿透操作';

  @override
  String get inkDraw => '繼續繪製';

  @override
  String get inkMove => '移動工具列';

  @override
  String get inkTools => '筆刷和形狀';

  @override
  String get inkLocalOnly => '目前只在本機顯示標註';

  @override
  String get steamAccount => '登入或切換Steam帳號';

  @override
  String get steamSwitch => '選擇帳號並啟動';

  @override
  String get steamGuest =>
      '將在目標電腦開啟Steam帳號選擇畫面，必要時會重新啟動閒置的Steam。請僅在信任的電腦上暫時登入。選擇「新增帳號」，取消勾選「記住我」，再用Steam手機應用程式掃碼。中斷遠端控制不會登出Steam，請在結束前手動登出。';

  @override
  String get steamLibrary => 'Steam收藏庫';

  @override
  String get steamLibraryHint => '檢視Windows裝置上已安裝的Steam遊戲和軟體';

  @override
  String get steamSearch => '搜尋名稱或Steam應用程式ID';

  @override
  String get steamRefresh => '重新掃描';

  @override
  String get steamInstalled => '已安裝';

  @override
  String get steamAdded => '已新增';

  @override
  String get steamSelect => '選擇應用程式';

  @override
  String get steamAdd => '新增至快速啟動';

  @override
  String get steamEmpty => '找不到符合條件的已安裝應用程式。';

  @override
  String get steamPartial => '無法存取部分收藏庫，已顯示其他應用程式。';

  @override
  String get steamMissing => '找不到Steam，請先在目標電腦安裝。';

  @override
  String get steamGameMissing => '目標電腦上沒有此應用程式，請重新掃描Steam收藏庫。';

  @override
  String get steamOfflineHost => '裝置已離線，暫時無法讀取Steam收藏庫。';

  @override
  String get steamNotSupported => '請將目標Windows電腦的Osmium更新至支援Steam收藏庫的版本。';

  @override
  String get steamUnavailable => '暫時無法讀取Steam資料，請稍後重試。';

  @override
  String get steamDisabled => '請在目標Windows電腦開啟快速啟動，並確認已登入同一帳號。';

  @override
  String get steamBusy => 'Steam有程式正在執行或更新，請在目標電腦上處理後再切換模式。';

  @override
  String get steamRestart => '無法安全切換Steam模式，請在目標電腦上正常結束Steam後重試。';

  @override
  String get accountPickerTitle => '切換帳號';

  @override
  String get accountPickerAdd => '新增帳號';

  @override
  String get accountPickerCurrent => '目前的帳號';

  @override
  String get accountPickerSwitch => '切換';

  @override
  String get accountPickerRemove => '從本機移除';

  @override
  String get accountPickerForget => '移除後須重新登入此帳號，帳號和雲端資料都會保留。';

  @override
  String get accountPickerFailed => '無法驗證帳號或儲存登入資訊，請稍後重試。';

  @override
  String get accountPickerBusy => '請先結束遠端控制或目前的帳號操作。';

  @override
  String get accountPickerExpired => '登入已失效，請重新登入。';

  @override
  String get accountPickerNoEmail => '尚未綁定電子郵件';

  @override
  String get accountPickerEmpty => '本機沒有儲存其他帳號。';

  @override
  String get steamOfflineUnavailable => '無法確認Steam已進入離線模式，請先在目標電腦登入並完成遊戲更新。';

  @override
  String get steamInvalidClient => '無法驗證Steam用戶端的Valve簽章，已取消啟動。';

  @override
  String get steamTitle => 'Steam啟動方式';

  @override
  String get steamGlobal => '全域啟動方式';

  @override
  String get steamSpecific => '此應用程式的啟動方式';

  @override
  String get steamInherit => '沿用全域設定';

  @override
  String get steamAsk => '每次詢問';

  @override
  String get steamOnline => '線上啟動';

  @override
  String get steamOffline => '離線啟動';

  @override
  String get steamRemember => '記住此應用程式的選擇';

  @override
  String get steamNote => '切換模式可能須重新啟動Steam。離線啟動前請先登入並完成更新，部分應用程式仍須連網驗證。';

  @override
  String get steamPolicyHint => '同一帳號的所有裝置共用此設定。個別應用程式的設定優先於全域設定。';

  @override
  String get steamSettings => 'Steam啟動設定';

  @override
  String get steamOverrides => '個別設定的應用程式';

  @override
  String get steamSaveFailed => '無法同步Steam啟動設定，請稍後重試。';

  @override
  String get steamChoose => '選擇啟動方式';

  @override
  String get steamConfirm => '確認';

  @override
  String get steamCancel => '取消';

  @override
  String get steamBack => '返回';

  @override
  String get steamNext => '下一頁';

  @override
  String get steamPrevious => '上一頁';

  @override
  String get steamManage => '管理';

  @override
  String get steamLaunch => '啟動';

  @override
  String get steamPublisher => '發行商';

  @override
  String get steamVersion => '檔案版本';

  @override
  String get steamBuild => 'Steam組建編號';

  @override
  String get steamSize => '安裝大小';

  @override
  String get steamId => '應用程式ID';

  @override
  String get steamAbout => '簡介';

  @override
  String get steamCommunity => '社群中心';

  @override
  String get steamWorkshop => '工作坊';

  @override
  String get steamOpenWorkshop => '在Steam開啟工作坊';

  @override
  String get steamNoWorkshop => '此應用程式不支援Steam工作坊';

  @override
  String get steamNoDescription => '暫時無法取得商店簡介，仍可嘗試啟動。';

  @override
  String get steamUnknown => '尚無資料';

  @override
  String get steamAuthHint => '如需登入或選擇啟動選項，請在目標電腦的Steam視窗操作。';

  @override
  String get steamTarget => '目標電腦';

  @override
  String get steamNoHost => '沒有已開啟快速啟動的線上Windows電腦。';

  @override
  String get steamLoading => '正在讀取Steam收藏庫';

  @override
  String get steamOpenError => '無法開啟連結，請稍後重試。';

  @override
  String get steamDetails => '查看詳細資料';

  @override
  String get steamAlreadyAdded => '此應用程式已加入這部電腦的快速啟動。';

  @override
  String get steamSaved => '已儲存';

  @override
  String get crashReporting => '傳送錯誤和當機報告';

  @override
  String get crashReportingHint =>
      '登入後，會將帳號UID、登入方式、例外原文、呼叫堆疊和執行環境傳送給系統管理員。關閉後會刪除待傳送的報告。';

  @override
  String get crashReportingFailed => '無法儲存回報設定，請檢查本機儲存權限。';

  @override
  String get factorPassword => '登入密碼';

  @override
  String get factorOtp => '驗證器中的6位數驗證碼';

  @override
  String get factorFailed => '驗證未完成，請稍後重試。';

  @override
  String get factorPhoneTitle => '使用手機確認登入';

  @override
  String get factorPhoneDenied => '已拒絕此次登入。';

  @override
  String get factorPhoneExpired => '確認要求已過期，請重新登入。';

  @override
  String get factorPhoneDisable => '關閉手機確認';

  @override
  String get factorPhoneDisabled => '已關閉手機確認。';

  @override
  String get factorPhoneConfirm => '確認';

  @override
  String get factorPhoneSeconds => '剩餘時間';

  @override
  String get factorPhoneUseCode => '使用驗證器應用程式';

  @override
  String get hardwareKeyCancel => '取消';

  @override
  String get hardwareKeyLinuxHint =>
      '請連接一把支援FIDO2的安全性金鑰。視需要輸入PIN碼並觸碰金鑰；使用內建指紋驗證可留空。';

  @override
  String get hardwareKeyLinuxPin => '安全性金鑰PIN碼（選填）';

  @override
  String get hardwareKeyLinuxFailed =>
      '無法使用安全性金鑰。請確認已安裝libfido2，且只連接一把支援使用者驗證的FIDO2金鑰，再重試。';

  @override
  String get factorPhoneSend => '傳送至手機確認';

  @override
  String get factorPhoneInstructions => '在已綁定的手機開啟Osmium，核對登入裝置，再輸入下方數字並確認。';

  @override
  String get factorPhoneWaiting => '等待手機確認';

  @override
  String get factorEmailSend => '寄送電子郵件驗證碼';

  @override
  String get factorEmailCode => '電子郵件驗證碼';

  @override
  String get factorEmailSent => '請輸入下列電子郵件地址的6位數驗證碼';

  @override
  String get factorEmailRetry => '重新寄送電子郵件驗證碼';

  @override
  String get factorEmailWrong => '電子郵件驗證碼無效或已過期。';

  @override
  String get factorEmailExisting => '輸入已收到的電子郵件驗證碼';

  @override
  String get factorPhoneSetupOnMobile => '請先在手機版的「帳號與安全性」綁定手機。';

  @override
  String get factorPhoneManage => '管理手機確認';

  @override
  String get feedbackTitle => '問題回饋';

  @override
  String get feedbackSuggest => '功能建議';

  @override
  String get feedbackNew => '撰寫回饋';

  @override
  String get feedbackMine => '我的回饋';

  @override
  String get feedbackUpdate => '補充原文';

  @override
  String get feedbackUpload => '上傳並繼續';

  @override
  String get feedbackLatest => '上傳最近一次的記錄檔';

  @override
  String get feedbackLocal => '本機遠端控制記錄檔（最多6份，共10MB）';

  @override
  String get feedbackHint =>
      '繼續後會上傳所選連線的完整記錄，僅您和系統管理員可見。記錄會隱藏公用IP，保留內部IP和其他內容。可在回饋頁面預覽後，附加至新文章或現有文章。';

  @override
  String get feedbackSizeExceeded => '所選記錄檔合計超過10MB，請減少數量再試。';

  @override
  String get feedbackLegacy => '早期記錄檔，帳號未核實';

  @override
  String get feedbackHost => '受控端';

  @override
  String get feedbackController => '主控端';

  @override
  String get feedbackEmpty => '本機尚無遠端控制記錄檔，可直接填寫回饋。';

  @override
  String get feedbackManual => '可在回饋頁面登入Osmium帳號。如需附加本機記錄檔，請先在應用程式登入官方伺服器。';

  @override
  String get feedbackOpenFailed => '無法開啟回饋頁面。請重試，或手動登入後提交不含記錄檔的回饋。';

  @override
  String get feedbackWeb => '手動登入';

  @override
  String get feedbackReadFailed => '無法讀取本機記錄檔，仍可直接填寫回饋。';

  @override
  String get superScreen => '超級螢幕';

  @override
  String get superScreenStart => '開啟超級螢幕';

  @override
  String get superScreenAdjust => '調整超級螢幕';

  @override
  String get superScreenExit => '離開超級螢幕';

  @override
  String get superScreenHint =>
      '開啟後僅使用虛擬螢幕，受控電腦的實體螢幕會變黑。調整規格時螢幕可能短暫亮起，離開或中斷連線後會還原原本的配置。僅限同一帳號使用。支援30至240 Hz，4K最高144 Hz。';

  @override
  String get superScreenLocal => '本機螢幕';

  @override
  String get superScreenPreset => '選擇預設值或在下方自訂';

  @override
  String get superScreenInvalid =>
      '請輸入320至3840之間的偶數像素，短邊最多2160。更新頻率為30至240 Hz，總像素傳輸率不得超過4K 144 Hz。';

  @override
  String get aBXYFaceSwapActive => '已對調A/B與X/Y鍵';

  @override
  String get about => '關於';

  @override
  String get absoluteMouseMode => '滑鼠絕對座標模式';

  @override
  String get accessCode => '請輸入遠端控制碼';

  @override
  String get accessCodeLabel => '遠端控制碼';

  @override
  String get accessDeniedWhileReadingTheTargetFolder => '沒有權限存取目標電腦上的此資料夾';

  @override
  String get accessSecurity => '存取與安全性';

  @override
  String get accessibility => '輔助使用';

  @override
  String get accessibilityPermissionHint => '請在「系統設定」的「輔助使用」允許Osmium控制鍵盤和滑鼠。';

  @override
  String accessibleFoldersHint(Object folders) {
    return '可存取的資料夾：$folders及其子資料夾。';
  }

  @override
  String get accessibleRootHint => '可存取根目錄和已掛載的外接磁碟，但不含部分系統虛擬目錄。';

  @override
  String get account => '帳號管理';

  @override
  String accountActionPrompt(Object action) {
    return '要$action帳號嗎？';
  }

  @override
  String get accountEmail => '帳號電子郵件地址';

  @override
  String get accountLinkedElsewhere => '此帳號已綁定其他Osmium帳號';

  @override
  String get accountLockedHint => '此帳號已鎖定，請先解除鎖定';

  @override
  String get accountRequiredForSession => '僅已登入且狀態正常的帳號可發起遠端控制，受控端無需登入';

  @override
  String get accountSecurity => '帳號與安全性';

  @override
  String get accountSecurityLock => '帳號安全鎖';

  @override
  String get accountServiceUnavailable => '無法連線至帳號服務';

  @override
  String get actionCancel => '取消';

  @override
  String get actionConfirm => '確定';

  @override
  String get actionContinue => '繼續';

  @override
  String get actionDelete => '刪除';

  @override
  String get actionFailedTryAgain => '操作失敗，請重試';

  @override
  String get actionOk => '好';

  @override
  String get actionRemove => '移除';

  @override
  String get actionRetry => '重試';

  @override
  String get actionSave => '儲存';

  @override
  String get active => ' （生效中）';

  @override
  String get activeLabel => '狀態正常';

  @override
  String get activityMonitor => '活動監視器';

  @override
  String get add => '新增';

  @override
  String get addAndManage => '新增與管理';

  @override
  String get addApp => '新增程式';

  @override
  String get addDisplay => '新增延伸螢幕';

  @override
  String get addFolder => '新增資料夾';

  @override
  String get addMapping => '新增連接埠對應';

  @override
  String get addPermissionHint => '按權限清單下方的「+」新增應用程式。授予螢幕錄製權限後須重新啟動Osmium才會生效。';

  @override
  String get addQuickLaunchApp => '新增快速啟動程式';

  @override
  String get addRule => '新增規則';

  @override
  String get advancedOptions => '進階選項';

  @override
  String get afterEachSession => '每次連線結束後更新';

  @override
  String get allComputers => '所有電腦';

  @override
  String get allow => '允許';

  @override
  String get allowCaptureSettingsDuringSession => '受控時允許修改擷取設定';

  @override
  String get allowControllerFileTransfers => '允許主控端使用檔案傳輸';

  @override
  String get allowFileTransfersBetweenMyDevices => '允許同一帳號的裝置傳輸檔案';

  @override
  String get allowKeyboardAndMouseControl => '允許鍵盤和滑鼠控制';

  @override
  String get allowScreenRecording => '允許螢幕錄製';

  @override
  String get macPermissionHelp => '已開啟仍未生效？';

  @override
  String get macPermissionRepairHint =>
      '在「系統設定」的「隱私權與安全性」中，錄製螢幕請選擇「螢幕與系統音訊錄製」，控制鍵盤和滑鼠請選擇「輔助使用」。\n\n已開啟的權限可能屬於其他副本。如果修改過應用程式或重新簽署，請先將原始簽署版本安裝至「應用程式」。按「-」移除舊的Osmium項目，再按「+」加入目前的應用程式並開啟權限。完全結束所有副本後，重新開啟剛授權的應用程式。';

  @override
  String get macPermissionInstallHint =>
      '請先將Osmium複製到「應用程式」，結束目前的副本，再從「應用程式」開啟並授權。';

  @override
  String get revealCurrentApp => '在Finder中顯示目前的應用程式';

  @override
  String get allowLabel => '允許連線';

  @override
  String get allowMapping => '允許連接埠對應';

  @override
  String get allowMyDevicesToAccessThisFolder => '允許同一帳號的裝置存取此資料夾';

  @override
  String get allowOpenAtLoginInSystemSettings => '請在系統設定中允許登入時開啟';

  @override
  String get allowPortMapping => '允許連接埠對應嗎？';

  @override
  String get allowPrivacyScreen => '允許使用隱私螢幕';

  @override
  String get allowQuickLaunch => '允許快速啟動程式';

  @override
  String get allowRemoteAssist => '允許他人提供遠端協助';

  @override
  String get allowRemoteInputControl => '允許遠端操作鍵盤、滑鼠與遊戲控制器';

  @override
  String get allowRemotePowerControlFromSameAccount => '允許同一帳號的裝置遠端開關機或重新啟動';

  @override
  String get allowRemoteShellAssistance => '允許遠端Shell協助嗎？';

  @override
  String get allowViewingOnly => '允許僅供檢視';

  @override
  String get alternateSignInHint => '仍可以使用電子郵件、掃碼或登入金鑰登入。';

  @override
  String get appReadyForRemoteControl => '程式視窗已移至前景，正在開始遠端控制…';

  @override
  String get appUpgradeRequired => '此用戶端版本已停用，請更新至最新版本';

  @override
  String get appearance => '外觀佈景主題';

  @override
  String get audio => '聲音';

  @override
  String get audioInput => '音訊與輸入';

  @override
  String get audioOn => '已開啟聲音';

  @override
  String get audioPermissions => '聲音與權限';

  @override
  String get authenticatingFileChannel => '正在驗證檔案傳輸通道';

  @override
  String get authorizationExpired => '授權已過期';

  @override
  String get authorizationTimedOutPleaseTryAgain => '登入授權逾時，請重試';

  @override
  String get authorizationWasnTCompletedPleaseTryAgain => '授權未完成，請重試';

  @override
  String get authorizeRemoteAccess => '允許遠端連線';

  @override
  String get authorizeRemoteAccess1PermissionNeeded => '允許遠端連線（還需要1項權限）';

  @override
  String get authorizeRemoteAccess2PermissionsNeeded => '允許遠端連線（還需要2項權限）';

  @override
  String get auto => '自動';

  @override
  String get autoAdjustBitrate => '自動套用建議的位元速率';

  @override
  String get autoGeneratedOrCustomUsername => '自動產生或手動輸入名稱';

  @override
  String get autoLabel => '自動選擇';

  @override
  String automaticOrByteRange(Object min, Object max) {
    return '0為自動，或輸入$min至$max位元組';
  }

  @override
  String get automationPermissionHint =>
      '請在系統設定的「自動化」權限中允許Osmium控制System Events。';

  @override
  String get av1HardwareUnsupported => '這部Mac不支援AV1硬體解碼，請在設定中切換編碼格式';

  @override
  String get av1Unavailable => 'AV1（無法使用）';

  @override
  String get avatar => '使用者頭像';

  @override
  String get avatarChangeCooldown => '頭像剛更換過，請稍後再試';

  @override
  String avatarRetry(Object remaining) {
    return '請在$remaining後再更換頭像';
  }

  @override
  String get avatarReviewApproved => '頭像已通過審核並更新。';

  @override
  String get avatarReviewRejected => '頭像未通過審核，請查看訊息中心。';

  @override
  String get avatarReviewRejectedBody =>
      '您提交的頭像未通過審核，已保留原頭像。請選擇符合社群規範的清晰靜態圖片，在帳號設定中重新上傳。';

  @override
  String get avatarReviewRejectedTitle => '頭像未通過審核';

  @override
  String get avatarReviewUnavailable => '暫時無法審核頭像，請稍後重新上傳。';

  @override
  String get avatarSizeOrFormatError => '頭像圖片無效或檔案過大';

  @override
  String get avatarZoom => '頭像縮放';

  @override
  String get back => '返回';

  @override
  String get beingControlled => '本機受控中';

  @override
  String get blacklistedByHost => '受控端帳號已封鎖您，無法啟動遠端控制';

  @override
  String blankUsesDefault(Object defaultValue) {
    return '留空使用預設值（$defaultValue）';
  }

  @override
  String get block => '封鎖';

  @override
  String get blockController => '封鎖控制方…';

  @override
  String get blockTheCurrentController => '要封鎖目前的控制方嗎？';

  @override
  String get blocklist => '封鎖清單';

  @override
  String get blocklistIsEmpty => '封鎖清單是空的';

  @override
  String get bossKey => '快速隱藏鍵';

  @override
  String get bossKeyCaptureHint => '請按下快速鍵組合…';

  @override
  String get bossKeyConflict => '與內建連線快速鍵衝突';

  @override
  String get bossKeyInvalid => '請將修飾鍵搭配A-Z、0-9或F1-F24使用';

  @override
  String get bossKeyRegisterFailed => '無法註冊此快速鍵，請改用其他組合';

  @override
  String get bossKeyResetDefault => '還原預設值';

  @override
  String get bossKeyShortcutTitle => '設定快速隱藏鍵';

  @override
  String get bounceDockIconOnConnection => '連線時在Dock提醒';

  @override
  String get browserVerificationHint => '在瀏覽器完成驗證後，Osmium會繼續登入。';

  @override
  String get buttonA => 'A鍵';

  @override
  String get buttonB => 'B鍵';

  @override
  String get buttonX => 'X鍵';

  @override
  String get buttonY => 'Y鍵';

  @override
  String get bypassLocalProxy => '略過本機代理伺服器';

  @override
  String byteCount(Object count) {
    return '$count位元組';
  }

  @override
  String get canTFindOsmiumInTheList => '清單中找不到Osmium？';

  @override
  String get canTStartTheMicrophone => '無法啟動麥克風';

  @override
  String get cancel => '取消等候輸入';

  @override
  String get cancelLabel => '取消連線';

  @override
  String get cannotAccessThisFolderChooseAnotherFolder => '無法存取此資料夾，請另選一個。';

  @override
  String get cannotConnectToThisDeviceItself => '無法連線至本機';

  @override
  String get cannotEstablishAnEncryptedFileChannel => '無法建立加密檔案傳輸通道';

  @override
  String get cannotReadFolder => '無法讀取此資料夾';

  @override
  String get captureEncoding => '擷取與編碼';

  @override
  String get captureGamepadInBackground => '視窗失去焦點時繼續接收遊戲控制器輸入';

  @override
  String get captureLocalCursor => '擷取本機滑鼠指標';

  @override
  String get capturePolicy => '擷取設定';

  @override
  String get captureSecurity => '擷取與安全性';

  @override
  String get captureSystemKeys => '擷取系統快速鍵';

  @override
  String get change => '修改';

  @override
  String get changeAvatar => '更換頭像';

  @override
  String get changeEmail => '更換電子郵件地址';

  @override
  String get changeImage => '更換圖片';

  @override
  String characterLimit(Object max) {
    return '最多$max個字元';
  }

  @override
  String get checkForUpdates => '檢查更新';

  @override
  String get checkRemoteAccessAgain => '重新檢查遠端連線';

  @override
  String get checkTheSignInDetailsBeforeConfirming => '請先核對登入資訊再確認';

  @override
  String get checking => '正在檢查…';

  @override
  String get chooseADeviceToUseAsADisplay => '選擇要作為延伸螢幕的裝置';

  @override
  String get chooseAJpgPngOrBmpImageUp => '無法匯入圖片。請選擇64 MB以內的JPG、PNG或BMP圖片。';

  @override
  String get chooseAppOrFolder => '請先選擇或輸入目標資料夾和程式路徑';

  @override
  String get chooseFolder => '選擇資料夾';

  @override
  String get chooseImage => '選擇圖片';

  @override
  String get chooseSaveLocation => '選擇儲存位置';

  @override
  String get clear => '清除記錄';

  @override
  String get clearBinding => '清除此按鍵';

  @override
  String get clearRecentConnections => '要清除最近的連線記錄嗎？';

  @override
  String get clientUpdateRequired => '需要更新用戶端';

  @override
  String get clipboard => '剪貼簿';

  @override
  String get clipboardFileDirection => '剪貼簿檔案傳輸方向';

  @override
  String get clipboardLimitMib => '剪貼簿大小上限（MiB）';

  @override
  String clipboardReadyToPaste(Object name) {
    return '檔案$name已可貼上';
  }

  @override
  String get clipboardSizeLimit => '剪貼簿大小上限';

  @override
  String get clipboardSync => '剪貼簿同步狀態';

  @override
  String get clipboardSyncCanceled => '已取消剪貼簿同步';

  @override
  String get clipboardSyncDenied => '受控端不允許同步剪貼簿';

  @override
  String get clipboardSyncDisabled => '已關閉剪貼簿';

  @override
  String get clipboardSyncEnabled => '已開啟剪貼簿同步';

  @override
  String get clipboardSyncFailed => '剪貼簿同步失敗';

  @override
  String get clipboardSyncHint => '文字、圖片等非檔案內容超過上限時無法貼上。';

  @override
  String get clipboardSyncPaused => '剪貼簿同步已暫停';

  @override
  String get clipboardSyncPending => '本機已開啟，對方尚未確認';

  @override
  String clipboardSyncStatusLabel(Object prefix) {
    return '$prefix顯示剪貼簿同步狀態';
  }

  @override
  String get clipboardSyncedFromHost => '已從受控端同步剪貼簿';

  @override
  String get clipboardSyncedToHost => '已將剪貼簿同步至受控端';

  @override
  String get clipboardTooLargeToPaste => '剪貼簿內容過大，無法貼上';

  @override
  String get clipboardTransferFailed => '剪貼簿尚未同步';

  @override
  String get closeAndDisconnect => '關閉並中斷連線';

  @override
  String get closeRemoteWindowPrompt => '關閉視窗會中斷此遠端連線。';

  @override
  String get closeTheFileTransferWindowAndTryAgain => '無法開啟檔案傳輸視窗，請關閉後重試。';

  @override
  String get closeTheRemoteWindow => '要關閉遠端控制視窗嗎？';

  @override
  String get cloudRelayConnectionTimedOut => '雲端中繼連線逾時';

  @override
  String get cloudRelayOnly => '僅使用雲端中繼';

  @override
  String get code => '驗證碼：';

  @override
  String get codeConfirmation => '驗證碼 + 本機確認';

  @override
  String get commandKeyMapping => 'Command鍵對應';

  @override
  String get compact => '精簡';

  @override
  String get completeYourAccountSecuritySetup => '請完成帳號安全設定';

  @override
  String get confirm => '確認新增';

  @override
  String get confirmBeforeClosingARemoteWindow => '關閉遠端控制視窗前先確認';

  @override
  String get confirmPassword => '確認密碼';

  @override
  String get confirmPasswordLabel => '確認帳號密碼';

  @override
  String get confirmRecoveryEmail => '確認備援信箱';

  @override
  String get confirmSignInOnYourPhone => '請在手機上確認登入';

  @override
  String get confirmUpload => '確認並上傳';

  @override
  String get confirmationTimedOut => '等待確認逾時。';

  @override
  String get connect => '連線';

  @override
  String get connectADeviceToAddAMapping => '連接裝置後即可新增連接埠對應規則。';

  @override
  String get connectAsDisplay => '作為延伸螢幕連線';

  @override
  String get connectDevice => '開始協助';

  @override
  String get connectToADeviceToEnableMappings => '請先連接裝置，再啟用連接埠對應。';

  @override
  String get connected => '已連線';

  @override
  String connectedCount(Object count) {
    return '已連接$count部';
  }

  @override
  String get connecting => ' - 正在連線…';

  @override
  String get connectingLabel => '正在連線…';

  @override
  String connectingTo(Object device) {
    return '正在連線 - $device';
  }

  @override
  String get connectingToTheCloudRelay => '正在連線至雲端中繼';

  @override
  String connectionException(Object error) {
    return '連線異常：$error';
  }

  @override
  String get connectionFailed => '連線失敗';

  @override
  String get connectionLost => '連線已中斷';

  @override
  String get connectionPromptsOff => '已關閉連線確認對話框';

  @override
  String get connectionPromptsOn => '已開啟連線確認對話框';

  @override
  String connectionRejectedReason(Object reason) {
    return '連線遭拒 - $reason';
  }

  @override
  String get ipv6Direct => 'IPv6直連';

  @override
  String get ipv6DirectHint =>
      '雙方都啟用後，新連線才能使用IPv6直連。預設使用IPv4 P2P，區域網路一律使用IPv4。';

  @override
  String get conservativeNatPunch => '保守型打洞模式';

  @override
  String get constantFrameRateHint => '即使畫面靜止也會依目標影格速率傳送。';

  @override
  String get contactingTheHost => '正在聯絡目標主機';

  @override
  String get continueLabel => '下一步';

  @override
  String get controlling => '控制中';

  @override
  String get controlCenter => '控制中心';

  @override
  String get controlPartnerDevice => '遠端控制對方裝置';

  @override
  String get controlThisDevice => '遠端控制本機';

  @override
  String get controller => '選擇控制器';

  @override
  String controllerAndHost(Object controller, Object host) {
    return '$controller正在遠端控制$host';
  }

  @override
  String get controllerBehavior => '遊戲控制器操作方式';

  @override
  String get controllerHostOnly => '僅主控端 → 受控端';

  @override
  String get copied => '已複製 ✓';

  @override
  String get copyAndPasteBothWays => '雙向複製貼上';

  @override
  String get copyClose => '複製並關閉';

  @override
  String get copyDeviceId => '複製識別碼';

  @override
  String get copySetupKey => '複製設定金鑰';

  @override
  String get copyShare => '複製並分享';

  @override
  String get couldNotChangeThisMacosSetting => '無法變更這項macOS設定。';

  @override
  String get couldNotCheckForUpdates => '無法檢查更新';

  @override
  String get couldNotConnectToCloudRelay => '雲端中繼連線失敗';

  @override
  String get couldNotConnectToTheRemoteDevice => '無法建立遠端控制連線。';

  @override
  String get couldNotGenerateQrCode => '無法產生QR碼';

  @override
  String get couldNotGetTheTwoStepVerificationKey => '無法取得兩步驟驗證金鑰';

  @override
  String get couldNotLoadHistory => '無法取得記錄';

  @override
  String get couldNotLoadTheNativeEngine => '無法載入遠端控制元件。請重新開啟Osmium後再試。';

  @override
  String get couldNotOpenBrowser => '無法開啟瀏覽器';

  @override
  String get couldNotOpenFileTransfer => '無法開啟檔案傳輸視窗';

  @override
  String get couldNotOpenSessionWindow => '無法開啟遠端控制視窗';

  @override
  String get couldNotOpenSystemSettings => '無法開啟系統設定';

  @override
  String get couldNotOpenTheFolderPicker => '無法開啟資料夾選擇視窗。';

  @override
  String get couldNotOpenTheLink => '無法開啟連結';

  @override
  String get couldNotReadAppVersion => '無法讀取軟體版本';

  @override
  String get couldNotReadHostPermissionsTryAgain => '暫時無法取得受控權限，請重試。';

  @override
  String get couldNotReadImage => '無法讀取圖片';

  @override
  String get couldNotReadImageChooseADifferentImage => '無法讀取所選圖片，請改用其他圖片重試';

  @override
  String get couldNotSignOutThisDevice => '無法登出裝置';

  @override
  String get couldNotStartLinking => '無法開始綁定';

  @override
  String get couldNotStartTheExtendedDisplayStream => '主機無法開始串流延伸螢幕';

  @override
  String get couldnTCreateTheLoginKey => '無法建立登入金鑰';

  @override
  String get couldnTFindTheAccount => '找不到帳號';

  @override
  String get couldnTGetTheLoginKey => '無法取得登入金鑰';

  @override
  String get couldnTLoadLinkedPlatformAccounts => '無法取得第三方帳號的綁定資訊';

  @override
  String get couldnTLoadQuickLaunchApps => '無法取得快速啟動清單';

  @override
  String get couldnTLoadTheAccount => '無法取得帳號資訊';

  @override
  String get couldnTLoadTheDeviceList => '無法取得裝置清單';

  @override
  String get couldnTRemoveTheLoginKey => '無法移除登入金鑰';

  @override
  String get couldnTRemoveTheRecoveryEmail => '無法移除備援信箱';

  @override
  String get couldnTSend => '傳送失敗';

  @override
  String get couldnTSendTheCode => '驗證碼傳送失敗';

  @override
  String get couldnTSetThePassword => '無法設定密碼';

  @override
  String get couldnTStartLinkingPleaseTryAgain => '無法開始綁定，請重試';

  @override
  String get couldnTStartTheSignInPleaseTryAgain => '無法開始登入，請重試';

  @override
  String get couldnTUnlinkPleaseTryAgain => '解除綁定失敗，請重試';

  @override
  String get couldnTUpdateTheEmail => '無法更新電子郵件地址';

  @override
  String get couldnTUpdateTheProfile => '無法更新個人資料';

  @override
  String get couldnTUpdateTheRecoveryEmail => '無法更新備援信箱';

  @override
  String get create => '新增';

  @override
  String get createAccount => '註冊新帳號';

  @override
  String get cropAvatar => '裁切頭像';

  @override
  String get cropAvatarReset => '重設';

  @override
  String get cropAvatarRotate => '旋轉';

  @override
  String get currentEmail => '目前的電子郵件地址';

  @override
  String get custom => '自訂';

  @override
  String get customFrameRate => '自訂影格速率';

  @override
  String get customResolution => '自訂解析度';

  @override
  String customResolutionLabel(Object width, Object height) {
    return '自訂 - $width×$height';
  }

  @override
  String get dPadDown => '方向鍵 ↓';

  @override
  String get dPadLeft => '方向鍵 ←';

  @override
  String get dPadRight => '方向鍵 →';

  @override
  String get dPadUp => '方向鍵 ↑';

  @override
  String get dailySessionLimit => '今日遠端控制次數已達安全驗證門檻，請先完成人機驗證';

  @override
  String get dark => '深色';

  @override
  String defaultServerName(Object server) {
    return '預設官方伺服器（$server）';
  }

  @override
  String get deleteAccount => '永久刪除帳號';

  @override
  String deleteItemPrompt(Object name) {
    return '要刪除「$name」嗎？';
  }

  @override
  String get deny => '拒絕';

  @override
  String get destinationExistsOrFolderChanged => '目標檔案已存在或資料夾已變更';

  @override
  String get destinationFolderChanged => '目標資料夾已變更';

  @override
  String get detailsMode => '詳細';

  @override
  String get detectedNetworkAdapter => '已識別實體網卡';

  @override
  String get device => '裝置';

  @override
  String get deviceAnnotationsSaveFailed => '儲存失敗，請稍後重試';

  @override
  String get deviceConfirmationTimedOut => '等待目標裝置確認逾時';

  @override
  String get deviceDisplayName => '本機顯示名稱';

  @override
  String deviceFingerprint(Object fingerprint) {
    return '裝置指紋$fingerprint';
  }

  @override
  String get deviceId => '本機裝置ID';

  @override
  String get deviceIdConflictPleaseTryAgain => '裝置ID衝突，請重試';

  @override
  String get deviceNameUpdated => '已更新裝置名稱';

  @override
  String get deviceNote => '裝置備註';

  @override
  String get deviceOperationFailed => '無法完成操作，請檢查網路與目標電腦的狀態後重試';

  @override
  String get deviceRemoved => '已移除裝置';

  @override
  String get deviceSignedOut => '裝置已登出帳號';

  @override
  String get deviceStatusChangedRefreshAndTryAgain => '裝置狀態已變更，請重新整理後重試。';

  @override
  String get deviceTagBlue => '藍色';

  @override
  String get deviceTagColor => '標籤顏色';

  @override
  String get deviceTagGreen => '綠色';

  @override
  String get deviceTagNone => '預設顏色';

  @override
  String get deviceTagOrange => '橘色';

  @override
  String get deviceTagPurple => '紫色';

  @override
  String get deviceTagRed => '紅色';

  @override
  String get deviceUnavailable => '裝置目前無法使用';

  @override
  String get devices => '裝置管理';

  @override
  String directAndRelayFailed(Object directError, Object relayError) {
    return '連線失敗（$directError，$relayError）';
  }

  @override
  String directConnectionRetry(Object attempt, Object total) {
    return '正在重新嘗試直連（$attempt/$total）…';
  }

  @override
  String get directP2PConnectionFailed => '直接連線/P2P連線失敗';

  @override
  String get directVideoUdpPacketSize => '直連視訊UDP封包大小';

  @override
  String get directoryListingExpired => '遠端資料夾已變更或清單已過期，請重新整理';

  @override
  String get disablePrivacyScreen => '關閉隱私螢幕';

  @override
  String get disabled => '未開啟';

  @override
  String get disconnect => '中斷';

  @override
  String get disconnectAndBlockHint => '此操作會中斷目前的遠端控制，並阻止對方帳號控制您帳號下的裝置。';

  @override
  String get disconnectDisplay => '中斷延伸螢幕連線';

  @override
  String get disconnectLabel => '中斷遠端連線';

  @override
  String get disconnectRemoteControl => '中斷遠端控制';

  @override
  String get displayAlreadyConnected => '此裝置已作為延伸螢幕連線';

  @override
  String displayAlreadyConnectedLabel(Object device) {
    return '「$device」已作為延伸螢幕連線';
  }

  @override
  String get displayDeviceBusy => '目標裝置忙碌中，無法作為延伸螢幕';

  @override
  String get displayInvitationDeclined => '對方已拒絕作為延伸螢幕連線';

  @override
  String displayInviteAccepted(Object device) {
    return '「$device」已接受邀請，正在建立延伸螢幕…';
  }

  @override
  String displayInviteFailed(Object error) {
    return '邀請失敗：$error';
  }

  @override
  String displayInviteSent(Object device) {
    return '已傳送延伸螢幕邀請給「$device」，請在目標裝置確認…';
  }

  @override
  String get displayMenu => '顯示器';

  @override
  String get displayName => '顯示名稱';

  @override
  String get displayNameChangeCooldown => '名稱剛修改過，請稍後再試';

  @override
  String displayNameRetry(Object remaining) {
    return '請在$remaining後再修改名稱';
  }

  @override
  String get displaySettings => '系統顯示設定';

  @override
  String get download => '下載';

  @override
  String get downloadComplete => '下載完成';

  @override
  String get downloadIncompleteOrFileAlreadyExists => '下載未完成或目標檔案已存在';

  @override
  String get dragToRepositionScrollOrSlideToZoom => '拖曳調整位置，以滾輪或滑桿縮放';

  @override
  String get drives => '磁碟清單';

  @override
  String get duplicateFilename => '檔名重複';

  @override
  String durationHours(Object hours) {
    return '$hours小時';
  }

  @override
  String durationHoursMinutes(Object hours, Object minutes) {
    return '$hours小時$minutes分鐘';
  }

  @override
  String durationMinutes(Object minutes) {
    return '$minutes分鐘';
  }

  @override
  String durationMinutesSeconds(Object minutes, Object seconds) {
    return '$minutes分$seconds秒';
  }

  @override
  String durationSeconds(Object seconds) {
    return '$seconds秒';
  }

  @override
  String get edit => '編輯';

  @override
  String get editDeviceAnnotations => '備註和顏色標籤';

  @override
  String get editMapping => '編輯連接埠對應';

  @override
  String get editMappingText => '編輯對應文字';

  @override
  String get editText => '編輯文字';

  @override
  String get email => '電子郵件';

  @override
  String get emailAddress => '電子郵件';

  @override
  String get emailAddressDoesNotMatch => '電子郵件地址不符';

  @override
  String emailChangeCooldown(Object remaining) {
    return '每24小時只能變更一次電子郵件地址，請在$remaining後重試';
  }

  @override
  String get emailChangeLimit => '每24小時只能變更一次電子郵件地址，請稍後再試';

  @override
  String get emailNotLinked => '尚未綁定電子郵件';

  @override
  String get emailVerificationCode => '電子郵件驗證碼';

  @override
  String get emailCodeSpamHint => '選擇收取驗證碼後，若沒收到電子郵件，請查看垃圾郵件匣。';

  @override
  String get enable2Fa => '開啟2FA';

  @override
  String get enableClipboardFilePastingByDefault => '預設允許從剪貼簿貼上檔案';

  @override
  String get enableFixedSecurityCode => '啟用固定安全碼';

  @override
  String enableGamepadMapping(Object mapping) {
    return '啟用連接埠對應$mapping';
  }

  @override
  String get enableInput => '啟用輸入';

  @override
  String get enableMicrophoneMayPlayOnHost => '開啟麥克風（聲音可能在受控端播放）';

  @override
  String get enablePrivacyScreen => '開啟隱私螢幕';

  @override
  String get enableSharedClipboardByDefault => '預設開啟共用剪貼簿';

  @override
  String get enableTargetFileTransfer =>
      '請在目標裝置開啟獨立檔案傳輸。若已開啟，請確認目標裝置和伺服器都支援在遠端控制關閉時傳輸檔案。';

  @override
  String get enableWindowsFileTransfer =>
      '目標裝置未開啟獨立檔案傳輸，請在目標Windows電腦的「設定 → 獨立檔案傳輸」開啟。';

  @override
  String get encoderMode => '編碼器模式';

  @override
  String get encodingScaleHint => '只限制串流編碼尺寸，超過時會等比例縮小，不變更顯示器的實體解析度。';

  @override
  String get encodingSizeHint => '串流尺寸超過上限時會等比例縮小，不會變更遠端顯示器的解析度。';

  @override
  String get encryptedTransport => '加密傳輸';

  @override
  String get encryptionScopeHint => '伺服器要求加密時，即使關閉此選項，連線仍會加密。';

  @override
  String get engineIsnTReady => '引擎尚未就緒';

  @override
  String get enter065535 => '請輸入0至65535';

  @override
  String get enter6DigitCode => '請輸入6位數驗證碼';

  @override
  String get enterAFolderOrApplicationPathExeApp => '輸入資料夾或應用程式路徑（.exe、.app）';

  @override
  String get enterANameAValidHostAndPorts => '請填寫名稱、有效的目標位址和1至65535之間的連接埠。';

  @override
  String get enterAValidEmailAddress => '請輸入有效的電子郵件地址';

  @override
  String get enterAnAbsoluteLocalFolderPath => '請輸入本機資料夾的絕對路徑';

  @override
  String get enterAnotherDeviceS9DigitId => '請輸入其他裝置的9位數裝置ID';

  @override
  String get enterAtLeast8Characters => '密碼至少須有8個字元';

  @override
  String get enterDeviceId => '請輸入裝置ID';

  @override
  String get enterEmailAddress => '電子郵件地址';

  @override
  String enterFpsRange(Object min, Object max) {
    return '請輸入$min至$max FPS';
  }

  @override
  String get enterLoginKeyStartingWithOsmk => '輸入以osmk_開頭的登入金鑰';

  @override
  String get enterPassword => '請輸入密碼';

  @override
  String enterRangeFromOne(Object max) {
    return '請輸入1至$max';
  }

  @override
  String get enterRecoveryEmail => '請輸入備援信箱';

  @override
  String get enterText => '輸入文字';

  @override
  String get enterTextLabel => '輸入文字…';

  @override
  String get enterThe6DigitEmailCode => '請輸入6位數電子郵件驗證碼';

  @override
  String get enterTheCodeFromYourAuthenticator => '輸入驗證器顯示的驗證碼';

  @override
  String get enterYourLoginKey => '請輸入登入金鑰';

  @override
  String get escReleasesTheMouse => '按Esc釋放滑鼠';

  @override
  String get establishingADirectConnection => '正在建立直接連線';

  @override
  String get exitFullscreen => '離開全螢幕';

  @override
  String get exitPrivacyModeShortcut => '在本機按⌃⌥⇧P可結束隱私螢幕並中斷連線。';

  @override
  String get extendThisScreen => '作為本機延伸螢幕';

  @override
  String get extendedDisplay => '延伸顯示器';

  @override
  String get extendedDisplayChange => '變更';

  @override
  String get extendedDisplaySameAccount => '無線延伸顯示器僅支援同一帳號的裝置';

  @override
  String get externalQr => ' - 外部掃碼';

  @override
  String get failedToInitializeTheTransport => '網路傳輸初始化失敗';

  @override
  String get failedToInitializeTheVideoCanvas => '無法顯示遠端畫面，請重新連線。';

  @override
  String get failedToStartTheDecoder => '無法啟動解碼';

  @override
  String get fileAccess => '檔案存取';

  @override
  String get fileAccessRevoked => '檔案傳輸授權已撤銷';

  @override
  String get fileAlreadyExistsChooseAnotherLocalFolder => '本機已有同名檔案，請選擇其他資料夾。';

  @override
  String get fileChangedBeforeTransfer => '檔案在傳輸前已變更';

  @override
  String get fileChannelConnected => '檔案傳輸通道已連線';

  @override
  String get fileChannelDisconnected => '檔案傳輸通道已中斷';

  @override
  String get fileDirectConnectionFailed => '無法建立P2P直連。檔案傳輸僅支援P2P。';

  @override
  String get fileOperationTimedOut => '等待檔案操作逾時';

  @override
  String get fileProviderSettingsHint =>
      '在「登入項目與延伸功能」啟用Osmium檔案提供者，即可在Finder查看傳輸進度。';

  @override
  String get fileReadyToPaste => '檔案已可貼上';

  @override
  String get fileSaveConflict => '無法儲存，檔案已存在或磁碟無法使用';

  @override
  String get fileTooLarge => '檔案過大';

  @override
  String get fileTransfer => '檔案傳輸';

  @override
  String get fileTransferComplete => '檔案傳輸完成';

  @override
  String get fileTransferDisconnected => '檔案傳輸連線已中斷';

  @override
  String get fileTransferFailed => '檔案傳輸失敗';

  @override
  String fileTransferTitle(Object device) {
    return '檔案傳輸 - $device';
  }

  @override
  String get fixedCodeLengthHint => '固定安全碼至少須有4個字元';

  @override
  String get fixedFrameRate => '以固定影格速率傳送';

  @override
  String get fixedSecurityCode => '使用固定安全碼';

  @override
  String get fixedSecurityCodeLabel => '固定安全碼';

  @override
  String get folderPath => '資料夾路徑';

  @override
  String get folderUnavailable => '資料夾無法使用';

  @override
  String get frameRateLimit => '影格速率上限';

  @override
  String get fullControl => '可使用鍵盤與滑鼠';

  @override
  String get fullscreen => '全螢幕';

  @override
  String get fullscreenLabel => '全螢幕檢視';

  @override
  String gamepadBindingAssigned(Object button, Object target) {
    return '已將[$button]綁定至$target';
  }

  @override
  String gamepadBindingCleared(Object button) {
    return '已解除[$button]的綁定';
  }

  @override
  String gamepadListening(Object button) {
    return '正在等候[$button]輸入 - 請按下實體控制器按鍵或推動搖桿…';
  }

  @override
  String get gamepadMapper => '遊戲控制器對應';

  @override
  String get gamepadTestHint => '點選控制器圖中的按鍵或搖桿即可自訂對應。';

  @override
  String get general => '一般';

  @override
  String get generate => '隨機產生';

  @override
  String get generatedMapping => '按鍵對應預覽';

  @override
  String get grantAccess => '前往授權';

  @override
  String get grantFileAccess => '允許存取檔案';

  @override
  String get grantMicrophoneAccess => '請授予麥克風權限';

  @override
  String get granted => '已授權';

  @override
  String get guide => 'Guide首頁鍵';

  @override
  String get hardwareEncoderUnavailable => '受控端無法使用硬體編碼，請改用自動編碼或檢查顯示卡驅動程式';

  @override
  String get hardwareEncoding => '硬體編碼';

  @override
  String get hdrStreaming => 'HDR串流';

  @override
  String get hdrStreamingHint => '受控端開啟HDR時使用10位元PQ串流和自動色調對應';

  @override
  String get hideCode => '隱藏驗證碼';

  @override
  String get hidePerformanceStats => '隱藏效能統計';

  @override
  String get holdStartForGamepadMouse => '長按Start鍵啟用手把滑鼠';

  @override
  String hostCodecUnsupported(Object codec) {
    return '受控端不支援目前的$codec編碼模式';
  }

  @override
  String get hostControllerOnly => '僅受控端 → 主控端';

  @override
  String get hostDirectVideoUdpPacketSize => '受控端直連視訊UDP封包大小';

  @override
  String hostEncoderInitFailed(Object codec) {
    return '受控端的$codec視訊編碼器初始化失敗';
  }

  @override
  String get hostEncoderStopped => '受控端視訊編碼器停止回應，已結束本次連線。請重新連線';

  @override
  String hostEncoderUnavailable(Object codec) {
    return '受控端不支援或無法啟動$codec硬體編碼，請切換編碼格式或改用自動編碼';
  }

  @override
  String get hostEncryptionMismatch => '加密設定不一致，請在控制端和受控端同時開啟或關閉加密。';

  @override
  String get hostEndedTheSession => '受控端已主動中斷連線';

  @override
  String get hostEngineUnavailable => '受控引擎無法使用。';

  @override
  String get hostPermissionsExpired => '受控權限已失效，請點選「允許遠端連線」。';

  @override
  String get hostScreenCaptureInitializationFailed => '受控端無法初始化螢幕擷取';

  @override
  String get hostTimedOut => '主機回應逾時';

  @override
  String get hostTransferPermissionHint => '目標裝置未開啟獨立檔案傳輸，請在該裝置設定中檢查授權。';

  @override
  String get hostVideoEncoderInitializationFailed => '受控端視訊編碼器初始化失敗';

  @override
  String get hostVirtualAudioDriverIsUnavailable => '受控端的虛擬音訊驅動程式尚未就緒，無法啟用';

  @override
  String get hostingRequiresMacos123OrLater => '受控功能需要macOS 12.3或更新版本。';

  @override
  String get imagesMustBe20MbOrSmaller => '圖片不得超過20 MB';

  @override
  String get inProgress => '進行中';

  @override
  String get inReview => '審核中';

  @override
  String get inUse => '受控中';

  @override
  String get incoming => '受控';

  @override
  String get incomingConnectionAlerts => '受控連線提醒';

  @override
  String incomingConnectionPrompt(
    Object device,
    Object deviceId,
    Object action,
    Object ip,
  ) {
    return '裝置「$device」- $deviceId要求$action。\n來源IP：$ip\n\n要允許連線嗎？';
  }

  @override
  String get incomingRemoteControlRequest => '收到遠端控制要求';

  @override
  String get incompatibleRemoteVersions => '兩部裝置的Osmium版本不相容，請更新雙方的Osmium後重試。';

  @override
  String get incorrect2FaCodePleaseTryAgain => '動態驗證碼有誤，請重試';

  @override
  String get incorrectAccessCode => '遠端控制碼有誤，對方拒絕連線';

  @override
  String get incorrectCode => '驗證碼有誤';

  @override
  String get incorrectEmailOrPassword => '電子郵件地址或密碼有誤';

  @override
  String get inputControlNotAllowed => '受控端尚未允許鍵盤與滑鼠操作';

  @override
  String get interfaceLanguage => '介面語言';

  @override
  String get invalidAccessCode => '存取碼無效';

  @override
  String get invalidAuthorizationSession => '授權連線無效';

  @override
  String get invalidDeviceId => '目標裝置識別碼無效';

  @override
  String get invalidOrRevokedLoginKey => '登入金鑰無效或已移除';

  @override
  String get invalidQrSession => '掃碼連線無效';

  @override
  String get invalidResumeRequest => '續傳要求無效';

  @override
  String get invalidServerAddress => '請輸入有效的伺服器位址，或留空使用預設官方伺服器。';

  @override
  String get invalidSessionOrAccessDenied => '登入狀態無效，或無權操作此裝置';

  @override
  String get invalidSignInQrCode => '登入QR碼不存在或已失效';

  @override
  String invertedAxis(Object axis) {
    return '$axis（反向）';
  }

  @override
  String get inviting => '邀請中…';

  @override
  String itemCount(Object count) {
    return '$count個項目';
  }

  @override
  String get keyGenerationFailed => '金鑰產生失敗';

  @override
  String get keyNegotiationFailed => '金鑰協商失敗';

  @override
  String get keyboardAndMouse => '鍵盤和滑鼠控制';

  @override
  String get keyboardMousePermissionHint => '請在系統對話框中同時允許鍵盤和滑鼠控制。';

  @override
  String get lanAddress => '電腦的區域網路IPv4位址';

  @override
  String get lanAllow => '配對碼相符，允許配對';

  @override
  String get lanAllowControl => '允許區域網路裝置控制本機';

  @override
  String get lanAuthorized => '已授權的主控裝置';

  @override
  String get lanBusy => '裝置忙碌中，請稍後重試。';

  @override
  String get lanPairingRateLimited => '配對要求過於頻繁，請稍後重試。';

  @override
  String get lanInvalidPairingCode => '配對QR碼已失效，請重新掃描電腦顯示的QR碼。';

  @override
  String get lanConnected => '區域網路已連線';

  @override
  String get lanConnecting => '正在建立區域網路直連';

  @override
  String get lanControlHint => '開啟後，附近的裝置可要求配對。核對配對碼並允許後才能連線。';

  @override
  String get lanDenied => '已取消配對或連線。';

  @override
  String get lanDirectHint => '未找到，可嘗試直接連線';

  @override
  String get lanDisconnected => '區域網路連線已中斷';

  @override
  String get lanEnableHostFirst => '請先開啟本機遠端控制並完成系統授權。';

  @override
  String get lanForgetHint => '下次連線時須重新配對。';

  @override
  String get lanFull => '配對清單已滿，請移除不再使用的裝置。';

  @override
  String get lanHostOnly => '僅允許控制本機';

  @override
  String get lanShowPairingQr => '手機掃碼配對';

  @override
  String get lanHidePairingQr => '收合QR碼';

  @override
  String get lanPairingQrHint =>
      '請用同一區域網路內的手機開啟Osmium掃描。掃碼即授權配對，僅向信任的裝置顯示。QR碼每分鐘更新，使用一次或收合後即失效。';

  @override
  String get lanPairingQrNoNetwork => '找不到可用的區域網路IPv4位址，請連線至區域網路。';

  @override
  String get lanIdentityMismatch => '裝置憑證不符，請核對對方裝置身分。';

  @override
  String get lanIncoming => '收到區域網路配對要求';

  @override
  String get lanIncomingHint => '配對後，此裝置可透過區域網路存取本機。請僅在主控端顯示相同配對碼時允許。';

  @override
  String get lanInvalidAddress => '請使用同一區域網路內的IPv4位址，連接埠範圍為1024至65535。';

  @override
  String get lanMedia => '無法建立加密的區域網路串流。';

  @override
  String get lanNearbyAndPaired => '附近和已配對的電腦';

  @override
  String get lanNoPeers => '找不到電腦，請在對方電腦開啟區域網路控制，或手動輸入區域網路位址。';

  @override
  String get lanNotPaired => '未配對';

  @override
  String get lanPair => '配對';

  @override
  String get lanPairClosed => '請在舊版受控電腦允許新裝置配對，或更新用戶端。';

  @override
  String get lanPort => '連接埠';

  @override
  String get lanProbe => '探測';

  @override
  String get lanReject => '取消配對';

  @override
  String get lanRevoke => '撤銷授權';

  @override
  String get lanRevoked => '裝置未獲授權，請移除舊配對後重新配對。';

  @override
  String get lanSaved => '已配對';

  @override
  String get lanScanning => '正在探測';

  @override
  String get lanSearch => '重新探測';

  @override
  String get lanSearchFailed => '搜尋失敗，請檢查本機網路權限和網路連線。';

  @override
  String get lanStorage => '無法讀取或儲存配對資訊，請檢查系統金鑰儲存區。';

  @override
  String get lanSuccess => '配對成功';

  @override
  String get lanTimeout => '區域網路要求逾時。';

  @override
  String get lanUnavailable => '連線失敗，請檢查本機網路權限和對方的區域網路設定。';

  @override
  String get lanVerify => '等待電腦確認配對';

  @override
  String get lanVerifyHint => '請在受控電腦核對配對碼，確認相符後才允許。若不相符，請取消。';

  @override
  String get lanVerifying => '正在驗證區域網路裝置';

  @override
  String get lanWaiting => '正在等候已配對的裝置重新連上區域網路…';

  @override
  String get languageName => '繁體中文（台灣）';

  @override
  String get languageSystem => '跟隨系統';

  @override
  String largeFolderLimit(Object count) {
    return '資料夾較大，最多顯示$count項';
  }

  @override
  String get lastActiveTime => '上次活動時間';

  @override
  String get lastLoginIp => '最近登入IP';

  @override
  String get launchAtStartup => '開機時自動啟動';

  @override
  String get launchAtStartupDescription => '登入系統後自動啟動Osmium。';

  @override
  String get launchExitedEarly => '程式在視窗開啟前已結束。';

  @override
  String get launchLocally => '直接在本機啟動';

  @override
  String get launchRemoteControl => '啟動並遠端控制';

  @override
  String get launchTargetNotFound => '目標資料夾中沒有有效的可執行檔';

  @override
  String get launchVerifying => '正在確認目標裝置的連線狀態、權限與程式資料夾…';

  @override
  String get launchWaitingForWindow => '檢查完成，正在啟動程式並等待視窗移至前景…';

  @override
  String get launchWindowTimeout => '等待程式視窗移至前景逾時，請檢查目標電腦的狀態';

  @override
  String launchingApp(Object app) {
    return '正在啟動$app';
  }

  @override
  String get layoutExchangeMore => '下一頁';

  @override
  String get layoutExchangePrevious => '上一頁';

  @override
  String get layoutIconRejectedBody =>
      '您提交的按鍵配置圖示未通過審核，本次變更未發布。請在發布記錄中改用符合社群規範的圖示後重新提交。';

  @override
  String get layoutIconRejectedTitle => '按鍵配置圖示未通過審核';

  @override
  String get layoutShareMessageTitle => '收到新的按鍵配置';

  @override
  String get layoutShareSender => '分享者';

  @override
  String get leftBumperLb => 'LB左肩鍵';

  @override
  String get leftStickClickL3 => 'L3按下左搖桿';

  @override
  String get leftStickXAxis => '左搖桿X軸';

  @override
  String get leftStickYAxis => '左搖桿Y軸';

  @override
  String get leftTriggerLt => 'LT左扳機';

  @override
  String get light => '淺色';

  @override
  String get limitFrameRateAndBitrate => '限制影格速率和位元速率';

  @override
  String get link => '綁定';

  @override
  String get linkEmail => '綁定電子郵件地址';

  @override
  String get linkEmailAndPasswordHint => '請先綁定電子郵件地址並設定登入密碼，再進行此操作';

  @override
  String get linked => '已綁定';

  @override
  String get linkedAccountsLoadFailed => '無法取得第三方平台的綁定狀態，請稍後重試';

  @override
  String get linkingIncomplete => '綁定未完成';

  @override
  String linuxDecoderResolutionLimit(Object width, Object height) {
    return '原始解析度超過Linux解碼上限，已改為要求$width×$height的串流';
  }

  @override
  String get linuxDisplayRequirements =>
      '目前的桌面不支援遠端控制，請使用X11或支援遠端控制入口的Wayland桌面。';

  @override
  String loadMoreCount(Object count) {
    return '載入更多（已顯示$count項）';
  }

  @override
  String get loadingApps => '正在載入程式清單…';

  @override
  String get loadingLinkedAccounts => '正在取得第三方平台的綁定狀態…';

  @override
  String get local => '本機';

  @override
  String localDeviceLabel(Object device) {
    return '$device（本機）';
  }

  @override
  String get localListenerClosed => '已停止本機監聽。';

  @override
  String get localListenerFailed => '本機監聽失敗。';

  @override
  String get localNetworkDevices => '區域網路裝置';

  @override
  String get localPort => '本機連接埠';

  @override
  String get localPortListenFailed => '無法監聽本機連接埠，請檢查連接埠是否已被使用。';

  @override
  String get lock => '鎖定';

  @override
  String get lockAccount => '鎖定帳號';

  @override
  String get lockAppWindowWhileControlled => '受控期間鎖定應用程式視窗';

  @override
  String get lockLabel => '鎖定螢幕';

  @override
  String get lockMouse => '鎖定滑鼠';

  @override
  String get lockOnDisconnectHint => '受控串流結束後鎖定本機螢幕，須授予Osmium輔助使用權限。';

  @override
  String get lockScreenAfterAnIncomingStreamEnds => '串流結束後自動鎖定螢幕';

  @override
  String get locked => '已鎖定';

  @override
  String get loggedInDevices => '已登入的裝置';

  @override
  String get loginHistoryPastYear => '近一年登入記錄';

  @override
  String get loginKey => '登入金鑰';

  @override
  String get loginPassword => '登入密碼';

  @override
  String get loginPasswordAlreadySet => '此帳號已設定登入密碼';

  @override
  String get manageBlacklist => '管理封鎖清單';

  @override
  String get manageKeys => '管理金鑰';

  @override
  String get manualOnly => '僅手動更新';

  @override
  String get mappingPairHint => '請用逗號分隔「輸出:輸入」，輸出不得重複。';

  @override
  String get maximumCaptureFrameRate => '擷取影格速率上限';

  @override
  String get maximumCaptureResolution => '擷取解析度上限';

  @override
  String get maximumLimitOf10LoginKeysReached => '登入金鑰已達上限（10個）';

  @override
  String get maximumQuickLaunchAppLimitReached100Apps => '快速啟動程式已達上限（100個）';

  @override
  String get maximumVideoBitrate => '視訊位元速率上限';

  @override
  String get menuStart => 'Menu功能表鍵';

  @override
  String get messageCenter => '訊息中心';

  @override
  String get messageCenterDelete => '刪除訊息';

  @override
  String get messageCenterDeleteBody => '這則訊息將從您的雲端訊息中心和所有已登入的裝置移除，無法復原。';

  @override
  String get messageCenterDeleteFailed => '無法刪除訊息，請重新整理後重試。';

  @override
  String get messageCenterDeleteSignIn => '請先登入再刪除訊息。';

  @override
  String get messageCenterDeleteTitle => '要永久刪除這則訊息嗎？';

  @override
  String get messageCenterEmpty => '尚無訊息';

  @override
  String get messageCenterLoadFailed => '無法載入訊息，請重試。';

  @override
  String get messageCenterMarkAllRead => '全部標示為已讀';

  @override
  String get messageCenterMore => '載入更多';

  @override
  String get messageNoEmail => '尚未綁定電子郵件';

  @override
  String get microphone => '麥克風';

  @override
  String get microphonePassthrough => '麥克風直通';

  @override
  String get min4Characters => '至少4個字元';

  @override
  String get missingLoginCredentials => '缺少登入認證資料';

  @override
  String get missingSignInCredentialsPleaseTryAgain => '缺少登入認證資料，請重試';

  @override
  String get more => '更多';

  @override
  String get mouseInput => '滑鼠與操作';

  @override
  String get multiControllerSupport => '允許連接多個遊戲控制器';

  @override
  String get muteHostFailed => '無法切換受控端靜音狀態，請重試';

  @override
  String get muteHostSpeakers => '將受控端喇叭靜音';

  @override
  String get muteHostSpeakersOnConnection => '連線時將受控端喇叭靜音';

  @override
  String get muteWhenUnfocused => '視窗失去焦點時靜音';

  @override
  String get muted => '已關閉聲音';

  @override
  String get mutedLabel => '靜音';

  @override
  String get myDevice => '本機裝置';

  @override
  String get myDevices => '我的裝置';

  @override
  String get name => '名稱';

  @override
  String get navigationBack => '上一步';

  @override
  String get network => '網路';

  @override
  String get networkOsd => '網路監測浮層';

  @override
  String get networkOsdLarge => '大';

  @override
  String get networkOsdMedium => '中';

  @override
  String get networkOsdSize => '網路浮層大小';

  @override
  String get networkOsdSmall => '小';

  @override
  String osdSignalProtocol(String protocol) {
    return '信令$protocol';
  }

  @override
  String osdRelayProtocol(String protocol) {
    return '中繼$protocol';
  }

  @override
  String get networkOsdTitle => '網路';

  @override
  String osdLossPercent(Object percent) {
    return '封包遺失$percent%';
  }

  @override
  String get osdPositionLocked => '鎖定浮層位置';

  @override
  String get osdPositionReset => '重設浮層位置';

  @override
  String get performanceOverlay => '效能浮層';

  @override
  String get networkAdapterWakeEnvironment => '網卡與喚醒環境';

  @override
  String networkException(Object error) {
    return '網路連線失敗：$error';
  }

  @override
  String get networkInterrupted => '網路連線已中斷';

  @override
  String get networkReconnecting => '網路連線中斷，正在重新連線…';

  @override
  String get newLoginKey => '新增登入金鑰';

  @override
  String get newPassword => '新密碼';

  @override
  String get newPasswordLabel => '設定新密碼';

  @override
  String newVersionAvailable(Object version) {
    return '有新版本$version';
  }

  @override
  String get noAccountFoundForThisEmailAddress => '找不到使用此電子郵件地址的帳號';

  @override
  String get noAppsAddedYet => '尚未新增程式';

  @override
  String get noControllerDetected => '尚未連接手把';

  @override
  String get noDisplaysAvailable => '尚無可用的延伸螢幕裝置';

  @override
  String get noDownloadLinkAvailable => '目前沒有可用的下載連結。';

  @override
  String get noFoldersAvailable => '目前沒有可用的資料夾。';

  @override
  String get noLoginKeys => '尚無登入金鑰';

  @override
  String get noLoginRecordsInThePastYear => '近一年內沒有登入記錄';

  @override
  String get noRecentConnections => '尚無連線記錄';

  @override
  String get noRecoveryEmailSet => '未設定備援信箱';

  @override
  String get noRemoteControlRecordsInThePastYear => '近一年內沒有遠端控制記錄';

  @override
  String get noVideoReceived => '未收到串流畫面，請檢查網路或切換視訊編碼後重試';

  @override
  String get notConnectedToSignalingYetTryAgainShortly => '暫時無法連線至伺服器，請稍後重試。';

  @override
  String get notGranted => '未授權';

  @override
  String get notLinked => '未綁定';

  @override
  String get notSet => '尚未設定';

  @override
  String get notSignedIn => '尚未登入';

  @override
  String get notSignedInLabel => '未登入';

  @override
  String noteCharacterLimit(Object max) {
    return '備註最多$max個字元';
  }

  @override
  String get off => '關閉';

  @override
  String get offLabel => '已關閉';

  @override
  String get offline => '離線';

  @override
  String get onStartupAndAfterSessions => '每次啟動及連線結束後更新';

  @override
  String get onTheMacHostChooseAFolderUnder =>
      '目標裝置尚未允許獨立檔案傳輸，請在目標Mac的「擷取與安全性 → 檔案存取」選擇資料夾並啟用獨立檔案傳輸。';

  @override
  String get online => '上線';

  @override
  String get onlyRegularFilesCanBeUploaded => '只能上傳一般檔案';

  @override
  String get open => '開啟';

  @override
  String get openLabel => '進入';

  @override
  String get openRemoteAssist => '開啟遠端協助';

  @override
  String get openSystemSettings => '開啟系統設定';

  @override
  String get openVerificationPage => '開啟驗證頁面';

  @override
  String get operatingSystem => '作業系統';

  @override
  String get operationFailed => '操作失敗';

  @override
  String get option0ForAuto => '0：自動';

  @override
  String get option2FaSessionExpiredPleaseSignInAgain => '兩步驟驗證已逾時，請重新登入';

  @override
  String get option6DigitCode => '動態驗證碼';

  @override
  String get option6DigitVerificationCode => '6位數字驗證碼';

  @override
  String get orContinueWith => '其他登入方式';

  @override
  String get outgoing => '主控';

  @override
  String get p2PDirect => 'P2P直連';

  @override
  String get parentFolder => '上一層資料夾';

  @override
  String get partialFileExpired => '暫存檔已過期';

  @override
  String get partnerDeviceId => '對方的裝置ID';

  @override
  String get password => '帳號密碼';

  @override
  String get passwordLabel => '驗證密碼';

  @override
  String get passwordMatchesAccount => '密碼不可與使用者名稱或電子郵件地址相同';

  @override
  String get passwordMustBeBetween8And128Characters => '密碼長度須為8到128個字元';

  @override
  String passwordResetCooldown(Object remaining) {
    return '每24小時只能重設一次密碼，請在$remaining後重試';
  }

  @override
  String get passwordResetFailed => '密碼重設失敗';

  @override
  String get passwordResetLimit => '每24小時只能重設一次密碼，請稍後再試';

  @override
  String get passwordResetSuccess => '密碼已重設，請用新密碼登入';

  @override
  String get passwordsDoNotMatch => '兩次輸入的密碼不一致';

  @override
  String get passwordsDoNotMatchLabel => '兩次輸入的密碼不一致';

  @override
  String get pasteFilesInFinder => '在Finder貼上檔案';

  @override
  String get peerResponseTimeout => '等待受控端確認逾時';

  @override
  String get permanentlyDeleteAccount => '要永久刪除帳號嗎？';

  @override
  String get physicalKeyboardShortcutsEnabled => '已開啟';

  @override
  String get pickExecutable => '此資料夾包含多個可執行檔，請選擇要啟動的程式';

  @override
  String get playHostAudio => '播放受控端聲音';

  @override
  String get playMicrophoneAudioOnHost => '在受控端播放麥克風聲音';

  @override
  String get pleaseEnterAValidEmailAddress => '請輸入有效的電子郵件地址';

  @override
  String get pleaseEnterAValidUsername => '請輸入有效的使用者名稱';

  @override
  String get pleaseEnterThe6DigitAuthenticatorCode => '請輸入6位數動態驗證碼';

  @override
  String get pleaseLinkAnEmailAddressFirst => '請先綁定電子郵件地址';

  @override
  String portAccessPrompt(Object device, Object target) {
    return '裝置「$device」要求透過本機存取$target。';
  }

  @override
  String get portEnabled => '已啟用';

  @override
  String get portMapping => '連接埠對應';

  @override
  String get portMappingRequirements => '須建立已加密且允許控制的遠端連線才能啟用連接埠對應。';

  @override
  String get portMappingUnavailable => '受控端暫時無法啟用此連接埠對應。';

  @override
  String get portMappingUnsupported => '對方不支援連接埠對應，或目前的傳輸通道無法使用。';

  @override
  String get portPending => '等待確認';

  @override
  String get portRuleAlreadyExists => '此裝置已有規則使用這個本機連接埠。';

  @override
  String get powerCommandRateLimit => '電源操作過於頻繁，請等幾秒再試';

  @override
  String get powerRestart => '遠端重新啟動';

  @override
  String get powerTargetOffline => '目標電腦離線，無法關機或重新啟動';

  @override
  String get preferredDisplay => '慣用顯示器';

  @override
  String get preparingFileTransfer => '正在準備檔案傳輸…';

  @override
  String get preparingRemoteConnection => '正在準備遠端連線…';

  @override
  String get preventSleepWhileStreaming => '串流時防止進入睡眠';

  @override
  String nativeDisplayResolution(
    Object width,
    Object height,
    Object refreshRate,
  ) {
    return '原生$width×$height @ $refreshRate Hz';
  }

  @override
  String get primary => ' （主要）';

  @override
  String get primaryDisplay => '主要顯示器';

  @override
  String get privacyScreen => '隱私螢幕';

  @override
  String get privacyScreenWallpaper => '隱私螢幕桌布';

  @override
  String get probingForADirectConnection => '正在檢查能否直接連線';

  @override
  String get profileSecurity => '個人資料與安全性';

  @override
  String get profileUpdated => '已更新個人資料';

  @override
  String get qr => ' - 掃碼';

  @override
  String get qrCodeExpired => 'QR碼已失效';

  @override
  String get qrCodeExpiredLabel => 'QR碼已過期，請在電腦版重新整理後再掃描';

  @override
  String get qrCodeSignIn => '掃碼登入';

  @override
  String get qrCodeSignatureCheckFailed => 'QR碼簽章驗證失敗';

  @override
  String get qrSignInFailedRefreshTheCode => '掃碼登入失敗，請重新整理QR碼';

  @override
  String get qrSignInHint => '請確認登入同一帳號的手機或平板電腦已開啟Osmium且在線。';

  @override
  String get qrSignInLocked => '帳號已鎖定，無法授權掃碼登入';

  @override
  String get quality => '畫質';

  @override
  String get quickLaunch => '快速啟動';

  @override
  String get quickLaunchFailed => '啟動失敗，請檢查網路與目標電腦的狀態後重試';

  @override
  String get quickLaunchIsDisabledOnTheTargetComputer => '目標電腦尚未開啟快速啟動';

  @override
  String get quickLaunchNoDevices =>
      '目前沒有已開啟快速啟動的同一帳號線上電腦。請開啟上方的「允許快速啟動程式」，或在其他電腦的設定中開啟。';

  @override
  String get quickLaunchSignIn => '請先登入同一帳號，再使用快速啟動';

  @override
  String get reEnterPassword => '請再次輸入密碼';

  @override
  String get received => '已接收';

  @override
  String receivedFilesCount(Object count) {
    return '已接收$count個檔案';
  }

  @override
  String get receiverFailedToSaveFile => '接收端無法儲存檔案';

  @override
  String get recentConnections => '最近的連線';

  @override
  String recommendedBitrate(Object mbps) {
    return '建議$mbps Mbps';
  }

  @override
  String reconnectCooldown(Object seconds) {
    return '操作過於頻繁，請於$seconds秒後重試';
  }

  @override
  String get reconnectDevice => '重新連線至裝置';

  @override
  String get recoveryEmail => '備援信箱';

  @override
  String get recoveryEmailChangeLimit => '每24小時只能變更一次備援信箱';

  @override
  String get recoveryEmailCode => '備援信箱驗證碼';

  @override
  String get recoveryEmailMustDifferFromPrimaryEmail => '備援信箱不能與主要信箱相同';

  @override
  String recoveryEmailRetry(Object remaining) {
    return '請在$remaining後再變更備援信箱';
  }

  @override
  String get reduceProbeTrafficHint => '路由器容易斷線或卡頓時開啟，以減少同時進行的P2P探測。';

  @override
  String get refresh => '重新整理';

  @override
  String get refreshCode => '更新驗證碼';

  @override
  String get refreshDevicesAfterFailure => '操作失敗。請重新整理裝置清單後重試。';

  @override
  String get refreshFolder => '重新整理資料夾';

  @override
  String get refreshLabel => '更新QR Code';

  @override
  String get refreshRemoteFolderHint => '遠端資料夾已變更或清單無效，請重新整理';

  @override
  String get refreshingSignInState => '正在更新登入狀態';

  @override
  String get registerSignIn => '完成註冊並登入';

  @override
  String get relay => '中繼';

  @override
  String relayQueuePosition(Object position, Object total) {
    return '中繼已滿載，排第$position位，共$total人';
  }

  @override
  String get releaseMouse => '釋放滑鼠';

  @override
  String get rememberRemoteAccessPermission => '記住遠端控制授權';

  @override
  String get remoteAccessUnavailableCheckAgain => '遠端控制暫時無法使用，請重新檢查。';

  @override
  String get remoteAssist => '遠端協助';

  @override
  String get remoteClipboardUnchanged => '未傳送至遠端剪貼簿';

  @override
  String remoteCommandSent(Object command) {
    return '已傳送$command指令';
  }

  @override
  String get remoteControl => '遠端控制';

  @override
  String get remoteControlBlacklist => '遠端控制封鎖清單';

  @override
  String get remoteControlDisabled => '目標電腦尚未允許遠端控制';

  @override
  String get remoteDevice => '遠端裝置';

  @override
  String get remoteDirectoryMissing => '目標電腦上沒有此資料夾，請檢查路徑';

  @override
  String get remoteFileLimitReached => '遠端檔案清單已達顯示上限';

  @override
  String get remoteHistoryPastYear => '近一年遠端控制記錄';

  @override
  String remotePermissionsRequired(Object count, Object permissions) {
    return '允許遠端連線（還需要$count項權限 - $permissions）';
  }

  @override
  String get remotePower => '遠端開關機';

  @override
  String get remotePowerActionFailed => '遠端電源操作失敗';

  @override
  String get remotePowerCanTBeAppliedToThisDevice => '無法對目前的裝置執行遠端電源操作';

  @override
  String get remotePowerDisabled => '目標電腦尚未開啟遠端開關機';

  @override
  String remotePowerFailure(Object reason) {
    return '遠端電源操作失敗（$reason）';
  }

  @override
  String get remotePowerLocked => '帳號已鎖定，無法執行遠端電源操作';

  @override
  String get remotePowerSameAccount => '僅支援對同一帳號的電腦執行遠端電源操作';

  @override
  String get remotePowerSignIn => '請先登入同一帳號，再執行遠端電源操作';

  @override
  String get remotePowerUnsupported => '目標裝置暫不支援遠端開關機，或尚未取得網卡MAC位址';

  @override
  String get remoteUpdate => '遠端更新';

  @override
  String get remoteUpdateBusy => '目標裝置使用中，請待使用完畢後再試。';

  @override
  String get remoteUpdateCurrent => '目標裝置已是最新版本。';

  @override
  String get remoteUpdateFailed => '無法啟動遠端更新，請稍後重試。';

  @override
  String remoteUpdatePrompt(Object device) {
    return '要讓$device檢查並安裝最新版本嗎？更新期間裝置會暫時離線。';
  }

  @override
  String get remoteUpdateStarted => '目標裝置已開始更新。';

  @override
  String get remoteUpdateUnavailable => '目標裝置已離線或尚不支援遠端更新。';

  @override
  String get remoteUpdateUnconfirmed => '尚未收到目標裝置的回應，請稍後查看裝置狀態。';

  @override
  String get remoteUser => '遠端控制使用者';

  @override
  String get remoteWakeNotes => '遠端開機說明';

  @override
  String get removalFailed => '移除失敗';

  @override
  String get remove2Fa => '移除2FA';

  @override
  String get removeDevice => '移除裝置';

  @override
  String get removeFromBlocklist => '要從封鎖清單移除嗎？';

  @override
  String removeItemPrompt(Object name) {
    return '要移除「$name」嗎？';
  }

  @override
  String get removeQuickLaunchApp => '刪除快速啟動項目';

  @override
  String removeQuickLaunchPrompt(Object app) {
    return '確定要移除$app嗎？目標電腦上的程式檔案會保留。';
  }

  @override
  String get removeRecoveryEmail => '要移除備援信箱嗎？';

  @override
  String get rename => '重新命名';

  @override
  String get renameDevice => '重新命名裝置';

  @override
  String get renameFailed => '無法重新命名';

  @override
  String requestFailure(Object reason) {
    return '要求失敗（$reason）';
  }

  @override
  String get requestingCloudRelay => '正在申請雲端中繼';

  @override
  String get resend => '重新取得';

  @override
  String get resetPassword => '找回並重設密碼';

  @override
  String get resetPasswordLabel => '確認重設密碼';

  @override
  String get resetToBlack => '恢復黑畫面';

  @override
  String get resetToStandardControllerLayout => '已還原標準控制器的預設配置';

  @override
  String get resolution => '解析度';

  @override
  String get resolutionLimitHint => '超過Linux解碼上限，請將總像素數降至16,777,216以內';

  @override
  String get restart => '重新啟動';

  @override
  String restartCommandSent(Object device, Object seconds) {
    return '已向「$device」傳送重新啟動指令，目標電腦將在約$seconds秒後重新啟動。';
  }

  @override
  String get restore => '還原';

  @override
  String get restoreAccessibilityHint => '自動鎖定螢幕暫時無法使用，請恢復Osmium的輔助使用權限。';

  @override
  String get restoreDefaults => '還原預設配置';

  @override
  String get restoreHostSpeakers => '恢復受控端喇叭音量';

  @override
  String get restoreTheDefaultLayout => '要還原預設配置嗎？';

  @override
  String resumeConnectionTo(Object target) {
    return '恢復上次中斷的連線 - $target';
  }

  @override
  String get resumeEnterCode => '請重新輸入遠端控制碼';

  @override
  String get resumeTransferFailed => '無法繼續上次的傳輸';

  @override
  String get reuseHostPermissions => '再次開啟遠端控制時優先使用現有權限';

  @override
  String get reverseControlPrompt => '無法連線至正在控制本機的裝置，請先中斷目前的連線。';

  @override
  String get reverseScrollDirection => '反轉滑鼠滾輪方向';

  @override
  String get revoke => '復原';

  @override
  String get revokeLoginKey => '要撤銷登入金鑰嗎？';

  @override
  String get rightBumperRb => 'RB右肩鍵';

  @override
  String get rightStickClickR3 => 'R3按下右搖桿';

  @override
  String get rightStickXAxis => '右搖桿X軸';

  @override
  String get rightStickYAxis => '右搖桿Y軸';

  @override
  String get rightTriggerRt => 'RT右扳機';

  @override
  String get sameAccount => '同一帳號';

  @override
  String get sameAccountControlOnly => '僅登入同一帳號的裝置可操作目標電腦';

  @override
  String get saveLoginKey => '儲存登入金鑰';

  @override
  String get scanWithOsmiumMobileApp => '請使用手機版Osmium掃描QR碼';

  @override
  String get scannedCompleteVerificationOnPhone => '已掃描，請在手機上完成安全驗證';

  @override
  String get screenCaptureTimedOut => '螢幕擷取逾時。';

  @override
  String get screenLockFailed => '無法自動鎖定螢幕，請檢查Osmium的輔助使用權限。';

  @override
  String get screenLocked => '螢幕已鎖定';

  @override
  String get screenRecording => '螢幕錄製';

  @override
  String get screenRecordingPermissionHint => '請先在系統設定中授予Osmium螢幕錄製權限';

  @override
  String get screenRecordingSettingsHint =>
      '目前的Osmium副本尚未取得螢幕錄製權限。若已開啟「螢幕與系統音訊錄製」，請完全結束程式後重新開啟，或查看授權說明。';

  @override
  String get screenSharing => '螢幕共享';

  @override
  String get screenSharingCancelled => '已取消共享授權。按「允許遠端連線」即可重新申請。';

  @override
  String get screenSharingFailed => '無法共享螢幕，請檢查顯示器連線、螢幕錄製和輔助使用權限。';

  @override
  String get screenSharingStopped => '已停止螢幕共享，請檢查授權或重新開啟「允許遠端控制」。';

  @override
  String screenSharingWith(Object controller) {
    return '正在共享螢幕 - $controller';
  }

  @override
  String get secureAccountHint => '在「我的」綁定電子郵件地址並設定登入密碼後，即可使用遠端開關機。';

  @override
  String get securityCheckCancelled => '已取消人機驗證';

  @override
  String get securityVerification => '安全驗證';

  @override
  String get selectPc => '選擇電腦';

  @override
  String get sendClipboard => '傳送剪貼簿內容';

  @override
  String get sendCodeAndContinue => '取得驗證碼並繼續';

  @override
  String get sendFile => '傳送檔案';

  @override
  String get sendInvite => '傳送邀請';

  @override
  String get sent => '已傳送';

  @override
  String get sentToRemoteClipboard => '已傳送至遠端剪貼簿';

  @override
  String get serverUnreachableTitle => '無法連線至伺服器';

  @override
  String get serviceTemporarilyUnavailable => '服務暫時無法使用，請稍後重試';

  @override
  String get sessionAccount => '登入與帳號';

  @override
  String get sessionActionsPaused => '本機正被控制，遠端操作已暫停';

  @override
  String sessionConnected(Object device) {
    return '已連線 - $device';
  }

  @override
  String get sessionEncryptionMismatch => '加密設定不一致，主機和主控端必須同時開啟或關閉加密傳輸';

  @override
  String get sessionEnded => '工作階段已結束';

  @override
  String get sessionExpiredPleaseSignInAgain => '登入狀態已失效，請重新登入';

  @override
  String get sessionExpiredPleaseTryAgain => '驗證已過期，請重試';

  @override
  String get sessionLoadFailed => '遠端控制視窗無法取得連線資料，請關閉後重新連線。';

  @override
  String get sessionNoLongerActive => '遠端控制已結束或控制方已變更，請查看目前的工作階段。';

  @override
  String get sessionResponseTimeout => '未收到操作結果，請確認目前的工作階段狀態。';

  @override
  String get sessionStartUnavailable => '本機目前無法發起遠端控制';

  @override
  String get sessionWindowAlreadyOpen => '此裝置的遠端控制視窗已開啟';

  @override
  String get setEmail => '設定電子郵件地址';

  @override
  String get setPassword => '設定密碼';

  @override
  String get setRecoveryEmail => '設定備援信箱';

  @override
  String get setUpTwoStepVerification => '設定兩步驟驗證';

  @override
  String get settings => '設定';

  @override
  String shareDeviceCredentials(Object deviceId, Object accessCode) {
    return 'Osmium裝置ID：$deviceId - 遠端控制碼：$accessCode';
  }

  @override
  String get sharedFoldersHint =>
      '同一帳號的裝置可在系統權限允許的範圍內瀏覽、上傳和下載檔案。手動開啟後，即使關閉遠端控制也可傳輸檔案。關閉此選項會中斷現有的獨立檔案連線並禁止新連線。';

  @override
  String sharedLayoutDescription(Object layout) {
    return '對方與您分享了按鍵配置「$layout」。';
  }

  @override
  String get sharingThisPc => '本機受控中';

  @override
  String get showCode => '顯示驗證碼';

  @override
  String get showMenuBarIcon => '在選單列顯示圖示';

  @override
  String get showNotificationOnConnection => '連線時顯示系統通知';

  @override
  String get showPerformanceHudByDefault => '預設顯示效能監控浮動視窗';

  @override
  String get showPerformanceStats => '顯示效能統計';

  @override
  String get showSameAccountDevicesInSidebar => '在側邊欄顯示同一帳號的裝置';

  @override
  String showSidebarItem(Object item) {
    return '$item在側邊欄顯示';
  }

  @override
  String get showThisDeviceInSidebar => '在側邊欄顯示本機';

  @override
  String get shutDown => '關機';

  @override
  String get shutDownLabel => '遠端關機';

  @override
  String shutdownCommandSent(Object device, Object seconds) {
    return '已向「$device」傳送關機指令，目標電腦將在約$seconds秒後關機。';
  }

  @override
  String get sidebar => '在側邊欄顯示';

  @override
  String get signIn => '前往登入';

  @override
  String get signInCancelled => '已取消這次掃碼登入';

  @override
  String get signInFailed => '登入失敗';

  @override
  String get signInLabel => '登入現有帳號';

  @override
  String get signInMethodAlreadyLinked => '目前的帳號已綁定此平台';

  @override
  String get signInMethodUnavailable => '目前不支援此登入方式，請稍後再試或使用電子郵件登入';

  @override
  String get signInNow => '立即登入';

  @override
  String get signInRequired => '請先登入帳號';

  @override
  String get signInToInitiateRemoteControl => '請先登入再開始遠端控制';

  @override
  String get signInToTheSameAccountToEnable => '請先登入同一帳號，再開啟檔案傳輸';

  @override
  String get signInToTheSameAccountToUse => '須登入同一帳號才能使用無線延伸顯示器';

  @override
  String get signInToUseWirelessDisplays => '請先登入帳號，再使用無線延伸顯示器';

  @override
  String get signInToYourOsmiumAccountFirst => '請先登入Osmium帳號';

  @override
  String get signInWasNotCompletedPleaseTryAgain => '登入授權未完成，請重試';

  @override
  String get signInWithLoginKey => '使用登入金鑰登入';

  @override
  String get signInWithTheSameAccountOnMobile =>
      '請在30天內以同一帳號開啟手機版的「我的 - 按鍵配置工坊 - 收件匣」或Windows版的「按鍵配置範本 - 管理範本 - 收件匣」。檢查按鍵後，點選「確認接收」。';

  @override
  String get signOut => '登出';

  @override
  String get signOutLabel => '登出裝置';

  @override
  String get signOutOfThisAccount => '要登出目前的帳號嗎？';

  @override
  String signOutPrompt(Object account) {
    return '要登出「$account」嗎？';
  }

  @override
  String get signalingDisconnectedPleaseTryAgain => '與伺服器的連線已中斷，請重試。';

  @override
  String get signalingIsnTAvailableTryAgainShortly => '暫時無法連線至伺服器，請稍後重試。';

  @override
  String get signalingServer => '信令伺服器';

  @override
  String get signalingServerDisconnected => '尚未連線至伺服器';

  @override
  String get signalingUnavailable => '無法連線至伺服器，請檢查網路後重試。';

  @override
  String get signalingUnavailableTryAgain => '無法連線至伺服器，請重試。';

  @override
  String get signedInAccountDevices => '已登入同一帳號的裝置';

  @override
  String get signingIn => '正在登入…';

  @override
  String get softwareEncoding => '軟體編碼';

  @override
  String get softwareUpdate => '軟體更新';

  @override
  String get sourceFileChanged => '來源檔案已變更';

  @override
  String get sourceFileChangedRefreshAndTryAgain => '來源檔案已變更，請重新整理後重試';

  @override
  String get standaloneFileTransfer => '獨立檔案傳輸';

  @override
  String get standaloneTransfersRequireTheSameAccount => '獨立檔案傳輸僅支援同一帳號的裝置';

  @override
  String get standardMode => '標準';

  @override
  String startFolder(Object path) {
    return '起始資料夾：$path';
  }

  @override
  String get startRemoteAssist => '開始遠端協助';

  @override
  String get startRemoteControl => '開始遠端控制';

  @override
  String get startViewing => '開始檢視';

  @override
  String get startingHardwareLowLatencyDecoding => '正在啟動硬體低延遲解碼';

  @override
  String get startingVideoDecoder => '正在啟動視訊解碼';

  @override
  String stepProgress(Object current, Object total) {
    return '步驟$current / $total';
  }

  @override
  String get streamAuthenticationFailed => '串流驗證失敗';

  @override
  String streamStats(Object lossPercent, Object decodeMillis) {
    return '封包遺失$lossPercent% - 解碼$decodeMillis ms';
  }

  @override
  String get streamSystemAudio => '傳送系統音效';

  @override
  String get streamWindowMode => '串流視窗模式';

  @override
  String get stunPort => 'STUN連接埠';

  @override
  String get swapABAndXYFaceButtons => '對調遊戲控制器的A/B與X/Y鍵';

  @override
  String get smartMouseMode => '智慧型滑鼠';

  @override
  String get swapMouseButtons => '對調滑鼠左右鍵';

  @override
  String switchingDisplay(Object display) {
    return '正在切換至顯示器$display';
  }

  @override
  String get syncThisClipboard => '允許同步本機剪貼簿';

  @override
  String get syncingClipboard => '正在同步剪貼簿';

  @override
  String get systemScreenPickerHint => '請在系統對話框選擇要共享的螢幕。';

  @override
  String get systemService => '無人值守系統服務';

  @override
  String get systemServiceActionFailed => '無法更新系統服務';

  @override
  String get systemServiceActive => '已安裝';

  @override
  String get systemServiceCredentialHint => '請先登入帳號或啟用固定安全碼，才能在開機登入前連線';

  @override
  String get systemServiceDescription =>
      '開機或登出後，Osmium會在背景執行，可遠端連線至macOS登入畫面。若已啟用FileVault，須先解鎖磁碟。';

  @override
  String get systemServiceInactive => '未安裝';

  @override
  String get systemServiceInstall => '安裝';

  @override
  String get systemServiceInstalledToast => '已安裝系統服務';

  @override
  String get systemServiceMoveToApplications => '請先將Osmium移至「應用程式」資料夾';

  @override
  String get systemServiceNeedsRepair => '需要修復';

  @override
  String get systemServiceNeedsRepairHint => '服務路徑與目前的應用程式不符，須修復';

  @override
  String get systemServiceReinstall => '重新安裝';

  @override
  String get systemServiceRepair => '修復';

  @override
  String get systemServiceUninstall => '解除安裝';

  @override
  String get systemServiceUninstallMessage => '解除安裝後，將無法在macOS開機登入前遠端連線至本機';

  @override
  String get systemServiceUninstallTitle => '要解除安裝系統服務嗎？';

  @override
  String get systemServiceUninstalledToast => '已解除安裝系統服務';

  @override
  String get systemSettings => '系統設定';

  @override
  String get targetAddress => '目標位址';

  @override
  String get targetAlreadyControlled => '目標裝置正由其他裝置遠端控制';

  @override
  String get targetComputerDoesNotBelongToYourAccount => '目標裝置不屬於目前登入的帳號，無法操作';

  @override
  String get targetComputerIsCurrentlyOffline => '目標電腦目前離線，無法檢查及啟動程式';

  @override
  String get targetConnectionTimeout => '連線逾時，請確認目標裝置在線';

  @override
  String get targetDeviceHasDisabledRemoteControl => '目標裝置已關閉遠端控制';

  @override
  String get targetOffline => '目標裝置已離線';

  @override
  String get targetPort => '目標連接埠';

  @override
  String get targetSessionBusy => '目標電腦正在進行其他遠端連線，請稍後再試';

  @override
  String get taskManager => '工作管理員';

  @override
  String get temporaryCode => '以臨時驗證碼直連';

  @override
  String get temporaryCodeRefreshPolicy => '臨時碼更新方式';

  @override
  String terminalAccessPrompt(Object device) {
    return '裝置$device要求開啟本機終端機。允許後，對方可使用本機使用者的權限執行命令。';
  }

  @override
  String get theAccountIsLockedUnlockItFirst => '帳號已鎖定，請先解除鎖定';

  @override
  String get theCodeExpiredRequestANewOne => '驗證碼已過期，請重新索取';

  @override
  String get theDeviceDidNotAcceptTheFileChannel => '目標裝置未接受檔案傳輸通道';

  @override
  String get theDeviceIsBusyWithAnotherFile => '目標裝置正在處理其他檔案';

  @override
  String get theHostDeclinedTheConnection => '目標主機拒絕連線';

  @override
  String get theHostRefusedTheTransfer => '主機拒絕接收';

  @override
  String get theMailServerTimedOutTryAgainLater => '郵件伺服器回應逾時，請稍後重試';

  @override
  String get theOtherSideDeclinedThisConnection => '對方已拒絕本次連線';

  @override
  String get theQrCodeChangedPleaseScanAgain => 'QR碼狀態已變更，請重新掃描';

  @override
  String get theRemoteDeviceDeclinedThisMapping => '受控端已拒絕此連接埠對應。';

  @override
  String get theTargetDeviceDidNotAuthorizeThisAction => '目標裝置未授權此操作';

  @override
  String get theTargetDeviceIsCurrentlyOffline => '目標裝置目前離線';

  @override
  String get themeColorReset => '還原預設值';

  @override
  String get thirdPartySignInAccounts => '第三方平台綁定';

  @override
  String get thirdPartySignInIsTemporarilyUnavailable => '暫時無法取得第三方登入方式';

  @override
  String get thisActionCannotBeUndone => '此操作無法復原。';

  @override
  String get thisAppIsLocatedOnTheCurrentComputer =>
      '此程式位於本機，無法對本機發起遠端控制。可在登入同一帳號的手機或其他電腦上點選此圖示遠端啟動，或直接在本機開啟。';

  @override
  String get thisDevice => '此裝置';

  @override
  String get thisDeviceCannotHandleTheFilePath => '目標裝置無法處理此檔案路徑';

  @override
  String thisDeviceDetails(Object name, Object deviceId) {
    return '$name - $deviceId - 本機';
  }

  @override
  String get thisDeviceDoesNotSupportWirelessDisplays => '目標裝置不支援無線延伸顯示器';

  @override
  String get thisDeviceHasNoMappings => '這部裝置尚未設定連接埠對應。';

  @override
  String thisDeviceLabel(Object device) {
    return '$device（本機）';
  }

  @override
  String get thisEmailAddressIsAlreadyRegistered => '此電子郵件地址已註冊';

  @override
  String get thisEmailIsAlreadyInUse => '此電子郵件地址已有人使用';

  @override
  String get thisPcRemotePower => '本機遠端開關機';

  @override
  String get thisServerDoesnTAcceptSignUpsYet => '此伺服器尚未開放註冊';

  @override
  String get thisServerHasnTConfiguredEmailDeliveryYet => '伺服器尚未設定驗證碼郵件服務';

  @override
  String get thisSignInRequestWasCancelled => '此登入要求已取消';

  @override
  String timeoutCountdown(Object seconds) {
    return '距逾時還有$seconds秒';
  }

  @override
  String get todaysRegistrationLimitHasBeenReached => '今日註冊人數已達上限';

  @override
  String get toggleConfirmationPrompt => '切換連線確認視窗';

  @override
  String get tooManyAttemptsTryAgainLater => '操作過於頻繁，請稍後重試';

  @override
  String get tooManyIncorrectAttemptsTryAgainLater => '電子郵件地址錯誤次數過多，請稍後重試';

  @override
  String get tooManyIncorrectCodesRequestANewOne => '驗證碼錯誤次數過多，請重新索取';

  @override
  String get tooManyItemsInFolder => '資料夾包含過多項目';

  @override
  String get tooManyRequestsPleaseTryAgainShortly => '要求過於頻繁，請稍後重試';

  @override
  String get tools => '工具';

  @override
  String get transferFailed => '傳輸失敗';

  @override
  String get transferTimedOut => '傳輸逾時';

  @override
  String get transferringClipboardFiles => '正在傳輸剪貼簿中的檔案';

  @override
  String get turnOffEndToEndEncryption => '要關閉端對端加密嗎？';

  @override
  String get turnOffMicrophone => '關閉麥克風';

  @override
  String get turnOffTwoStepVerification => '要關閉兩步驟驗證嗎？';

  @override
  String get twoFactorAuthentication2Fa => '兩步驟驗證（2FA）';

  @override
  String get unableToOpenTheDownloadLink => '無法開啟下載連結';

  @override
  String get unexpectedVerificationDomain => '驗證位址的網域名稱異常，已拒絕要求';

  @override
  String get unknown => '不明';

  @override
  String get unknownLocation => '位置不明';

  @override
  String get unlink => '解除綁定';

  @override
  String unlinkAccountPrompt(Object provider) {
    return '要解除$provider的綁定嗎？';
  }

  @override
  String get unlock => '解除鎖定';

  @override
  String get unlockAccount => '解除帳號鎖定';

  @override
  String get unlockUltraBitrate => '解鎖超高位元速率上限';

  @override
  String get unmute => '取消靜音';

  @override
  String get unsafeDestinationVolume => '目標磁碟不支援安全儲存檔案，請另選磁碟';

  @override
  String get unsafeFileDestination => '本機磁碟不支援安全儲存檔案，請另選磁碟';

  @override
  String get unsupportedEncoderConfig => '受控端不支援目前的編碼設定';

  @override
  String get unsupportedSignInMethod => '不支援此登入方式';

  @override
  String get up => '上一層';

  @override
  String get upToDate => '已是最新版本';

  @override
  String get update => '更新';

  @override
  String get upload => '上傳';

  @override
  String get uploadComplete => '上傳完成';

  @override
  String get uploadIncomplete => '上傳未完成';

  @override
  String get useAsExtendedDisplay => '作為延伸顯示器';

  @override
  String get useEvenDimensionsSuchAs19201080 => '請輸入寬高均為偶數的有效解析度，例如1920×1080';

  @override
  String get username => '使用者名稱';

  @override
  String get verification => '電子郵件驗證';

  @override
  String verificationCodeSentTo(Object email) {
    return '請輸入$email的6位數驗證碼。';
  }

  @override
  String get verificationEmailFailed => '無法寄送驗證碼，請稍後重試';

  @override
  String get mailRejected => '收件伺服器拒收郵件。請確認地址或改用其他驗證方式。';

  @override
  String get errorCodeReference => '錯誤碼對照表';

  @override
  String get errorCodeReferenceOpen => '檢視對照表';

  @override
  String get errorCodeReferenceUnavailable => '無法讀取本機錯誤碼對照表。';

  @override
  String get verificationExpired => '驗證已失效';

  @override
  String get verificationExpiredPleaseTryAgain => '驗證已失效，請重試';

  @override
  String get verificationFailed => '驗證失敗';

  @override
  String get verificationLabel => '驗證方式：';

  @override
  String get verificationRateLimit => '驗證碼寄送過於頻繁，請稍後再試';

  @override
  String get verifySignIn => '驗證並登入';

  @override
  String get verifyingTheSecurityKey => '正在驗證安全性金鑰';

  @override
  String get version => '軟體版本';

  @override
  String get video => '畫面';

  @override
  String get videoBitrate => '視訊位元速率';

  @override
  String get videoChangesHint =>
      '可調整畫質、影格速率和編碼設定，下次連線時生效。存取權限和安全設定仍須在中斷連線後才能修改。';

  @override
  String get videoCodec => '視訊編碼格式';

  @override
  String get viewBack => 'View檢視鍵';

  @override
  String get viewOnly => '僅供檢視';

  @override
  String get viewOnlyLabel => '僅供檢視';

  @override
  String get viewOnlyMode => '檢視模式';

  @override
  String get viewOnlyReconnectForInput => '僅供檢視（要求輸入須重新連線）';

  @override
  String get viewRequest => '收到觀看要求';

  @override
  String get viewThisScreen => '觀看本機螢幕';

  @override
  String get virtualAudioAttachFailed => '無法掛接受控端的虛擬音訊裝置，請重試';

  @override
  String get virtualDisplayCreationFailed => '主機無法建立虛擬延伸顯示器，請重試';

  @override
  String virtualDisplayDetails(
    Object width,
    Object height,
    Object refreshRate,
    Object index,
    Object suffix,
  ) {
    return '$width × $height - $refreshRate Hz - 虛擬螢幕#$index$suffix';
  }

  @override
  String get virtualDisplayRequirements => '主機尚未安裝虛擬延伸顯示器驅動程式，或未授予螢幕錄製權限';

  @override
  String get virtualDisplaysRequireMacos123OrLater =>
      '目前的macOS版本不支援虛擬延伸顯示器（需要macOS 12.3以上）';

  @override
  String get visualControllerMapperLiveTester => '圖形化按鍵對應與即時測試';

  @override
  String waitSeconds(Object seconds) {
    return '請等候$seconds秒';
  }

  @override
  String get waitingForBrowserAuthorization => '等待瀏覽器授權';

  @override
  String get waitingForRelayPeer => '正在等待對方連線至中繼';

  @override
  String get waitingForSystemPermission => '正在等待系統授權…';

  @override
  String get waitingForTheOtherDeviceToPaste => '等待對方貼上檔案';

  @override
  String wakeAlreadyOnline(Object device) {
    return '「$device」已在線，無需喚醒。';
  }

  @override
  String get wakeOnLanRequirements => '網路喚醒需要有線網路，並須在macOS系統設定中開啟「喚醒以供網路連線」。';

  @override
  String get wakeUpWol => '遠端開機';

  @override
  String wakeViaLan(Object device) {
    return '已透過本機區域網路向「$device」傳送喚醒訊號。若雙方不在同一Wi-Fi或區域網路，須由目標區域網路內登入同一帳號的線上電腦協助喚醒。';
  }

  @override
  String wakeViaPeers(Object device, Object count) {
    return '已透過本機區域網路和$count部線上裝置向「$device」傳送喚醒訊號，請等候15至60秒。';
  }

  @override
  String get waylandPortalHint => '無法開啟Wayland螢幕共享。請檢查目前桌面的遠端控制入口後重試。';

  @override
  String get dismissForSession => '此次不再提示';

  @override
  String get showNetworkQualityWarnings => '顯示網路品質警告';

  @override
  String get weakNetworkNotice => '網路不穩定，畫面和操作可能延遲';

  @override
  String get wechat => ' - 微信';

  @override
  String get wechatLabel => '微信';

  @override
  String get window => '視窗';

  @override
  String windowsFrameRateLimit(Object requested, Object limit) {
    return '串流影格速率設為每秒$requested格，超過Windows受控端每秒$limit格的上限。';
  }

  @override
  String get wirelessDisplayEligibility => '僅支援將同一帳號的手機、平板電腦或macOS裝置作為無線延伸顯示器';

  @override
  String get wirelessDisplayInvitation => '收到無線延伸螢幕邀請';

  @override
  String wirelessDisplayInvite(Object device, Object deviceId) {
    return '同一帳號的裝置「$device」（$deviceId）邀請這部Mac作為無線延伸顯示器。\n\n接受後會以全螢幕或視窗顯示該裝置的延伸桌面。是否允許？';
  }

  @override
  String wirelessDisplayLimit(Object limit) {
    return '已達無線延伸螢幕上限（$limit部）';
  }

  @override
  String get wirelessDisplayLimitHint => '將同一帳號的手機或平板電腦用作本機無線延伸螢幕（最多8部）';

  @override
  String get wirelessExtendedDisplayConnected => '已連接無線延伸顯示器';

  @override
  String get wirelessExtendedDisplays => '無線延伸顯示器';

  @override
  String get working => '處理中…';

  @override
  String get youAcceptedThisLayout => '您已接收這份配置。';

  @override
  String get youCanTStartARemoteSessionOnThisDevice => '無法對目前的裝置發起遠端控制';

  @override
  String get yourSignInCredentialsExpired => '登入認證已失效';

  @override
  String get hostDisplaySettings => '受控端Windows顯示設定';

  @override
  String get hostDisplayScale => '系統縮放比例';

  @override
  String get hostDisplayRefreshRate => '顯示器更新頻率';

  @override
  String get hostDisplayOrientation => '受控端顯示方向';

  @override
  String get hostDisplayHdr => '系統HDR';

  @override
  String get hostDisplayUpdated => '已更新受控端顯示設定';

  @override
  String get hostDisplayFailed => '無法變更受控端顯示設定';

  @override
  String get rotateDefault => '預設方向';

  @override
  String get rotateClockwise => '順時針90°';

  @override
  String get rotateHalfTurn => '旋轉180°';

  @override
  String get rotateCounterclockwise => '逆時針90°';

  @override
  String get sessionVirtualDisplay => '虛擬螢幕';

  @override
  String get createVirtualDisplay => '建立虛擬螢幕';

  @override
  String get configureVirtualDisplay => '調整虛擬螢幕';

  @override
  String get removeVirtualDisplay => '關閉虛擬螢幕';

  @override
  String get virtualDisplayWidth => '寬度（像素）';

  @override
  String get virtualDisplayHeight => '高度（像素）';

  @override
  String get virtualDisplayRefresh => '更新頻率（Hz）';

  @override
  String get virtualDisplayLimits => '最高3840×2160、240 Hz。實際串流效果取決於受控端效能和連線狀況。';

  @override
  String get virtualDisplayAdjustHint =>
      '調整時會重新連接虛擬螢幕，Windows可能會將開啟中的應用程式移到其他螢幕。';

  @override
  String get virtualDisplayInvalidMode =>
      '寬高都必須是至少320像素的偶數，長邊最多3840像素，短邊最多2160像素。更新頻率須為30至240 Hz的整數。';

  @override
  String get virtualDisplayDriverRequired =>
      '請先在受控Windows裝置的設定中安裝虛擬延伸顯示器驅動程式，再重試';

  @override
  String get virtualDisplayApplying => '正在設定虛擬螢幕…';

  @override
  String get virtualDisplayRemoving => '正在關閉虛擬螢幕…';

  @override
  String virtualDisplayReady(Object width, Object height, Object refreshRate) {
    return '虛擬螢幕已就緒，$width×$height，$refreshRate Hz';
  }

  @override
  String get virtualDisplayRemoved => '已關閉虛擬螢幕';

  @override
  String get virtualDisplayFailed => '受控裝置無法套用虛擬螢幕的變更';

  @override
  String get virtualDisplayStreamFailed => '無法開始串流虛擬螢幕，已切回其他顯示器';

  @override
  String get virtualDisplayRestricted => '兩部裝置須登入同一帳號，且受控Windows裝置已解鎖，才能操作虛擬螢幕';

  @override
  String get virtualDisplayTimedOut => '受控裝置尚未確認虛擬螢幕的變更，請先查看顯示器清單再重試';

  @override
  String get mainBackground => '主視窗背景圖片';

  @override
  String get chooseBackground => '選擇圖片';

  @override
  String get changeBackground => '更換圖片';

  @override
  String get backgroundFile => '選擇本機圖片';

  @override
  String get backgroundUrl => '使用圖片連結';

  @override
  String get backgroundUrlHint => '輸入以https://或http://開頭的圖片直接連結';

  @override
  String get backgroundRemove => '移除';

  @override
  String get backgroundError => '無法載入背景圖片，請檢查圖片或連結。檔案不得超過64 MB';

  @override
  String get backgroundDeleteError => '無法刪除背景圖片副本，請檢查檔案權限後重試';

  @override
  String get backgroundAccent => '自動從背景圖片取色';

  @override
  String get backgroundAccentNeutral => '無法擷取明顯的顏色，已保留原主題色';

  @override
  String get accentColor => '主題色';

  @override
  String get accentReset => '還原預設值';

  @override
  String get accentPresets => '預設色彩';

  @override
  String get accentHex => '十六進位色碼';

  @override
  String get shellAssistance => 'Shell協助';

  @override
  String shellWindowTitle(Object device) {
    return '遠端Shell - $device';
  }

  @override
  String get shellWaitingForApproval => '正在等待受控端確認遠端Shell要求…';

  @override
  String shellConnected(Object device) {
    return '遠端 - $device';
  }

  @override
  String get shellDisconnected => '遠端Shell已中斷連線';

  @override
  String get shellConnectionFailed => '無法開啟遠端Shell';

  @override
  String get shellTerminalLabel => '遠端終端機';

  @override
  String get shellErrorSessionEnded => '遠端工作階段已結束';

  @override
  String get shellErrorUnavailable => '對方不支援Shell協助，或傳輸通道無法使用';

  @override
  String get shellErrorDenied => '受控端已拒絕Shell協助';

  @override
  String get shellErrorBusy => '受控端暫時無法接受Shell協助';

  @override
  String get shellErrorApprovalTimeout => '等待受控端確認逾時';

  @override
  String get shellCredentials => 'Shell登入認證資料';

  @override
  String get shellManageCredentials => '管理';

  @override
  String get shellDeleteSelectedCredential => '刪除所選存檔';

  @override
  String get shellSelectedCredentialDeleted => '已刪除所選存檔';

  @override
  String get shellCredentialDeleteFailed => '刪除失敗';

  @override
  String get shellCloudCredential => '雲端';

  @override
  String get shellLocalCredential => '本機';

  @override
  String get shellCloudLoadFailed => '無法載入雲端存檔';

  @override
  String get shellNoCredentials => '尚無存檔';

  @override
  String get actionClose => '關閉';

  @override
  String get layoutsTitle => '按鍵配置範本';

  @override
  String get layoutsManage => '管理範本';

  @override
  String get layoutsMy => '我的範本';

  @override
  String get layoutsInbox => '收件匣';

  @override
  String get layoutsMarket => '範本商店';

  @override
  String get layoutsMine => '發佈記錄';

  @override
  String get layoutsGame => '搜尋遊戲';

  @override
  String get layoutsAllGames => '所有遊戲';

  @override
  String get layoutsSearch => '搜尋名稱或ID';

  @override
  String get layoutsSearchButton => '搜尋';

  @override
  String get layoutsName => '範本名稱';

  @override
  String get layoutsSelectButton => '選擇按鍵';

  @override
  String layoutsButtonChoice(Object index, Object label) {
    return '$index - $label';
  }

  @override
  String get layoutsButtonName => '按鍵名稱';

  @override
  String get layoutsButtonNameInvalid => '按鍵名稱須為1到32個字元。';

  @override
  String get layoutsButtonTextRejected => '按鍵文字未通過審核，請修改後重試。';

  @override
  String get layoutsBack => '返回清單';

  @override
  String get layoutsDelete => '刪除範本';

  @override
  String get layoutsDeletePrompt => '要從帳號中刪除此範本嗎？';

  @override
  String get layoutsPublished => '已發佈';

  @override
  String get layoutsRejected => '未通過審核';

  @override
  String get layoutsIconPending => '圖示審核中，通過後會自動發布。';

  @override
  String get layoutsIconUnavailable => '暫時無法審核圖示，請稍後重新提交。';

  @override
  String get layoutsIconUpdateRejected => '新圖示未通過審核，已保留原本的配置。';

  @override
  String get layoutsDeleteListing => '刪除已發佈項目';

  @override
  String get layoutsDeleteListingPrompt => '要刪除已提交的公開配置嗎？';

  @override
  String get layoutsListingDeleted => '已刪除公開配置。';

  @override
  String get layoutsAccept => '確認接收';

  @override
  String get layoutsAcceptPrompt => '要接收此按鍵配置並加入「我的範本」嗎？';

  @override
  String get layoutsAdd => '加入我的範本';

  @override
  String get layoutsImported => '已加入「我的範本」。';

  @override
  String get layoutsEmpty => '找不到相符的範本';

  @override
  String get layoutsConflict => '範本已變更，請重新整理後重試。';

  @override
  String layoutsIdentifier(Object id) {
    return '範本ID - $id';
  }

  @override
  String layoutsEngagement(Object game, Object uses, Object shares) {
    return '$game - $uses人使用 - $shares人已接收';
  }

  @override
  String zeroOrRange(Object min, Object max) {
    return '請輸入0或$min至$max。';
  }

  @override
  String get lockPinMenu => '鎖定畫面PIN碼…';

  @override
  String get lockPinTitle => 'Windows鎖定畫面PIN碼';

  @override
  String get lockPinPausedHint => '上次自動解鎖未完成，已暫停自動填入。重新儲存PIN碼後即可恢復。';

  @override
  String get lockPinSavedHint => '已加密儲存此裝置的Windows鎖定畫面PIN碼，鎖定時會自動填入。';

  @override
  String get lockPinEmptyHint => '僅加密儲存於本機鑰匙圈，連線至已鎖定的同一帳號Windows裝置時用於自動解鎖。';

  @override
  String get lockPinPlaceholder => '輸入4至127位數的PIN碼';

  @override
  String get lockPinInvalid => '請輸入4至127位純數字PIN碼';

  @override
  String get lockPinRemoved => '已刪除此裝置的鎖定畫面PIN碼';

  @override
  String get lockPinSaved => '已儲存此裝置的鎖定畫面PIN碼';

  @override
  String get lockPinKeychainError => '無法存取本機鑰匙圈來儲存鎖定畫面PIN碼';

  @override
  String get lockPinOpenInputFailed => '無法叫出Windows鎖定畫面的PIN碼輸入欄，請手動解鎖';

  @override
  String get lockPinAutofillFailed => '無法自動填入鎖定畫面PIN碼，請手動輸入';

  @override
  String get lockPinAutofillPausedNotice =>
      '上次自動解鎖未完成，已暫停自動填入鎖定畫面PIN碼，重新儲存後即可恢復';

  @override
  String get lockPinStateUpdateFailed => '無法更新本機鎖定畫面PIN碼狀態';

  @override
  String get yuv444FallbackSuffix => ' （已改用4:2:0）';

  @override
  String get yuv444FallbackToast => '目前的解碼器不支援YUV 4:4:4，已自動改用YUV 4:2:0';

  @override
  String get yuv444Hint => '保留完整色度細節，讓文字與程式碼更清晰。需要較高的位元速率，解碼器不支援時會自動改用4:2:0';

  @override
  String get outputVolume => '輸出音量';

  @override
  String nativeResolutionOption(Object width, Object height) {
    return '$width × $height（原生）';
  }

  @override
  String nativeFpsOption(Object fps) {
    return '$fps FPS（原生）';
  }

  @override
  String confirmTargetAction(Object action, Object target) {
    return '$action「$target」？';
  }

  @override
  String get listSeparator => '、';

  @override
  String get loginLinkConfirm => '要透過瀏覽器中的登入連結登入嗎？';

  @override
  String get uiQrExternal => '外部QR碼登入';

  @override
  String uiQrLocation(String location) {
    return '位置：$location';
  }

  @override
  String uiQrDevice(String id) {
    return '裝置：$id';
  }

  @override
  String get uiTrayShow => '顯示Osmium';

  @override
  String get uiTrayQuit => '結束Osmium';

  @override
  String get uiShareFolder => '允許同一帳號的裝置存取此資料夾';

  @override
  String get uiFolderAllow => '允許';

  @override
  String get uiRemoteJoined => '收到遠端控制連線';

  @override
  String uiRemoteFrom(String peer) {
    return '$peer已連線至這部Mac。';
  }

  @override
  String get uiPasteChoose => '選擇貼上位置';

  @override
  String get uiPasteHere => '貼至此處';

  @override
  String get uiPasteCancel => '取消';

  @override
  String get uiTextureFailure => '無法建立視訊紋理';
}
