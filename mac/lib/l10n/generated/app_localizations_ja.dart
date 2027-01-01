import 'app_localizations.dart';

class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get serverPlanCert => '証明書が信頼されていません';

  @override
  String get serverPlanHostMismatch => '証明書のドメイン名が一致しません';

  @override
  String get serverPlanCertHelp =>
      'サーバー証明書を検証できません（エラーコード-5）。学校や職場のネットワーク、公共Wi-Fiで証明書が置き換えられた可能性があります。ネットワークにログインして端末の時刻とプロキシ設定を確認するか、信頼できる回線に切り替えてください。';

  @override
  String get serverPlanMismatchHelp =>
      '証明書とドメイン名が一致しません（エラーコード-5）。学内ネットワークなどのログイン画面で接続が止まっている可能性があります。ログインしてDNSとプロキシ設定を確認するか、信頼できる回線に切り替えてください。';

  @override
  String get serverPlanPortalHelp =>
      'システムのネットワーク設定から現在のネットワークにログインし、再試行してください。';

  @override
  String get serverPlanNetworkHelp => 'サーバーに接続できません。再試行するか接続先を切り替えてください。';

  @override
  String get serverPlanTryAgain => '再試行';

  @override
  String get serverPlanRestricted => '通信に制限がかかっている可能性があります';

  @override
  String get serverPlanRestrictedBody =>
      'この回線では国際高速ルートを利用できない場合があります。ネットワークにログインするか、管理者にお問い合わせください。';

  @override
  String get serverPlanUnsafe =>
      '接続の安全性を確認できません。システムの時刻と証明書の設定を確認するか、信頼できる回線を使ってください。';

  @override
  String get serverPlanVerify => 'サーバーの応答を検証できません';

  @override
  String get serverPlanRegionMismatch => 'IPv4とIPv6でインターネットへの出口の地域が異なります。';

  @override
  String get serverPlanLimited => '制限付きネットワークモード';

  @override
  String get serverPlanRules => '直接接続用ドメインをコピー';

  @override
  String get serverPlanClosed => '閉じる';

  @override
  String get serverPlanUnknownDelay => 'データなし';

  @override
  String get networkTestOpen => '診断を開始';

  @override
  String get networkTestTesting => 'ネットワークを診断中';

  @override
  String get networkTestComplete => '診断完了';

  @override
  String get networkTestRelaysRunning => 'リレーノードをテスト中';

  @override
  String get networkTestChecks => '診断項目';

  @override
  String get networkTestRetry => '再診断';

  @override
  String get networkTestCopy => 'ログをコピー';

  @override
  String get networkTestCopied => 'コピーしました';

  @override
  String get networkTestCopyFailed => 'コピーできません。ログを選択して手動でコピーしてください。';

  @override
  String get networkTestExpandAll => 'すべて展開';

  @override
  String get networkTestCollapseAll => 'すべて折りたたむ';

  @override
  String get networkTestExpand => 'ログを展開';

  @override
  String get networkTestCollapse => 'ログを折りたたむ';

  @override
  String get networkTestProblems => '一部の項目に問題があります';

  @override
  String get networkTestHelp =>
      '失敗した項目を開いて詳細を確認し、ネットワークやプロキシの設定を見直してからお試しください。';

  @override
  String get networkTestRelayHelp => '一部のリレーノードへの接続が不安定です。ノードを開くと詳細を確認できます。';

  @override
  String get networkTestAccess => 'ネットワークアクセスと権限';

  @override
  String get networkTestSignal => '電波強度';

  @override
  String get networkTestDns => 'DNS名前解決';

  @override
  String get networkTestSecurity => '接続の安全性';

  @override
  String get networkTestMainlandLatency => '中国本土向け高速ルート - 遅延';

  @override
  String get networkTestInternationalLatency => '国際高速ルート - 遅延';

  @override
  String get networkTestMainlandHealth => '中国本土向け高速ルート - 稼働状況';

  @override
  String get networkTestInternationalHealth => '国際高速ルート - 稼働状況';

  @override
  String get networkTestRelays => 'リレー候補';

  @override
  String get networkTestAllRelays => '世界のリレーノード';

  @override
  String get networkTestRunGlobal => '世界の全ノードをテスト';

  @override
  String get networkTestRunCandidates => '候補だけをテスト';

  @override
  String get networkTestCandidate => '候補';

  @override
  String get networkTestStop => 'テストを停止';

  @override
  String get networkTestStopped => '停止しました';

  @override
  String get networkTestConnected => '接続済み';

  @override
  String get networkTestOffline => 'インターネット未接続';

  @override
  String get networkTestPortal => 'ネットワーク認証が必要';

  @override
  String get networkTestDenied => 'ネットワーク権限なし';

  @override
  String get networkTestUnknown => 'システムから取得不可';

  @override
  String get networkTestUnknownRegion => '地域不明';

  @override
  String get networkTestWired => '対象外';

  @override
  String get networkTestPassed => '正常';

  @override
  String get networkTestPartial => '一部成功';

  @override
  String get networkTestFailed => '失敗';

  @override
  String get networkTestCertificate => '証明書エラー（-5）';

  @override
  String get networkTestAvailable => '利用可能';

  @override
  String get networkTestUnavailable => '利用不可';

  @override
  String get networkTestNoReport => '状態の応答なし';

  @override
  String get networkTestRunning => 'テスト中';

  @override
  String get networkTestDisconnected => 'サーバー未接続';

  @override
  String get networkTestLogin => '先にログインしてください';

  @override
  String get networkTestBusy => 'しばらくしてからお試しください';

  @override
  String get networkTestTimeout => 'タイムアウト';

  @override
  String get networkTestNoNodes => 'テスト可能なノードがありません';

  @override
  String get networkTestNodeOffline => 'オフライン';

  @override
  String get networkTestIneligible => '現在測定できません';

  @override
  String get networkTestPaused => '一時停止';

  @override
  String get networkTestLatency => 'ms';

  @override
  String get networkTestDbm => 'dBm';

  @override
  String get networkTestBars => '本';

  @override
  String get networkTestReachable => '到達可能';

  @override
  String get networkTestLoginHelp => '世界のノードをテストするにはログインしてください。';

  @override
  String get networkTestDisconnectedHelp =>
      'リレーノードを取得できません。サーバーに接続してからお試しください。';

  @override
  String get networkTestTestingLog => 'Waiting for results...';

  @override
  String get serverPlanTitle => '接続先を選択';

  @override
  String get serverPlanSubtitle => 'どちらも同じアカウントとデバイス一覧を使えます。設定で切り替えられます。';

  @override
  String get serverPlanOptimized => '中国本土向け高速ルート';

  @override
  String get serverPlanInternational => '国際高速ルート';

  @override
  String get serverPlanOptimizedDetail => '世界中で利用でき、中国本土、香港、マカオ向けに最適化されています。';

  @override
  String get serverPlanInternationalDetail =>
      '台湾などのアジア太平洋地域、米国西部、ヨーロッパ向けに最適化されています。';

  @override
  String get serverPlanSelect => 'このルートを使う';

  @override
  String get serverPlanCurrent => '使用中';

  @override
  String get serverPlanChange => 'ルートを切り替え';

  @override
  String get serverPlanCustom => 'アドレスを指定';

  @override
  String get serverPlanCustomTitle => 'カスタムサーバー';

  @override
  String get serverPlanPrivateWarning =>
      '第三者が運営するサーバーです。別のアカウントでログインし、公式アカウントのパスワードは使わないでください。';

  @override
  String get serverPlanIdentityError =>
      'サーバーの身元を確認できません。アドレスとシステム時刻を確認するか、管理者にバージョンと鍵をご確認ください。';

  @override
  String get serverPlanUseHttps => 'HTTPSを使用';

  @override
  String get serverPlanHttpWarning =>
      'HTTPではログイン情報が暗号化されません。ネットワーク上の第三者がパスワード、確認コード、端末情報を読み取ったり改ざんしたりするおそれがあります。信頼できるネットワークでのみ使用し、公式アカウントのパスワードは使わないでください。';

  @override
  String get serverPlanCustomHint => '自前のサーバーのドメイン名かアドレスを入力してください。ポートも指定できます。';

  @override
  String get serverPlanInvalidAddress =>
      'アドレスとポートを確認してください。公式サーバーはHTTPSのみ対応です。';

  @override
  String get serverPlanTcpPing => 'TCPing';

  @override
  String get serverPlanPing => 'Ping';

  @override
  String get serverPlanEdgeRegion => 'CDN接続地域';

  @override
  String get serverPlanEdgeCandidate => 'CDNノード候補';

  @override
  String get serverPlanEdgeIndirect => '現在のルートには公開ノードのアドレスがありません';

  @override
  String get serverPlanEdgeUnverified => 'CDNノードを検証できません。再試行してください';

  @override
  String get serverPlanPingNoReply => '応答なし';

  @override
  String get serverPlanMetricUnavailable => '未測定';

  @override
  String get serverPlanResponse => 'API応答';

  @override
  String get serverPlanChecking => 'ルートを比較中';

  @override
  String get serverPlanCheckingShort => '接続中';

  @override
  String get serverPlanRetry => '再比較';

  @override
  String get serverPlanDetails => 'ネットワーク診断';

  @override
  String get serverPlanHide => '診断結果を折りたたむ';

  @override
  String get serverPlanCopy => '結果をコピー';

  @override
  String get serverPlanCopied => 'コピーしました';

  @override
  String get serverPlanSamples => '成功した要求';

  @override
  String get serverPlanFirst => '初回応答';

  @override
  String get serverPlanLocal => '現在のネットワークの地域';

  @override
  String get serverPlanGateway => '出口の地域';

  @override
  String get serverPlanMainland => '中国本土';

  @override
  String get serverPlanHongKongMacau => '香港またはマカオ';

  @override
  String get serverPlanTaiwan => '台湾';

  @override
  String get serverPlanOther => 'その他の地域';

  @override
  String get serverPlanUnknown => '不明';

  @override
  String get serverPlanDns => '名前解決に失敗';

  @override
  String get serverPlanTimeout => '接続タイムアウト';

  @override
  String get serverPlanTls => '証明書またはセキュア接続のエラー';

  @override
  String get serverPlanRedirect => 'ネットワークへのログインが必要な可能性があります';

  @override
  String get serverPlanDenied => 'リクエスト制限';

  @override
  String get serverPlanService => 'サービス一時停止中';

  @override
  String get serverPlanNetwork => '接続失敗';

  @override
  String get serverPlanInvalid => '応答エラー';

  @override
  String get serverPlanOffline => 'どちらにも接続できません。再試行するか、選択を先に保存できます。';

  @override
  String get serverPlanSplit => '経路ごとに出口の地域が異なります。プロキシの振り分け設定が影響している可能性があります。';

  @override
  String get serverPlanWarnIntl => '国際高速ルートを使用しますか？';

  @override
  String get serverPlanWarnIntlBody =>
      '中国本土で国際高速ルートを使うと、ログインに時間がかかったり、接続が不安定になったりする場合があります。';

  @override
  String get serverPlanWarnProxy => '通信が迂回している可能性があります';

  @override
  String get serverPlanWarnProxyBody =>
      '国外を経由している可能性があります。プロキシの振り分けを使っている場合は、api.osmium.org.cnを直接接続に設定して再試行してください。';

  @override
  String get serverPlanWarnSlow => '応答が遅いルートです';

  @override
  String get serverPlanWarnSlowBody => 'ログインやデバイス一覧の読み込みに時間がかかる場合があります。';

  @override
  String get serverPlanWarnUnavailable => '現在接続できません';

  @override
  String get serverPlanWarnUnavailableBody => '別のルートに切り替えるか、選択を保存して後でお試しください。';

  @override
  String get serverPlanProceed => 'このまま使う';

  @override
  String get serverPlanBack => '選択に戻る';

  @override
  String get serverPlanCancel => 'キャンセル';

  @override
  String get serverPlanSaveError => 'ルート設定を保存できません。再試行してください。';

  @override
  String get serverPlanBusy => 'リモート操作を終了してから切り替えてください。';

  @override
  String get serverPlanSummary => '接続先';

  @override
  String get serverPlanMs => 'ミリ秒';

  @override
  String get sessionSignOut => '終了時にOSからサインアウト';

  @override
  String get sessionSignOutConfirm =>
      '今回からリモート操作が終わるたびに、このPCのOSからのサインアウトを試みます。アプリが閉じ、未保存の内容が失われる場合があります。有効にしますか？';

  @override
  String get sessionSignOutUnavailable => 'この接続では終了時にサインアウトできません';

  @override
  String get sessionSignOutPending => '接続先の確認を待っています。確認後に切断してください。';

  @override
  String get sessionSignOutFailed => 'OSからサインアウトできません。この端末の権限をご確認ください。';

  @override
  String get allowSessionClipboard => 'リモート操作中のクリップボード共有を許可';

  @override
  String get sessionClipboardScope =>
      '操作する側と受ける側の両方に適用されます。オフにするとテキスト、画像、ファイル貼り付けの同期を停止し、端末ごとの設定は保持します。単独のファイル転送には影響しません。';

  @override
  String get sessionClipboardLocked => '操作を受けている間は共有の停止のみ可能です。終了後に再度オンにできます。';

  @override
  String get cloudProviderLabel => 'クラウドサービス提供元';

  @override
  String get cloudProviderLambda => 'Λ Lambda';

  @override
  String get cloudProviderAnd => 'と';

  @override
  String get cloudProviderAliyun => 'Aliyun';

  @override
  String get hardwareKeyTitle => 'パスキー';

  @override
  String get hardwareKeyCreate => 'パスキーを追加';

  @override
  String get hardwareKeySignIn => 'パスキーでログイン';

  @override
  String get hardwareKeyPick => 'ハードウェアキーを選択';

  @override
  String get hardwareKeyLabel => 'キーの名前';

  @override
  String get hardwareKeyCreateHelp => 'ログインパスワードを入力し、システムの案内に従ってこの端末にキーを作成します。';

  @override
  String get hardwareKeyNoLocal =>
      'この端末に使えるキーがありません。別の方法でログインし、「アカウントとセキュリティ」でハードウェアキーを追加してください。';

  @override
  String get hardwareKeyFailed =>
      'ハードウェアキーの認証が未完了です。端末が対応していて画面ロックが設定済みか確認するか、別の方法でログインしてください。';

  @override
  String get hardwareKeyAdded => 'ハードウェアキーを追加しました。クイックログインに使えます。';

  @override
  String get hardwareKeyNameLimit => 'キーの名前は40文字以内で入力してください。';

  @override
  String get termAdmin => '管理者権限を要求';

  @override
  String get termAdminHost => 'このターミナルで管理者権限を要求';

  @override
  String get termAdminPrompt =>
      '操作側がこのターミナルで管理者権限を要求しています。信頼できる相手にのみ許可してください。システムの承認も必要です。exitで通常のターミナルに戻れます。';

  @override
  String get termAdminInfo =>
      '承認後もこのターミナルを使います。Windowsでは接続先のPCで承認してください。macOSとLinuxではターミナルの指示に従ってください。exitで通常のターミナルに戻れます。';

  @override
  String get termAdminDenied => 'システムが許可しなかったか、相手の端末はこの操作に対応していません。';

  @override
  String get termAdminRequested => '承認を要求しました。システムの指示に従ってください。';

  @override
  String get termLeftKey => '←';

  @override
  String get termRightKey => '→';

  @override
  String get termUpKey => '↑';

  @override
  String get termDownKey => '↓';

  @override
  String get termTitle => 'ターミナル';

  @override
  String get termList => 'ターミナル一覧';

  @override
  String get termLocal => 'ローカルターミナル';

  @override
  String get termNew => '新しいターミナル';

  @override
  String get termRefresh => '更新';

  @override
  String get termOpen => '開く';

  @override
  String get termDetach => '残して戻る';

  @override
  String get termTerminate => '終了';

  @override
  String get termEndConfirm => 'ターミナルと実行中のタスクが直ちに終了します。元に戻せません。';

  @override
  String get termCancel => 'キャンセル';

  @override
  String get termOK => 'OK';

  @override
  String get termEmpty => 'ターミナルはありません';

  @override
  String get termLoading => 'ターミナル一覧を取得中';

  @override
  String get termDefault => '既定のターミナル';

  @override
  String get termPowerShell => 'PowerShell';

  @override
  String get termCmd => 'コマンドプロンプト';

  @override
  String get termShell => 'システムシェル';

  @override
  String get termGit => 'Gitターミナル';

  @override
  String get termGitBash => 'Git Bash';

  @override
  String get termAttached => '使用中';

  @override
  String get termIdle => '保持中';

  @override
  String get termUnavailable => '現在ターミナルは利用できません。暗号化と入力操作が有効か確認してください。';

  @override
  String get termDenied => '接続先で今回のターミナル操作が許可されませんでした。';

  @override
  String get termBusy => 'ターミナルが使用中か、上限数に達しています。';

  @override
  String get termWait => '接続先の承認待ち';

  @override
  String get termEnded => 'このターミナルの接続が切れました。';

  @override
  String get termTimeout => '確認待ちがタイムアウトしました。もう一度お試しください。';

  @override
  String get termOld => '相手のバージョンは単発の接続にのみ対応しています。ウィンドウを閉じるとターミナルが終了します。';

  @override
  String get termIdleTime => 'ターミナルのアイドル時間';

  @override
  String get termIdleInfo =>
      '切断後、操作のないターミナルを自動終了するまでの時間です。1～10080分で設定できます。既定は1440分です。';

  @override
  String get termMinutes => '分';

  @override
  String get termHours => '時間';

  @override
  String get termSeconds => '秒';

  @override
  String get termRetained => '切断後に自動終了するまでのアイドル時間';

  @override
  String get termElapsed => '稼働時間';

  @override
  String get termLeft => '残り';

  @override
  String get termManage => 'ターミナルを管理';

  @override
  String get termBack => '一覧に戻る';

  @override
  String get termKeys => 'クイック操作';

  @override
  String get termCopy => '選択範囲をコピー';

  @override
  String get termPaste => '貼り付け';

  @override
  String get termPasteConfirm =>
      'クリップボードに改行または制御文字が含まれています。貼り付けるとすぐにコマンドが実行される場合があります。続けますか？';

  @override
  String get termClear => '画面をクリア';

  @override
  String get termInterrupt => '中断';

  @override
  String get termUp => '前のコマンド';

  @override
  String get termDown => '次のコマンド';

  @override
  String get termFind => '検索';

  @override
  String get termZoomIn => '文字を拡大';

  @override
  String get termZoomOut => '文字を縮小';

  @override
  String get termResetFont => '文字サイズをリセット';

  @override
  String get termKeyboard => 'キーボード';

  @override
  String get termExpired => 'このターミナルは終了しました。一覧を更新してください。';

  @override
  String get termDefaultInfo => 'PowerShellを優先し、利用できない場合はcmdを使います。';

  @override
  String get termQuick => 'よく使うキー';

  @override
  String get termAuth =>
      '相手にこのPCのターミナル管理を許可しますか？切断後もアイドルタイムアウトまで動作します。同じアカウントで認証済みの端末が再接続する場合のみ、確認を省略できます。';

  @override
  String get termLocalInfo => 'このPCに保持しているターミナルを管理します。終了すると実行中のタスクも停止します。';

  @override
  String get termMore => 'その他の操作';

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
  String get termEnter => 'Enterキー';

  @override
  String get termSwitch => 'ターミナルを切り替え';

  @override
  String get termTooLong => '128KiBを超えています。分割して貼り付けてください。';

  @override
  String get termSession => 'ターミナルセッション';

  @override
  String get termLocalOnly => 'このPCでターミナルを管理してください。';

  @override
  String get inkMode => '注釈';

  @override
  String get inkPencil => '鉛筆';

  @override
  String get inkWatercolor => '水彩ブラシ';

  @override
  String get inkCrayon => 'クレヨン';

  @override
  String get inkArrow => '矢印';

  @override
  String get inkRectangle => '四角形';

  @override
  String get inkOval => '楕円';

  @override
  String get inkErase => '消しゴム';

  @override
  String get inkUndo => '元に戻す';

  @override
  String get inkRedo => 'やり直す';

  @override
  String get inkColor => '色';

  @override
  String get inkWidth => '太さ';

  @override
  String get inkClear => '注釈をすべて消去';

  @override
  String get inkClose => '注釈を終了';

  @override
  String get inkShared => '接続先にも表示';

  @override
  String get inkPrivate => '自分にのみ表示';

  @override
  String get inkThrough => '背面を操作';

  @override
  String get inkDraw => '描画を再開';

  @override
  String get inkMove => 'ツールバーを移動';

  @override
  String get inkTools => 'ペンと図形';

  @override
  String get inkLocalOnly => '現在、注釈はこの端末だけに表示されます';

  @override
  String get steamAccount => 'Steamにログイン／アカウントを切り替え';

  @override
  String get steamSwitch => 'アカウントを選んで起動';

  @override
  String get steamGuest =>
      '対象のPCでSteamのアカウント選択画面を開きます。必要に応じて待機中のSteamを再起動します。一時ログインは信頼できるPCでのみ行ってください。「アカウントを追加」を選び、ログイン情報を保存する設定をオフにしてSteamモバイルアプリでスキャンします。リモート接続を切ってもSteamからはログアウトされません。切断前に手動でログアウトしてください。';

  @override
  String get steamLibrary => 'Steamライブラリ';

  @override
  String get steamLibraryHint => 'Windows端末にインストール済みのSteamゲームとソフトウェアを表示';

  @override
  String get steamSearch => '名前またはSteamアプリIDで検索';

  @override
  String get steamRefresh => '再スキャン';

  @override
  String get steamInstalled => 'インストール済み';

  @override
  String get steamAdded => '追加済み';

  @override
  String get steamSelect => 'アプリを選択';

  @override
  String get steamAdd => 'クイック起動に追加';

  @override
  String get steamEmpty => '条件に一致するインストール済みのアプリはありません。';

  @override
  String get steamPartial => '一部のライブラリにアクセスできません。ほかのアプリを表示しています。';

  @override
  String get steamMissing => 'Steamが見つかりません。先に対象のPCにインストールしてください。';

  @override
  String get steamGameMissing => '対象のPCにこのアプリがありません。Steamライブラリを再スキャンしてください。';

  @override
  String get steamOfflineHost => '端末がオフラインのためSteamライブラリを読み取れません。';

  @override
  String get steamNotSupported =>
      '対象のWindows PCでOsmiumをSteamライブラリ対応版に更新してください。';

  @override
  String get steamUnavailable => 'Steamのデータを読み取れません。しばらくしてからお試しください。';

  @override
  String get steamDisabled =>
      '対象のWindows PCでクイック起動を有効にし、同じアカウントでログインしていることを確認してください。';

  @override
  String get steamBusy => 'Steamでアプリが実行中または更新中です。対象のPCで処理を終えてからモードを切り替えてください。';

  @override
  String get steamRestart =>
      'Steamのモードを安全に切り替えられません。対象のPCでSteamを正常に終了してからお試しください。';

  @override
  String get accountPickerTitle => 'アカウントを切り替え';

  @override
  String get accountPickerAdd => 'アカウントを追加';

  @override
  String get accountPickerCurrent => '現在のアカウント';

  @override
  String get accountPickerSwitch => '切り替え';

  @override
  String get accountPickerRemove => 'この端末から削除';

  @override
  String get accountPickerForget => '削除後は再ログインが必要です。アカウントとクラウドのデータは残ります。';

  @override
  String get accountPickerFailed =>
      'アカウントを確認できないか、ログイン情報を保存できません。しばらくしてからお試しください。';

  @override
  String get accountPickerBusy => 'リモート操作または進行中のアカウント操作を先に終了してください。';

  @override
  String get accountPickerExpired => 'ログインの有効期限が切れました。再度ログインしてください。';

  @override
  String get accountPickerNoEmail => 'メールアドレス未登録';

  @override
  String get accountPickerEmpty => 'この端末には他のアカウントが保存されていません。';

  @override
  String get steamOfflineUnavailable =>
      'Steamがオフラインモードになったことを確認できません。先に対象のPCでログインし、ゲームを更新してください。';

  @override
  String get steamInvalidClient => 'SteamクライアントのValve署名を検証できないため起動を中止しました。';

  @override
  String get steamTitle => 'Steamの起動モード';

  @override
  String get steamGlobal => '共通の起動モード';

  @override
  String get steamSpecific => 'このアプリの起動モード';

  @override
  String get steamInherit => '共通設定に従う';

  @override
  String get steamAsk => '毎回確認';

  @override
  String get steamOnline => 'オンラインで起動';

  @override
  String get steamOffline => 'オフラインで起動';

  @override
  String get steamRemember => 'このアプリの選択を記憶する';

  @override
  String get steamNote =>
      'モードの変更にはSteamの再起動が必要な場合があります。オフライン起動の前にログインと更新を済ませてください。一部のアプリはオンライン認証が必要です。';

  @override
  String get steamPolicyHint => '同じアカウントの全端末で共有されます。アプリごとの設定が共通設定より優先されます。';

  @override
  String get steamSettings => 'Steamの起動設定';

  @override
  String get steamOverrides => '個別設定のあるアプリ';

  @override
  String get steamSaveFailed => 'Steamの起動設定を同期できません。しばらくしてからお試しください。';

  @override
  String get steamChoose => '起動モードを選択';

  @override
  String get steamConfirm => '確認';

  @override
  String get steamCancel => 'キャンセル';

  @override
  String get steamBack => '戻る';

  @override
  String get steamNext => '次へ';

  @override
  String get steamPrevious => '前へ';

  @override
  String get steamManage => '管理';

  @override
  String get steamLaunch => '起動';

  @override
  String get steamPublisher => 'パブリッシャー';

  @override
  String get steamVersion => 'ファイルバージョン';

  @override
  String get steamBuild => 'SteamビルドID';

  @override
  String get steamSize => 'インストールサイズ';

  @override
  String get steamId => 'アプリID';

  @override
  String get steamAbout => '概要';

  @override
  String get steamCommunity => 'コミュニティハブ';

  @override
  String get steamWorkshop => 'ワークショップ';

  @override
  String get steamOpenWorkshop => 'Steamでワークショップを開く';

  @override
  String get steamNoWorkshop => 'このアプリはSteamワークショップに対応していません';

  @override
  String get steamNoDescription => 'ストアの説明を取得できません。起動は試せます。';

  @override
  String get steamUnknown => 'データなし';

  @override
  String get steamAuthHint => 'ログインや起動オプションの選択は、対象のPCのSteam画面で行ってください。';

  @override
  String get steamTarget => '対象のPC';

  @override
  String get steamNoHost => 'クイック起動が有効なオンラインのWindows PCがありません。';

  @override
  String get steamLoading => 'Steamライブラリを読み込み中';

  @override
  String get steamOpenError => 'リンクを開けません。しばらくしてからお試しください。';

  @override
  String get steamDetails => '詳細を表示';

  @override
  String get steamAlreadyAdded => 'このアプリはこのPCのクイック起動に追加済みです。';

  @override
  String get steamSaved => '保存済み';

  @override
  String get crashReporting => 'エラーとクラッシュのレポートを送信';

  @override
  String get crashReportingHint =>
      'ログイン後、アカウントUID、ログイン方法、例外メッセージの原文、呼び出し履歴、実行環境を管理者に送信します。オフにすると未送信のレポートは削除されます。';

  @override
  String get crashReportingFailed => 'レポート設定を保存できません。ストレージの権限をご確認ください。';

  @override
  String get factorPassword => 'ログインパスワード';

  @override
  String get factorOtp => '認証アプリの6桁のコード';

  @override
  String get factorFailed => '認証が完了していません。しばらくしてからお試しください。';

  @override
  String get factorPhoneTitle => 'スマートフォンでログインを承認';

  @override
  String get factorPhoneDenied => '今回のログインを拒否しました。';

  @override
  String get factorPhoneExpired => '承認要求の期限が切れました。再度ログインしてください。';

  @override
  String get factorPhoneDisable => 'スマートフォンでの承認をオフにする';

  @override
  String get factorPhoneDisabled => 'スマートフォンでの承認をオフにしました。';

  @override
  String get factorPhoneConfirm => '確認';

  @override
  String get factorPhoneSeconds => '残り時間';

  @override
  String get factorPhoneUseCode => '認証アプリを使う';

  @override
  String get hardwareKeyCancel => 'キャンセル';

  @override
  String get hardwareKeyLinuxHint =>
      'FIDO2対応のセキュリティキーを1本接続してください。必要に応じてPINを入力し、キーに触れてください。内蔵の指紋認証を使う場合は空欄にできます。';

  @override
  String get hardwareKeyLinuxPin => 'セキュリティキーのPIN（任意）';

  @override
  String get hardwareKeyLinuxFailed =>
      'セキュリティキーを使用できません。libfido2がインストール済みか確認し、ユーザー認証対応のFIDO2キーを1本だけ接続してお試しください。';

  @override
  String get factorPhoneSend => 'スマートフォンに承認を要求';

  @override
  String get factorPhoneInstructions =>
      '登録したスマートフォンでOsmiumを開き、ログイン端末を確認してから下の数字を入力し、承認してください。';

  @override
  String get factorPhoneWaiting => 'スマートフォンでの承認待ち';

  @override
  String get factorEmailSend => '認証コードをメールで受け取る';

  @override
  String get factorEmailCode => 'メール認証コード';

  @override
  String get factorEmailSent => '次のメールアドレスに届いた6桁の確認コードを入力';

  @override
  String get factorEmailRetry => '認証コードをメールで再送';

  @override
  String get factorEmailWrong => 'メールの確認コードが無効か期限切れです。';

  @override
  String get factorEmailExisting => '受信済みのメールの認証コードを使う';

  @override
  String get factorPhoneSetupOnMobile => 'スマートフォン版の「アカウントとセキュリティ」で端末を登録してください。';

  @override
  String get factorPhoneManage => 'スマートフォンでの承認を管理';

  @override
  String get feedbackTitle => '不具合を報告';

  @override
  String get feedbackSuggest => '機能の提案';

  @override
  String get feedbackNew => 'フィードバックを書く';

  @override
  String get feedbackMine => '自分の投稿';

  @override
  String get feedbackUpdate => '元の投稿に追記';

  @override
  String get feedbackUpload => 'アップロードして続行';

  @override
  String get feedbackLatest => '最新のログをアップロード';

  @override
  String get feedbackLocal => 'ローカルのリモート操作ログ（最大6件、合計10MB）';

  @override
  String get feedbackHint =>
      '続行すると選択したセッションのログ全体をアップロードします。閲覧できるのは本人と管理者だけです。公開IPは伏せますが、プライベートIPとその他の内容は保持します。フィードバック画面で確認し、新規または既存の投稿に添付できます。';

  @override
  String get feedbackSizeExceeded => '選択したログの合計が10MBを超えています。件数を減らしてください。';

  @override
  String get feedbackLegacy => '過去のログ、アカウント未確認';

  @override
  String get feedbackHost => '接続先';

  @override
  String get feedbackController => '操作側';

  @override
  String get feedbackEmpty => 'この端末にリモート操作ログはありません。ログなしで投稿できます。';

  @override
  String get feedbackManual =>
      'フィードバック画面でOsmiumにログインできます。ローカルログを添付するには、先にアプリから公式サーバーにログインしてください。';

  @override
  String get feedbackOpenFailed =>
      'フィードバック画面を開けません。再試行するか、手動でログインしてログなしで投稿してください。';

  @override
  String get feedbackWeb => '手動でログイン';

  @override
  String get feedbackReadFailed => 'ローカルログを読み取れません。ログなしで投稿できます。';

  @override
  String get superScreen => 'スーパースクリーン';

  @override
  String get superScreenStart => 'スーパースクリーンを開始';

  @override
  String get superScreenAdjust => 'スーパースクリーンの設定';

  @override
  String get superScreenExit => 'スーパースクリーンを終了';

  @override
  String get superScreenHint =>
      '仮想画面だけを使い、接続先の物理画面を黒くします。設定変更時に一時的に点灯することがあります。終了または切断すると元の配置に戻ります。同一アカウントでのみ利用可能です。30～240 Hz対応、4Kでは最大144 Hzです。';

  @override
  String get superScreenLocal => 'この端末の画面';

  @override
  String get superScreenPreset => 'プリセットを選ぶか、下で設定してください';

  @override
  String get superScreenInvalid =>
      '320～3840の偶数で指定してください。短辺は2160ピクセルまで、リフレッシュレートは30～240 Hz、総画素レートの上限は4K 144 Hz相当です。';

  @override
  String get aBXYFaceSwapActive => 'AとB、XとYを入れ替えました';

  @override
  String get about => 'バージョン情報';

  @override
  String get absoluteMouseMode => 'マウスの絶対座標モード';

  @override
  String get accessCode => '接続コードを入力';

  @override
  String get accessCodeLabel => '接続コード';

  @override
  String get accessDeniedWhileReadingTheTargetFolder =>
      '対象のPCのこのフォルダーにアクセスする権限がありません';

  @override
  String get accessSecurity => 'アクセスとセキュリティ';

  @override
  String get accessibility => 'アクセシビリティ';

  @override
  String get accessibilityPermissionHint =>
      '「システム設定」の「アクセシビリティ」でOsmiumにキーボードとマウスの操作を許可してください。';

  @override
  String accessibleFoldersHint(Object folders) {
    return 'アクセス可能なフォルダー：$foldersとそのサブフォルダー。';
  }

  @override
  String get accessibleRootHint =>
      'ルートディレクトリとマウントされた外付けドライブにアクセスできます。一部の仮想システムディレクトリは対象外です。';

  @override
  String get account => 'アカウント管理';

  @override
  String accountActionPrompt(Object action) {
    return 'アカウントを$actionしますか？';
  }

  @override
  String get accountEmail => 'アカウントのメールアドレス';

  @override
  String get accountLinkedElsewhere => 'このアカウントは別のOsmiumアカウントと連携済みです';

  @override
  String get accountLockedHint => 'アカウントのロックを解除してください';

  @override
  String get accountRequiredForSession =>
      'リモート操作の開始には有効なアカウントへのログインが必要です。操作を受ける側のログインは不要です';

  @override
  String get accountSecurity => 'アカウントとセキュリティ';

  @override
  String get accountSecurityLock => 'アカウントロック';

  @override
  String get accountServiceUnavailable => 'アカウントサービスに接続できません';

  @override
  String get actionCancel => 'キャンセル';

  @override
  String get actionConfirm => 'OK';

  @override
  String get actionContinue => '続ける';

  @override
  String get actionDelete => '削除';

  @override
  String get actionFailedTryAgain => '操作に失敗しました。もう一度お試しください';

  @override
  String get actionOk => 'OK';

  @override
  String get actionRemove => '削除';

  @override
  String get actionRetry => '再試行';

  @override
  String get actionSave => '保存';

  @override
  String get active => ' （適用中）';

  @override
  String get activeLabel => '正常';

  @override
  String get activityMonitor => 'アクティビティモニタ';

  @override
  String get add => '追加';

  @override
  String get addAndManage => '追加と管理';

  @override
  String get addApp => 'アプリを追加';

  @override
  String get addDisplay => '拡張画面を追加';

  @override
  String get addFolder => 'フォルダーを追加';

  @override
  String get addMapping => 'ポートマッピングを追加';

  @override
  String get addPermissionHint =>
      '権限リストの下にある「+」でアプリを追加します。画面収録を許可したらOsmiumを再起動してください。';

  @override
  String get addQuickLaunchApp => 'クイック起動にアプリを追加';

  @override
  String get addRule => 'ルールを追加';

  @override
  String get advancedOptions => '詳細オプション';

  @override
  String get afterEachSession => 'セッション終了ごとに更新';

  @override
  String get allComputers => 'すべてのPC';

  @override
  String get allow => '許可';

  @override
  String get allowCaptureSettingsDuringSession => 'リモート操作中のキャプチャ設定変更を許可';

  @override
  String get allowControllerFileTransfers => '操作側にファイル転送を許可';

  @override
  String get allowFileTransfersBetweenMyDevices => '同じアカウントの端末にファイル転送を許可';

  @override
  String get allowKeyboardAndMouseControl => 'キーボードとマウスの操作を許可';

  @override
  String get allowScreenRecording => '画面収録を許可';

  @override
  String get macPermissionHelp => '許可しても反映されませんか？';

  @override
  String get macPermissionRepairHint =>
      '「システム設定」の「プライバシーとセキュリティ」で、画面収録には「画面収録とシステムオーディオ録音」、キーとマウスの操作には「アクセシビリティ」を選びます。\n\n別のコピーに権限が付与されている場合があります。アプリを変更または再署名した場合、元の署名付きアプリを「アプリケーション」にインストールしてください。「-」で古いOsmiumを削除し、「+」で現在のアプリを追加して権限をオンにします。すべてのコピーを終了し、許可したアプリを開き直してください。';

  @override
  String get macPermissionInstallHint =>
      'Osmiumを「アプリケーション」にコピーし、現在のアプリを終了してから「アプリケーション」で開き直し、権限を許可してください。';

  @override
  String get revealCurrentApp => '現在のアプリをFinderに表示';

  @override
  String get allowLabel => '接続を許可';

  @override
  String get allowMapping => 'マッピングを許可';

  @override
  String get allowMyDevicesToAccessThisFolder => '同じアカウントの端末にこのフォルダーへのアクセスを許可';

  @override
  String get allowOpenAtLoginInSystemSettings => 'システム設定でログイン時の起動を許可してください';

  @override
  String get allowPortMapping => 'ポートマッピングを許可しますか？';

  @override
  String get allowPrivacyScreen => 'プライバシー画面を許可';

  @override
  String get allowQuickLaunch => 'アプリのクイック起動を許可';

  @override
  String get allowRemoteAssist => '他の人からのリモートサポートを許可';

  @override
  String get allowRemoteInputControl => 'キーボード、マウス、ゲームパッドのリモート操作を許可';

  @override
  String get allowRemotePowerControlFromSameAccount =>
      '同じアカウントの端末からの電源操作と再起動を許可';

  @override
  String get allowRemoteShellAssistance => 'リモートシェル支援を許可しますか？';

  @override
  String get allowViewingOnly => '表示のみを許可';

  @override
  String get alternateSignInHint => 'メール、QRコード、ログインキーで引き続きログインできます。';

  @override
  String get appReadyForRemoteControl => 'アプリが前面に表示されました。リモート操作を開始しています…';

  @override
  String get appUpgradeRequired => 'このバージョンは利用できません。最新版に更新してください';

  @override
  String get appearance => '外観テーマ';

  @override
  String get audio => 'サウンド';

  @override
  String get audioInput => '音声と入力';

  @override
  String get audioOn => '音声オン';

  @override
  String get audioPermissions => '音声と権限';

  @override
  String get authenticatingFileChannel => 'ファイル転送チャネルを認証中';

  @override
  String get authorizationExpired => '承認の期限が切れました';

  @override
  String get authorizationTimedOutPleaseTryAgain =>
      'ログインの承認がタイムアウトしました。もう一度お試しください';

  @override
  String get authorizationWasnTCompletedPleaseTryAgain =>
      '承認が完了していません。もう一度お試しください';

  @override
  String get authorizeRemoteAccess => 'リモート接続を許可';

  @override
  String get authorizeRemoteAccess1PermissionNeeded => 'リモート接続を許可（あと1件の権限）';

  @override
  String get authorizeRemoteAccess2PermissionsNeeded => 'リモート接続を許可（あと2件の権限）';

  @override
  String get auto => '自動';

  @override
  String get autoAdjustBitrate => '推奨ビットレートに自動調整';

  @override
  String get autoGeneratedOrCustomUsername => '名前を自動生成または入力';

  @override
  String get autoLabel => '自動選択';

  @override
  String automaticOrByteRange(Object min, Object max) {
    return '0で自動、または$min～$maxバイトを入力';
  }

  @override
  String get automationPermissionHint =>
      '「システム設定」の「オートメーション」でOsmiumにSystem Eventsの制御を許可してください。';

  @override
  String get av1HardwareUnsupported =>
      'このMacはAV1ハードウェアデコードに対応していません。設定でコーデックを変更してください';

  @override
  String get av1Unavailable => 'AV1（利用不可）';

  @override
  String get avatar => 'プロフィール画像';

  @override
  String get avatarChangeCooldown => 'プロフィール画像を変更したばかりです。しばらくしてからお試しください';

  @override
  String avatarRetry(Object remaining) {
    return 'プロフィール画像は$remaining後に変更できます';
  }

  @override
  String get avatarReviewApproved => 'プロフィール画像が承認され、更新されました。';

  @override
  String get avatarReviewRejected => 'プロフィール画像は承認されませんでした。メッセージセンターをご確認ください。';

  @override
  String get avatarReviewRejectedBody =>
      'プロフィール画像は承認されなかったため、元の画像を保持しています。コミュニティ規定に沿った鮮明な静止画を選び、アカウント設定から再度アップロードしてください。';

  @override
  String get avatarReviewRejectedTitle => 'プロフィール画像が承認されませんでした';

  @override
  String get avatarReviewUnavailable =>
      '現在プロフィール画像を審査できません。しばらくしてから再度アップロードしてください。';

  @override
  String get avatarSizeOrFormatError => 'プロフィール画像が無効か、ファイルサイズが上限を超えています';

  @override
  String get avatarZoom => '画像の拡大縮小';

  @override
  String get back => '戻る';

  @override
  String get beingControlled => 'このPCは操作されています';

  @override
  String get blacklistedByHost => '相手にブロックされているためリモート操作できません';

  @override
  String blankUsesDefault(Object defaultValue) {
    return '空欄で既定値（$defaultValue）';
  }

  @override
  String get block => 'ブロック';

  @override
  String get blockController => '操作相手をブロック…';

  @override
  String get blockTheCurrentController => '現在の操作相手をブロックしますか？';

  @override
  String get blocklist => 'ブロックリスト';

  @override
  String get blocklistIsEmpty => 'ブロック中のユーザーはいません';

  @override
  String get bossKey => '画面を隠すキー';

  @override
  String get bossKeyCaptureHint => 'ショートカットキーを押してください…';

  @override
  String get bossKeyConflict => '組み込みのセッション用ショートカットと競合しています';

  @override
  String get bossKeyInvalid => '修飾キーとA～Z、0～9、F1～F24のいずれかを組み合わせてください';

  @override
  String get bossKeyRegisterFailed => 'このショートカットは登録できません。別の組み合わせを選択してください';

  @override
  String get bossKeyResetDefault => '既定値に戻す';

  @override
  String get bossKeyShortcutTitle => 'すぐに隠すキーを設定';

  @override
  String get bounceDockIconOnConnection => '接続時にDockで通知';

  @override
  String get browserVerificationHint => 'ブラウザーで認証が完了すると、Osmiumがログインを続行します。';

  @override
  String get buttonA => 'Aボタン';

  @override
  String get buttonB => 'Bボタン';

  @override
  String get buttonX => 'Xボタン';

  @override
  String get buttonY => 'Yボタン';

  @override
  String get bypassLocalProxy => 'ローカルプロキシを経由しない';

  @override
  String byteCount(Object count) {
    return '$countバイト';
  }

  @override
  String get canTFindOsmiumInTheList => 'リストにOsmiumがありませんか？';

  @override
  String get canTStartTheMicrophone => 'マイクを起動できません';

  @override
  String get cancel => '入力待ちを解除';

  @override
  String get cancelLabel => '接続をキャンセル';

  @override
  String get cannotAccessThisFolderChooseAnotherFolder =>
      'このフォルダーにアクセスできません。別のフォルダーを選択してください。';

  @override
  String get cannotConnectToThisDeviceItself => 'この端末自身には接続できません';

  @override
  String get cannotEstablishAnEncryptedFileChannel => '暗号化ファイル転送チャネルを確立できません';

  @override
  String get cannotReadFolder => 'フォルダーを読み取れません';

  @override
  String get captureEncoding => 'キャプチャとエンコード';

  @override
  String get captureGamepadInBackground => 'ウィンドウが非アクティブでもゲームパッド入力を受け付ける';

  @override
  String get captureLocalCursor => 'このPCのマウスポインターをキャプチャ';

  @override
  String get capturePolicy => 'キャプチャ設定';

  @override
  String get captureSecurity => 'キャプチャとセキュリティ';

  @override
  String get captureSystemKeys => 'システムショートカットを取得';

  @override
  String get change => '変更';

  @override
  String get changeAvatar => 'プロフィール画像を変更';

  @override
  String get changeEmail => 'メールアドレスを変更';

  @override
  String get changeImage => '画像を変更';

  @override
  String characterLimit(Object max) {
    return '$max文字まで';
  }

  @override
  String get checkForUpdates => '更新を確認';

  @override
  String get checkRemoteAccessAgain => 'リモート接続を再確認';

  @override
  String get checkTheSignInDetailsBeforeConfirming => 'ログイン情報を確認してから承認してください';

  @override
  String get checking => '確認中…';

  @override
  String get chooseADeviceToUseAsADisplay => '拡張画面に使う端末を選択';

  @override
  String get chooseAJpgPngOrBmpImageUp =>
      '画像をインポートできません。64 MB以下のJPG、PNG、BMPを選んでください。';

  @override
  String get chooseAppOrFolder => '対象のフォルダーとアプリのパスを選択または入力してください';

  @override
  String get chooseFolder => 'フォルダーを選択';

  @override
  String get chooseImage => '画像を選択';

  @override
  String get chooseSaveLocation => '保存先を選択';

  @override
  String get clear => '履歴を消去';

  @override
  String get clearBinding => 'このキーを解除';

  @override
  String get clearRecentConnections => '最近の接続履歴を消去しますか？';

  @override
  String get clientUpdateRequired => 'アプリの更新が必要です';

  @override
  String get clipboard => 'クリップボード';

  @override
  String get clipboardFileDirection => 'クリップボードのファイル転送方向';

  @override
  String get clipboardLimitMib => 'クリップボードのサイズ上限（MiB）';

  @override
  String clipboardReadyToPaste(Object name) {
    return 'ファイル$nameを貼り付けられます';
  }

  @override
  String get clipboardSizeLimit => 'クリップボードのサイズ上限';

  @override
  String get clipboardSync => 'クリップボードの同期状態';

  @override
  String get clipboardSyncCanceled => 'クリップボードの同期をキャンセルしました';

  @override
  String get clipboardSyncDenied => '接続先でクリップボードの同期が許可されていません';

  @override
  String get clipboardSyncDisabled => 'クリップボードはオフです';

  @override
  String get clipboardSyncEnabled => 'クリップボードの同期はオンです';

  @override
  String get clipboardSyncFailed => 'クリップボードを同期できません';

  @override
  String get clipboardSyncHint => 'テキストや画像など、ファイル以外の内容は上限を超えると貼り付けられません。';

  @override
  String get clipboardSyncPaused => 'クリップボードの同期を一時停止中';

  @override
  String get clipboardSyncPending => 'この端末ではオンです。相手の確認待ちです';

  @override
  String clipboardSyncStatusLabel(Object prefix) {
    return '$prefixクリップボードの同期状態を表示';
  }

  @override
  String get clipboardSyncedFromHost => '接続先からクリップボードを同期しました';

  @override
  String get clipboardSyncedToHost => '接続先にクリップボードを同期しました';

  @override
  String get clipboardTooLargeToPaste => 'クリップボードの内容が大きすぎて貼り付けられません';

  @override
  String get clipboardTransferFailed => 'クリップボードは同期されていません';

  @override
  String get closeAndDisconnect => '閉じて切断';

  @override
  String get closeRemoteWindowPrompt => '画面を閉じるとリモート接続が切断されます。';

  @override
  String get closeTheFileTransferWindowAndTryAgain =>
      'ファイル転送ウィンドウを開けません。閉じてからやり直してください。';

  @override
  String get closeTheRemoteWindow => 'リモート操作画面を閉じますか？';

  @override
  String get cloudRelayConnectionTimedOut => 'クラウドリレーへの接続がタイムアウトしました';

  @override
  String get cloudRelayOnly => 'クラウドリレーのみ';

  @override
  String get code => '認証コード：';

  @override
  String get codeConfirmation => '確認コードと端末での承認';

  @override
  String get commandKeyMapping => 'Commandキーの割り当て';

  @override
  String get compact => '簡潔';

  @override
  String get completeYourAccountSecuritySetup => 'アカウントのセキュリティ設定を完了してください';

  @override
  String get confirm => '追加する';

  @override
  String get confirmBeforeClosingARemoteWindow => 'リモート操作画面を閉じる前に確認';

  @override
  String get confirmPassword => 'パスワードの確認';

  @override
  String get confirmPasswordLabel => 'アカウントのパスワードを確認';

  @override
  String get confirmRecoveryEmail => '再設定用メールアドレスを確認';

  @override
  String get confirmSignInOnYourPhone => 'スマートフォンでログインを承認してください。';

  @override
  String get confirmUpload => '確定してアップロード';

  @override
  String get confirmationTimedOut => '確認待ちがタイムアウトしました。';

  @override
  String get connect => '接続';

  @override
  String get connectADeviceToAddAMapping => '端末に接続するとポートマッピングのルールを追加できます。';

  @override
  String get connectAsDisplay => '拡張画面として接続';

  @override
  String get connectDevice => 'サポートを開始';

  @override
  String get connectToADeviceToEnableMappings => '端末に接続してからマッピングを有効にしてください。';

  @override
  String get connected => '接続済み';

  @override
  String connectedCount(Object count) {
    return '$count台接続中';
  }

  @override
  String get connecting => ' - 接続中…';

  @override
  String get connectingLabel => '接続中…';

  @override
  String connectingTo(Object device) {
    return '接続中 - $device';
  }

  @override
  String get connectingToTheCloudRelay => 'クラウドリレーに接続中';

  @override
  String connectionException(Object error) {
    return '接続エラー：$error';
  }

  @override
  String get connectionFailed => '接続失敗';

  @override
  String get connectionLost => '切断されました';

  @override
  String get connectionPromptsOff => '接続確認ダイアログをオフにしました';

  @override
  String get connectionPromptsOn => '接続確認ダイアログをオンにしました';

  @override
  String connectionRejectedReason(Object reason) {
    return '接続が拒否されました - $reason';
  }

  @override
  String get ipv6Direct => 'IPv6直接接続';

  @override
  String get ipv6DirectHint =>
      '双方で有効にすると新しい接続でIPv6の直接接続を使えます。標準はIPv4 P2Pです。LANでは常にIPv4を使います。';

  @override
  String get conservativeNatPunch => 'ホールパンチングの負荷を抑える';

  @override
  String get constantFrameRateHint => '画面に変化がなくても目標フレームレートで送信します。';

  @override
  String get contactingTheHost => '接続先ホストに問い合わせ中';

  @override
  String get continueLabel => '次へ';

  @override
  String get controlling => '操作中';

  @override
  String get controlCenter => 'コントロールセンター';

  @override
  String get controlPartnerDevice => '相手のデバイスを操作';

  @override
  String get controlThisDevice => 'この端末をリモート操作';

  @override
  String get controller => 'コントローラーを選択';

  @override
  String controllerAndHost(Object controller, Object host) {
    return '$controllerが$hostをリモート操作中';
  }

  @override
  String get controllerBehavior => 'ゲームパッドの動作';

  @override
  String get controllerHostOnly => '操作側 → 接続先のみ';

  @override
  String get copied => 'コピーしました ✓';

  @override
  String get copyAndPasteBothWays => '双方向のコピーと貼り付け';

  @override
  String get copyClose => 'コピーして閉じる';

  @override
  String get copyDeviceId => 'IDをコピー';

  @override
  String get copySetupKey => '設定キーをコピー';

  @override
  String get copyShare => 'コピーして共有';

  @override
  String get couldNotChangeThisMacosSetting => 'このmacOS設定を変更できません。';

  @override
  String get couldNotCheckForUpdates => '更新を確認できません';

  @override
  String get couldNotConnectToCloudRelay => 'クラウドリレーへの接続に失敗しました';

  @override
  String get couldNotConnectToTheRemoteDevice => 'リモート接続を確立できません。';

  @override
  String get couldNotGenerateQrCode => 'QRコードを生成できません';

  @override
  String get couldNotGetTheTwoStepVerificationKey => '2段階認証キーを取得できません';

  @override
  String get couldNotLoadHistory => '履歴を取得できません';

  @override
  String get couldNotLoadTheNativeEngine =>
      'リモート操作用のコンポーネントを読み込めません。Osmiumを開き直してお試しください。';

  @override
  String get couldNotOpenBrowser => 'ブラウザーを開けません';

  @override
  String get couldNotOpenFileTransfer => 'ファイル転送ウィンドウを開けません';

  @override
  String get couldNotOpenSessionWindow => 'リモート操作ウィンドウを開けません';

  @override
  String get couldNotOpenSystemSettings => 'システム設定を開けません';

  @override
  String get couldNotOpenTheFolderPicker => 'フォルダー選択画面を開けません。';

  @override
  String get couldNotOpenTheLink => 'リンクを開けません';

  @override
  String get couldNotReadAppVersion => 'ソフトウェアのバージョンを読み取れません';

  @override
  String get couldNotReadHostPermissionsTryAgain =>
      '操作を受けるための権限を確認できません。もう一度お試しください。';

  @override
  String get couldNotReadImage => '画像を読み取れません';

  @override
  String get couldNotReadImageChooseADifferentImage =>
      '選択した画像を読み取れません。別の画像でお試しください';

  @override
  String get couldNotSignOutThisDevice => '端末をログアウトできません';

  @override
  String get couldNotStartLinking => '連携を開始できません';

  @override
  String get couldNotStartTheExtendedDisplayStream => 'ホストで拡張画面の配信を開始できません';

  @override
  String get couldnTCreateTheLoginKey => 'ログインキーを作成できません';

  @override
  String get couldnTFindTheAccount => 'アカウントを検索できません';

  @override
  String get couldnTGetTheLoginKey => 'ログインキーを取得できません';

  @override
  String get couldnTLoadLinkedPlatformAccounts => '外部アカウントの連携情報を取得できません';

  @override
  String get couldnTLoadQuickLaunchApps => 'クイック起動一覧を取得できません';

  @override
  String get couldnTLoadTheAccount => 'アカウント情報を取得できません';

  @override
  String get couldnTLoadTheDeviceList => '端末一覧を取得できません';

  @override
  String get couldnTRemoveTheLoginKey => 'ログインキーを削除できません';

  @override
  String get couldnTRemoveTheRecoveryEmail => '再設定用メールアドレスを削除できません';

  @override
  String get couldnTSend => '送信失敗';

  @override
  String get couldnTSendTheCode => '確認コードを送信できません';

  @override
  String get couldnTSetThePassword => 'パスワードを設定できません';

  @override
  String get couldnTStartLinkingPleaseTryAgain => '連携を開始できません。もう一度お試しください';

  @override
  String get couldnTStartTheSignInPleaseTryAgain => 'ログインを開始できません。もう一度お試しください';

  @override
  String get couldnTUnlinkPleaseTryAgain => '連携を解除できません。もう一度お試しください';

  @override
  String get couldnTUpdateTheEmail => 'メールアドレスを更新できません';

  @override
  String get couldnTUpdateTheProfile => 'プロフィールを更新できません';

  @override
  String get couldnTUpdateTheRecoveryEmail => '再設定用メールアドレスを更新できません';

  @override
  String get create => '新規作成';

  @override
  String get createAccount => 'アカウントを作成';

  @override
  String get cropAvatar => '画像を切り抜く';

  @override
  String get cropAvatarReset => 'リセット';

  @override
  String get cropAvatarRotate => '回転';

  @override
  String get currentEmail => '現在のメールアドレス';

  @override
  String get custom => 'カスタム';

  @override
  String get customFrameRate => 'フレームレートを指定';

  @override
  String get customResolution => '解像度を指定';

  @override
  String customResolutionLabel(Object width, Object height) {
    return 'カスタム - $width×$height';
  }

  @override
  String get dPadDown => '十字キー ↓';

  @override
  String get dPadLeft => '十字キー ←';

  @override
  String get dPadRight => '十字キー →';

  @override
  String get dPadUp => '十字キー ↑';

  @override
  String get dailySessionLimit => '本日のリモート操作回数が確認の必要な回数に達しました。人間であることを確認してください';

  @override
  String get dark => 'ダーク';

  @override
  String defaultServerName(Object server) {
    return '既定の公式サーバー（$server）';
  }

  @override
  String get deleteAccount => 'アカウントを完全に削除';

  @override
  String deleteItemPrompt(Object name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get deny => '拒否';

  @override
  String get destinationExistsOrFolderChanged => '同名のファイルが既にあるか、保存先が変更されました';

  @override
  String get destinationFolderChanged => '保存先フォルダーが変更されました';

  @override
  String get detailsMode => '詳細';

  @override
  String get detectedNetworkAdapter => '物理ネットワークアダプターを認識しました';

  @override
  String get device => 'デバイス';

  @override
  String get deviceAnnotationsSaveFailed => '保存できません。しばらくしてからお試しください';

  @override
  String get deviceConfirmationTimedOut => '接続先の確認待ちがタイムアウトしました';

  @override
  String get deviceDisplayName => 'このPCの表示名';

  @override
  String deviceFingerprint(Object fingerprint) {
    return '端末のフィンガープリント：$fingerprint';
  }

  @override
  String get deviceId => 'このデバイスのID';

  @override
  String get deviceIdConflictPleaseTryAgain => '端末IDが重複しています。もう一度お試しください';

  @override
  String get deviceNameUpdated => '端末名を更新しました';

  @override
  String get deviceNote => '端末のメモ';

  @override
  String get deviceOperationFailed => '操作を完了できません。ネットワークと対象のPCを確認してからお試しください';

  @override
  String get deviceRemoved => '端末を削除しました';

  @override
  String get deviceSignedOut => '端末がログアウトしました';

  @override
  String get deviceStatusChangedRefreshAndTryAgain =>
      '端末の状態が変わりました。更新してからお試しください。';

  @override
  String get deviceTagBlue => '青';

  @override
  String get deviceTagColor => 'ラベルの色';

  @override
  String get deviceTagGreen => '緑';

  @override
  String get deviceTagNone => '既定の色';

  @override
  String get deviceTagOrange => 'オレンジ';

  @override
  String get deviceTagPurple => '紫';

  @override
  String get deviceTagRed => '赤';

  @override
  String get deviceUnavailable => '現在この端末は利用できません';

  @override
  String get devices => '端末の管理';

  @override
  String directAndRelayFailed(Object directError, Object relayError) {
    return '接続失敗（$directError、$relayError）';
  }

  @override
  String directConnectionRetry(Object attempt, Object total) {
    return '直接接続を再試行中（$attempt/$total）…';
  }

  @override
  String get directP2PConnectionFailed => '直接接続またはP2P接続に失敗しました';

  @override
  String get directVideoUdpPacketSize => '直接接続時の映像UDPパケットサイズ';

  @override
  String get directoryListingExpired => '接続先のフォルダーが変更されたか、一覧が古くなっています。更新してください';

  @override
  String get disablePrivacyScreen => 'プライバシー画面をオフ';

  @override
  String get disabled => 'オフ';

  @override
  String get disconnect => '切断';

  @override
  String get disconnectAndBlockHint =>
      '現在の操作を切断し、相手のアカウントからあなたのデバイスを操作できないようにします。';

  @override
  String get disconnectDisplay => '拡張画面を切断';

  @override
  String get disconnectLabel => 'リモート接続を切断';

  @override
  String get disconnectRemoteControl => 'リモート操作を切断';

  @override
  String get displayAlreadyConnected => 'この端末は拡張画面として接続済みです';

  @override
  String displayAlreadyConnectedLabel(Object device) {
    return '「$device」は拡張画面として接続済みです';
  }

  @override
  String get displayDeviceBusy => '対象の端末は使用中のため拡張画面にできません';

  @override
  String get displayInvitationDeclined => '相手が拡張画面としての接続を拒否しました';

  @override
  String displayInviteAccepted(Object device) {
    return '「$device」が承認しました。拡張画面を準備中…';
  }

  @override
  String displayInviteFailed(Object error) {
    return '招待できませんでした：$error';
  }

  @override
  String displayInviteSent(Object device) {
    return '「$device」に拡張画面の招待を送りました。対象の端末で承認してください…';
  }

  @override
  String get displayMenu => 'ディスプレイ';

  @override
  String get displayName => '表示名';

  @override
  String get displayNameChangeCooldown => '名前を変更したばかりです。しばらくしてからお試しください';

  @override
  String displayNameRetry(Object remaining) {
    return '名前は$remaining後に変更できます';
  }

  @override
  String get displaySettings => 'システムのディスプレイ設定';

  @override
  String get download => 'ダウンロード';

  @override
  String get downloadComplete => 'ダウンロード完了';

  @override
  String get downloadIncompleteOrFileAlreadyExists =>
      'ダウンロードが未完了か、保存先にファイルが既にあります';

  @override
  String get dragToRepositionScrollOrSlideToZoom =>
      'ドラッグで位置を調整し、ホイールかスライダーで拡大縮小します';

  @override
  String get drives => 'ドライブ一覧';

  @override
  String get duplicateFilename => 'ファイル名が重複しています';

  @override
  String durationHours(Object hours) {
    return '$hours時間';
  }

  @override
  String durationHoursMinutes(Object hours, Object minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String durationMinutes(Object minutes) {
    return '$minutes分';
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
  String get edit => '編集';

  @override
  String get editDeviceAnnotations => 'メモとカラーラベル';

  @override
  String get editMapping => 'ポートマッピングを編集';

  @override
  String get editMappingText => '割り当てテキストを編集';

  @override
  String get editText => 'テキストを編集';

  @override
  String get email => 'メールアドレス';

  @override
  String get emailAddress => 'メール';

  @override
  String get emailAddressDoesNotMatch => 'メールアドレスが一致しません';

  @override
  String emailChangeCooldown(Object remaining) {
    return 'メールアドレスは24時間に1回のみ変更できます。$remaining後にお試しください';
  }

  @override
  String get emailChangeLimit => 'メールアドレスは24時間に1回のみ変更できます。しばらくしてからお試しください';

  @override
  String get emailNotLinked => 'メールアドレス未登録';

  @override
  String get emailVerificationCode => 'メール認証コード';

  @override
  String get emailCodeSpamHint => 'メール受信を選んでもコードが届かない場合は、迷惑メールフォルダをご確認ください。';

  @override
  String get enable2Fa => '2FAを有効にする';

  @override
  String get enableClipboardFilePastingByDefault =>
      'クリップボードからのファイルの貼り付けを既定でオンにする';

  @override
  String get enableFixedSecurityCode => '固定セキュリティコードを有効化';

  @override
  String enableGamepadMapping(Object mapping) {
    return 'マッピング$mappingを有効にする';
  }

  @override
  String get enableInput => '入力を有効にする';

  @override
  String get enableMicrophoneMayPlayOnHost => 'マイクをオンにする（接続先で再生される場合があります）';

  @override
  String get enablePrivacyScreen => 'プライバシー画面をオン';

  @override
  String get enableSharedClipboardByDefault => 'クリップボードの共有を既定でオンにする';

  @override
  String get enableTargetFileTransfer =>
      '接続先で単独のファイル転送を有効にしてください。既に有効な場合、接続先とサーバーの両方がリモート操作をオフにした状態での転送に対応しているか確認してください。';

  @override
  String get enableWindowsFileTransfer =>
      '接続先のWindowsで「設定 → 単独のファイル転送」を有効にしてください。';

  @override
  String get encoderMode => 'エンコーダーモード';

  @override
  String get encodingScaleHint =>
      '配信映像が上限を超えると縦横比を保って縮小します。ディスプレイの物理解像度は変わりません。';

  @override
  String get encodingSizeHint => '配信映像が上限を超えると縦横比を保って縮小します。接続先の解像度は変わりません。';

  @override
  String get encryptedTransport => '通信の暗号化';

  @override
  String get encryptionScopeHint => 'サーバーが暗号化を要求する場合、オフでも接続は暗号化されます。';

  @override
  String get engineIsnTReady => 'エンジンの準備ができていません';

  @override
  String get enter065535 => '0～65535で入力してください';

  @override
  String get enter6DigitCode => '6桁の数字を入力してください。';

  @override
  String get enterAFolderOrApplicationPathExeApp =>
      'フォルダーまたはアプリ（.exe、.app）のパスを入力';

  @override
  String get enterANameAValidHostAndPorts =>
      '名前、有効な宛先アドレス、1～65535のポート番号を入力してください。';

  @override
  String get enterAValidEmailAddress => '有効なメールアドレスを入力してください';

  @override
  String get enterAnAbsoluteLocalFolderPath => 'この端末のフォルダーの絶対パスを入力してください';

  @override
  String get enterAnotherDeviceS9DigitId => '他の端末の9桁のIDを入力してください';

  @override
  String get enterAtLeast8Characters => '8文字以上のパスワードを入力';

  @override
  String get enterDeviceId => 'デバイスIDを入力';

  @override
  String get enterEmailAddress => 'メールアドレスを入力';

  @override
  String enterFpsRange(Object min, Object max) {
    return '$min～$max FPSで入力してください';
  }

  @override
  String get enterLoginKeyStartingWithOsmk => 'osmk_で始まるログインキーを入力';

  @override
  String get enterPassword => 'パスワードを入力してください';

  @override
  String enterRangeFromOne(Object max) {
    return '1～$maxで入力してください';
  }

  @override
  String get enterRecoveryEmail => '再設定用メールアドレスを入力してください';

  @override
  String get enterText => 'テキストを入力';

  @override
  String get enterTextLabel => 'テキストを入力…';

  @override
  String get enterThe6DigitEmailCode => 'メールの6桁の確認コードを入力してください';

  @override
  String get enterTheCodeFromYourAuthenticator => '認証アプリに表示されたコードを入力';

  @override
  String get enterYourLoginKey => 'ログインキーを入力してください。';

  @override
  String get escReleasesTheMouse => 'Escでマウスを解放';

  @override
  String get establishingADirectConnection => '直接接続を確立中';

  @override
  String get exitFullscreen => '全画面を終了';

  @override
  String get exitPrivacyModeShortcut => 'この端末で⌃⌥⇧Pを押すとプライバシー画面を終了し、接続を切断します。';

  @override
  String get extendThisScreen => 'この端末の拡張画面にする';

  @override
  String get extendedDisplay => '拡張ディスプレイ';

  @override
  String get extendedDisplayChange => '変更';

  @override
  String get extendedDisplaySameAccount => 'ワイヤレス拡張ディスプレイは同じアカウントの端末のみ利用できます';

  @override
  String get externalQr => ' - 外部スキャン';

  @override
  String get failedToInitializeTheTransport => 'ネットワーク転送を初期化できません';

  @override
  String get failedToInitializeTheVideoCanvas => 'リモート画面を表示できません。接続し直してください。';

  @override
  String get failedToStartTheDecoder => 'デコードセッションを開始できません';

  @override
  String get fileAccess => 'ファイルアクセス';

  @override
  String get fileAccessRevoked => 'ファイル転送の許可が取り消されました';

  @override
  String get fileAlreadyExistsChooseAnotherLocalFolder =>
      'この端末に同名のファイルがあります。別のフォルダーを選んでください。';

  @override
  String get fileChangedBeforeTransfer => '転送前にファイルが変更されました';

  @override
  String get fileChannelConnected => 'ファイル転送チャネルに接続しました';

  @override
  String get fileChannelDisconnected => 'ファイル転送チャネルが切断されました';

  @override
  String get fileDirectConnectionFailed => 'P2P直接接続ができません。ファイル転送はP2Pでのみ利用できます。';

  @override
  String get fileOperationTimedOut => 'ファイル操作がタイムアウトしました';

  @override
  String get fileProviderSettingsHint =>
      '「ログイン項目と機能拡張」でOsmiumのファイルプロバイダを有効にすると、Finderで転送状況を確認できます。';

  @override
  String get fileReadyToPaste => 'ファイルを貼り付けられます';

  @override
  String get fileSaveConflict => 'ファイルが既にあるか、ドライブが利用できないため保存できません';

  @override
  String get fileTooLarge => 'ファイルが大きすぎます';

  @override
  String get fileTransfer => 'ファイル転送';

  @override
  String get fileTransferComplete => 'ファイル転送が完了しました';

  @override
  String get fileTransferDisconnected => 'ファイル転送の接続が切れました';

  @override
  String get fileTransferFailed => 'ファイルの転送に失敗しました';

  @override
  String fileTransferTitle(Object device) {
    return 'ファイル転送 - $device';
  }

  @override
  String get fixedCodeLengthHint => '固定セキュリティコードは4文字以上です';

  @override
  String get fixedFrameRate => '固定フレームレートで送信';

  @override
  String get fixedSecurityCode => '固定セキュリティコードを使用';

  @override
  String get fixedSecurityCodeLabel => '固定セキュリティコード';

  @override
  String get folderPath => 'フォルダーのパス';

  @override
  String get folderUnavailable => 'フォルダーを利用できません';

  @override
  String get frameRateLimit => 'フレームレート上限';

  @override
  String get fullControl => 'キーボードとマウスで操作可能';

  @override
  String get fullscreen => '全画面';

  @override
  String get fullscreenLabel => '全画面表示';

  @override
  String gamepadBindingAssigned(Object button, Object target) {
    return '[$button]を$targetに割り当てました';
  }

  @override
  String gamepadBindingCleared(Object button) {
    return '[$button]の割り当てを解除しました';
  }

  @override
  String gamepadListening(Object button) {
    return '[$button]の入力待ち - ゲームパッドのボタンを押すか、スティックを動かしてください…';
  }

  @override
  String get gamepadMapper => 'ゲームパッドの割り当て';

  @override
  String get gamepadTestHint => '図のボタンかスティックを選択すると、割り当てを変更できます。';

  @override
  String get general => '一般';

  @override
  String get generate => 'ランダムに生成';

  @override
  String get generatedMapping => '割り当てのプレビュー';

  @override
  String get grantAccess => '許可する';

  @override
  String get grantFileAccess => 'ファイルへのアクセスを許可';

  @override
  String get grantMicrophoneAccess => 'マイクへのアクセスを許可してください';

  @override
  String get granted => '許可済み';

  @override
  String get guide => 'Guide（ホーム）';

  @override
  String get hardwareEncoderUnavailable =>
      '接続先でハードウェアエンコードを使えません。自動設定にするか、GPUドライバーを確認してください';

  @override
  String get hardwareEncoding => 'ハードウェアエンコード';

  @override
  String get hdrStreaming => 'HDRストリーミング';

  @override
  String get hdrStreamingHint => '接続先のHDRがオンの場合、10ビットPQ配信と自動トーンマッピングを使用します';

  @override
  String get hideCode => '確認コードを隠す';

  @override
  String get hidePerformanceStats => 'パフォーマンス統計を隠す';

  @override
  String get holdStartForGamepadMouse => 'Startボタンを長押ししてコントローラーでマウスを操作';

  @override
  String hostCodecUnsupported(Object codec) {
    return '接続先は現在の$codecエンコードモードに対応していません';
  }

  @override
  String get hostControllerOnly => '接続先 → 操作側のみ';

  @override
  String get hostDirectVideoUdpPacketSize => '接続先の直接接続用映像UDPパケットサイズ';

  @override
  String hostEncoderInitFailed(Object codec) {
    return '接続先で$codec映像エンコーダーを初期化できません';
  }

  @override
  String get hostEncoderStopped => '接続先の映像エンコーダーが応答しないため切断しました。再接続してください';

  @override
  String hostEncoderUnavailable(Object codec) {
    return '接続先で$codecのハードウェアエンコードを開始できないか、非対応です。別の形式または自動を選んでください';
  }

  @override
  String get hostEncryptionMismatch =>
      '暗号化設定が一致しません。操作側と接続先の両方でオンまたはオフにしてください。';

  @override
  String get hostEndedTheSession => '接続先が接続を切断しました';

  @override
  String get hostEngineUnavailable => 'リモート操作の受信機能を利用できません。';

  @override
  String get hostPermissionsExpired =>
      '操作を受けるための権限が失効しました。「リモート接続を許可」を選んでください。';

  @override
  String get hostScreenCaptureInitializationFailed => '接続先の画面キャプチャを初期化できません';

  @override
  String get hostTimedOut => 'ホストの応答がタイムアウトしました';

  @override
  String get hostTransferPermissionHint =>
      '接続先で単独のファイル転送が無効です。接続先の設定で権限を確認してください。';

  @override
  String get hostVideoEncoderInitializationFailed => '接続先の映像エンコーダーを初期化できません';

  @override
  String get hostVirtualAudioDriverIsUnavailable =>
      '接続先の仮想オーディオドライバーが準備できていません';

  @override
  String get hostingRequiresMacos123OrLater => 'リモート操作を受けるにはmacOS 12.3以降が必要です。';

  @override
  String get imagesMustBe20MbOrSmaller => '画像は20 MBまでです';

  @override
  String get inProgress => '進行中';

  @override
  String get inReview => '審査中';

  @override
  String get inUse => '被操作中';

  @override
  String get incoming => '接続先';

  @override
  String get incomingConnectionAlerts => 'リモート接続の通知';

  @override
  String incomingConnectionPrompt(
    Object device,
    Object deviceId,
    Object action,
    Object ip,
  ) {
    return '端末「$device」- $deviceIdが$actionを要求しています。\n接続元IP：$ip\n\n接続を許可しますか？';
  }

  @override
  String get incomingRemoteControlRequest => 'リモート操作のリクエスト';

  @override
  String get incompatibleRemoteVersions =>
      'Osmiumのバージョンに互換性がありません。両方を更新して再試行してください。';

  @override
  String get incorrect2FaCodePleaseTryAgain => 'ワンタイムコードが違います。再入力してください。';

  @override
  String get incorrectAccessCode => '接続コードが違うため、接続が拒否されました';

  @override
  String get incorrectCode => '確認コードが違います';

  @override
  String get incorrectEmailOrPassword => 'メールアドレスまたはパスワードが違います';

  @override
  String get inputControlNotAllowed => '接続先がキーボードとマウスの操作を許可していません';

  @override
  String get interfaceLanguage => '表示言語';

  @override
  String get invalidAccessCode => 'アクセスコードが無効です';

  @override
  String get invalidAuthorizationSession => '認証セッションが無効です';

  @override
  String get invalidDeviceId => '接続先の端末IDが無効です';

  @override
  String get invalidOrRevokedLoginKey => 'ログインキーが無効か、削除されています';

  @override
  String get invalidQrSession => 'スキャンセッションが無効です';

  @override
  String get invalidResumeRequest => '転送再開の要求が無効です';

  @override
  String get invalidServerAddress =>
      '有効なサーバーアドレスを入力してください。空欄なら既定の公式サーバーを使用します。';

  @override
  String get invalidSessionOrAccessDenied => 'ログインが無効か、この端末を操作する権限がありません';

  @override
  String get invalidSignInQrCode => 'ログイン用QRコードが存在しないか無効です';

  @override
  String invertedAxis(Object axis) {
    return '$axis（逆方向）';
  }

  @override
  String get inviting => '招待中…';

  @override
  String itemCount(Object count) {
    return '$count項目';
  }

  @override
  String get keyGenerationFailed => '鍵を生成できません';

  @override
  String get keyNegotiationFailed => '鍵の合意に失敗しました';

  @override
  String get keyboardAndMouse => 'キーボードとマウスの操作';

  @override
  String get keyboardMousePermissionHint =>
      'システムのダイアログでキーボードとマウスの両方の操作を許可してください。';

  @override
  String get lanAddress => 'PCのLAN内IPv4アドレス';

  @override
  String get lanAllow => 'コードが一致したのでペアリングを許可';

  @override
  String get lanAllowControl => 'LAN内の端末によるこのPCの操作を許可';

  @override
  String get lanAuthorized => '許可済みの操作端末';

  @override
  String get lanBusy => '端末は使用中です。しばらくしてからお試しください。';

  @override
  String get lanPairingRateLimited => 'ペアリング要求が多すぎます。しばらくしてからお試しください。';

  @override
  String get lanInvalidPairingCode =>
      'ペアリング用QRコードが無効です。PCに表示されたQRコードを再度読み取ってください。';

  @override
  String get lanConnected => 'LAN接続済み';

  @override
  String get lanConnecting => 'LAN直接接続を確立中';

  @override
  String get lanControlHint => 'オンにすると近くの端末からペアリングを要求できます。コードを照合して許可すると接続できます。';

  @override
  String get lanDenied => 'ペアリングまたは接続をキャンセルしました。';

  @override
  String get lanDirectHint => '見つかりません。直接接続をお試しください';

  @override
  String get lanDisconnected => 'LAN接続が切れました';

  @override
  String get lanEnableHostFirst => 'この端末でリモート操作を有効にし、システムの権限を許可してください。';

  @override
  String get lanForgetHint => '次回の接続時に再ペアリングが必要です。';

  @override
  String get lanFull => 'ペアリング一覧がいっぱいです。不要な端末を削除してください。';

  @override
  String get lanHostOnly => 'この端末の操作のみ許可';

  @override
  String get lanShowPairingQr => 'スマートフォンでスキャンしてペアリング';

  @override
  String get lanHidePairingQr => 'QRコードを隠す';

  @override
  String get lanPairingQrHint =>
      '同じLANのスマートフォンでOsmiumを開いて読み取ってください。読み取るとペアリングが許可されるため、信頼できる端末にだけ見せてください。QRコードは毎分更新され、1回使用するか閉じると無効になります。';

  @override
  String get lanPairingQrNoNetwork => '使用できるLANのIPv4アドレスがありません。LANに接続してください。';

  @override
  String get lanIdentityMismatch => '端末の証明書が一致しません。相手の端末をご確認ください。';

  @override
  String get lanIncoming => 'LANペアリングの要求';

  @override
  String get lanIncomingHint =>
      'ペアリング後、この端末はLAN経由でこのPCにアクセスできます。操作側と同じコードが表示されている場合にのみ許可してください。';

  @override
  String get lanInvalidAddress => '同じLAN内のIPv4アドレスと1024～65535のポートを指定してください。';

  @override
  String get lanMedia => '暗号化されたLANストリームを確立できません。';

  @override
  String get lanNearbyAndPaired => '近くのPCとペアリング済みのPC';

  @override
  String get lanNoPeers =>
      'PCが見つかりません。相手側でLAN経由の操作を有効にするか、LANアドレスを手動で入力してください。';

  @override
  String get lanNotPaired => '未ペアリング';

  @override
  String get lanPair => 'ペアリング';

  @override
  String get lanPairClosed => '旧バージョンの接続先PCで新しい端末のペアリングを許可するか、アプリを更新してください。';

  @override
  String get lanPort => 'ポート';

  @override
  String get lanProbe => '確認';

  @override
  String get lanReject => 'ペアリングを解除';

  @override
  String get lanRevoke => '許可を取り消す';

  @override
  String get lanRevoked => '端末が許可されていません。古いペアリングを解除してやり直してください。';

  @override
  String get lanSaved => 'ペアリング済み';

  @override
  String get lanScanning => '確認中';

  @override
  String get lanSearch => '再確認';

  @override
  String get lanSearchFailed => '検索できません。ローカルネットワークの権限と接続状態をご確認ください。';

  @override
  String get lanStorage => 'ペアリング情報を読み取りまたは保存できません。システムのキーストアをご確認ください。';

  @override
  String get lanSuccess => 'ペアリングしました';

  @override
  String get lanTimeout => 'LANリクエストがタイムアウトしました。';

  @override
  String get lanUnavailable => '接続できません。ローカルネットワークの権限と相手のLAN設定をご確認ください。';

  @override
  String get lanVerify => 'PCでのペアリング承認待ち';

  @override
  String get lanVerifyHint =>
      '接続先のPCでコードを照合し、一致した場合のみ許可してください。違う場合はキャンセルしてください。';

  @override
  String get lanVerifying => 'LAN端末を認証中';

  @override
  String get lanWaiting => 'ペアリング済みの端末がLANに戻るのを待っています…';

  @override
  String get languageName => '日本語';

  @override
  String get languageSystem => 'システム設定に従う';

  @override
  String largeFolderLimit(Object count) {
    return 'フォルダーが大きいため最大$count件まで表示します';
  }

  @override
  String get lastActiveTime => '最終利用日時';

  @override
  String get lastLoginIp => '前回のログインIP';

  @override
  String get launchAtStartup => '起動時に自動実行';

  @override
  String get launchAtStartupDescription => 'ログイン時にOsmiumを自動で起動します。';

  @override
  String get launchExitedEarly => 'ウィンドウが開く前にアプリが終了しました。';

  @override
  String get launchLocally => 'このPCで起動';

  @override
  String get launchRemoteControl => '起動してリモート操作';

  @override
  String get launchTargetNotFound => '指定のフォルダーに有効な実行ファイルがありません';

  @override
  String get launchVerifying => '接続先のオンライン状態、権限、アプリのフォルダーを確認中…';

  @override
  String get launchWaitingForWindow => '確認が完了しました。アプリを起動し、ウィンドウが前面に出るのを待っています…';

  @override
  String get launchWindowTimeout => 'アプリの前面表示を待つ間にタイムアウトしました。対象のPCをご確認ください';

  @override
  String launchingApp(Object app) {
    return '$appを起動中';
  }

  @override
  String get layoutExchangeMore => '次へ';

  @override
  String get layoutExchangePrevious => '前へ';

  @override
  String get layoutIconRejectedBody =>
      'キー配置のアイコンが承認されなかったため、変更は公開されていません。公開履歴からコミュニティ規定に沿ったアイコンに変更し、再度申請してください。';

  @override
  String get layoutIconRejectedTitle => 'キー配置のアイコンが承認されませんでした';

  @override
  String get layoutShareMessageTitle => '新しいキー配置が届きました';

  @override
  String get layoutShareSender => '共有元';

  @override
  String get leftBumperLb => 'LB（左バンパー）';

  @override
  String get leftStickClickL3 => 'L3（左スティック押し込み）';

  @override
  String get leftStickXAxis => '左スティックX軸';

  @override
  String get leftStickYAxis => '左スティックY軸';

  @override
  String get leftTriggerLt => 'LT（左トリガー）';

  @override
  String get light => 'ライト';

  @override
  String get limitFrameRateAndBitrate => 'フレームレートとビットレートを制限';

  @override
  String get link => '連携';

  @override
  String get linkEmail => 'メールアドレスの登録';

  @override
  String get linkEmailAndPasswordHint => 'この操作にはメールアドレスの登録とログインパスワードの設定が必要です';

  @override
  String get linked => '連携済み';

  @override
  String get linkedAccountsLoadFailed => '外部サービスの連携状況を取得できません。しばらくしてからお試しください';

  @override
  String get linkingIncomplete => '連携が未完了です';

  @override
  String linuxDecoderResolutionLimit(Object width, Object height) {
    return '元の解像度がLinuxのデコード上限を超えたため、$width×$heightで配信を要求しました';
  }

  @override
  String get linuxDisplayRequirements =>
      'このデスクトップではリモート操作を利用できません。X11またはリモートデスクトップポータルに対応したWayland環境をお使いください。';

  @override
  String loadMoreCount(Object count) {
    return 'さらに読み込む（$count件表示中）';
  }

  @override
  String get loadingApps => 'アプリ一覧を読み込み中…';

  @override
  String get loadingLinkedAccounts => '外部サービスの連携状況を取得中…';

  @override
  String get local => 'このPC';

  @override
  String localDeviceLabel(Object device) {
    return '$device（この端末）';
  }

  @override
  String get localListenerClosed => 'ローカルの待ち受けを停止しました。';

  @override
  String get localListenerFailed => 'ローカルで待ち受けできません。';

  @override
  String get localNetworkDevices => 'LAN内の端末';

  @override
  String get localPort => 'ローカルポート';

  @override
  String get localPortListenFailed => 'ローカルポートで待ち受けできません。ポートが使用中かどうかご確認ください。';

  @override
  String get lock => 'ロック';

  @override
  String get lockAccount => 'アカウントをロック';

  @override
  String get lockAppWindowWhileControlled => '操作を受けている間はアプリのウィンドウをロック';

  @override
  String get lockLabel => '画面をロック';

  @override
  String get lockMouse => 'マウスをロック';

  @override
  String get lockOnDisconnectHint =>
      '配信終了後にこの端末の画面をロックします。Osmiumにアクセシビリティの許可が必要です。';

  @override
  String get lockScreenAfterAnIncomingStreamEnds => 'ストリーミング終了時に自動ロック';

  @override
  String get locked => 'ロック中';

  @override
  String get loggedInDevices => 'ログイン中のデバイス';

  @override
  String get loginHistoryPastYear => '過去1年間のログイン履歴';

  @override
  String get loginKey => 'ログインキー';

  @override
  String get loginPassword => 'ログインパスワード';

  @override
  String get loginPasswordAlreadySet => 'このアカウントにはログインパスワードが設定されています';

  @override
  String get manageBlacklist => 'ブロックリストを管理';

  @override
  String get manageKeys => 'キーを管理';

  @override
  String get manualOnly => '手動更新のみ';

  @override
  String get mappingPairHint => '「出力:入力」をカンマ区切りで指定してください。出力は重複できません。';

  @override
  String get maximumCaptureFrameRate => '最大キャプチャフレームレート';

  @override
  String get maximumCaptureResolution => '最大キャプチャ解像度';

  @override
  String get maximumLimitOf10LoginKeysReached => 'ログインキーは10個までです';

  @override
  String get maximumQuickLaunchAppLimitReached100Apps =>
      'クイック起動に登録できるアプリは100個までです';

  @override
  String get maximumVideoBitrate => '最大映像ビットレート';

  @override
  String get menuStart => 'Menu（メニュー）';

  @override
  String get messageCenter => 'メッセージセンター';

  @override
  String get messageCenterDelete => 'メッセージを削除';

  @override
  String get messageCenterDeleteBody =>
      'クラウドのメッセージセンターとログイン中のすべての端末からメッセージが削除されます。元に戻せません。';

  @override
  String get messageCenterDeleteFailed => 'メッセージを削除できません。更新してからもう一度お試しください。';

  @override
  String get messageCenterDeleteSignIn => 'メッセージを削除するにはログインしてください。';

  @override
  String get messageCenterDeleteTitle => 'このメッセージを完全に削除しますか？';

  @override
  String get messageCenterEmpty => 'メッセージはありません';

  @override
  String get messageCenterLoadFailed => 'メッセージを読み込めません。もう一度お試しください。';

  @override
  String get messageCenterMarkAllRead => 'すべて既読にする';

  @override
  String get messageCenterMore => 'さらに読み込む';

  @override
  String get messageNoEmail => 'メールアドレス未登録';

  @override
  String get microphone => 'マイク';

  @override
  String get microphonePassthrough => 'マイク転送';

  @override
  String get min4Characters => '4文字以上';

  @override
  String get missingLoginCredentials => 'ログイン情報がありません';

  @override
  String get missingSignInCredentialsPleaseTryAgain => 'ログイン情報がありません。再度お試しください';

  @override
  String get more => 'その他';

  @override
  String get mouseInput => 'マウスと操作';

  @override
  String get multiControllerSupport => '複数のゲームパッドを接続';

  @override
  String get muteHostFailed => '接続先のミュートを切り替えられません。再試行してください';

  @override
  String get muteHostSpeakers => '接続先のスピーカーをミュート';

  @override
  String get muteHostSpeakersOnConnection => '接続時に接続先のスピーカーをミュート';

  @override
  String get muteWhenUnfocused => '非アクティブ時にミュート';

  @override
  String get muted => '音声オフ';

  @override
  String get mutedLabel => 'ミュート';

  @override
  String get myDevice => 'このデバイス';

  @override
  String get myDevices => 'マイデバイス';

  @override
  String get name => '名前';

  @override
  String get navigationBack => '戻る';

  @override
  String get network => 'ネットワーク';

  @override
  String get networkOsd => 'ネットワークモニター';

  @override
  String get networkOsdLarge => '大';

  @override
  String get networkOsdMedium => '中';

  @override
  String get networkOsdSize => 'ネットワーク表示のサイズ';

  @override
  String get networkOsdSmall => '小';

  @override
  String osdSignalProtocol(String protocol) {
    return 'シグナリング$protocol';
  }

  @override
  String osdRelayProtocol(String protocol) {
    return 'リレー$protocol';
  }

  @override
  String get networkOsdTitle => 'ネットワーク';

  @override
  String osdLossPercent(Object percent) {
    return 'パケット損失$percent%';
  }

  @override
  String get osdPositionLocked => '表示位置を固定';

  @override
  String get osdPositionReset => '表示位置をリセット';

  @override
  String get performanceOverlay => 'パフォーマンス表示';

  @override
  String get networkAdapterWakeEnvironment => 'ネットワークアダプターと起動環境';

  @override
  String networkException(Object error) {
    return 'ネットワーク接続に失敗しました：$error';
  }

  @override
  String get networkInterrupted => 'ネットワーク接続が切れました';

  @override
  String get networkReconnecting => '通信が途切れました。再接続中…';

  @override
  String get newLoginKey => 'ログインキーを作成';

  @override
  String get newPassword => '新しいパスワード';

  @override
  String get newPasswordLabel => '新しいパスワードの設定';

  @override
  String newVersionAvailable(Object version) {
    return '新しいバージョン$versionがあります';
  }

  @override
  String get noAccountFoundForThisEmailAddress => 'このメールアドレスのアカウントが見つかりません';

  @override
  String get noAppsAddedYet => 'アプリはまだありません';

  @override
  String get noControllerDetected => 'コントローラー未接続';

  @override
  String get noDisplaysAvailable => '拡張画面に使える端末がありません';

  @override
  String get noDownloadLinkAvailable => '利用できるダウンロードリンクがありません。';

  @override
  String get noFoldersAvailable => '利用できるフォルダーがありません。';

  @override
  String get noLoginKeys => 'ログインキーはありません';

  @override
  String get noLoginRecordsInThePastYear => '過去1年間のログイン履歴はありません';

  @override
  String get noRecentConnections => '接続履歴はありません';

  @override
  String get noRecoveryEmailSet => '再設定用アドレスが未登録です';

  @override
  String get noRemoteControlRecordsInThePastYear => '過去1年間にリモート操作はありません';

  @override
  String get noVideoReceived => '映像を受信できません。ネットワークを確認するか、映像コーデックを変更してお試しください';

  @override
  String get notConnectedToSignalingYetTryAgainShortly =>
      '現在サーバーに接続できません。しばらくしてからお試しください。';

  @override
  String get notGranted => '未許可';

  @override
  String get notLinked => '未連携';

  @override
  String get notSet => '未設定';

  @override
  String get notSignedIn => 'ログインしていません';

  @override
  String get notSignedInLabel => '未ログイン';

  @override
  String noteCharacterLimit(Object max) {
    return 'メモは$max文字以内';
  }

  @override
  String get off => '閉じる';

  @override
  String get offLabel => 'オフ';

  @override
  String get offline => 'オフライン';

  @override
  String get onStartupAndAfterSessions => '起動時とセッション終了時に更新';

  @override
  String get onTheMacHostChooseAFolderUnder =>
      '接続先で単独のファイル転送が許可されていません。Macの「キャプチャとセキュリティ → ファイルアクセス」でフォルダーを選び、単独のファイル転送を有効にしてください。';

  @override
  String get online => 'オンライン';

  @override
  String get onlyRegularFilesCanBeUploaded => '通常のファイルのみアップロードできます';

  @override
  String get open => '開く';

  @override
  String get openLabel => '開く';

  @override
  String get openRemoteAssist => 'リモートアシスタンスを開く';

  @override
  String get openSystemSettings => 'システム設定を開く';

  @override
  String get openVerificationPage => '認証ページを開く';

  @override
  String get operatingSystem => 'OS';

  @override
  String get operationFailed => '操作に失敗しました';

  @override
  String get option0ForAuto => '0：自動';

  @override
  String get option2FaSessionExpiredPleaseSignInAgain =>
      '2段階認証がタイムアウトしました。再度ログインしてください';

  @override
  String get option6DigitCode => 'ワンタイムコード';

  @override
  String get option6DigitVerificationCode => '6桁の認証コード';

  @override
  String get orContinueWith => 'その他のログイン方法';

  @override
  String get outgoing => '操作側';

  @override
  String get p2PDirect => 'P2P直接接続';

  @override
  String get parentFolder => '親フォルダー';

  @override
  String get partialFileExpired => '一時ファイルの期限が切れました';

  @override
  String get partnerDeviceId => '相手のデバイスID';

  @override
  String get password => 'アカウントのパスワード';

  @override
  String get passwordLabel => 'パスワードの確認';

  @override
  String get passwordMatchesAccount => 'ユーザー名やメールアドレスと同じパスワードは使えません';

  @override
  String get passwordMustBeBetween8And128Characters =>
      'パスワードは8～128文字で入力してください。';

  @override
  String passwordResetCooldown(Object remaining) {
    return 'パスワードは24時間に1回のみ再設定できます。$remaining後にお試しください';
  }

  @override
  String get passwordResetFailed => 'パスワードを再設定できません';

  @override
  String get passwordResetLimit => 'パスワードの再設定は24時間に1回までです。時間をおいてお試しください。';

  @override
  String get passwordResetSuccess => 'パスワードを再設定しました。新しいパスワードでログインしてください。';

  @override
  String get passwordsDoNotMatch => 'パスワードが一致しません';

  @override
  String get passwordsDoNotMatchLabel => 'パスワードが一致しません。';

  @override
  String get pasteFilesInFinder => 'Finderでファイルを貼り付け';

  @override
  String get peerResponseTimeout => '接続先の確認待ちがタイムアウトしました';

  @override
  String get permanentlyDeleteAccount => 'アカウントを完全に削除しますか？';

  @override
  String get physicalKeyboardShortcutsEnabled => 'オン';

  @override
  String get pickExecutable => 'このフォルダーには複数の実行ファイルがあります。起動するアプリを選んでください';

  @override
  String get playHostAudio => '接続先の音声を再生';

  @override
  String get playMicrophoneAudioOnHost => '接続先でマイク音声を再生';

  @override
  String get pleaseEnterAValidEmailAddress => '有効なメールアドレスを入力してください';

  @override
  String get pleaseEnterAValidUsername => '有効なユーザー名を入力してください';

  @override
  String get pleaseEnterThe6DigitAuthenticatorCode => '6桁のワンタイムコードを入力してください';

  @override
  String get pleaseLinkAnEmailAddressFirst => '先にメールアドレスを登録してください';

  @override
  String portAccessPrompt(Object device, Object target) {
    return '端末「$device」がこのPC経由で$targetへのアクセスを要求しています。';
  }

  @override
  String get portEnabled => '有効';

  @override
  String get portMapping => 'ポートマッピング';

  @override
  String get portMappingRequirements => 'マッピングには暗号化され、操作が許可されたリモート接続が必要です。';

  @override
  String get portMappingUnavailable => '接続先で現在このマッピングを有効にできません。';

  @override
  String get portMappingUnsupported => '接続先がポートマッピングに未対応か、現在の転送チャネルが利用できません。';

  @override
  String get portPending => '確認待ち';

  @override
  String get portRuleAlreadyExists => 'この端末には同じローカルポートを使うルールがあります。';

  @override
  String get powerCommandRateLimit => '電源操作の間隔が短すぎます。数秒後にお試しください';

  @override
  String get powerRestart => 'リモート再起動';

  @override
  String get powerTargetOffline => '対象のPCがオフラインのため、シャットダウンや再起動はできません';

  @override
  String get preferredDisplay => '優先ディスプレイ';

  @override
  String get preparingFileTransfer => 'ファイル転送を準備中…';

  @override
  String get preparingRemoteConnection => 'リモート接続を準備中…';

  @override
  String get preventSleepWhileStreaming => '配信中のスリープを防止';

  @override
  String nativeDisplayResolution(
    Object width,
    Object height,
    Object refreshRate,
  ) {
    return 'ネイティブ$width×$height @ $refreshRate Hz';
  }

  @override
  String get primary => ' （メイン）';

  @override
  String get primaryDisplay => 'メインディスプレイ';

  @override
  String get privacyScreen => 'プライバシー画面';

  @override
  String get privacyScreenWallpaper => 'プライバシー画面の壁紙';

  @override
  String get probingForADirectConnection => '直接接続の可否を確認中';

  @override
  String get profileSecurity => 'プロフィールとセキュリティ';

  @override
  String get profileUpdated => 'プロフィールを更新しました';

  @override
  String get qr => ' - スキャン';

  @override
  String get qrCodeExpired => 'QRコードは無効です';

  @override
  String get qrCodeExpiredLabel => 'QRコードが期限切れです。PC版で更新してから再度読み取ってください';

  @override
  String get qrCodeSignIn => 'QRコードでログイン';

  @override
  String get qrCodeSignatureCheckFailed => 'QRコードの署名を検証できません';

  @override
  String get qrSignInFailedRefreshTheCode => 'QRログインに失敗しました。QRコードを更新してください';

  @override
  String get qrSignInHint => '同じアカウントのスマートフォンまたはタブレットでOsmiumを開き、オンラインにしてください。';

  @override
  String get qrSignInLocked => 'アカウントがロックされているためQRコードログインを承認できません';

  @override
  String get quality => '画質';

  @override
  String get quickLaunch => 'クイック起動';

  @override
  String get quickLaunchFailed => '起動できません。ネットワークと対象のPCを確認してからお試しください';

  @override
  String get quickLaunchIsDisabledOnTheTargetComputer => '対象のPCでクイック起動がオフです';

  @override
  String get quickLaunchNoDevices =>
      '同じアカウントでクイック起動を利用できるオンラインのPCがありません。上の「アプリのクイック起動を許可」をオンにするか、他のPCの設定で有効にしてください。';

  @override
  String get quickLaunchSignIn => 'クイック起動を使うには同じアカウントでログインしてください';

  @override
  String get reEnterPassword => 'パスワードを再入力';

  @override
  String get received => '受信済み';

  @override
  String receivedFilesCount(Object count) {
    return '$count件のファイルを受信しました';
  }

  @override
  String get receiverFailedToSaveFile => '受信側でファイルを保存できません';

  @override
  String get recentConnections => '最近の接続';

  @override
  String recommendedBitrate(Object mbps) {
    return '推奨：$mbps Mbps';
  }

  @override
  String reconnectCooldown(Object seconds) {
    return '操作回数が上限に達しました。$seconds秒後にお試しください。';
  }

  @override
  String get reconnectDevice => 'デバイスに再接続';

  @override
  String get recoveryEmail => '再設定用メールアドレス';

  @override
  String get recoveryEmailChangeLimit => '再設定用アドレスの変更は24時間に1回までです';

  @override
  String get recoveryEmailCode => '再設定用メールの確認コード';

  @override
  String get recoveryEmailMustDifferFromPrimaryEmail =>
      '再設定用には登録済みのアドレスと異なるものを指定してください。';

  @override
  String recoveryEmailRetry(Object remaining) {
    return '再設定用メールアドレスは$remaining後に変更できます';
  }

  @override
  String get reduceProbeTrafficHint =>
      '接続が切れたり映像が止まったりする場合にオンにすると、同時に行うP2P探索を減らします。';

  @override
  String get refresh => '更新';

  @override
  String get refreshCode => '確認コードを更新';

  @override
  String get refreshDevicesAfterFailure => '操作に失敗しました。デバイス一覧を更新して再試行してください。';

  @override
  String get refreshFolder => 'フォルダーを更新';

  @override
  String get refreshLabel => 'QRコードを更新';

  @override
  String get refreshRemoteFolderHint => '接続先のフォルダーが変更されたか、一覧が無効です。更新してください';

  @override
  String get refreshingSignInState => 'ログイン状態を更新中';

  @override
  String get registerSignIn => '登録してログイン';

  @override
  String get relay => 'リレー';

  @override
  String relayQueuePosition(Object position, Object total) {
    return 'リレーが満員です。$total人中$position番目で待機しています';
  }

  @override
  String get releaseMouse => 'マウスを解放';

  @override
  String get rememberRemoteAccessPermission => 'リモート操作の許可を記憶する';

  @override
  String get remoteAccessUnavailableCheckAgain =>
      '現在リモート操作は利用できません。再度確認してください。';

  @override
  String get remoteAssist => 'リモートアシスタンス';

  @override
  String get remoteClipboardUnchanged => 'リモートクリップボードに送信されていません';

  @override
  String remoteCommandSent(Object command) {
    return '$commandコマンドを送信しました';
  }

  @override
  String get remoteControl => 'リモート操作';

  @override
  String get remoteControlBlacklist => 'リモート操作のブロックリスト';

  @override
  String get remoteControlDisabled => '対象のPCでリモート操作が許可されていません';

  @override
  String get remoteDevice => 'リモートデバイス';

  @override
  String get remoteDirectoryMissing => '対象のPCにこのフォルダーがありません。パスをご確認ください';

  @override
  String get remoteFileLimitReached => 'リモートファイル一覧の表示上限に達しました';

  @override
  String get remoteHistoryPastYear => '過去1年間のリモート操作履歴';

  @override
  String remotePermissionsRequired(Object count, Object permissions) {
    return 'リモート接続を許可（あと$count件の権限 - $permissions）';
  }

  @override
  String get remotePower => 'リモート電源操作';

  @override
  String get remotePowerActionFailed => 'リモート電源操作に失敗しました';

  @override
  String get remotePowerCanTBeAppliedToThisDevice => 'この端末に対してリモート電源操作はできません';

  @override
  String get remotePowerDisabled => '接続先のリモート電源操作がオフです';

  @override
  String remotePowerFailure(Object reason) {
    return 'リモート電源操作失敗（$reason）';
  }

  @override
  String get remotePowerLocked => 'アカウントがロックされているためリモート電源操作はできません';

  @override
  String get remotePowerSameAccount => 'リモート電源操作は同じアカウントのPCだけで利用できます';

  @override
  String get remotePowerSignIn => 'リモート電源操作には同じアカウントでログインしてください';

  @override
  String get remotePowerUnsupported => '接続先がリモート電源操作に未対応か、MACアドレスを取得できていません';

  @override
  String get remoteUpdate => 'リモート更新';

  @override
  String get remoteUpdateBusy => '接続先が使用中です。使用が終わってからお試しください。';

  @override
  String get remoteUpdateCurrent => '接続先はすでに最新です。';

  @override
  String get remoteUpdateFailed => 'リモート更新を開始できませんでした。しばらくしてからお試しください。';

  @override
  String remoteUpdatePrompt(Object device) {
    return '$deviceで更新を確認し、最新版をインストールしますか？更新中は一時的にオフラインになります。';
  }

  @override
  String get remoteUpdateStarted => '接続先で更新を開始しました。';

  @override
  String get remoteUpdateUnavailable => '接続先がオフラインか、リモート更新に対応していません。';

  @override
  String get remoteUpdateUnconfirmed => '接続先から応答がありません。しばらくしてから状態をご確認ください。';

  @override
  String get remoteUser => 'リモートユーザー';

  @override
  String get remoteWakeNotes => 'リモート起動の使い方';

  @override
  String get removalFailed => '削除できません';

  @override
  String get remove2Fa => '2FAを解除';

  @override
  String get removeDevice => 'デバイスを削除';

  @override
  String get removeFromBlocklist => 'ブロックを解除しますか？';

  @override
  String removeItemPrompt(Object name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get removeQuickLaunchApp => 'クイック起動から削除';

  @override
  String removeQuickLaunchPrompt(Object app) {
    return '$appを削除しますか？対象のPCにあるアプリのファイルは削除されません。';
  }

  @override
  String get removeRecoveryEmail => '再設定用メールアドレスを削除しますか？';

  @override
  String get rename => '名前を変更';

  @override
  String get renameDevice => '端末名を変更';

  @override
  String get renameFailed => '名前を変更できません';

  @override
  String requestFailure(Object reason) {
    return 'リクエスト失敗（$reason）';
  }

  @override
  String get requestingCloudRelay => 'クラウドリレーを要求中';

  @override
  String get resend => '再取得';

  @override
  String get resetPassword => 'パスワードを忘れた場合';

  @override
  String get resetPasswordLabel => 'パスワードを再設定';

  @override
  String get resetToBlack => '黒い画面に戻す';

  @override
  String get resetToStandardControllerLayout => '標準ゲームパッドの既定の配置に戻しました';

  @override
  String get resolution => '解像度';

  @override
  String get resolutionLimitHint =>
      'Linuxのデコード上限を超えています。総画素数を16,777,216以下にしてください';

  @override
  String get restart => '再起動';

  @override
  String restartCommandSent(Object device, Object seconds) {
    return '「$device」に再起動指示を送りました。約$seconds秒後に再起動します。';
  }

  @override
  String get restore => '復元';

  @override
  String get restoreAccessibilityHint =>
      '自動ロックを利用できません。Osmiumのアクセシビリティを再度許可してください。';

  @override
  String get restoreDefaults => '既定の配置に戻す';

  @override
  String get restoreHostSpeakers => '接続先のスピーカーのミュートを解除';

  @override
  String get restoreTheDefaultLayout => '既定のレイアウトに戻しますか？';

  @override
  String resumeConnectionTo(Object target) {
    return '前回中断した接続を再開 - $target';
  }

  @override
  String get resumeEnterCode => 'リモート操作コードを再入力してください';

  @override
  String get resumeTransferFailed => '前回の転送を再開できません';

  @override
  String get reuseHostPermissions => '次回のリモート操作では既存の権限を優先';

  @override
  String get reverseControlPrompt => 'この端末を操作中の端末には接続できません。先に現在の接続を切断してください。';

  @override
  String get reverseScrollDirection => 'ホイールの方向を反転';

  @override
  String get revoke => '元に戻す';

  @override
  String get revokeLoginKey => 'ログインキーを失効させますか？';

  @override
  String get rightBumperRb => 'RB（右バンパー）';

  @override
  String get rightStickClickR3 => 'R3（右スティック押し込み）';

  @override
  String get rightStickXAxis => '右スティックX軸';

  @override
  String get rightStickYAxis => '右スティックY軸';

  @override
  String get rightTriggerRt => 'RT（右トリガー）';

  @override
  String get sameAccount => '同じアカウント';

  @override
  String get sameAccountControlOnly => '同じアカウントでログインした端末のみ対象のPCを操作できます';

  @override
  String get saveLoginKey => 'ログインキーを保存';

  @override
  String get scanWithOsmiumMobileApp => 'スマートフォンのOsmiumでQRコードを読み取ってください';

  @override
  String get scannedCompleteVerificationOnPhone =>
      '読み取りました。スマートフォンで本人確認を完了してください';

  @override
  String get screenCaptureTimedOut => '画面キャプチャがタイムアウトしました。';

  @override
  String get screenLockFailed => '画面を自動ロックできません。Osmiumのアクセシビリティ権限をご確認ください。';

  @override
  String get screenLocked => '画面ロック中';

  @override
  String get screenRecording => '画面収録';

  @override
  String get screenRecordingPermissionHint =>
      '先にシステム設定でOsmiumに画面収録の権限を許可してください';

  @override
  String get screenRecordingSettingsHint =>
      'このOsmiumには画面収録の権限がありません。「画面収録とシステムオーディオ録音」が有効な場合はアプリを完全に終了して開き直すか、権限のヘルプをご確認ください。';

  @override
  String get screenSharing => '画面共有';

  @override
  String get screenSharingCancelled => '共有の許可がキャンセルされました。「リモート接続を許可」で再度申請できます。';

  @override
  String get screenSharingFailed =>
      '画面を共有できません。ディスプレイ接続と画面収録、アクセシビリティの権限をご確認ください。';

  @override
  String get screenSharingStopped =>
      '画面共有が停止しました。権限を確認するか「リモート操作を許可」をオンにし直してください。';

  @override
  String screenSharingWith(Object controller) {
    return '画面共有中 - $controller';
  }

  @override
  String get secureAccountHint =>
      '「マイページ」でメールアドレスとログインパスワードを設定すると、リモート電源操作を利用できます。';

  @override
  String get securityCheckCancelled => '人間であることの確認をキャンセルしました';

  @override
  String get securityVerification => 'セキュリティ確認';

  @override
  String get selectPc => 'PCを選択';

  @override
  String get sendClipboard => 'クリップボードを送信';

  @override
  String get sendCodeAndContinue => '確認コードを取得して次へ';

  @override
  String get sendFile => 'ファイルを送信';

  @override
  String get sendInvite => '招待を送る';

  @override
  String get sent => '送信済み';

  @override
  String get sentToRemoteClipboard => 'リモートクリップボードに送信しました';

  @override
  String get serverUnreachableTitle => 'サーバーに接続できません';

  @override
  String get serviceTemporarilyUnavailable => '現在サービスを利用できません。しばらくしてからお試しください';

  @override
  String get sessionAccount => 'ログインとアカウント';

  @override
  String get sessionActionsPaused => 'この端末は操作を受けているため、リモート操作を一時停止しました';

  @override
  String sessionConnected(Object device) {
    return '接続済み - $device';
  }

  @override
  String get sessionEncryptionMismatch =>
      '暗号化設定が一致しません。ホストと操作側の両方で暗号化をオンまたはオフにしてください';

  @override
  String get sessionEnded => 'セッションが終了しました';

  @override
  String get sessionExpiredPleaseSignInAgain => '再度ログインしてください';

  @override
  String get sessionExpiredPleaseTryAgain => '認証の有効期限が切れました。やり直してください。';

  @override
  String get sessionLoadFailed =>
      'リモート操作ウィンドウが接続情報を取得できません。ウィンドウを閉じて再接続してください。';

  @override
  String get sessionNoLongerActive =>
      'リモート操作が終了したか、相手が変わりました。現在のセッションをご確認ください。';

  @override
  String get sessionResponseTimeout => '操作結果が届きません。現在のセッションの状態をご確認ください。';

  @override
  String get sessionStartUnavailable => '現在この端末からリモート操作を開始できません';

  @override
  String get sessionWindowAlreadyOpen => 'この端末のリモート操作ウィンドウは開いています';

  @override
  String get setEmail => 'メールアドレスを設定';

  @override
  String get setPassword => 'パスワードの設定';

  @override
  String get setRecoveryEmail => '再設定用メールアドレスを設定';

  @override
  String get setUpTwoStepVerification => '2段階認証を設定';

  @override
  String get settings => '設定';

  @override
  String shareDeviceCredentials(Object deviceId, Object accessCode) {
    return 'OsmiumデバイスID：$deviceId - 接続コード：$accessCode';
  }

  @override
  String get sharedFoldersHint =>
      '同じアカウントの端末はシステムの権限内でファイルの閲覧、アップロード、ダウンロードが可能です。手動で有効にすると、リモート操作がオフでも転送できます。オフにすると既存の単独ファイル接続を切断し、新しい接続を拒否します。';

  @override
  String sharedLayoutDescription(Object layout) {
    return 'キー配置「$layout」が共有されました。';
  }

  @override
  String get sharingThisPc => 'このPCを操作中';

  @override
  String get showCode => '確認コードを表示';

  @override
  String get showMenuBarIcon => 'メニューバーにアイコンを表示';

  @override
  String get showNotificationOnConnection => '接続時にシステム通知を表示';

  @override
  String get showPerformanceHudByDefault => 'パフォーマンス表示を標準で重ねる';

  @override
  String get showPerformanceStats => 'パフォーマンス統計を表示';

  @override
  String get showSameAccountDevicesInSidebar => '同じアカウントの端末をサイドバーに表示';

  @override
  String showSidebarItem(Object item) {
    return '$itemサイドバーに表示';
  }

  @override
  String get showThisDeviceInSidebar => 'この端末をサイドバーに表示';

  @override
  String get shutDown => 'シャットダウン';

  @override
  String get shutDownLabel => 'リモートシャットダウン';

  @override
  String shutdownCommandSent(Object device, Object seconds) {
    return '「$device」にシャットダウン指示を送りました。約$seconds秒後に電源が切れます。';
  }

  @override
  String get sidebar => 'サイドバーに表示';

  @override
  String get signIn => 'ログインへ';

  @override
  String get signInCancelled => '今回のQRコードログインをキャンセルしました';

  @override
  String get signInFailed => 'ログインに失敗しました';

  @override
  String get signInLabel => '既存アカウントでログイン';

  @override
  String get signInMethodAlreadyLinked => 'このアカウントはこのサービスと連携済みです';

  @override
  String get signInMethodUnavailable =>
      '現在この方法でログインできません。しばらくしてから試すか、メールでログインしてください';

  @override
  String get signInNow => 'ログイン';

  @override
  String get signInRequired => '先にログインしてください';

  @override
  String get signInToInitiateRemoteControl => 'リモート操作を始めるにはログインしてください';

  @override
  String get signInToTheSameAccountToEnable =>
      '同じアカウントでログインしてからファイル転送を有効にしてください';

  @override
  String get signInToTheSameAccountToUse =>
      'ワイヤレス拡張ディスプレイを使うには同じアカウントでログインしてください';

  @override
  String get signInToUseWirelessDisplays => 'ワイヤレス拡張ディスプレイを使うには先にログインしてください';

  @override
  String get signInToYourOsmiumAccountFirst => '先にOsmiumアカウントにログインしてください';

  @override
  String get signInWasNotCompletedPleaseTryAgain =>
      'ログインの承認が完了していません。もう一度お試しください';

  @override
  String get signInWithLoginKey => 'ログインキーでログイン';

  @override
  String get signInWithTheSameAccountOnMobile =>
      '30日以内に同じアカウントで、スマートフォン版の「マイページ - キー配置ワークショップ - 受信トレイ」またはWindows版の「キー配置テンプレート - テンプレート管理 - 受信トレイ」を開き、キーを確認後「受け取る」を選択してください。';

  @override
  String get signOut => 'ログアウト';

  @override
  String get signOutLabel => '端末をログアウト';

  @override
  String get signOutOfThisAccount => '現在のアカウントからログアウトしますか？';

  @override
  String signOutPrompt(Object account) {
    return '「$account」からログアウトしますか？';
  }

  @override
  String get signalingDisconnectedPleaseTryAgain =>
      'サーバーとの接続が切れました。もう一度お試しください。';

  @override
  String get signalingIsnTAvailableTryAgainShortly =>
      '現在サーバーに接続できません。しばらくしてからお試しください。';

  @override
  String get signalingServer => 'シグナリングサーバー';

  @override
  String get signalingServerDisconnected => 'サーバー未接続';

  @override
  String get signalingUnavailable => 'サーバーに接続できません。ネットワークを確認してからお試しください。';

  @override
  String get signalingUnavailableTryAgain => 'サーバーに接続できません。もう一度お試しください。';

  @override
  String get signedInAccountDevices => '同じアカウントでログイン中の端末';

  @override
  String get signingIn => 'ログイン中…';

  @override
  String get softwareEncoding => 'ソフトウェアエンコード';

  @override
  String get softwareUpdate => 'ソフトウェア更新';

  @override
  String get sourceFileChanged => '元のファイルが変更されました';

  @override
  String get sourceFileChangedRefreshAndTryAgain =>
      '元のファイルが変更されました。更新してからお試しください';

  @override
  String get standaloneFileTransfer => '単独のファイル転送';

  @override
  String get standaloneTransfersRequireTheSameAccount =>
      '単独のファイル転送は同じアカウントの端末のみ利用できます';

  @override
  String get standardMode => '標準';

  @override
  String startFolder(Object path) {
    return '開始フォルダー：$path';
  }

  @override
  String get startRemoteAssist => 'リモートアシスタンスを開始';

  @override
  String get startRemoteControl => 'リモート操作を開始';

  @override
  String get startViewing => '閲覧を開始';

  @override
  String get startingHardwareLowLatencyDecoding => '低遅延ハードウェアデコードを開始中';

  @override
  String get startingVideoDecoder => '映像デコードを開始中';

  @override
  String stepProgress(Object current, Object total) {
    return 'ステップ$current / $total';
  }

  @override
  String get streamAuthenticationFailed => 'ストリーミングの認証に失敗しました';

  @override
  String streamStats(Object lossPercent, Object decodeMillis) {
    return 'パケット損失$lossPercent% - デコード$decodeMillis ms';
  }

  @override
  String get streamSystemAudio => 'システム音声を送信';

  @override
  String get streamWindowMode => '配信画面の表示モード';

  @override
  String get stunPort => 'STUNポート';

  @override
  String get swapABAndXYFaceButtons => 'ゲームパッドのAとB、XとYを入れ替え';

  @override
  String get smartMouseMode => 'スマートマウス';

  @override
  String get swapMouseButtons => 'マウスの左右ボタンを入れ替え';

  @override
  String switchingDisplay(Object display) {
    return 'ディスプレイ$displayに切り替え中';
  }

  @override
  String get syncThisClipboard => 'この端末のクリップボード同期を許可';

  @override
  String get syncingClipboard => 'クリップボードを同期中';

  @override
  String get systemScreenPickerHint => 'システムのダイアログで共有する画面を選択してください。';

  @override
  String get systemService => '無人アクセス用システムサービス';

  @override
  String get systemServiceActionFailed => 'システムサービスを更新できません';

  @override
  String get systemServiceActive => 'インストール済み';

  @override
  String get systemServiceCredentialHint =>
      'OSへのログイン前に接続するには、アカウントにログインするか固定セキュリティコードを有効にしてください';

  @override
  String get systemServiceDescription =>
      '起動時やログアウト後もOsmiumはバックグラウンドで動作し、macOSのログイン画面にリモート接続できます。FileVaultが有効な場合は、先にディスクのロックを解除してください。';

  @override
  String get systemServiceInactive => '未インストール';

  @override
  String get systemServiceInstall => 'インストール';

  @override
  String get systemServiceInstalledToast => 'システムサービスをインストール済み';

  @override
  String get systemServiceMoveToApplications =>
      '先にOsmiumを「アプリケーション」フォルダーに移動してください';

  @override
  String get systemServiceNeedsRepair => '要修復';

  @override
  String get systemServiceNeedsRepairHint => 'サービスのパスが現在のアプリと一致しないため、修復が必要です';

  @override
  String get systemServiceReinstall => '再インストール';

  @override
  String get systemServiceRepair => '修復';

  @override
  String get systemServiceUninstall => 'アンインストール';

  @override
  String get systemServiceUninstallMessage =>
      'アンインストールするとmacOSへのログイン前にこのMacにリモート接続できなくなります';

  @override
  String get systemServiceUninstallTitle => 'システムサービスをアンインストールしますか？';

  @override
  String get systemServiceUninstalledToast => 'システムサービスをアンインストールしました';

  @override
  String get systemSettings => 'システム設定';

  @override
  String get targetAddress => '宛先アドレス';

  @override
  String get targetAlreadyControlled => '接続先は別の端末から操作されています';

  @override
  String get targetComputerDoesNotBelongToYourAccount =>
      '現在のアカウントに属さない端末は操作できません';

  @override
  String get targetComputerIsCurrentlyOffline =>
      '対象のPCがオフラインのため、アプリの確認や起動ができません';

  @override
  String get targetConnectionTimeout => '接続がタイムアウトしました。接続先がオンラインか確認してください';

  @override
  String get targetDeviceHasDisabledRemoteControl => '接続先でリモート操作が無効になっています';

  @override
  String get targetOffline => '接続先はオフラインです';

  @override
  String get targetPort => '宛先ポート';

  @override
  String get targetSessionBusy => '対象のPCは別のセッションで使用中です。しばらくしてからお試しください';

  @override
  String get taskManager => 'タスクマネージャー';

  @override
  String get temporaryCode => '一時コードで直接接続';

  @override
  String get temporaryCodeRefreshPolicy => '一時コードの更新方法';

  @override
  String terminalAccessPrompt(Object device) {
    return '端末$deviceがこの端末のターミナルを開こうとしています。許可すると、相手はローカルユーザーの権限でコマンドを実行できます。';
  }

  @override
  String get theAccountIsLockedUnlockItFirst => '先にアカウントのロックを解除してください';

  @override
  String get theCodeExpiredRequestANewOne => '認証コードの期限が切れました。再取得してください。';

  @override
  String get theDeviceDidNotAcceptTheFileChannel => '接続先がファイル転送チャネルを受け付けませんでした';

  @override
  String get theDeviceIsBusyWithAnotherFile => '接続先が別のファイルを処理中です';

  @override
  String get theHostDeclinedTheConnection => '接続先ホストが接続を拒否しました';

  @override
  String get theHostRefusedTheTransfer => 'ホストが受信を拒否しました';

  @override
  String get theMailServerTimedOutTryAgainLater =>
      'メールサーバーがタイムアウトしました。しばらくしてからお試しください';

  @override
  String get theOtherSideDeclinedThisConnection => '相手が今回の接続を拒否しました';

  @override
  String get theQrCodeChangedPleaseScanAgain => 'QRコードの状態が変わりました。再度読み取ってください';

  @override
  String get theRemoteDeviceDeclinedThisMapping => '接続先がこのマッピングを拒否しました。';

  @override
  String get theTargetDeviceDidNotAuthorizeThisAction => '接続先でこの操作が許可されていません';

  @override
  String get theTargetDeviceIsCurrentlyOffline => '接続先がオフラインです';

  @override
  String get themeColorReset => '既定値に戻す';

  @override
  String get thirdPartySignInAccounts => '外部サービスとの連携';

  @override
  String get thirdPartySignInIsTemporarilyUnavailable => '外部ログイン方法を取得できません';

  @override
  String get thisActionCannotBeUndone => 'この操作は取り消せません。';

  @override
  String get thisAppIsLocatedOnTheCurrentComputer =>
      'このPC上のアプリです。自分自身へのリモート操作はできません。同じアカウントのスマートフォンや別のPCでこのアイコンを選んでリモート起動するか、このPCで直接開いてください。';

  @override
  String get thisDevice => 'このデバイス';

  @override
  String get thisDeviceCannotHandleTheFilePath => '接続先でこのファイルパスを処理できません';

  @override
  String thisDeviceDetails(Object name, Object deviceId) {
    return '$name - $deviceId - この端末';
  }

  @override
  String get thisDeviceDoesNotSupportWirelessDisplays =>
      '接続先はワイヤレス拡張ディスプレイに対応していません';

  @override
  String get thisDeviceHasNoMappings => 'この端末にポートマッピングはありません。';

  @override
  String thisDeviceLabel(Object device) {
    return '$device（この端末）';
  }

  @override
  String get thisEmailAddressIsAlreadyRegistered => 'このメールアドレスは登録済みです';

  @override
  String get thisEmailIsAlreadyInUse => 'このメールアドレスはすでに使用されています';

  @override
  String get thisPcRemotePower => 'このPCのリモート電源操作';

  @override
  String get thisServerDoesnTAcceptSignUpsYet => 'このサーバーでは現在登録を受け付けていません';

  @override
  String get thisServerHasnTConfiguredEmailDeliveryYet => '確認メールの送信サービスが未設定です';

  @override
  String get thisSignInRequestWasCancelled => 'このログイン要求はキャンセルされました';

  @override
  String timeoutCountdown(Object seconds) {
    return 'タイムアウトまで$seconds秒';
  }

  @override
  String get todaysRegistrationLimitHasBeenReached => '本日の登録者数が上限に達しました';

  @override
  String get toggleConfirmationPrompt => '接続確認画面の表示を切り替え';

  @override
  String get tooManyAttemptsTryAgainLater => '操作回数が多すぎます。しばらくしてからお試しください。';

  @override
  String get tooManyIncorrectAttemptsTryAgainLater =>
      'メールアドレスの入力ミスが多すぎます。しばらくしてからお試しください。';

  @override
  String get tooManyIncorrectCodesRequestANewOne =>
      '入力ミスが上限に達しました。新しいコードを取得してください。';

  @override
  String get tooManyItemsInFolder => 'フォルダー内の項目が多すぎます';

  @override
  String get tooManyRequestsPleaseTryAgainShortly =>
      'リクエストが多すぎます。しばらくしてからお試しください。';

  @override
  String get tools => 'ツール';

  @override
  String get transferFailed => '転送失敗';

  @override
  String get transferTimedOut => '転送タイムアウト';

  @override
  String get transferringClipboardFiles => 'クリップボードのファイルを転送中';

  @override
  String get turnOffEndToEndEncryption => 'エンドツーエンド暗号化をオフにしますか？';

  @override
  String get turnOffMicrophone => 'マイクをオフ';

  @override
  String get turnOffTwoStepVerification => '2段階認証をオフにしますか？';

  @override
  String get twoFactorAuthentication2Fa => '2段階認証（2FA）';

  @override
  String get unableToOpenTheDownloadLink => 'ダウンロードリンクを開けません';

  @override
  String get unexpectedVerificationDomain => '認証先のドメインが無効なため要求を拒否しました';

  @override
  String get unknown => '不明';

  @override
  String get unknownLocation => '位置不明';

  @override
  String get unlink => '連携を解除';

  @override
  String unlinkAccountPrompt(Object provider) {
    return '$providerとの連携を解除しますか？';
  }

  @override
  String get unlock => 'ロック解除';

  @override
  String get unlockAccount => 'アカウントのロックを解除';

  @override
  String get unlockUltraBitrate => '超高ビットレートを許可';

  @override
  String get unmute => 'ミュート解除';

  @override
  String get unsafeDestinationVolume => '保存先のドライブに安全に保存できません。別のドライブを選んでください';

  @override
  String get unsafeFileDestination => 'この端末のドライブに安全に保存できません。別のドライブを選んでください';

  @override
  String get unsupportedEncoderConfig => '接続先は現在のエンコード設定に対応していません';

  @override
  String get unsupportedSignInMethod => 'このログイン方法には対応していません';

  @override
  String get up => '1つ上へ';

  @override
  String get upToDate => '最新バージョンです';

  @override
  String get update => '更新';

  @override
  String get upload => 'アップロード';

  @override
  String get uploadComplete => 'アップロード完了';

  @override
  String get uploadIncomplete => 'アップロード未完了';

  @override
  String get useAsExtendedDisplay => '拡張ディスプレイとして使用';

  @override
  String get useEvenDimensionsSuchAs19201080 =>
      '幅と高さが偶数の有効な解像度を入力してください（例：1920×1080）';

  @override
  String get username => 'ユーザー名';

  @override
  String get verification => 'メール認証';

  @override
  String verificationCodeSentTo(Object email) {
    return '$emailの6桁の確認コードを入力してください。';
  }

  @override
  String get verificationEmailFailed => '確認コードを送信できませんでした。しばらくしてからもう一度お試しください';

  @override
  String get mailRejected => '受信側のサーバーがメールを拒否しました。宛先を確認するか、別の認証方法を選んでください。';

  @override
  String get errorCodeReference => 'エラーコード一覧';

  @override
  String get errorCodeReferenceOpen => '一覧を表示';

  @override
  String get errorCodeReferenceUnavailable => 'この端末のエラーコード一覧を読み込めません。';

  @override
  String get verificationExpired => '認証が無効です';

  @override
  String get verificationExpiredPleaseTryAgain => '認証が無効です。もう一度お試しください';

  @override
  String get verificationFailed => '認証失敗';

  @override
  String get verificationLabel => '認証方法：';

  @override
  String get verificationRateLimit => 'コードの送信回数が上限に達しました。しばらくしてからお試しください';

  @override
  String get verifySignIn => '認証してログイン';

  @override
  String get verifyingTheSecurityKey => 'セキュリティキーを確認中';

  @override
  String get version => 'ソフトウェアのバージョン';

  @override
  String get video => '画面';

  @override
  String get videoBitrate => '映像ビットレート';

  @override
  String get videoChangesHint =>
      '画質、フレームレート、エンコード設定の変更は次回の接続から有効になります。アクセス権限とセキュリティ設定の変更には切断が必要です。';

  @override
  String get videoCodec => '映像コーデック';

  @override
  String get viewBack => 'View（ビュー）';

  @override
  String get viewOnly => '閲覧のみ';

  @override
  String get viewOnlyLabel => '閲覧のみ';

  @override
  String get viewOnlyMode => '閲覧モード';

  @override
  String get viewOnlyReconnectForInput => '表示のみ（入力の要求には再接続が必要）';

  @override
  String get viewRequest => '閲覧要求が届きました';

  @override
  String get viewThisScreen => 'この端末の画面を表示';

  @override
  String get virtualAudioAttachFailed => '接続先の仮想オーディオ機器に接続できません。再試行してください';

  @override
  String get virtualDisplayCreationFailed =>
      'ホストで仮想拡張ディスプレイを作成できません。もう一度お試しください';

  @override
  String virtualDisplayDetails(
    Object width,
    Object height,
    Object refreshRate,
    Object index,
    Object suffix,
  ) {
    return '$width × $height - $refreshRate Hz - 仮想画面 #$index$suffix';
  }

  @override
  String get virtualDisplayRequirements =>
      'ホストに仮想拡張ディスプレイのドライバーがないか、画面収録が許可されていません';

  @override
  String get virtualDisplaysRequireMacos123OrLater =>
      '仮想拡張ディスプレイにはmacOS 12.3以降が必要です';

  @override
  String get visualControllerMapperLiveTester => '図からボタンを割り当てて動作を確認';

  @override
  String waitSeconds(Object seconds) {
    return '$seconds秒お待ちください';
  }

  @override
  String get waitingForBrowserAuthorization => 'ブラウザーの承認待ち';

  @override
  String get waitingForRelayPeer => '相手のリレー接続を待っています';

  @override
  String get waitingForSystemPermission => 'システムの承認待ち…';

  @override
  String get waitingForTheOtherDeviceToPaste => '相手がファイルを貼り付けるのを待っています';

  @override
  String wakeAlreadyOnline(Object device) {
    return '「$device」はオンラインのため起動する必要はありません。';
  }

  @override
  String get wakeOnLanRequirements =>
      'ネットワーク経由の起動には有線接続が必要です。macOSのシステム設定で「ネットワークアクセスによるスリープ解除」を有効にしてください。';

  @override
  String get wakeUpWol => 'リモート起動';

  @override
  String wakeViaLan(Object device) {
    return 'この端末のLANから「$device」に起動信号を送りました。別のWi-FiやLANにある場合、接続先のLAN内に同じアカウントのオンラインPCが必要です。';
  }

  @override
  String wakeViaPeers(Object device, Object count) {
    return 'この端末のLANとオンラインの端末$count台から「$device」に起動信号を送りました。15～60秒お待ちください。';
  }

  @override
  String get waylandPortalHint =>
      'Waylandの画面共有を開始できません。デスクトップのリモートデスクトップポータルを確認してお試しください。';

  @override
  String get dismissForSession => '今回は再表示しない';

  @override
  String get showNetworkQualityWarnings => 'ネットワーク品質の警告を表示';

  @override
  String get weakNetworkNotice => 'ネットワークが不安定です。映像や操作が遅れる可能性があります';

  @override
  String get wechat => ' - WeChat';

  @override
  String get wechatLabel => 'WeChat';

  @override
  String get window => 'ウィンドウ';

  @override
  String windowsFrameRateLimit(Object requested, Object limit) {
    return '設定した${requested}FPSは接続先のWindowsの上限（${limit}FPS）を超えています。';
  }

  @override
  String get wirelessDisplayEligibility =>
      '同じアカウントのスマートフォン、タブレット、macOS端末のみワイヤレス拡張ディスプレイとして使えます';

  @override
  String get wirelessDisplayInvitation => 'ワイヤレス拡張画面への招待';

  @override
  String wirelessDisplayInvite(Object device, Object deviceId) {
    return '同じアカウントの端末「$device」（$deviceId）がこのMacをワイヤレス拡張ディスプレイとして使用しようとしています。\n\n許可すると端末の拡張デスクトップを全画面またはウィンドウで表示します。許可しますか？';
  }

  @override
  String wirelessDisplayLimit(Object limit) {
    return 'ワイヤレス拡張画面の上限（$limit台）に達しました';
  }

  @override
  String get wirelessDisplayLimitHint =>
      '同じアカウントのスマートフォンやタブレットをこの端末のワイヤレス拡張画面にします（最大8台）';

  @override
  String get wirelessExtendedDisplayConnected => 'ワイヤレス拡張ディスプレイを接続しました';

  @override
  String get wirelessExtendedDisplays => 'ワイヤレス拡張ディスプレイ';

  @override
  String get working => '処理中…';

  @override
  String get youAcceptedThisLayout => 'このレイアウトは受け取り済みです。';

  @override
  String get youCanTStartARemoteSessionOnThisDevice => 'この端末自身へのリモート操作は開始できません';

  @override
  String get yourSignInCredentialsExpired => 'ログイン情報の有効期限が切れました';

  @override
  String get hostDisplaySettings => '接続先のWindowsのディスプレイ設定';

  @override
  String get hostDisplayScale => 'システムの拡大率';

  @override
  String get hostDisplayRefreshRate => '画面のリフレッシュレート';

  @override
  String get hostDisplayOrientation => '接続先の画面の向き';

  @override
  String get hostDisplayHdr => 'システムHDR';

  @override
  String get hostDisplayUpdated => '接続先の表示設定を更新しました';

  @override
  String get hostDisplayFailed => '接続先の表示設定を変更できません';

  @override
  String get rotateDefault => '既定の向き';

  @override
  String get rotateClockwise => '右に90°回転';

  @override
  String get rotateHalfTurn => '180°回転';

  @override
  String get rotateCounterclockwise => '左に90°回転';

  @override
  String get sessionVirtualDisplay => '仮想ディスプレイ';

  @override
  String get createVirtualDisplay => '仮想ディスプレイを作成';

  @override
  String get configureVirtualDisplay => '仮想ディスプレイの設定';

  @override
  String get removeVirtualDisplay => '仮想ディスプレイを閉じる';

  @override
  String get virtualDisplayWidth => '幅（ピクセル）';

  @override
  String get virtualDisplayHeight => '高さ（ピクセル）';

  @override
  String get virtualDisplayRefresh => 'リフレッシュレート（Hz）';

  @override
  String get virtualDisplayLimits =>
      '最大3840×2160、240 Hz。実際の配信品質は接続先の性能や回線状況に左右されます。';

  @override
  String get virtualDisplayAdjustHint =>
      '変更時に仮想ディスプレイが再接続され、開いているアプリが別の画面に移動することがあります。';

  @override
  String get virtualDisplayInvalidMode =>
      '幅と高さは320以上の偶数で、長辺は3840、短辺は2160ピクセルまでです。リフレッシュレートは30～240 Hzの整数で指定してください。';

  @override
  String get virtualDisplayDriverRequired =>
      '接続先のWindows端末の設定から仮想拡張ディスプレイのドライバーをインストールし、再度お試しください';

  @override
  String get virtualDisplayApplying => '仮想ディスプレイを設定中…';

  @override
  String get virtualDisplayRemoving => '仮想ディスプレイを閉じています…';

  @override
  String virtualDisplayReady(Object width, Object height, Object refreshRate) {
    return '仮想ディスプレイの準備完了：$width×$height、$refreshRate Hz';
  }

  @override
  String get virtualDisplayRemoved => '仮想ディスプレイを閉じました';

  @override
  String get virtualDisplayFailed => '接続先で仮想ディスプレイの設定を適用できません';

  @override
  String get virtualDisplayStreamFailed => '仮想ディスプレイの配信を開始できないため、別の画面に戻しました';

  @override
  String get virtualDisplayRestricted =>
      '両方の端末で同じアカウントにログインし、接続先のWindows端末のロックを解除してください';

  @override
  String get virtualDisplayTimedOut => '接続先が変更を確認していません。ディスプレイ一覧を確認して再度お試しください';

  @override
  String get mainBackground => 'メインウィンドウの背景';

  @override
  String get chooseBackground => '画像を選択';

  @override
  String get changeBackground => '画像を変更';

  @override
  String get backgroundFile => 'このPCの画像を選択';

  @override
  String get backgroundUrl => '画像リンクを使用';

  @override
  String get backgroundUrlHint => 'https://またはhttp://で始まる画像への直接リンクを入力';

  @override
  String get backgroundRemove => '削除';

  @override
  String get backgroundError => '背景画像を読み込めません。画像またはリンクをご確認ください。ファイルは64 MBまでです';

  @override
  String get backgroundDeleteError => '背景画像のコピーを削除できません。ファイルの権限を確認してお試しください';

  @override
  String get backgroundAccent => '背景画像から自動で色を選択';

  @override
  String get backgroundAccentNeutral => 'はっきりした色を抽出できないため、現在のテーマ色を使います';

  @override
  String get accentColor => 'テーマカラー';

  @override
  String get accentReset => '既定値に戻す';

  @override
  String get accentPresets => 'プリセットカラー';

  @override
  String get accentHex => '16進数のカラーコード';

  @override
  String get shellAssistance => 'シェル支援';

  @override
  String shellWindowTitle(Object device) {
    return 'リモートシェル - $device';
  }

  @override
  String get shellWaitingForApproval => '接続先でのリモートシェルの承認待ち…';

  @override
  String shellConnected(Object device) {
    return 'リモート - $device';
  }

  @override
  String get shellDisconnected => 'リモートシェルの接続が切れました';

  @override
  String get shellConnectionFailed => 'リモートシェルを開けません';

  @override
  String get shellTerminalLabel => 'リモートターミナル';

  @override
  String get shellErrorSessionEnded => 'リモートセッションが終了しました';

  @override
  String get shellErrorUnavailable => '接続先がシェル支援に未対応か、転送チャネルが利用できません';

  @override
  String get shellErrorDenied => '接続先がシェル支援を拒否しました';

  @override
  String get shellErrorBusy => '接続先は現在シェル支援を受け付けられません';

  @override
  String get shellErrorApprovalTimeout => '接続先の確認待ちがタイムアウトしました';

  @override
  String get shellCredentials => 'シェルのログイン情報';

  @override
  String get shellManageCredentials => '管理';

  @override
  String get shellDeleteSelectedCredential => '選択した保存データを削除';

  @override
  String get shellSelectedCredentialDeleted => '選択した保存データを削除しました';

  @override
  String get shellCredentialDeleteFailed => '削除に失敗しました';

  @override
  String get shellCloudCredential => 'クラウド';

  @override
  String get shellLocalCredential => 'このPC';

  @override
  String get shellCloudLoadFailed => 'クラウドの保存データを読み込めません';

  @override
  String get shellNoCredentials => '保存データはありません';

  @override
  String get actionClose => '閉じる';

  @override
  String get layoutsTitle => 'キー配置テンプレート';

  @override
  String get layoutsManage => 'テンプレート管理';

  @override
  String get layoutsMy => 'マイテンプレート';

  @override
  String get layoutsInbox => '受信トレイ';

  @override
  String get layoutsMarket => 'テンプレートストア';

  @override
  String get layoutsMine => '公開履歴';

  @override
  String get layoutsGame => 'ゲームを検索';

  @override
  String get layoutsAllGames => 'すべてのゲーム';

  @override
  String get layoutsSearch => '名前またはIDで検索';

  @override
  String get layoutsSearchButton => '検索';

  @override
  String get layoutsName => 'テンプレート名';

  @override
  String get layoutsSelectButton => 'キーを選択';

  @override
  String layoutsButtonChoice(Object index, Object label) {
    return '$index - $label';
  }

  @override
  String get layoutsButtonName => 'キー名';

  @override
  String get layoutsButtonNameInvalid => 'キー名は1～32文字で入力してください。';

  @override
  String get layoutsButtonTextRejected => 'キーの表示名が審査を通過しませんでした。修正して再度お試しください。';

  @override
  String get layoutsBack => '一覧に戻る';

  @override
  String get layoutsDelete => 'テンプレートを削除';

  @override
  String get layoutsDeletePrompt => 'アカウントからこのテンプレートを削除しますか？';

  @override
  String get layoutsPublished => '公開済み';

  @override
  String get layoutsRejected => '審査不承認';

  @override
  String get layoutsIconPending => 'アイコンを審査中です。承認後に自動で公開されます。';

  @override
  String get layoutsIconUnavailable => '現在アイコンを審査できません。しばらくしてから再度送信してください。';

  @override
  String get layoutsIconUpdateRejected => '新しいアイコンは承認されませんでした。元の設定を保持しています。';

  @override
  String get layoutsDeleteListing => '公開項目を削除';

  @override
  String get layoutsDeleteListingPrompt => '提出した公開レイアウトを削除しますか？';

  @override
  String get layoutsListingDeleted => '公開レイアウトを削除しました。';

  @override
  String get layoutsAccept => '受け取る';

  @override
  String get layoutsAcceptPrompt => 'このキー配置を受け取ってマイテンプレートに追加しますか？';

  @override
  String get layoutsAdd => 'マイテンプレートに追加';

  @override
  String get layoutsImported => 'マイテンプレートに追加しました。';

  @override
  String get layoutsEmpty => '一致するテンプレートがありません';

  @override
  String get layoutsConflict => 'テンプレートが変更されました。更新してからお試しください。';

  @override
  String layoutsIdentifier(Object id) {
    return 'テンプレートID - $id';
  }

  @override
  String layoutsEngagement(Object game, Object uses, Object shares) {
    return '$game - 利用者$uses人 - 受取者$shares人';
  }

  @override
  String zeroOrRange(Object min, Object max) {
    return '0または$min～$maxで入力してください。';
  }

  @override
  String get lockPinMenu => 'ロック画面のPIN…';

  @override
  String get lockPinTitle => 'Windowsロック画面のPIN';

  @override
  String get lockPinPausedHint =>
      '前回の自動ロック解除が未完了のため、自動入力を一時停止しました。PINを保存し直すと再開します。';

  @override
  String get lockPinSavedHint =>
      'この端末のWindowsロック画面のPINを暗号化して保存しました。ロック時に自動入力します。';

  @override
  String get lockPinEmptyHint =>
      'この端末のキーチェーンにのみ暗号化して保存し、同じアカウントのロック中のWindows端末への接続時に自動でロックを解除します。';

  @override
  String get lockPinPlaceholder => '4～127桁のPINを入力';

  @override
  String get lockPinInvalid => '数字のみで4～127桁のPINを入力してください';

  @override
  String get lockPinRemoved => 'この端末のロック画面のPINを削除しました';

  @override
  String get lockPinSaved => 'この端末のロック画面のPINを保存しました';

  @override
  String get lockPinKeychainError => 'キーチェーンにアクセスできず、ロック画面のPINを保存できません';

  @override
  String get lockPinOpenInputFailed => 'WindowsのPIN入力欄を表示できません。手動でロックを解除してください';

  @override
  String get lockPinAutofillFailed => 'ロック画面のPINを自動入力できません。手動で入力してください';

  @override
  String get lockPinAutofillPausedNotice =>
      '前回の解除が未完了のためPINの自動入力を停止しました。保存し直すと再開します';

  @override
  String get lockPinStateUpdateFailed => 'ロック画面のPINの状態をこの端末で更新できません';

  @override
  String get yuv444FallbackSuffix => ' （4:2:0に切り替え）';

  @override
  String get yuv444FallbackToast =>
      '現在のデコーダーがYUV 4:4:4に対応していないためYUV 4:2:0に切り替えました';

  @override
  String get yuv444Hint =>
      '色差情報を保ち、文字やコードを鮮明に表示します。高いビットレートが必要です。デコーダーが未対応の場合は4:2:0に切り替えます';

  @override
  String get outputVolume => '出力音量';

  @override
  String nativeResolutionOption(Object width, Object height) {
    return '$width × $height（ネイティブ）';
  }

  @override
  String nativeFpsOption(Object fps) {
    return '$fps FPS（ネイティブ）';
  }

  @override
  String confirmTargetAction(Object action, Object target) {
    return '$action「$target」？';
  }

  @override
  String get listSeparator => '、';

  @override
  String get loginLinkConfirm => 'ブラウザーのログインリンクを使いますか？';

  @override
  String get uiQrExternal => '外部QRコードでログイン';

  @override
  String uiQrLocation(String location) {
    return '場所：$location';
  }

  @override
  String uiQrDevice(String id) {
    return '端末：$id';
  }

  @override
  String get uiTrayShow => 'Osmiumを表示';

  @override
  String get uiTrayQuit => 'Osmiumを終了';

  @override
  String get uiShareFolder => '同じアカウントの端末にこのフォルダーへのアクセスを許可';

  @override
  String get uiFolderAllow => '許可';

  @override
  String get uiRemoteJoined => 'リモート接続がありました';

  @override
  String uiRemoteFrom(String peer) {
    return '$peerがこのMacに接続しました。';
  }

  @override
  String get uiPasteChoose => '貼り付け先を選択';

  @override
  String get uiPasteHere => 'ここに貼り付け';

  @override
  String get uiPasteCancel => 'キャンセル';

  @override
  String get uiTextureFailure => '映像テクスチャを作成できません';
}
