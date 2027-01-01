import 'app_localizations.dart';

class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get serverPlanCert => '신뢰할 수 없는 인증서';

  @override
  String get serverPlanHostMismatch => '인증서 도메인 불일치';

  @override
  String get serverPlanCertHelp =>
      '서버 인증서를 확인할 수 없습니다(오류 코드 -5). 학교, 직장 또는 공용 Wi-Fi에서 인증서가 교체되었을 수 있습니다. 네트워크에 로그인한 후 시스템 시간과 프록시 설정을 확인하거나 신뢰할 수 있는 네트워크를 사용하세요.';

  @override
  String get serverPlanMismatchHelp =>
      '서버 인증서와 도메인이 일치하지 않습니다(오류 코드 -5). 학교 등에서 네트워크 로그인 페이지가 연결을 가로챘을 수 있습니다. 네트워크에 로그인한 후 DNS 및 프록시 설정을 확인하거나 신뢰할 수 있는 네트워크를 사용하세요.';

  @override
  String get serverPlanPortalHelp => '시스템 네트워크 설정에서 현재 네트워크에 로그인한 후 다시 시도하세요.';

  @override
  String get serverPlanNetworkHelp => '서버에 연결할 수 없습니다. 다시 시도하거나 경로를 변경하세요.';

  @override
  String get serverPlanTryAgain => '다시 시도';

  @override
  String get serverPlanRestricted => '현재 네트워크에 제한이 있을 수 있습니다';

  @override
  String get serverPlanRestrictedBody =>
      '현재 네트워크에서는 해외 가속을 사용할 수 없을 수 있습니다. 네트워크에 로그인하거나 네트워크 관리자에게 문의하세요.';

  @override
  String get serverPlanUnsafe =>
      '연결이 안전한지 확인할 수 없습니다. 시스템 시간과 인증서 설정을 확인하거나 신뢰할 수 있는 네트워크를 사용하세요.';

  @override
  String get serverPlanVerify => '서버 응답을 검증할 수 없습니다';

  @override
  String get serverPlanRegionMismatch => 'IPv4와 IPv6의 인터넷 접속 지역이 다릅니다.';

  @override
  String get serverPlanLimited => '제한된 네트워크 모드';

  @override
  String get serverPlanRules => '직접 연결 도메인 복사';

  @override
  String get serverPlanClosed => '닫기';

  @override
  String get serverPlanUnknownDelay => '데이터 없음';

  @override
  String get networkTestOpen => '진단 시작';

  @override
  String get networkTestTesting => '네트워크 진단 중';

  @override
  String get networkTestComplete => '진단 완료';

  @override
  String get networkTestRelaysRunning => '릴레이 노드 테스트 중';

  @override
  String get networkTestChecks => '진단 항목';

  @override
  String get networkTestRetry => '다시 진단';

  @override
  String get networkTestCopy => '로그 복사';

  @override
  String get networkTestCopied => '복사했습니다';

  @override
  String get networkTestCopyFailed => '복사하지 못했습니다. 로그를 선택해 직접 복사하세요.';

  @override
  String get networkTestExpandAll => '모두 펼치기';

  @override
  String get networkTestCollapseAll => '모두 접기';

  @override
  String get networkTestExpand => '로그 펼치기';

  @override
  String get networkTestCollapse => '로그 접기';

  @override
  String get networkTestProblems => '일부 항목에서 문제 발견';

  @override
  String get networkTestHelp =>
      '실패한 항목을 펼쳐 세부 정보를 확인하세요. 네트워크 또는 프록시 설정을 확인한 후 다시 시도하세요.';

  @override
  String get networkTestRelayHelp =>
      '일부 릴레이 노드의 연결이 불안정합니다. 노드를 펼쳐 세부 정보를 확인하세요.';

  @override
  String get networkTestAccess => '네트워크 접근 및 권한';

  @override
  String get networkTestSignal => '신호 강도';

  @override
  String get networkTestDns => 'DNS 확인';

  @override
  String get networkTestSecurity => '보안 연결';

  @override
  String get networkTestMainlandLatency => '중국 본토 가속 - 지연 시간';

  @override
  String get networkTestInternationalLatency => '해외 가속 - 지연 시간';

  @override
  String get networkTestMainlandHealth => '중국 본토 가속 - 서비스 상태';

  @override
  String get networkTestInternationalHealth => '해외 가속 - 서비스 상태';

  @override
  String get networkTestRelays => '릴레이 후보 노드';

  @override
  String get networkTestAllRelays => '전 세계 릴레이 노드';

  @override
  String get networkTestRunGlobal => '전 세계 노드 테스트';

  @override
  String get networkTestRunCandidates => '후보 노드만 테스트';

  @override
  String get networkTestCandidate => '후보';

  @override
  String get networkTestStop => '테스트 중지';

  @override
  String get networkTestStopped => '중지됨';

  @override
  String get networkTestConnected => '연결됨';

  @override
  String get networkTestOffline => '네트워크 연결 안 됨';

  @override
  String get networkTestPortal => '네트워크 인증 필요';

  @override
  String get networkTestDenied => '네트워크 권한 없음';

  @override
  String get networkTestUnknown => '시스템 정보 없음';

  @override
  String get networkTestUnknownRegion => '지역 알 수 없음';

  @override
  String get networkTestWired => '해당 없음';

  @override
  String get networkTestPassed => '정상';

  @override
  String get networkTestPartial => '일부 통과';

  @override
  String get networkTestFailed => '실패';

  @override
  String get networkTestCertificate => '인증서 오류(-5)';

  @override
  String get networkTestAvailable => '사용 가능';

  @override
  String get networkTestUnavailable => '사용 불가';

  @override
  String get networkTestNoReport => '상태 수신 안 됨';

  @override
  String get networkTestRunning => '테스트 중';

  @override
  String get networkTestDisconnected => '서버 연결 안 됨';

  @override
  String get networkTestLogin => '먼저 로그인하세요';

  @override
  String get networkTestBusy => '잠시 후 다시 시도하세요';

  @override
  String get networkTestTimeout => '시간 초과';

  @override
  String get networkTestNoNodes => '테스트할 노드가 없습니다';

  @override
  String get networkTestNodeOffline => '오프라인';

  @override
  String get networkTestIneligible => '현재 테스트 불가';

  @override
  String get networkTestPaused => '일시 중지됨';

  @override
  String get networkTestLatency => 'ms';

  @override
  String get networkTestDbm => 'dBm';

  @override
  String get networkTestBars => '칸';

  @override
  String get networkTestReachable => '연결 가능';

  @override
  String get networkTestLoginHelp => '전 세계 노드를 테스트하려면 먼저 로그인하세요.';

  @override
  String get networkTestDisconnectedHelp =>
      '릴레이 노드를 불러올 수 없습니다. 서버에 연결한 후 다시 시도하세요.';

  @override
  String get networkTestTestingLog => 'Waiting for results...';

  @override
  String get serverPlanTitle => '서비스 경로 선택';

  @override
  String get serverPlanSubtitle =>
      '두 경로 모두 같은 계정과 기기 목록을 사용합니다. 설정에서 경로를 변경할 수 있습니다.';

  @override
  String get serverPlanOptimized => '중국 본토 가속';

  @override
  String get serverPlanInternational => '해외 가속';

  @override
  String get serverPlanOptimizedDetail =>
      '전 세계에서 이용 가능하며 중국 본토, 홍콩, 마카오에 최적화되어 있습니다.';

  @override
  String get serverPlanInternationalDetail =>
      '대만 등 아시아 태평양 지역, 미국 서부 및 유럽에 최적화되어 있습니다.';

  @override
  String get serverPlanSelect => '이 경로 사용';

  @override
  String get serverPlanCurrent => '사용 중';

  @override
  String get serverPlanChange => '경로 변경';

  @override
  String get serverPlanCustom => '사용자 지정 주소';

  @override
  String get serverPlanCustomTitle => '사용자 지정 서버';

  @override
  String get serverPlanPrivateWarning =>
      '제3자가 운영하는 서버입니다. 별도 계정으로 로그인하고 공식 계정의 비밀번호는 사용하지 마세요.';

  @override
  String get serverPlanIdentityError =>
      '서버 신원을 확인할 수 없습니다. 주소와 시스템 시간을 확인하거나 관리자에게 서버 버전과 키를 문의하세요.';

  @override
  String get serverPlanUseHttps => 'HTTPS 사용';

  @override
  String get serverPlanHttpWarning =>
      'HTTP는 로그인 정보를 암호화하지 않습니다. 네트워크의 다른 사람이 비밀번호, 인증 코드 및 기기 정보를 읽거나 변조할 수 있습니다. 신뢰하는 네트워크에서만 사용하고 공식 계정의 비밀번호는 절대 사용하지 마세요.';

  @override
  String get serverPlanCustomHint => '자체 서버의 도메인이나 주소를 입력하세요. 포트도 지정할 수 있습니다.';

  @override
  String get serverPlanInvalidAddress =>
      '서버 주소와 포트를 확인하세요. 공식 서버는 HTTPS만 지원합니다.';

  @override
  String get serverPlanTcpPing => 'TCPing';

  @override
  String get serverPlanPing => 'Ping';

  @override
  String get serverPlanEdgeRegion => 'CDN 접속 지역';

  @override
  String get serverPlanEdgeCandidate => 'CDN 후보 노드';

  @override
  String get serverPlanEdgeIndirect => '현재 경로에서 노드의 공인 주소를 제공하지 않습니다';

  @override
  String get serverPlanEdgeUnverified => 'CDN 노드를 확인할 수 없습니다. 다시 시도하세요.';

  @override
  String get serverPlanPingNoReply => '응답 없음';

  @override
  String get serverPlanMetricUnavailable => '측정 안 됨';

  @override
  String get serverPlanResponse => 'API 응답';

  @override
  String get serverPlanChecking => '경로 비교 중';

  @override
  String get serverPlanCheckingShort => '연결 중';

  @override
  String get serverPlanRetry => '다시 비교';

  @override
  String get serverPlanDetails => '네트워크 진단';

  @override
  String get serverPlanHide => '진단 접기';

  @override
  String get serverPlanCopy => '결과 복사';

  @override
  String get serverPlanCopied => '복사했습니다';

  @override
  String get serverPlanSamples => '성공한 요청';

  @override
  String get serverPlanFirst => '첫 응답';

  @override
  String get serverPlanLocal => '현재 네트워크 지역';

  @override
  String get serverPlanGateway => '경로 출구 지역';

  @override
  String get serverPlanMainland => '중국 본토';

  @override
  String get serverPlanHongKongMacau => '홍콩 또는 마카오';

  @override
  String get serverPlanTaiwan => '대만';

  @override
  String get serverPlanOther => '기타 지역';

  @override
  String get serverPlanUnknown => '알 수 없음';

  @override
  String get serverPlanDns => '도메인 확인 실패';

  @override
  String get serverPlanTimeout => '연결 시간 초과';

  @override
  String get serverPlanTls => '인증서 또는 보안 연결 오류';

  @override
  String get serverPlanRedirect => '네트워크 로그인이 필요할 수 있음';

  @override
  String get serverPlanDenied => '요청 제한됨';

  @override
  String get serverPlanService => '일시적으로 서비스 사용 불가';

  @override
  String get serverPlanNetwork => '연결 실패';

  @override
  String get serverPlanInvalid => '비정상 응답';

  @override
  String get serverPlanOffline =>
      '두 경로 모두 연결할 수 없습니다. 다시 시도하거나 먼저 선택 사항을 저장하세요.';

  @override
  String get serverPlanSplit => '두 경로의 출구 지역이 다릅니다. 프록시의 분할 라우팅 때문일 수 있습니다.';

  @override
  String get serverPlanWarnIntl => '그래도 해외 가속을 사용할까요?';

  @override
  String get serverPlanWarnIntlBody =>
      '중국 본토에서 해외 가속을 사용하면 로그인이 느려지거나 연결이 불안정할 수 있습니다.';

  @override
  String get serverPlanWarnProxy => '우회 연결 가능성';

  @override
  String get serverPlanWarnProxyBody =>
      '이 경로는 해외를 경유할 수 있습니다. 분할 프록시를 사용하는 경우 api.osmium.org.cn을 직접 연결로 설정하고 다시 시도하세요.';

  @override
  String get serverPlanWarnSlow => '이 경로의 응답이 느립니다';

  @override
  String get serverPlanWarnSlowBody => '로그인하거나 기기 목록을 불러오는 데 시간이 더 걸릴 수 있습니다.';

  @override
  String get serverPlanWarnUnavailable => '현재 연결할 수 없습니다';

  @override
  String get serverPlanWarnUnavailableBody =>
      '경로를 변경하거나 선택 사항을 저장한 후 나중에 다시 시도하세요.';

  @override
  String get serverPlanProceed => '계속 사용';

  @override
  String get serverPlanBack => '선택 화면으로 돌아가기';

  @override
  String get serverPlanCancel => '취소';

  @override
  String get serverPlanSaveError => '경로 설정을 저장할 수 없습니다. 다시 시도하세요.';

  @override
  String get serverPlanBusy => '경로를 변경하려면 먼저 원격 제어를 종료하세요.';

  @override
  String get serverPlanSummary => '서비스 경로';

  @override
  String get serverPlanMs => '밀리초';

  @override
  String get sessionSignOut => '종료 후 시스템 계정 로그아웃';

  @override
  String get sessionSignOutConfirm =>
      '이번 세션부터 원격 제어가 끝날 때마다 이 PC의 시스템 계정 로그아웃을 시도합니다. 열려 있는 프로그램이 닫히며 저장하지 않은 내용은 손실될 수 있습니다. 켤까요?';

  @override
  String get sessionSignOutUnavailable => '현재 연결은 종료 후 로그아웃을 지원하지 않습니다';

  @override
  String get sessionSignOutPending => '원격 PC의 확인을 기다리고 있습니다. 잠시 후에 연결을 끊으세요.';

  @override
  String get sessionSignOutFailed =>
      '시스템 계정에서 로그아웃하지 못했습니다. 이 기기의 시스템 권한을 확인하세요.';

  @override
  String get allowSessionClipboard => '원격 제어 중 클립보드 공유 허용';

  @override
  String get sessionClipboardScope =>
      '이 기기에서 제어하거나 제어받을 때의 클립보드 공유를 설정합니다. 끄면 텍스트 및 이미지 동기화와 파일 붙여넣기가 중지되고 기기별 설정은 유지됩니다. 독립 파일 전송에는 영향이 없습니다.';

  @override
  String get sessionClipboardLocked =>
      '원격 제어를 받는 동안에는 공유를 끌 수만 있습니다. 제어가 끝나면 다시 켤 수 있습니다.';

  @override
  String get cloudProviderLabel => '클라우드 서비스 제공';

  @override
  String get cloudProviderLambda => 'Λ Lambda';

  @override
  String get cloudProviderAnd => '및';

  @override
  String get cloudProviderAliyun => 'Aliyun';

  @override
  String get hardwareKeyTitle => '하드웨어 키';

  @override
  String get hardwareKeyCreate => '하드웨어 키 추가';

  @override
  String get hardwareKeySignIn => '하드웨어 키로 로그인';

  @override
  String get hardwareKeyPick => '하드웨어 키 선택';

  @override
  String get hardwareKeyLabel => '키 이름';

  @override
  String get hardwareKeyCreateHelp =>
      '로그인 비밀번호를 입력한 후 시스템 안내에 따라 이 기기에서 키를 만드세요.';

  @override
  String get hardwareKeyNoLocal =>
      '이 기기에 사용할 수 있는 키가 없습니다. 다른 방법으로 로그인한 후 ‘계정 및 보안’에서 하드웨어 키를 추가하세요.';

  @override
  String get hardwareKeyFailed =>
      '하드웨어 키 인증이 완료되지 않았습니다. 기기가 화면 잠금을 지원하고 설정되어 있는지 확인하거나 다른 로그인 방식을 사용하세요.';

  @override
  String get hardwareKeyAdded => '하드웨어 키를 추가했습니다. 간편 로그인에 사용할 수 있습니다.';

  @override
  String get hardwareKeyNameLimit => '키 이름을 40자 이내로 입력하세요.';

  @override
  String get termAdmin => '관리자 권한 요청';

  @override
  String get termAdminHost => '현재 터미널에서 관리자 권한 요청';

  @override
  String get termAdminPrompt =>
      '상대방이 현재 터미널에서 관리자 권한을 요청했습니다. 신뢰하는 경우에만 허용하세요. 별도의 시스템 승인도 필요합니다. exit를 입력하면 일반 터미널로 돌아갑니다.';

  @override
  String get termAdminInfo =>
      '승인 후 현재 터미널을 계속 사용합니다. Windows에서는 호스트 PC에서 시스템 요청을 승인하고 macOS와 Linux에서는 터미널 안내를 따르세요. exit를 입력하면 일반 터미널로 돌아갑니다.';

  @override
  String get termAdminDenied => '시스템 권한을 받지 못했거나 상대 기기가 이 작업을 지원하지 않습니다.';

  @override
  String get termAdminRequested => '승인을 요청했습니다. 시스템 안내를 따르세요.';

  @override
  String get termLeftKey => '←';

  @override
  String get termRightKey => '→';

  @override
  String get termUpKey => '↑';

  @override
  String get termDownKey => '↓';

  @override
  String get termTitle => '터미널';

  @override
  String get termList => '터미널 목록';

  @override
  String get termLocal => '로컬 터미널';

  @override
  String get termNew => '새 터미널';

  @override
  String get termRefresh => '새로고침';

  @override
  String get termOpen => '열기';

  @override
  String get termDetach => '유지하고 돌아가기';

  @override
  String get termTerminate => '종료';

  @override
  String get termEndConfirm => '터미널과 그 안에서 실행 중인 작업이 즉시 종료되며 복구할 수 없습니다.';

  @override
  String get termCancel => '취소';

  @override
  String get termOK => '확인';

  @override
  String get termEmpty => '터미널이 없습니다';

  @override
  String get termLoading => '터미널 목록 불러오는 중';

  @override
  String get termDefault => '기본 터미널';

  @override
  String get termPowerShell => 'PowerShell';

  @override
  String get termCmd => '명령 프롬프트';

  @override
  String get termShell => '시스템 셸';

  @override
  String get termGit => 'Git 터미널';

  @override
  String get termGitBash => 'Git Bash';

  @override
  String get termAttached => '사용 중';

  @override
  String get termIdle => '유지됨';

  @override
  String get termUnavailable => '현재 터미널을 사용할 수 없습니다. 암호화와 입력 제어를 켰는지 확인하세요.';

  @override
  String get termDenied => '호스트에서 이 터미널 작업을 허용하지 않았습니다.';

  @override
  String get termBusy => '터미널이 사용 중이거나 개수 제한에 도달했습니다.';

  @override
  String get termWait => '호스트 승인 대기 중';

  @override
  String get termEnded => '현재 터미널 연결이 끊겼습니다.';

  @override
  String get termTimeout => '승인 대기 시간이 초과되었습니다. 다시 시도하세요.';

  @override
  String get termOld => '상대방 버전은 일회성 터미널 연결만 지원합니다. 창을 닫으면 이 터미널이 종료됩니다.';

  @override
  String get termIdleTime => '터미널 유휴 시간';

  @override
  String get termIdleInfo =>
      '연결을 끊은 후 사용하지 않는 터미널을 언제 자동으로 닫을까요? 1~10,080분으로 설정할 수 있으며 기본값은 1,440분입니다.';

  @override
  String get termMinutes => '분';

  @override
  String get termHours => '시간';

  @override
  String get termSeconds => '초';

  @override
  String get termRetained => '연결 해제 후 자동 종료까지의 유휴 시간';

  @override
  String get termElapsed => '실행 시간';

  @override
  String get termLeft => '남은 시간';

  @override
  String get termManage => '터미널 관리';

  @override
  String get termBack => '목록으로 돌아가기';

  @override
  String get termKeys => '빠른 작업';

  @override
  String get termCopy => '선택 내용 복사';

  @override
  String get termPaste => '붙여넣기';

  @override
  String get termPasteConfirm =>
      '클립보드에 줄 바꿈이나 제어 문자가 있어 붙여넣는 즉시 명령이 실행될 수 있습니다. 계속할까요?';

  @override
  String get termClear => '화면 지우기';

  @override
  String get termInterrupt => '중단';

  @override
  String get termUp => '이전 명령';

  @override
  String get termDown => '다음 명령';

  @override
  String get termFind => '찾기';

  @override
  String get termZoomIn => '글꼴 확대';

  @override
  String get termZoomOut => '글꼴 축소';

  @override
  String get termResetFont => '글꼴 크기 복원';

  @override
  String get termKeyboard => '키보드';

  @override
  String get termExpired => '이 터미널이 종료되었습니다. 목록을 새로고침하세요.';

  @override
  String get termDefaultInfo => 'PowerShell을 우선 사용하고 사용할 수 없으면 cmd를 사용합니다.';

  @override
  String get termQuick => '자주 쓰는 키';

  @override
  String get termAuth =>
      '상대방이 이 PC의 터미널을 관리하도록 허용할까요? 연결이 끊겨도 유휴 제한 시간까지 터미널이 계속 실행됩니다. 인증된 같은 계정의 기기만 재연결 시 승인을 생략할 수 있습니다.';

  @override
  String get termLocalInfo =>
      '이 PC에 유지된 터미널을 관리합니다. 터미널을 직접 종료하면 안에서 실행 중인 작업도 종료됩니다.';

  @override
  String get termMore => '추가 작업';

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
  String get termEnter => 'Enter';

  @override
  String get termSwitch => '터미널 전환';

  @override
  String get termTooLong => '붙여넣을 내용이 128KiB를 초과합니다. 나누어 붙여넣으세요.';

  @override
  String get termSession => '터미널 세션';

  @override
  String get termLocalOnly => '이 PC에서 터미널을 관리하세요.';

  @override
  String get inkMode => '주석';

  @override
  String get inkPencil => '연필';

  @override
  String get inkWatercolor => '수채화 붓';

  @override
  String get inkCrayon => '크레용';

  @override
  String get inkArrow => '화살표';

  @override
  String get inkRectangle => '직사각형';

  @override
  String get inkOval => '타원';

  @override
  String get inkErase => '지우개';

  @override
  String get inkUndo => '실행 취소';

  @override
  String get inkRedo => '다시 실행';

  @override
  String get inkColor => '색상';

  @override
  String get inkWidth => '굵기';

  @override
  String get inkClear => '주석 모두 지우기';

  @override
  String get inkClose => '주석 종료';

  @override
  String get inkShared => '호스트에 표시';

  @override
  String get inkPrivate => '나에게만 표시';

  @override
  String get inkThrough => '주석 아래 화면 조작';

  @override
  String get inkDraw => '계속 그리기';

  @override
  String get inkMove => '도구 모음 이동';

  @override
  String get inkTools => '펜과 도형';

  @override
  String get inkLocalOnly => '현재 주석은 이 기기에만 표시됩니다';

  @override
  String get steamAccount => 'Steam 로그인 또는 계정 변경';

  @override
  String get steamSwitch => '계정 선택 후 실행';

  @override
  String get steamGuest =>
      '대상 PC에 Steam 계정 선택 창이 열립니다. 필요한 경우 사용 중이 아닌 Steam을 다시 시작합니다. 신뢰하는 PC에서만 임시로 로그인하세요. ‘계정 추가’를 선택하고 ‘로그인 정보 저장’을 해제한 다음 Steam 모바일 앱으로 QR 코드를 스캔하세요. 원격 연결을 끊어도 Steam 계정은 로그아웃되지 않으므로 종료 전에 직접 로그아웃하세요.';

  @override
  String get steamLibrary => 'Steam 게임 라이브러리';

  @override
  String get steamLibraryHint => 'Windows 기기에 설치된 Steam 게임과 소프트웨어 보기';

  @override
  String get steamSearch => '이름 또는 Steam 앱 ID 검색';

  @override
  String get steamRefresh => '다시 검색';

  @override
  String get steamInstalled => '설치됨';

  @override
  String get steamAdded => '추가됨';

  @override
  String get steamSelect => '앱 선택';

  @override
  String get steamAdd => '빠른 시작에 추가';

  @override
  String get steamEmpty => '조건에 맞는 설치된 앱이 없습니다.';

  @override
  String get steamPartial => '일부 라이브러리에 접근할 수 없어 나머지 앱만 표시합니다.';

  @override
  String get steamMissing => 'Steam을 찾을 수 없습니다. 먼저 대상 PC에 설치하세요.';

  @override
  String get steamGameMissing =>
      '대상 PC에서 이 앱을 찾지 못했습니다. Steam 라이브러리를 다시 검색하세요.';

  @override
  String get steamOfflineHost => '기기가 오프라인이어서 Steam 라이브러리를 읽을 수 없습니다.';

  @override
  String get steamNotSupported =>
      '대상 Windows PC에서 Osmium을 Steam 라이브러리를 지원하는 버전으로 업데이트하세요.';

  @override
  String get steamUnavailable => '지금은 Steam 데이터를 읽을 수 없습니다. 잠시 후 다시 시도하세요.';

  @override
  String get steamDisabled => '대상 Windows PC에서 빠른 시작을 켜고 같은 계정으로 로그인했는지 확인하세요.';

  @override
  String get steamBusy =>
      'Steam에서 프로그램이 실행 또는 업데이트 중입니다. 대상 PC에서 먼저 작업을 마친 후 모드를 변경하세요.';

  @override
  String get steamRestart =>
      'Steam 모드를 안전하게 변경할 수 없습니다. 대상 PC에서 Steam을 정상적으로 종료한 후 다시 시도하세요.';

  @override
  String get accountPickerTitle => '계정 전환';

  @override
  String get accountPickerAdd => '계정 추가';

  @override
  String get accountPickerCurrent => '현재 계정';

  @override
  String get accountPickerSwitch => '전환';

  @override
  String get accountPickerRemove => '이 기기에서 제거';

  @override
  String get accountPickerForget =>
      '제거 후 이 계정으로 다시 로그인해야 합니다. 계정이나 클라우드 데이터는 삭제되지 않습니다.';

  @override
  String get accountPickerFailed =>
      '계정을 확인하거나 로그인 정보를 저장할 수 없습니다. 잠시 후 다시 시도하세요.';

  @override
  String get accountPickerBusy => '먼저 원격 제어 또는 진행 중인 계정 작업을 종료하세요.';

  @override
  String get accountPickerExpired => '로그인이 만료되었습니다. 다시 로그인하세요.';

  @override
  String get accountPickerNoEmail => '연결된 이메일 없음';

  @override
  String get accountPickerEmpty => '이 기기에 저장된 다른 계정이 없습니다.';

  @override
  String get steamOfflineUnavailable =>
      'Steam이 오프라인 모드로 전환되었는지 확인하지 못했습니다. 먼저 대상 PC에서 로그인하고 게임 업데이트를 완료하세요.';

  @override
  String get steamInvalidClient =>
      'Steam 클라이언트의 Valve 서명을 확인할 수 없어 실행을 취소했습니다.';

  @override
  String get steamTitle => 'Steam 실행 방식';

  @override
  String get steamGlobal => '전체 실행 방식';

  @override
  String get steamSpecific => '이 앱의 실행 방식';

  @override
  String get steamInherit => '전체 설정 따르기';

  @override
  String get steamAsk => '매번 묻기';

  @override
  String get steamOnline => '온라인 실행';

  @override
  String get steamOffline => '오프라인 실행';

  @override
  String get steamRemember => '이 앱의 선택 기억';

  @override
  String get steamNote =>
      '모드를 바꾸려면 Steam을 다시 시작해야 할 수 있습니다. 오프라인 실행 전 미리 로그인하고 업데이트를 완료하세요. 일부 앱은 여전히 온라인 인증이 필요합니다.';

  @override
  String get steamPolicyHint => '같은 계정의 모든 기기에서 공유합니다. 개별 앱 설정이 전체 설정보다 우선합니다.';

  @override
  String get steamSettings => 'Steam 실행 설정';

  @override
  String get steamOverrides => '개별 설정한 앱';

  @override
  String get steamSaveFailed => 'Steam 실행 설정을 동기화할 수 없습니다. 잠시 후 다시 시도하세요.';

  @override
  String get steamChoose => '실행 방식 선택';

  @override
  String get steamConfirm => '확인';

  @override
  String get steamCancel => '취소';

  @override
  String get steamBack => '뒤로';

  @override
  String get steamNext => '다음 페이지';

  @override
  String get steamPrevious => '이전 페이지';

  @override
  String get steamManage => '관리';

  @override
  String get steamLaunch => '실행';

  @override
  String get steamPublisher => '배급사';

  @override
  String get steamVersion => '파일 버전';

  @override
  String get steamBuild => 'Steam 빌드 번호';

  @override
  String get steamSize => '설치 크기';

  @override
  String get steamId => '앱 ID';

  @override
  String get steamAbout => '소개';

  @override
  String get steamCommunity => '커뮤니티 허브';

  @override
  String get steamWorkshop => '창작마당';

  @override
  String get steamOpenWorkshop => 'Steam에서 창작마당 열기';

  @override
  String get steamNoWorkshop => '이 앱은 Steam 창작마당을 지원하지 않습니다';

  @override
  String get steamNoDescription => '지금은 상점 소개를 불러올 수 없습니다. 실행은 시도할 수 있습니다.';

  @override
  String get steamUnknown => '데이터 없음';

  @override
  String get steamAuthHint => '로그인이나 실행 옵션 선택이 필요하면 대상 PC의 Steam 창에서 진행하세요.';

  @override
  String get steamTarget => '대상 PC';

  @override
  String get steamNoHost => '빠른 시작이 켜진 온라인 Windows PC가 없습니다.';

  @override
  String get steamLoading => 'Steam 라이브러리 읽는 중';

  @override
  String get steamOpenError => '링크를 열 수 없습니다. 잠시 후 다시 시도하세요.';

  @override
  String get steamDetails => '자세히 보기';

  @override
  String get steamAlreadyAdded => '이 PC의 빠른 시작에 이미 추가된 앱입니다.';

  @override
  String get steamSaved => '저장됨';

  @override
  String get crashReporting => '오류 및 충돌 보고서 전송';

  @override
  String get crashReportingHint =>
      '로그인 후 계정 UID, 로그인 방식, 오류 원문, 호출 스택 및 실행 환경을 관리자에게 보냅니다. 끄면 전송 대기 중인 보고서가 삭제됩니다.';

  @override
  String get crashReportingFailed => '보고 설정을 저장할 수 없습니다. 로컬 저장소 권한을 확인하세요.';

  @override
  String get factorPassword => '로그인 비밀번호';

  @override
  String get factorOtp => '인증 앱의 6자리 코드';

  @override
  String get factorFailed => '인증이 완료되지 않았습니다. 잠시 후 다시 시도하세요.';

  @override
  String get factorPhoneTitle => '휴대폰 로그인 승인';

  @override
  String get factorPhoneDenied => '이번 로그인 요청이 거부되었습니다.';

  @override
  String get factorPhoneExpired => '승인 요청이 만료되었습니다. 로그인을 다시 시작하세요.';

  @override
  String get factorPhoneDisable => '휴대폰 승인 끄기';

  @override
  String get factorPhoneDisabled => '휴대폰 승인을 껐습니다.';

  @override
  String get factorPhoneConfirm => '확인';

  @override
  String get factorPhoneSeconds => '남은 시간';

  @override
  String get factorPhoneUseCode => '인증 앱 사용';

  @override
  String get hardwareKeyCancel => '취소';

  @override
  String get hardwareKeyLinuxHint =>
      'FIDO2를 지원하는 보안 키를 연결하세요. 필요하면 키 PIN을 입력한 후 키를 터치하세요. 내장 지문 인증을 사용하면 PIN은 비워 두어도 됩니다.';

  @override
  String get hardwareKeyLinuxPin => '보안 키 PIN(선택)';

  @override
  String get hardwareKeyLinuxFailed =>
      '보안 키를 사용할 수 없습니다. 시스템에 libfido2가 설치되어 있는지 확인하고 사용자 인증을 지원하는 FIDO2 키 한 개만 연결한 후 다시 시도하세요.';

  @override
  String get factorPhoneSend => '휴대폰으로 승인 요청';

  @override
  String get factorPhoneInstructions =>
      '연결된 휴대폰에서 Osmium을 열어 로그인 기기를 확인한 후 아래 숫자를 입력하고 승인하세요.';

  @override
  String get factorPhoneWaiting => '휴대폰 승인 대기 중';

  @override
  String get factorEmailSend => '이메일로 인증 코드 받기';

  @override
  String get factorEmailCode => '이메일 인증 코드';

  @override
  String get factorEmailSent => '아래 이메일에 해당하는 6자리 인증 코드를 입력하세요.';

  @override
  String get factorEmailRetry => '이메일로 인증 코드 다시 받기';

  @override
  String get factorEmailWrong => '이메일 인증 코드가 유효하지 않거나 만료되었습니다.';

  @override
  String get factorEmailExisting => '이미 받은 이메일 인증 코드 사용';

  @override
  String get factorPhoneSetupOnMobile => '모바일 앱의 ‘계정 및 보안’에서 휴대폰을 연결하세요.';

  @override
  String get factorPhoneManage => '휴대폰 승인 관리';

  @override
  String get feedbackTitle => '문제 신고';

  @override
  String get feedbackSuggest => '기능 제안';

  @override
  String get feedbackNew => '피드백 작성';

  @override
  String get feedbackMine => '내 피드백';

  @override
  String get feedbackUpdate => '원글에 내용 추가';

  @override
  String get feedbackUpload => '업로드 후 계속';

  @override
  String get feedbackLatest => '최근 로그 바로 업로드';

  @override
  String get feedbackLocal => '로컬 원격 제어 로그(최대 6개, 총 10MB)';

  @override
  String get feedbackHint =>
      '계속하면 선택한 세션의 전체 로그가 업로드되며 본인과 관리자만 볼 수 있습니다. 공인 IP는 숨기지만 사설 IP와 나머지 내용은 유지됩니다. 피드백 페이지에서 로그를 미리 본 후 새 글이나 기존 글에 첨부할 수 있습니다.';

  @override
  String get feedbackSizeExceeded =>
      '선택한 로그 합계가 10MB를 초과합니다. 선택 수를 줄인 후 다시 시도하세요.';

  @override
  String get feedbackLegacy => '이전 로그, 계정 미확인';

  @override
  String get feedbackHost => '호스트';

  @override
  String get feedbackController => '제어 기기';

  @override
  String get feedbackEmpty =>
      '이 기기에 사용할 수 있는 원격 제어 로그가 없습니다. 바로 피드백을 작성할 수 있습니다.';

  @override
  String get feedbackManual =>
      '피드백 페이지에서 Osmium 계정으로 로그인할 수 있습니다. 로컬 로그를 첨부하려면 먼저 앱에서 공식 서버에 로그인하세요.';

  @override
  String get feedbackOpenFailed =>
      '피드백 페이지를 열 수 없습니다. 다시 시도하거나 직접 로그인한 후 로그 없이 피드백을 제출하세요.';

  @override
  String get feedbackWeb => '직접 로그인';

  @override
  String get feedbackReadFailed => '로컬 로그를 읽을 수 없습니다. 바로 피드백을 작성할 수 있습니다.';

  @override
  String get superScreen => '슈퍼 화면';

  @override
  String get superScreenStart => '슈퍼 화면 켜기';

  @override
  String get superScreenAdjust => '슈퍼 화면 조정';

  @override
  String get superScreenExit => '슈퍼 화면 종료';

  @override
  String get superScreenHint =>
      '가상 화면만 사용하고 원격 PC의 실제 화면은 검게 표시합니다. 설정 변경 중 잠시 켜질 수 있으며 모드를 종료하거나 연결을 끊으면 기존 배치로 복원됩니다. 같은 계정에서만 사용할 수 있습니다. 30~240Hz를 지원하며 4K에서는 최대 144Hz입니다.';

  @override
  String get superScreenLocal => '이 기기 화면';

  @override
  String get superScreenPreset => '프리셋을 선택하거나 아래에서 직접 설정하세요';

  @override
  String get superScreenInvalid =>
      '320~3840 범위의 짝수 픽셀 값을 입력하세요. 짧은 변은 최대 2160입니다. 주사율은 30~240Hz이며 총 픽셀 처리량은 최대 4K 144Hz입니다.';

  @override
  String get aBXYFaceSwapActive => 'A/B 및 X/Y 버튼 맞바꾸기를 켰습니다';

  @override
  String get about => '정보';

  @override
  String get absoluteMouseMode => '절대 좌표 마우스 모드';

  @override
  String get accessCode => '원격 제어 코드를 입력하세요';

  @override
  String get accessCodeLabel => '원격 제어 코드';

  @override
  String get accessDeniedWhileReadingTheTargetFolder =>
      '대상 PC의 이 폴더에 접근할 권한이 없습니다';

  @override
  String get accessSecurity => '접속 및 보안';

  @override
  String get accessibility => '손쉬운 사용';

  @override
  String get accessibilityPermissionHint =>
      '‘시스템 설정’의 ‘손쉬운 사용’에서 Osmium이 키보드와 마우스를 제어하도록 허용하세요.';

  @override
  String accessibleFoldersHint(Object folders) {
    return '접근 가능 폴더: $folders 및 하위 폴더.';
  }

  @override
  String get accessibleRootHint =>
      '일부 시스템 가상 폴더를 제외하고 루트 폴더와 마운트한 외장 드라이브에 접근할 수 있습니다.';

  @override
  String get account => '계정 관리';

  @override
  String accountActionPrompt(Object action) {
    return '계정 $action 작업을 진행할까요?';
  }

  @override
  String get accountEmail => '계정 이메일';

  @override
  String get accountLinkedElsewhere => '이미 다른 Osmium 계정에 연결된 계정입니다';

  @override
  String get accountLockedHint => '계정에 보안 잠금이 설정되어 있습니다. 먼저 잠금을 해제하세요.';

  @override
  String get accountRequiredForSession =>
      '정상 계정으로 로그인해야 원격 제어를 시작할 수 있습니다. 제어받는 기기는 로그인할 필요가 없습니다.';

  @override
  String get accountSecurity => '계정 및 보안';

  @override
  String get accountSecurityLock => '계정 보안 잠금';

  @override
  String get accountServiceUnavailable => '계정 서비스에 연결할 수 없습니다';

  @override
  String get actionCancel => '취소';

  @override
  String get actionConfirm => '확인';

  @override
  String get actionContinue => '계속';

  @override
  String get actionDelete => '삭제';

  @override
  String get actionFailedTryAgain => '작업에 실패했습니다. 다시 시도하세요.';

  @override
  String get actionOk => '확인';

  @override
  String get actionRemove => '삭제';

  @override
  String get actionRetry => '다시 시도';

  @override
  String get actionSave => '저장';

  @override
  String get active => ' (적용 중)';

  @override
  String get activeLabel => '정상';

  @override
  String get activityMonitor => '활성 상태 보기';

  @override
  String get add => '추가';

  @override
  String get addAndManage => '추가 및 관리';

  @override
  String get addApp => '프로그램 추가';

  @override
  String get addDisplay => '확장 화면 추가';

  @override
  String get addFolder => '폴더 추가';

  @override
  String get addMapping => '포트 포워딩 추가';

  @override
  String get addPermissionHint =>
      '권한 목록 아래의 +를 눌러 앱을 추가하세요. 화면 기록 권한은 Osmium을 다시 시작한 후 적용됩니다.';

  @override
  String get addQuickLaunchApp => '빠른 시작 프로그램 추가';

  @override
  String get addRule => '규칙 추가';

  @override
  String get advancedOptions => '고급 옵션';

  @override
  String get afterEachSession => '세션 종료 시마다 갱신';

  @override
  String get allComputers => '모든 PC';

  @override
  String get allow => '허용';

  @override
  String get allowCaptureSettingsDuringSession => '원격 제어를 받는 동안 캡처 설정 변경 허용';

  @override
  String get allowControllerFileTransfers => '제어 기기의 파일 전송 허용';

  @override
  String get allowFileTransfersBetweenMyDevices => '같은 계정의 기기에서 파일 전송 허용';

  @override
  String get allowKeyboardAndMouseControl => '키보드 및 마우스 제어 허용';

  @override
  String get allowScreenRecording => '화면 기록 허용';

  @override
  String get macPermissionHelp => '켰는데도 적용되지 않나요?';

  @override
  String get macPermissionRepairHint =>
      '‘시스템 설정’의 ‘개인정보 보호 및 보안’에서 화면 기록은 ‘화면 및 시스템 오디오 녹음’, 키보드와 마우스 제어는 ‘손쉬운 사용’을 선택하세요.\n\n이미 켠 권한이 다른 사본에 부여된 것일 수 있습니다. 앱을 수정하거나 다시 서명했다면 원래 서명된 앱을 먼저 ‘응용 프로그램’에 설치하세요. ‘-’를 눌러 기존 Osmium 항목을 제거한 다음 ‘+’로 현재 앱을 추가하고 권한을 켜세요. 모든 사본을 완전히 종료한 후 방금 권한을 부여한 앱을 다시 여세요.';

  @override
  String get macPermissionInstallHint =>
      '먼저 Osmium을 ‘응용 프로그램’에 복사하고 현재 사본을 종료하세요. ‘응용 프로그램’에서 다시 열고 권한을 허용하세요.';

  @override
  String get revealCurrentApp => 'Finder에서 현재 앱 보기';

  @override
  String get allowLabel => '접속 허용';

  @override
  String get allowMapping => '포워딩 허용';

  @override
  String get allowMyDevicesToAccessThisFolder => '같은 계정 기기의 이 폴더 접근 허용';

  @override
  String get allowOpenAtLoginInSystemSettings => '시스템 설정에서 로그인 시 열기를 허용해야 합니다';

  @override
  String get allowPortMapping => '포트 포워딩을 허용할까요?';

  @override
  String get allowPrivacyScreen => '프라이버시 화면 허용';

  @override
  String get allowQuickLaunch => '프로그램 빠른 시작 허용';

  @override
  String get allowRemoteAssist => '다른 사람의 원격 지원 허용';

  @override
  String get allowRemoteInputControl => '원격 키보드, 마우스 및 게임패드 조작 허용';

  @override
  String get allowRemotePowerControlFromSameAccount =>
      '같은 계정의 기기에서 원격 전원 켜기, 종료 및 다시 시작 허용';

  @override
  String get allowRemoteShellAssistance => '원격 셸 지원을 허용할까요?';

  @override
  String get allowViewingOnly => '보기 전용 허용';

  @override
  String get alternateSignInHint => '이메일, QR 코드 스캔 또는 로그인 키를 계속 사용할 수 있습니다.';

  @override
  String get appReadyForRemoteControl => '프로그램 창이 앞으로 나왔습니다. 원격 제어 시작 중…';

  @override
  String get appUpgradeRequired => '현재 클라이언트 버전의 지원이 종료되었습니다. 최신 버전으로 업데이트하세요.';

  @override
  String get appearance => '테마';

  @override
  String get audio => '소리';

  @override
  String get audioInput => '오디오 및 입력';

  @override
  String get audioOn => '소리 켜짐';

  @override
  String get audioPermissions => '소리 및 권한';

  @override
  String get authenticatingFileChannel => '파일 채널 인증 중';

  @override
  String get authorizationExpired => '승인 만료됨';

  @override
  String get authorizationTimedOutPleaseTryAgain =>
      '로그인 승인 시간이 지났습니다. 다시 시도하세요.';

  @override
  String get authorizationWasnTCompletedPleaseTryAgain =>
      '승인이 완료되지 않았습니다. 다시 시도하세요.';

  @override
  String get authorizeRemoteAccess => '원격 연결 허용';

  @override
  String get authorizeRemoteAccess1PermissionNeeded => '원격 연결 허용(권한 1개 더 필요)';

  @override
  String get authorizeRemoteAccess2PermissionsNeeded => '원격 연결 허용(권한 2개 더 필요)';

  @override
  String get auto => '자동';

  @override
  String get autoAdjustBitrate => '권장 비트 전송률 자동 적용';

  @override
  String get autoGeneratedOrCustomUsername => '이름 자동 생성 또는 직접 입력';

  @override
  String get autoLabel => '자동 선택';

  @override
  String automaticOrByteRange(Object min, Object max) {
    return '0은 자동, 직접 입력 시 $min~$max바이트';
  }

  @override
  String get automationPermissionHint =>
      '시스템 설정의 자동화 권한에서 Osmium이 System Events를 제어하도록 허용하세요.';

  @override
  String get av1HardwareUnsupported =>
      '이 Mac은 AV1 하드웨어 디코딩을 지원하지 않습니다. 설정에서 코덱을 변경하세요.';

  @override
  String get av1Unavailable => 'AV1(사용 불가)';

  @override
  String get avatar => '프로필 사진';

  @override
  String get avatarChangeCooldown => '최근에 프로필 사진을 변경했습니다. 나중에 다시 시도하세요.';

  @override
  String avatarRetry(Object remaining) {
    return '$remaining 후에 프로필 사진을 변경하세요.';
  }

  @override
  String get avatarReviewApproved => '프로필 사진이 승인되어 변경되었습니다.';

  @override
  String get avatarReviewRejected => '프로필 사진이 반려되었습니다. 메시지 센터를 확인하세요.';

  @override
  String get avatarReviewRejectedBody =>
      '제출한 프로필 사진이 반려되어 기존 사진을 유지했습니다. 커뮤니티 규칙에 맞는 선명한 정지 이미지를 선택해 계정 설정에서 다시 업로드하세요.';

  @override
  String get avatarReviewRejectedTitle => '프로필 사진 반려';

  @override
  String get avatarReviewUnavailable =>
      '일시적으로 프로필 사진을 심사할 수 없습니다. 나중에 다시 업로드하세요.';

  @override
  String get avatarSizeOrFormatError => '프로필 사진이 올바르지 않거나 크기 제한을 초과했습니다';

  @override
  String get avatarZoom => '프로필 사진 배율';

  @override
  String get back => '뒤로';

  @override
  String get beingControlled => '로컬 기기가 제어를 받고 있습니다';

  @override
  String get blacklistedByHost => '호스트 계정에서 회원님을 차단해 원격 제어를 시작할 수 없습니다.';

  @override
  String blankUsesDefault(Object defaultValue) {
    return '비워 두면 기본값 사용($defaultValue)';
  }

  @override
  String get block => '차단';

  @override
  String get blockController => '제어 사용자 차단…';

  @override
  String get blockTheCurrentController => '현재 제어 중인 사용자를 차단할까요?';

  @override
  String get blocklist => '차단 목록';

  @override
  String get blocklistIsEmpty => '차단 목록이 비어 있습니다';

  @override
  String get bossKey => '화면 숨기기 단축키';

  @override
  String get bossKeyCaptureHint => '단축키 조합을 누르세요…';

  @override
  String get bossKeyConflict => '내장 세션 단축키와 충돌';

  @override
  String get bossKeyInvalid => '보조 키와 A~Z, 0~9 또는 F1~F24를 조합하세요.';

  @override
  String get bossKeyRegisterFailed => '단축키를 등록할 수 없습니다. 다른 조합을 선택하세요.';

  @override
  String get bossKeyResetDefault => '기본값 복원';

  @override
  String get bossKeyShortcutTitle => '화면 숨기기 단축키 설정';

  @override
  String get bounceDockIconOnConnection => '연결 시 Dock에서 알림';

  @override
  String get browserVerificationHint => '브라우저에서 인증을 마치면 Osmium이 로그인을 계속합니다.';

  @override
  String get buttonA => 'A 버튼';

  @override
  String get buttonB => 'B 버튼';

  @override
  String get buttonX => 'X 버튼';

  @override
  String get buttonY => 'Y 버튼';

  @override
  String get bypassLocalProxy => '로컬 프록시 우회';

  @override
  String byteCount(Object count) {
    return '$count바이트';
  }

  @override
  String get canTFindOsmiumInTheList => '목록에 Osmium이 없나요?';

  @override
  String get canTStartTheMicrophone => '마이크를 켤 수 없습니다';

  @override
  String get cancel => '입력 대기 취소';

  @override
  String get cancelLabel => '연결 취소';

  @override
  String get cannotAccessThisFolderChooseAnotherFolder =>
      '이 폴더에 접근할 수 없습니다. 다른 폴더를 선택하세요.';

  @override
  String get cannotConnectToThisDeviceItself => '자기 기기에는 연결할 수 없습니다';

  @override
  String get cannotEstablishAnEncryptedFileChannel => '암호화 파일 채널을 설정할 수 없습니다';

  @override
  String get cannotReadFolder => '폴더를 읽을 수 없습니다';

  @override
  String get captureEncoding => '캡처 및 인코딩';

  @override
  String get captureGamepadInBackground => '창 포커스를 잃어도 게임패드 입력 유지';

  @override
  String get captureLocalCursor => '로컬 마우스 포인터 캡처';

  @override
  String get capturePolicy => '캡처 설정';

  @override
  String get captureSecurity => '캡처 및 보안';

  @override
  String get captureSystemKeys => '시스템 단축키 캡처';

  @override
  String get change => '변경';

  @override
  String get changeAvatar => '프로필 사진 변경';

  @override
  String get changeEmail => '이메일 변경';

  @override
  String get changeImage => '이미지 변경';

  @override
  String characterLimit(Object max) {
    return '최대 $max자';
  }

  @override
  String get checkForUpdates => '업데이트 확인';

  @override
  String get checkRemoteAccessAgain => '원격 연결 다시 확인';

  @override
  String get checkTheSignInDetailsBeforeConfirming => '승인하기 전에 로그인 정보를 확인하세요.';

  @override
  String get checking => '확인 중…';

  @override
  String get chooseADeviceToUseAsADisplay => '확장 화면으로 사용할 기기 선택';

  @override
  String get chooseAJpgPngOrBmpImageUp =>
      '이미지를 가져올 수 없습니다. 64MB 이하의 JPG, PNG 또는 BMP를 선택하세요.';

  @override
  String get chooseAppOrFolder => '먼저 대상 폴더와 프로그램 경로를 선택하거나 입력하세요.';

  @override
  String get chooseFolder => '폴더 선택';

  @override
  String get chooseImage => '이미지 선택';

  @override
  String get chooseSaveLocation => '저장 위치 선택';

  @override
  String get clear => '기록 지우기';

  @override
  String get clearBinding => '이 버튼 매핑 지우기';

  @override
  String get clearRecentConnections => '최근 연결 기록을 지울까요?';

  @override
  String get clientUpdateRequired => '클라이언트 업데이트 필요';

  @override
  String get clipboard => '클립보드';

  @override
  String get clipboardFileDirection => '클립보드 파일 전송 방향';

  @override
  String get clipboardLimitMib => '클립보드 크기 한도(MiB)';

  @override
  String clipboardReadyToPaste(Object name) {
    return '파일 $name 붙여넣기 준비 완료';
  }

  @override
  String get clipboardSizeLimit => '클립보드 크기 한도';

  @override
  String get clipboardSync => '클립보드 동기화 상태';

  @override
  String get clipboardSyncCanceled => '클립보드 동기화 취소됨';

  @override
  String get clipboardSyncDenied => '호스트에서 클립보드 동기화를 허용하지 않았습니다';

  @override
  String get clipboardSyncDisabled => '클립보드 꺼짐';

  @override
  String get clipboardSyncEnabled => '클립보드 동기화 켜짐';

  @override
  String get clipboardSyncFailed => '클립보드 동기화 실패';

  @override
  String get clipboardSyncHint => '파일을 제외한 텍스트, 이미지 등은 한도를 초과하면 붙여넣을 수 없습니다.';

  @override
  String get clipboardSyncPaused => '클립보드 동기화 일시 중지됨';

  @override
  String get clipboardSyncPending => '이 기기에서 켰으나 상대 기기에서 확인하지 않았습니다';

  @override
  String clipboardSyncStatusLabel(Object prefix) {
    return '$prefix클립보드 동기화 상태 표시';
  }

  @override
  String get clipboardSyncedFromHost => '호스트에서 클립보드를 동기화했습니다';

  @override
  String get clipboardSyncedToHost => '호스트에 클립보드를 동기화했습니다';

  @override
  String get clipboardTooLargeToPaste => '클립보드 내용이 너무 커서 붙여넣을 수 없습니다';

  @override
  String get clipboardTransferFailed => '클립보드 동기화 안 됨';

  @override
  String get closeAndDisconnect => '닫고 연결 끊기';

  @override
  String get closeRemoteWindowPrompt => '창을 닫으면 이 원격 연결이 끊깁니다.';

  @override
  String get closeTheFileTransferWindowAndTryAgain =>
      '파일 전송 창을 열 수 없습니다. 닫은 후 다시 시도하세요.';

  @override
  String get closeTheRemoteWindow => '원격 제어 창을 닫을까요?';

  @override
  String get cloudRelayConnectionTimedOut => '클라우드 릴레이 연결 시간 초과';

  @override
  String get cloudRelayOnly => '클라우드 릴레이만 사용';

  @override
  String get code => '인증 코드:';

  @override
  String get codeConfirmation => '인증 코드 및 이 기기에서 승인';

  @override
  String get commandKeyMapping => 'Command 키 매핑';

  @override
  String get compact => '간단히';

  @override
  String get completeYourAccountSecuritySetup => '계정 보안 정보 설정을 완료하세요.';

  @override
  String get confirm => '추가 확인';

  @override
  String get confirmBeforeClosingARemoteWindow => '원격 제어 창 닫기 전 확인';

  @override
  String get confirmPassword => '비밀번호 확인';

  @override
  String get confirmPasswordLabel => '계정 비밀번호 확인';

  @override
  String get confirmRecoveryEmail => '복구 이메일 확인';

  @override
  String get confirmSignInOnYourPhone => '휴대폰에서 로그인을 승인하세요.';

  @override
  String get confirmUpload => '확인 및 업로드';

  @override
  String get confirmationTimedOut => '승인 대기 시간이 초과되었습니다.';

  @override
  String get connect => '연결';

  @override
  String get connectADeviceToAddAMapping => '기기에 연결하면 포트 포워딩 규칙을 추가할 수 있습니다.';

  @override
  String get connectAsDisplay => '확장 화면으로 연결';

  @override
  String get connectDevice => '지원 시작';

  @override
  String get connectToADeviceToEnableMappings => '먼저 기기에 연결한 후 포트 포워딩을 켜세요.';

  @override
  String get connected => '연결됨';

  @override
  String connectedCount(Object count) {
    return '$count대 연결됨';
  }

  @override
  String get connecting => ' - 연결 중…';

  @override
  String get connectingLabel => '연결 중…';

  @override
  String connectingTo(Object device) {
    return '연결 중 - $device';
  }

  @override
  String get connectingToTheCloudRelay => '클라우드 릴레이 연결 중';

  @override
  String connectionException(Object error) {
    return '연결 오류: $error';
  }

  @override
  String get connectionFailed => '연결 실패';

  @override
  String get connectionLost => '연결 끊김';

  @override
  String get connectionPromptsOff => '접속 확인 팝업을 껐습니다';

  @override
  String get connectionPromptsOn => '접속 확인 팝업을 켰습니다';

  @override
  String connectionRejectedReason(Object reason) {
    return '연결 거부됨 - $reason';
  }

  @override
  String get ipv6Direct => 'IPv6 직접 연결';

  @override
  String get ipv6DirectHint =>
      '양쪽 기기에서 켜야 새 연결에 IPv6 직접 연결을 사용할 수 있습니다. 기본값은 IPv4 P2P이며 로컬 네트워크에서는 항상 IPv4를 사용합니다.';

  @override
  String get conservativeNatPunch => '보수적 홀 펀칭 모드';

  @override
  String get constantFrameRateHint => '화면에 변화가 없어도 목표 프레임 속도로 전송합니다.';

  @override
  String get contactingTheHost => '대상 호스트에 접속 중';

  @override
  String get continueLabel => '다음';

  @override
  String get controlling => '제어 중';

  @override
  String get controlCenter => '제어 센터';

  @override
  String get controlPartnerDevice => '상대방 기기 원격 제어';

  @override
  String get controlThisDevice => '이 기기 원격 제어';

  @override
  String get controller => '컨트롤러 선택';

  @override
  String controllerAndHost(Object controller, Object host) {
    return '$controller에서 $host 원격 제어 중';
  }

  @override
  String get controllerBehavior => '게임패드 조작 방식';

  @override
  String get controllerHostOnly => '제어 기기 → 호스트만';

  @override
  String get copied => '복사 완료 ✓';

  @override
  String get copyAndPasteBothWays => '양방향 복사 및 붙여넣기';

  @override
  String get copyClose => '복사 후 닫기';

  @override
  String get copyDeviceId => '식별 코드 복사';

  @override
  String get copySetupKey => '설정 키 복사';

  @override
  String get copyShare => '복사 및 공유';

  @override
  String get couldNotChangeThisMacosSetting => '이 macOS 설정을 변경할 수 없습니다.';

  @override
  String get couldNotCheckForUpdates => '업데이트를 확인할 수 없습니다';

  @override
  String get couldNotConnectToCloudRelay => '클라우드 릴레이 연결 실패';

  @override
  String get couldNotConnectToTheRemoteDevice => '원격 제어에 연결할 수 없습니다.';

  @override
  String get couldNotGenerateQrCode => 'QR 코드를 생성할 수 없습니다';

  @override
  String get couldNotGetTheTwoStepVerificationKey => '2단계 인증 키를 가져올 수 없습니다';

  @override
  String get couldNotLoadHistory => '기록을 가져올 수 없습니다';

  @override
  String get couldNotLoadTheNativeEngine =>
      '원격 제어 구성 요소를 불러올 수 없습니다. Osmium을 다시 열고 시도하세요.';

  @override
  String get couldNotOpenBrowser => '브라우저를 열 수 없습니다';

  @override
  String get couldNotOpenFileTransfer => '파일 전송 창을 열 수 없습니다';

  @override
  String get couldNotOpenSessionWindow => '원격 제어 창을 열 수 없습니다';

  @override
  String get couldNotOpenSystemSettings => '시스템 설정을 열 수 없습니다';

  @override
  String get couldNotOpenTheFolderPicker => '폴더 선택 창을 열 수 없습니다.';

  @override
  String get couldNotOpenTheLink => '링크를 열 수 없습니다';

  @override
  String get couldNotReadAppVersion => '소프트웨어 버전을 읽을 수 없습니다';

  @override
  String get couldNotReadHostPermissionsTryAgain =>
      '지금은 호스트 권한을 확인할 수 없습니다. 다시 시도하세요.';

  @override
  String get couldNotReadImage => '이미지를 읽을 수 없습니다';

  @override
  String get couldNotReadImageChooseADifferentImage =>
      '선택한 이미지를 읽을 수 없습니다. 다른 이미지로 다시 시도하세요.';

  @override
  String get couldNotSignOutThisDevice => '기기 로그아웃 실패';

  @override
  String get couldNotStartLinking => '계정 연결을 시작할 수 없습니다';

  @override
  String get couldNotStartTheExtendedDisplayStream =>
      '호스트에서 확장 화면 스트리밍을 시작하지 못했습니다';

  @override
  String get couldnTCreateTheLoginKey => '로그인 키 생성 실패';

  @override
  String get couldnTFindTheAccount => '계정 조회 실패';

  @override
  String get couldnTGetTheLoginKey => '로그인 키 가져오기 실패';

  @override
  String get couldnTLoadLinkedPlatformAccounts => '외부 계정 연결 정보를 불러오지 못했습니다';

  @override
  String get couldnTLoadQuickLaunchApps => '빠른 시작 목록을 불러오지 못했습니다';

  @override
  String get couldnTLoadTheAccount => '계정 정보를 불러오지 못했습니다';

  @override
  String get couldnTLoadTheDeviceList => '기기 목록을 불러오지 못했습니다';

  @override
  String get couldnTRemoveTheLoginKey => '로그인 키 삭제 실패';

  @override
  String get couldnTRemoveTheRecoveryEmail => '복구 이메일 삭제 실패';

  @override
  String get couldnTSend => '전송 실패';

  @override
  String get couldnTSendTheCode => '인증 코드 전송 실패';

  @override
  String get couldnTSetThePassword => '비밀번호 설정 실패';

  @override
  String get couldnTStartLinkingPleaseTryAgain =>
      '계정 연결을 시작하지 못했습니다. 다시 시도하세요.';

  @override
  String get couldnTStartTheSignInPleaseTryAgain =>
      '로그인을 시작하지 못했습니다. 다시 시도하세요.';

  @override
  String get couldnTUnlinkPleaseTryAgain => '연결 해제에 실패했습니다. 다시 시도하세요.';

  @override
  String get couldnTUpdateTheEmail => '이메일 업데이트 실패';

  @override
  String get couldnTUpdateTheProfile => '프로필 업데이트 실패';

  @override
  String get couldnTUpdateTheRecoveryEmail => '복구 이메일 업데이트 실패';

  @override
  String get create => '새로 만들기';

  @override
  String get createAccount => '새 계정 만들기';

  @override
  String get cropAvatar => '프로필 사진 자르기';

  @override
  String get cropAvatarReset => '초기화';

  @override
  String get cropAvatarRotate => '회전';

  @override
  String get currentEmail => '현재 이메일';

  @override
  String get custom => '사용자 지정';

  @override
  String get customFrameRate => '사용자 지정 프레임 속도';

  @override
  String get customResolution => '사용자 지정 해상도';

  @override
  String customResolutionLabel(Object width, Object height) {
    return '사용자 지정 - $width×$height';
  }

  @override
  String get dPadDown => '방향 패드 ↓';

  @override
  String get dPadLeft => '방향 패드 ←';

  @override
  String get dPadRight => '방향 패드 →';

  @override
  String get dPadUp => '방향 패드 ↑';

  @override
  String get dailySessionLimit =>
      '오늘 원격 제어 횟수가 보안 인증 기준에 도달했습니다. 먼저 자동 입력 방지 인증을 완료하세요.';

  @override
  String get dark => '어둡게';

  @override
  String defaultServerName(Object server) {
    return '기본 공식 서버($server)';
  }

  @override
  String get deleteAccount => '계정 삭제';

  @override
  String deleteItemPrompt(Object name) {
    return '‘$name’ 항목을 삭제할까요?';
  }

  @override
  String get deny => '거부';

  @override
  String get destinationExistsOrFolderChanged => '대상 파일이 이미 있거나 폴더가 변경되었습니다';

  @override
  String get destinationFolderChanged => '대상 폴더가 변경되었습니다';

  @override
  String get detailsMode => '자세히';

  @override
  String get detectedNetworkAdapter => '감지된 물리 네트워크 어댑터';

  @override
  String get device => '기기';

  @override
  String get deviceAnnotationsSaveFailed => '저장하지 못했습니다. 잠시 후 다시 시도하세요.';

  @override
  String get deviceConfirmationTimedOut => '대상 기기 승인 대기 시간 초과';

  @override
  String get deviceDisplayName => '이 기기의 표시 이름';

  @override
  String deviceFingerprint(Object fingerprint) {
    return '기기 지문  $fingerprint';
  }

  @override
  String get deviceId => '이 기기 ID';

  @override
  String get deviceIdConflictPleaseTryAgain => '기기 ID가 충돌합니다. 다시 시도하세요.';

  @override
  String get deviceNameUpdated => '기기 이름을 변경했습니다';

  @override
  String get deviceNote => '기기 메모';

  @override
  String get deviceOperationFailed =>
      '작업을 완료하지 못했습니다. 네트워크와 대상 PC의 상태를 확인하고 다시 시도하세요.';

  @override
  String get deviceRemoved => '기기를 삭제했습니다';

  @override
  String get deviceSignedOut => '기기에서 계정을 로그아웃했습니다';

  @override
  String get deviceStatusChangedRefreshAndTryAgain =>
      '기기 상태가 변경되었습니다. 새로고침한 후 다시 시도하세요.';

  @override
  String get deviceTagBlue => '파란색';

  @override
  String get deviceTagColor => '태그 색상';

  @override
  String get deviceTagGreen => '초록색';

  @override
  String get deviceTagNone => '기본 색상';

  @override
  String get deviceTagOrange => '주황색';

  @override
  String get deviceTagPurple => '보라색';

  @override
  String get deviceTagRed => '빨간색';

  @override
  String get deviceUnavailable => '현재 기기를 사용할 수 없습니다';

  @override
  String get devices => '기기 관리';

  @override
  String directAndRelayFailed(Object directError, Object relayError) {
    return '연결 실패($directError, $relayError)';
  }

  @override
  String directConnectionRetry(Object attempt, Object total) {
    return '직접 연결 재시도 중($attempt/$total)...';
  }

  @override
  String get directP2PConnectionFailed => '직접 연결/P2P 시도 실패';

  @override
  String get directVideoUdpPacketSize => '직접 연결 비디오 UDP 패킷 크기';

  @override
  String get directoryListingExpired => '원격 폴더가 변경되었거나 목록이 오래되었습니다. 새로고침하세요.';

  @override
  String get disablePrivacyScreen => '프라이버시 화면 끄기';

  @override
  String get disabled => '꺼짐';

  @override
  String get disconnect => '끊기';

  @override
  String get disconnectAndBlockHint =>
      '현재 원격 제어가 종료되며 상대방 계정은 회원님 계정의 기기를 제어할 수 없게 됩니다.';

  @override
  String get disconnectDisplay => '확장 화면 연결 끊기';

  @override
  String get disconnectLabel => '원격 연결 끊기';

  @override
  String get disconnectRemoteControl => '원격 제어 종료';

  @override
  String get displayAlreadyConnected => '이미 확장 화면으로 연결된 기기입니다';

  @override
  String displayAlreadyConnectedLabel(Object device) {
    return '‘$device’ 기기가 확장 화면으로 연결되었습니다';
  }

  @override
  String get displayDeviceBusy => '대상 기기가 사용 중이어서 확장 화면으로 사용할 수 없습니다';

  @override
  String get displayInvitationDeclined => '상대방이 확장 화면 연결을 거부했습니다';

  @override
  String displayInviteAccepted(Object device) {
    return '‘$device’ 기기가 수락했습니다. 확장 화면 연결 중…';
  }

  @override
  String displayInviteFailed(Object error) {
    return '초대 실패: $error';
  }

  @override
  String displayInviteSent(Object device) {
    return '‘$device’에 확장 화면 초대를 보냈습니다. 대상 기기에서 승인하세요…';
  }

  @override
  String get displayMenu => '모니터';

  @override
  String get displayName => '표시 이름';

  @override
  String get displayNameChangeCooldown => '최근에 이름을 변경했습니다. 나중에 다시 시도하세요.';

  @override
  String displayNameRetry(Object remaining) {
    return '$remaining 후에 이름을 변경하세요.';
  }

  @override
  String get displaySettings => '시스템 디스플레이 설정';

  @override
  String get download => '다운로드';

  @override
  String get downloadComplete => '다운로드 완료';

  @override
  String get downloadIncompleteOrFileAlreadyExists =>
      '다운로드가 완료되지 않았거나 대상 파일이 이미 있습니다';

  @override
  String get dragToRepositionScrollOrSlideToZoom =>
      '드래그하여 위치를 조정하고 휠이나 슬라이더로 확대하거나 축소하세요.';

  @override
  String get drives => '디스크 목록';

  @override
  String get duplicateFilename => '파일 이름 중복';

  @override
  String durationHours(Object hours) {
    return '$hours시간';
  }

  @override
  String durationHoursMinutes(Object hours, Object minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String durationMinutes(Object minutes) {
    return '$minutes분';
  }

  @override
  String durationMinutesSeconds(Object minutes, Object seconds) {
    return '$minutes분 $seconds초';
  }

  @override
  String durationSeconds(Object seconds) {
    return '$seconds초';
  }

  @override
  String get edit => '편집';

  @override
  String get editDeviceAnnotations => '메모 및 색상 태그';

  @override
  String get editMapping => '포트 포워딩 편집';

  @override
  String get editMappingText => '매핑 텍스트 편집';

  @override
  String get editText => '텍스트 편집';

  @override
  String get email => '이메일';

  @override
  String get emailAddress => '이메일';

  @override
  String get emailAddressDoesNotMatch => '이메일 주소가 일치하지 않습니다';

  @override
  String emailChangeCooldown(Object remaining) {
    return '이메일은 24시간에 한 번만 변경할 수 있습니다. $remaining 후 다시 시도하세요.';
  }

  @override
  String get emailChangeLimit => '이메일은 24시간에 한 번만 변경할 수 있습니다. 나중에 다시 시도하세요.';

  @override
  String get emailNotLinked => '연결된 이메일 없음';

  @override
  String get emailVerificationCode => '이메일 인증 코드';

  @override
  String get emailCodeSpamHint => '인증 코드를 요청한 후 이메일이 오지 않으면 스팸함을 확인하세요.';

  @override
  String get enable2Fa => '2FA 켜기';

  @override
  String get enableClipboardFilePastingByDefault => '기본적으로 클립보드 파일 붙여넣기 사용';

  @override
  String get enableFixedSecurityCode => '고정 보안 코드 활성화';

  @override
  String enableGamepadMapping(Object mapping) {
    return '포트 포워딩 $mapping 사용';
  }

  @override
  String get enableInput => '입력 사용';

  @override
  String get enableMicrophoneMayPlayOnHost => '마이크 켜기(호스트에서 재생될 수 있음)';

  @override
  String get enablePrivacyScreen => '프라이버시 화면 켜기';

  @override
  String get enableSharedClipboardByDefault => '기본적으로 클립보드 공유 사용';

  @override
  String get enableTargetFileTransfer =>
      '대상 기기에서 독립 파일 전송을 켜세요. 이미 켜져 있다면 기기와 서버가 원격 제어를 끈 상태에서도 파일 전송을 지원하는지 확인하세요.';

  @override
  String get enableWindowsFileTransfer =>
      '대상 기기에서 독립 파일 전송이 꺼져 있습니다. 해당 Windows 기기의 ‘설정 → 독립 파일 전송’에서 켜세요.';

  @override
  String get encoderMode => '인코더 모드';

  @override
  String get encodingScaleHint =>
      '인코딩할 화면이 한도를 초과하면 비율을 유지해 축소합니다. 모니터의 실제 해상도는 변경되지 않습니다.';

  @override
  String get encodingSizeHint =>
      '한도를 초과하는 영상은 비율을 유지해 축소합니다. 원격 모니터의 해상도는 변경되지 않습니다.';

  @override
  String get encryptedTransport => '암호화 전송';

  @override
  String get encryptionScopeHint => '서버에서 암호화를 요구하면 이 옵션을 꺼도 연결이 암호화됩니다.';

  @override
  String get engineIsnTReady => '엔진 준비 안 됨';

  @override
  String get enter065535 => '0~65535 범위로 입력하세요';

  @override
  String get enter6DigitCode => '6자리 숫자 인증 코드를 입력하세요.';

  @override
  String get enterAFolderOrApplicationPathExeApp => '폴더 또는 앱 경로 입력(.exe, .app)';

  @override
  String get enterANameAValidHostAndPorts =>
      '이름, 유효한 대상 주소와 1~65535 범위의 포트를 입력하세요.';

  @override
  String get enterAValidEmailAddress => '올바른 이메일 주소를 입력하세요';

  @override
  String get enterAnAbsoluteLocalFolderPath => '로컬 폴더의 절대 경로를 입력하세요';

  @override
  String get enterAnotherDeviceS9DigitId => '다른 기기의 9자리 기기 ID를 입력하세요';

  @override
  String get enterAtLeast8Characters => '비밀번호를 8자 이상 입력하세요';

  @override
  String get enterDeviceId => '기기 ID를 입력하세요';

  @override
  String get enterEmailAddress => '이메일 주소를 입력하세요';

  @override
  String enterFpsRange(Object min, Object max) {
    return '$min~$max FPS 범위로 입력하세요';
  }

  @override
  String get enterLoginKeyStartingWithOsmk => 'osmk_로 시작하는 로그인 키 입력';

  @override
  String get enterPassword => '비밀번호를 입력하세요';

  @override
  String enterRangeFromOne(Object max) {
    return '1~$max 범위로 입력하세요';
  }

  @override
  String get enterRecoveryEmail => '복구 이메일을 입력하세요';

  @override
  String get enterText => '텍스트 입력';

  @override
  String get enterTextLabel => '텍스트 입력…';

  @override
  String get enterThe6DigitEmailCode => '6자리 이메일 인증 코드를 입력하세요.';

  @override
  String get enterTheCodeFromYourAuthenticator => '인증 앱에 표시된 코드를 입력하세요';

  @override
  String get enterYourLoginKey => '로그인 키를 입력하세요.';

  @override
  String get escReleasesTheMouse => 'Esc로 마우스 잠금 해제';

  @override
  String get establishingADirectConnection => '직접 연결 설정 중';

  @override
  String get exitFullscreen => '전체 화면 종료';

  @override
  String get exitPrivacyModeShortcut =>
      '이 Mac에서 ⌃⌥⇧P를 누르면 프라이버시 화면을 종료하고 연결을 끊습니다.';

  @override
  String get extendThisScreen => '이 기기의 확장 화면으로 사용';

  @override
  String get extendedDisplay => '확장 모니터';

  @override
  String get extendedDisplayChange => '변경';

  @override
  String get extendedDisplaySameAccount =>
      '무선 확장 모니터는 같은 계정의 기기에서만 사용할 수 있습니다.';

  @override
  String get externalQr => ' - 외부 스캔';

  @override
  String get failedToInitializeTheTransport => '네트워크 전송 초기화 실패';

  @override
  String get failedToInitializeTheVideoCanvas => '원격 화면을 표시할 수 없습니다. 다시 연결하세요.';

  @override
  String get failedToStartTheDecoder => '디코딩 세션 시작 실패';

  @override
  String get fileAccess => '파일 접근';

  @override
  String get fileAccessRevoked => '파일 전송 권한이 취소되었습니다';

  @override
  String get fileAlreadyExistsChooseAnotherLocalFolder =>
      '이 기기에 같은 이름의 파일이 있습니다. 다른 폴더를 선택하세요.';

  @override
  String get fileChangedBeforeTransfer => '전송 전에 파일이 변경되었습니다';

  @override
  String get fileChannelConnected => '파일 채널 연결됨';

  @override
  String get fileChannelDisconnected => '파일 채널 연결 끊김';

  @override
  String get fileDirectConnectionFailed =>
      'P2P 직접 연결을 설정할 수 없습니다. 파일 전송은 P2P만 지원합니다.';

  @override
  String get fileOperationTimedOut => '파일 작업 대기 시간 초과';

  @override
  String get fileProviderSettingsHint =>
      '‘로그인 항목 및 확장 프로그램’에서 Osmium 파일 제공자를 켜면 Finder에서 전송 진행률을 볼 수 있습니다.';

  @override
  String get fileReadyToPaste => '파일 붙여넣기 준비 완료';

  @override
  String get fileSaveConflict => '대상 파일이 이미 있거나 디스크를 사용할 수 없어 저장하지 못했습니다';

  @override
  String get fileTooLarge => '파일이 너무 큼';

  @override
  String get fileTransfer => '파일 전송';

  @override
  String get fileTransferComplete => '파일 전송 완료';

  @override
  String get fileTransferDisconnected => '파일 전송 연결 끊김';

  @override
  String get fileTransferFailed => '파일 전송 실패';

  @override
  String fileTransferTitle(Object device) {
    return '파일 전송 - $device';
  }

  @override
  String get fixedCodeLengthHint => '고정 보안 코드는 4자 이상이어야 합니다.';

  @override
  String get fixedFrameRate => '고정 프레임 속도로 전송';

  @override
  String get fixedSecurityCode => '고정 보안 코드 사용';

  @override
  String get fixedSecurityCodeLabel => '고정 보안 코드';

  @override
  String get folderPath => '폴더 경로';

  @override
  String get folderUnavailable => '폴더 사용 불가';

  @override
  String get frameRateLimit => '프레임 속도 한도';

  @override
  String get fullControl => '키보드 및 마우스 제어 가능';

  @override
  String get fullscreen => '전체 화면';

  @override
  String get fullscreenLabel => '전체 화면 보기';

  @override
  String gamepadBindingAssigned(Object button, Object target) {
    return '[$button]에 $target 할당 완료';
  }

  @override
  String gamepadBindingCleared(Object button) {
    return '[$button] 할당을 해제했습니다';
  }

  @override
  String gamepadListening(Object button) {
    return '[$button] 입력 대기 중 - 실제 게임패드의 버튼을 누르거나 스틱을 움직이세요...';
  }

  @override
  String get gamepadMapper => '게임패드 매핑';

  @override
  String get gamepadTestHint => '게임패드 그림에서 버튼이나 스틱을 클릭해 매핑을 변경하세요.';

  @override
  String get general => '일반';

  @override
  String get generate => '무작위 생성';

  @override
  String get generatedMapping => '매핑 미리 보기';

  @override
  String get grantAccess => '권한 허용하기';

  @override
  String get grantFileAccess => '파일 접근 허용';

  @override
  String get grantMicrophoneAccess => '마이크 권한을 허용하세요.';

  @override
  String get granted => '승인됨';

  @override
  String get guide => 'Guide 홈 버튼';

  @override
  String get hardwareEncoderUnavailable =>
      '호스트에서 하드웨어 인코딩을 사용할 수 없습니다. 자동 인코딩을 선택하거나 그래픽 드라이버를 확인하세요.';

  @override
  String get hardwareEncoding => '하드웨어 인코딩';

  @override
  String get hdrStreaming => 'HDR 스트리밍';

  @override
  String get hdrStreamingHint => '호스트에서 HDR을 켜면 10비트 PQ 스트리밍과 자동 톤 매핑을 사용합니다.';

  @override
  String get hideCode => '인증 코드 숨기기';

  @override
  String get hidePerformanceStats => '성능 통계 숨기기';

  @override
  String get holdStartForGamepadMouse => 'Start 버튼을 길게 눌러 게임패드 마우스 켜기';

  @override
  String hostCodecUnsupported(Object codec) {
    return '호스트에서 현재 $codec 인코딩 모드를 지원하지 않습니다';
  }

  @override
  String get hostControllerOnly => '호스트 → 제어 기기만';

  @override
  String get hostDirectVideoUdpPacketSize => '호스트 직접 연결 비디오 UDP 패킷 크기';

  @override
  String hostEncoderInitFailed(Object codec) {
    return '호스트 $codec 비디오 인코더 초기화 실패';
  }

  @override
  String get hostEncoderStopped => '호스트 비디오 인코더가 응답하지 않아 연결을 종료했습니다. 다시 연결하세요.';

  @override
  String hostEncoderUnavailable(Object codec) {
    return '호스트가 $codec 하드웨어 인코딩을 지원하지 않거나 시작할 수 없습니다. 코덱을 변경하거나 자동 인코딩을 선택하세요.';
  }

  @override
  String get hostEncryptionMismatch =>
      '암호화 전송 설정이 다릅니다. 두 기기 모두에서 켜거나 모두에서 끄세요.';

  @override
  String get hostEndedTheSession => '호스트가 연결을 끊었습니다';

  @override
  String get hostEngineUnavailable => '호스트 엔진을 사용할 수 없습니다.';

  @override
  String get hostPermissionsExpired => '호스트 권한이 만료되었습니다. ‘원격 연결 허용’을 누르세요.';

  @override
  String get hostScreenCaptureInitializationFailed => '호스트 화면 캡처를 초기화하지 못했습니다';

  @override
  String get hostTimedOut => '호스트 응답 시간 초과';

  @override
  String get hostTransferPermissionHint =>
      '대상 기기에서 독립 파일 전송이 꺼져 있습니다. 해당 기기 설정에서 권한을 확인하세요.';

  @override
  String get hostVideoEncoderInitializationFailed => '호스트 비디오 인코더 초기화 실패';

  @override
  String get hostVirtualAudioDriverIsUnavailable =>
      '호스트의 가상 오디오 드라이버가 준비되지 않아 켤 수 없습니다';

  @override
  String get hostingRequiresMacos123OrLater =>
      '이 Mac에서 원격 제어를 받으려면 macOS 12.3 이상이 필요합니다.';

  @override
  String get imagesMustBe20MbOrSmaller => '이미지는 20MB 이하여야 합니다';

  @override
  String get inProgress => '진행 중';

  @override
  String get inReview => '심사 중';

  @override
  String get inUse => '제어받는 중';

  @override
  String get incoming => '제어받음';

  @override
  String get incomingConnectionAlerts => '원격 접속 알림';

  @override
  String incomingConnectionPrompt(
    Object device,
    Object deviceId,
    Object action,
    Object ip,
  ) {
    return '‘$device’ - $deviceId 기기에서 ‘$action’ 작업을 요청했습니다.\n요청 IP: $ip\n\n연결을 허용할까요?';
  }

  @override
  String get incomingRemoteControlRequest => '원격 제어 요청';

  @override
  String get incompatibleRemoteVersions =>
      '두 기기의 Osmium 버전이 호환되지 않습니다. 양쪽에서 Osmium을 업데이트한 후 다시 시도하세요.';

  @override
  String get incorrect2FaCodePleaseTryAgain =>
      '일회용 인증 코드가 올바르지 않습니다. 다시 시도하세요.';

  @override
  String get incorrectAccessCode => '원격 제어 코드가 올바르지 않아 상대방이 접속을 거부했습니다.';

  @override
  String get incorrectCode => '인증 코드가 올바르지 않습니다';

  @override
  String get incorrectEmailOrPassword => '이메일 주소 또는 비밀번호가 올바르지 않습니다';

  @override
  String get inputControlNotAllowed => '대상 기기에서 아직 키보드와 마우스 제어를 허용하지 않았습니다';

  @override
  String get interfaceLanguage => '표시 언어';

  @override
  String get invalidAccessCode => '접속 코드가 유효하지 않습니다';

  @override
  String get invalidAuthorizationSession => '유효하지 않은 승인 세션';

  @override
  String get invalidDeviceId => '대상 기기 식별 코드가 유효하지 않습니다';

  @override
  String get invalidOrRevokedLoginKey => '로그인 키가 유효하지 않거나 삭제되었습니다';

  @override
  String get invalidQrSession => '유효하지 않은 스캔 세션';

  @override
  String get invalidResumeRequest => '유효하지 않은 이어받기 요청';

  @override
  String get invalidServerAddress => '유효한 서버 주소를 입력하세요. 비워 두면 기본 공식 서버를 사용합니다.';

  @override
  String get invalidSessionOrAccessDenied => '로그인이 유효하지 않거나 기기를 조작할 권한이 없습니다';

  @override
  String get invalidSignInQrCode => '로그인 QR 코드가 없거나 유효하지 않습니다';

  @override
  String invertedAxis(Object axis) {
    return '$axis(역방향)';
  }

  @override
  String get inviting => '초대 중…';

  @override
  String itemCount(Object count) {
    return '항목 $count개';
  }

  @override
  String get keyGenerationFailed => '키 생성 실패';

  @override
  String get keyNegotiationFailed => '키 협상 실패';

  @override
  String get keyboardAndMouse => '키보드 및 마우스 제어';

  @override
  String get keyboardMousePermissionHint => '시스템 팝업에서 키보드와 마우스 제어를 모두 허용하세요.';

  @override
  String get lanAddress => 'PC의 로컬 IPv4 주소';

  @override
  String get lanAllow => '코드 일치, 페어링 허용';

  @override
  String get lanAllowControl => '로컬 네트워크 기기가 이 기기를 제어하도록 허용';

  @override
  String get lanAuthorized => '허용된 제어 기기';

  @override
  String get lanBusy => '기기가 사용 중입니다. 잠시 후 다시 시도하세요.';

  @override
  String get lanPairingRateLimited => '페어링 요청이 너무 많습니다. 잠시 후 다시 시도하세요.';

  @override
  String get lanInvalidPairingCode =>
      '페어링 QR 코드가 만료되었습니다. PC 화면에 표시된 QR 코드를 다시 스캔하세요.';

  @override
  String get lanConnected => '로컬 네트워크 연결됨';

  @override
  String get lanConnecting => '로컬 네트워크 직접 연결 중';

  @override
  String get lanControlHint =>
      '켜면 주변 기기에서 페어링을 요청할 수 있습니다. 페어링 코드를 확인하고 허용해야 연결됩니다.';

  @override
  String get lanDenied => '페어링 또는 연결을 취소했습니다.';

  @override
  String get lanDirectHint => '검색되지 않았습니다. 직접 연결을 시도할 수 있습니다.';

  @override
  String get lanDisconnected => '로컬 네트워크 연결이 끊겼습니다';

  @override
  String get lanEnableHostFirst => '먼저 이 기기의 원격 제어를 켜고 시스템 권한을 허용하세요.';

  @override
  String get lanForgetHint => '다음에 연결하려면 다시 페어링해야 합니다.';

  @override
  String get lanFull => '페어링 목록이 가득 찼습니다. 사용하지 않는 기기를 삭제하세요.';

  @override
  String get lanHostOnly => '이 기기 제어만 허용';

  @override
  String get lanShowPairingQr => '휴대폰 QR 코드 페어링';

  @override
  String get lanHidePairingQr => 'QR 코드 접기';

  @override
  String get lanPairingQrHint =>
      '같은 로컬 네트워크의 휴대폰에서 Osmium 스캐너를 여세요. 스캔하는 즉시 페어링을 허용하므로 신뢰하는 기기에만 보여 주세요. QR 코드는 1분마다 갱신되며 한 번 사용하거나 접으면 무효화됩니다.';

  @override
  String get lanPairingQrNoNetwork =>
      '사용 가능한 로컬 IPv4 주소가 없습니다. 로컬 네트워크에 연결하세요.';

  @override
  String get lanIdentityMismatch => '기기 인증서가 일치하지 않습니다. 상대 기기의 신원을 확인하세요.';

  @override
  String get lanIncoming => '로컬 네트워크 페어링 요청';

  @override
  String get lanIncomingHint =>
      '페어링하면 이 기기에서 로컬 네트워크를 통해 내 컴퓨터에 접근할 수 있습니다. 제어 기기에 같은 페어링 코드가 표시될 때만 허용하세요.';

  @override
  String get lanInvalidAddress =>
      '같은 로컬 네트워크의 IPv4 주소와 1024~65535 범위의 포트를 사용하세요.';

  @override
  String get lanMedia => '로컬 네트워크에서 암호화 스트리밍을 시작할 수 없습니다.';

  @override
  String get lanNearbyAndPaired => '주변 및 페어링된 PC';

  @override
  String get lanNoPeers =>
      'PC를 찾지 못했습니다. 상대 PC에서 로컬 네트워크 제어를 켜거나 로컬 네트워크 주소를 직접 입력하세요.';

  @override
  String get lanNotPaired => '페어링 안 됨';

  @override
  String get lanPair => '페어링';

  @override
  String get lanPairClosed => '구버전 호스트 PC에서 새 기기 페어링을 허용하거나 클라이언트를 업데이트하세요.';

  @override
  String get lanPort => '포트';

  @override
  String get lanProbe => '탐색';

  @override
  String get lanReject => '페어링 해제';

  @override
  String get lanRevoke => '권한 취소';

  @override
  String get lanRevoked => '기기에 권한이 없습니다. 기존 페어링을 해제한 후 다시 페어링하세요.';

  @override
  String get lanSaved => '페어링됨';

  @override
  String get lanScanning => '탐색 중';

  @override
  String get lanSearch => '다시 탐색';

  @override
  String get lanSearchFailed => '검색에 실패했습니다. 로컬 네트워크 권한과 네트워크 연결을 확인하세요.';

  @override
  String get lanStorage => '페어링 정보를 읽거나 저장할 수 없습니다. 시스템 키 저장소를 확인하세요.';

  @override
  String get lanSuccess => '페어링 완료';

  @override
  String get lanTimeout => '로컬 네트워크 요청 시간이 초과되었습니다.';

  @override
  String get lanUnavailable =>
      '연결에 실패했습니다. 로컬 네트워크 권한과 상대방의 로컬 네트워크 설정을 확인하세요.';

  @override
  String get lanVerify => 'PC 페어링 승인 대기 중';

  @override
  String get lanVerifyHint =>
      '원격 PC에서 페어링 코드를 확인한 후 허용하세요. 코드가 일치하지 않으면 취소하세요.';

  @override
  String get lanVerifying => '로컬 네트워크 기기 인증 중';

  @override
  String get lanWaiting => '페어링한 기기가 로컬 네트워크에 다시 접속하기를 기다리는 중…';

  @override
  String get languageName => '한국어';

  @override
  String get languageSystem => '시스템 설정 따르기';

  @override
  String largeFolderLimit(Object count) {
    return '폴더가 커서 최대 $count개 항목만 표시합니다';
  }

  @override
  String get lastActiveTime => '최근 활동 시간';

  @override
  String get lastLoginIp => '최근 로그인 IP';

  @override
  String get launchAtStartup => '부팅 시 자동 실행';

  @override
  String get launchAtStartupDescription => '시스템 로그인 후 Osmium을 자동으로 시작합니다.';

  @override
  String get launchExitedEarly => '창이 열리기 전에 프로그램이 종료되었습니다.';

  @override
  String get launchLocally => '이 PC에서 바로 실행';

  @override
  String get launchRemoteControl => '실행 후 원격 제어';

  @override
  String get launchTargetNotFound => '대상 폴더에서 유효한 실행 파일을 찾을 수 없습니다';

  @override
  String get launchVerifying => '대상 기기의 온라인 상태, 권한 및 프로그램 폴더 확인 중…';

  @override
  String get launchWaitingForWindow =>
      '확인을 마쳤습니다. 프로그램을 실행하고 창이 앞으로 나오기를 기다리는 중…';

  @override
  String get launchWindowTimeout =>
      '프로그램 창이 제한 시간 내에 앞으로 나오지 않았습니다. 대상 PC의 상태를 확인하세요.';

  @override
  String launchingApp(Object app) {
    return '$app 실행 중';
  }

  @override
  String get layoutExchangeMore => '다음 페이지';

  @override
  String get layoutExchangePrevious => '이전 페이지';

  @override
  String get layoutIconRejectedBody =>
      '제출한 키 배치 아이콘이 심사를 통과하지 못해 변경 사항이 게시되지 않았습니다. 게시 기록에서 커뮤니티 규칙에 맞는 아이콘으로 바꿔 다시 제출하세요.';

  @override
  String get layoutIconRejectedTitle => '키 배치 아이콘 반려';

  @override
  String get layoutShareMessageTitle => '새 키 배치 도착';

  @override
  String get layoutShareSender => '공유한 사용자';

  @override
  String get leftBumperLb => 'LB 왼쪽 범퍼';

  @override
  String get leftStickClickL3 => 'L3 왼쪽 스틱 누르기';

  @override
  String get leftStickXAxis => '왼쪽 스틱 X축';

  @override
  String get leftStickYAxis => '왼쪽 스틱 Y축';

  @override
  String get leftTriggerLt => 'LT 왼쪽 트리거';

  @override
  String get light => '밝게';

  @override
  String get limitFrameRateAndBitrate => '프레임 속도 및 비트 전송률 제한';

  @override
  String get link => '연결';

  @override
  String get linkEmail => '이메일 연결';

  @override
  String get linkEmailAndPasswordHint => '먼저 이메일을 연결하고 로그인 비밀번호를 설정하세요.';

  @override
  String get linked => '연결됨';

  @override
  String get linkedAccountsLoadFailed =>
      '외부 계정 연결 상태를 확인할 수 없습니다. 잠시 후 다시 시도하세요.';

  @override
  String get linkingIncomplete => '계정 연결 미완료';

  @override
  String linuxDecoderResolutionLimit(Object width, Object height) {
    return '원본 해상도가 Linux 디코딩 한도를 초과해 $width×$height 스트림을 요청했습니다';
  }

  @override
  String get linuxDisplayRequirements =>
      '현재 데스크톱이 원격 제어를 지원하지 않습니다. X11 또는 원격 제어 포털을 지원하는 Wayland 데스크톱을 사용하세요.';

  @override
  String loadMoreCount(Object count) {
    return '더 불러오기($count개 표시 중)';
  }

  @override
  String get loadingApps => '프로그램 목록 불러오는 중…';

  @override
  String get loadingLinkedAccounts => '외부 계정 연결 상태 확인 중…';

  @override
  String get local => '로컬';

  @override
  String localDeviceLabel(Object device) {
    return '$device(이 기기)';
  }

  @override
  String get localListenerClosed => '로컬 수신 대기를 종료했습니다.';

  @override
  String get localListenerFailed => '로컬 수신 대기에 실패했습니다.';

  @override
  String get localNetworkDevices => '로컬 네트워크 기기';

  @override
  String get localPort => '로컬 포트';

  @override
  String get localPortListenFailed =>
      '로컬 포트에서 수신 대기를 시작할 수 없습니다. 이미 사용 중인지 확인하세요.';

  @override
  String get lock => '잠금';

  @override
  String get lockAccount => '계정 잠그기';

  @override
  String get lockAppWindowWhileControlled => '원격 제어를 받는 동안 앱 창 잠그기';

  @override
  String get lockLabel => '화면 잠금';

  @override
  String get lockMouse => '마우스 잠금';

  @override
  String get lockOnDisconnectHint =>
      '원격 제어 세션이 끝나면 이 기기의 화면을 잠급니다. Osmium에 손쉬운 사용 권한이 필요합니다.';

  @override
  String get lockScreenAfterAnIncomingStreamEnds => '스트리밍 종료 후 자동 화면 잠금';

  @override
  String get locked => '잠김';

  @override
  String get loggedInDevices => '로그인한 기기';

  @override
  String get loginHistoryPastYear => '최근 1년 로그인 기록';

  @override
  String get loginKey => '로그인 키';

  @override
  String get loginPassword => '로그인 비밀번호';

  @override
  String get loginPasswordAlreadySet => '이미 로그인 비밀번호가 설정된 계정입니다';

  @override
  String get manageBlacklist => '차단 목록 관리';

  @override
  String get manageKeys => '키 관리';

  @override
  String get manualOnly => '수동 갱신만';

  @override
  String get mappingPairHint => '‘출력:입력’ 쌍을 쉼표로 구분하세요. 출력은 중복될 수 없습니다.';

  @override
  String get maximumCaptureFrameRate => '최대 캡처 프레임 속도';

  @override
  String get maximumCaptureResolution => '최대 캡처 해상도';

  @override
  String get maximumLimitOf10LoginKeysReached => '로그인 키가 한도에 도달했습니다(최대 10개)';

  @override
  String get maximumQuickLaunchAppLimitReached100Apps =>
      '빠른 시작 프로그램 수가 한도에 도달했습니다(최대 100개)';

  @override
  String get maximumVideoBitrate => '최대 비디오 비트 전송률';

  @override
  String get menuStart => 'Menu 메뉴 버튼';

  @override
  String get messageCenter => '메시지 센터';

  @override
  String get messageCenterDelete => '메시지 삭제';

  @override
  String get messageCenterDeleteBody =>
      '클라우드 메시지 센터와 로그인한 모든 기기에서 이 메시지가 삭제되며 복구할 수 없습니다.';

  @override
  String get messageCenterDeleteFailed => '메시지를 삭제하지 못했습니다. 새로고침 후 다시 시도하세요.';

  @override
  String get messageCenterDeleteSignIn => '메시지를 삭제하려면 먼저 로그인하세요.';

  @override
  String get messageCenterDeleteTitle => '이 메시지를 영구 삭제할까요?';

  @override
  String get messageCenterEmpty => '메시지가 없습니다';

  @override
  String get messageCenterLoadFailed => '메시지를 불러오지 못했습니다. 다시 시도하세요.';

  @override
  String get messageCenterMarkAllRead => '모두 읽음으로 표시';

  @override
  String get messageCenterMore => '더 불러오기';

  @override
  String get messageNoEmail => '연결된 이메일 없음';

  @override
  String get microphone => '마이크';

  @override
  String get microphonePassthrough => '마이크 전달';

  @override
  String get min4Characters => '4자 이상';

  @override
  String get missingLoginCredentials => '로그인 자격 증명 없음';

  @override
  String get missingSignInCredentialsPleaseTryAgain =>
      '로그인 자격 증명이 없습니다. 다시 시도하세요.';

  @override
  String get more => '더 보기';

  @override
  String get mouseInput => '마우스 및 조작';

  @override
  String get multiControllerSupport => '게임패드 여러 개 연결 허용';

  @override
  String get muteHostFailed => '호스트에서 음소거를 전환하지 못했습니다. 다시 시도하세요.';

  @override
  String get muteHostSpeakers => '호스트 스피커 음소거';

  @override
  String get muteHostSpeakersOnConnection => '연결 시 호스트 스피커 음소거';

  @override
  String get muteWhenUnfocused => '포커스를 잃으면 음소거';

  @override
  String get muted => '소리 꺼짐';

  @override
  String get mutedLabel => '음소거';

  @override
  String get myDevice => '로컬 기기';

  @override
  String get myDevices => '내 기기';

  @override
  String get name => '이름';

  @override
  String get navigationBack => '이전';

  @override
  String get network => '네트워크';

  @override
  String get networkOsd => '네트워크 모니터링 오버레이';

  @override
  String get networkOsdLarge => '크게';

  @override
  String get networkOsdMedium => '보통';

  @override
  String get networkOsdSize => '네트워크 오버레이 크기';

  @override
  String get networkOsdSmall => '작게';

  @override
  String osdSignalProtocol(String protocol) {
    return '시그널링 $protocol';
  }

  @override
  String osdRelayProtocol(String protocol) {
    return '릴레이 $protocol';
  }

  @override
  String get networkOsdTitle => '네트워크';

  @override
  String osdLossPercent(Object percent) {
    return '패킷 손실 $percent%';
  }

  @override
  String get osdPositionLocked => '오버레이 위치 잠금';

  @override
  String get osdPositionReset => '오버레이 위치 초기화';

  @override
  String get performanceOverlay => '성능 오버레이';

  @override
  String get networkAdapterWakeEnvironment => '네트워크 어댑터 및 깨우기 환경';

  @override
  String networkException(Object error) {
    return '네트워크 연결 실패: $error';
  }

  @override
  String get networkInterrupted => '네트워크 연결이 끊겼습니다';

  @override
  String get networkReconnecting => '네트워크 연결이 끊겼습니다. 다시 연결 중…';

  @override
  String get newLoginKey => '새 로그인 키';

  @override
  String get newPassword => '새 비밀번호';

  @override
  String get newPasswordLabel => '새 비밀번호 설정';

  @override
  String newVersionAvailable(Object version) {
    return '새 버전 $version 있음';
  }

  @override
  String get noAccountFoundForThisEmailAddress => '이 이메일 주소로 등록된 계정이 없습니다';

  @override
  String get noAppsAddedYet => '아직 추가한 프로그램이 없습니다';

  @override
  String get noControllerDetected => '연결된 게임패드 없음';

  @override
  String get noDisplaysAvailable => '확장 화면으로 사용할 수 있는 기기가 없습니다';

  @override
  String get noDownloadLinkAvailable => '현재 사용 가능한 다운로드 링크가 없습니다.';

  @override
  String get noFoldersAvailable => '현재 사용 가능한 폴더가 없습니다.';

  @override
  String get noLoginKeys => '로그인 키 없음';

  @override
  String get noLoginRecordsInThePastYear => '최근 1년간 로그인 기록이 없습니다';

  @override
  String get noRecentConnections => '연결 기록이 없습니다';

  @override
  String get noRecoveryEmailSet => '설정된 복구 이메일이 없습니다';

  @override
  String get noRemoteControlRecordsInThePastYear => '최근 1년간 원격 제어 기록이 없습니다';

  @override
  String get noVideoReceived =>
      '스트리밍 화면을 받지 못했습니다. 네트워크를 확인하거나 비디오 코덱을 변경한 후 다시 시도하세요.';

  @override
  String get notConnectedToSignalingYetTryAgainShortly =>
      '지금은 서버에 연결할 수 없습니다. 잠시 후 다시 시도하세요.';

  @override
  String get notGranted => '권한 없음';

  @override
  String get notLinked => '연결 안 됨';

  @override
  String get notSet => '설정 안 됨';

  @override
  String get notSignedIn => '로그인하지 않음';

  @override
  String get notSignedInLabel => '로그인 안 됨';

  @override
  String noteCharacterLimit(Object max) {
    return '메모 최대 $max자';
  }

  @override
  String get off => '닫기';

  @override
  String get offLabel => '꺼짐';

  @override
  String get offline => '오프라인';

  @override
  String get onStartupAndAfterSessions => '시작할 때와 세션 종료 시마다 갱신';

  @override
  String get onTheMacHostChooseAFolderUnder =>
      '대상 기기에서 독립 파일 전송을 허용하지 않았습니다. 해당 Mac의 ‘캡처 및 보안 → 파일 접근’에서 폴더를 선택하고 독립 파일 전송을 켜세요.';

  @override
  String get online => '온라인';

  @override
  String get onlyRegularFilesCanBeUploaded => '일반 파일만 업로드할 수 있습니다';

  @override
  String get open => '열기';

  @override
  String get openLabel => '들어가기';

  @override
  String get openRemoteAssist => '원격 지원 열기';

  @override
  String get openSystemSettings => '시스템 설정 열기';

  @override
  String get openVerificationPage => '인증 페이지 열기';

  @override
  String get operatingSystem => '운영체제';

  @override
  String get operationFailed => '작업 실패';

  @override
  String get option0ForAuto => '0: 자동';

  @override
  String get option2FaSessionExpiredPleaseSignInAgain =>
      '2단계 인증 시간이 지났습니다. 다시 로그인하세요.';

  @override
  String get option6DigitCode => '일회용 인증 코드';

  @override
  String get option6DigitVerificationCode => '6자리 숫자 인증 코드';

  @override
  String get orContinueWith => '다른 로그인 방법';

  @override
  String get outgoing => '제어함';

  @override
  String get p2PDirect => 'P2P 직접 연결';

  @override
  String get parentFolder => '상위 폴더';

  @override
  String get partialFileExpired => '임시 파일 만료됨';

  @override
  String get partnerDeviceId => '상대방 기기 ID';

  @override
  String get password => '계정 비밀번호';

  @override
  String get passwordLabel => '비밀번호 인증';

  @override
  String get passwordMatchesAccount => '비밀번호는 사용자 이름이나 이메일 주소와 달라야 합니다.';

  @override
  String get passwordMustBeBetween8And128Characters => '비밀번호는 8~128자여야 합니다.';

  @override
  String passwordResetCooldown(Object remaining) {
    return '비밀번호는 24시간에 한 번만 재설정할 수 있습니다. $remaining 후 다시 시도하세요.';
  }

  @override
  String get passwordResetFailed => '비밀번호 재설정 실패';

  @override
  String get passwordResetLimit =>
      '비밀번호는 24시간에 한 번만 재설정할 수 있습니다. 나중에 다시 시도하세요.';

  @override
  String get passwordResetSuccess => '비밀번호를 재설정했습니다. 새 비밀번호로 로그인하세요.';

  @override
  String get passwordsDoNotMatch => '비밀번호가 일치하지 않습니다';

  @override
  String get passwordsDoNotMatchLabel => '비밀번호가 일치하지 않습니다.';

  @override
  String get pasteFilesInFinder => 'Finder 파일 붙여넣기';

  @override
  String get peerResponseTimeout => '호스트 승인 대기 시간 초과';

  @override
  String get permanentlyDeleteAccount => '계정을 영구 삭제할까요?';

  @override
  String get physicalKeyboardShortcutsEnabled => '켜짐';

  @override
  String get pickExecutable => '이 폴더에 실행 파일이 여러 개 있습니다. 실행할 프로그램을 선택하세요.';

  @override
  String get playHostAudio => '호스트 소리 재생';

  @override
  String get playMicrophoneAudioOnHost => '호스트에서 마이크 소리 재생';

  @override
  String get pleaseEnterAValidEmailAddress => '올바른 이메일 주소를 입력하세요.';

  @override
  String get pleaseEnterAValidUsername => '올바른 사용자 이름을 입력하세요.';

  @override
  String get pleaseEnterThe6DigitAuthenticatorCode =>
      '6자리 숫자 일회용 인증 코드를 입력하세요.';

  @override
  String get pleaseLinkAnEmailAddressFirst => '먼저 이메일을 연결하세요';

  @override
  String portAccessPrompt(Object device, Object target) {
    return '‘$device’ 기기에서 이 PC를 통해 $target에 접근하도록 요청했습니다.';
  }

  @override
  String get portEnabled => '사용 중';

  @override
  String get portMapping => '포트 포워딩';

  @override
  String get portMappingRequirements => '포워딩을 켜려면 제어 가능한 암호화 원격 세션이 필요합니다.';

  @override
  String get portMappingUnavailable => '지금은 호스트에서 이 포워딩을 켤 수 없습니다.';

  @override
  String get portMappingUnsupported =>
      '상대 기기가 포트 포워딩을 지원하지 않거나 전송 채널을 사용할 수 없습니다.';

  @override
  String get portPending => '승인 대기 중';

  @override
  String get portRuleAlreadyExists => '이 기기에 해당 로컬 포트를 사용하는 규칙이 이미 있습니다.';

  @override
  String get powerCommandRateLimit => '전원 명령을 너무 자주 보냈습니다. 몇 초 후 다시 시도하세요.';

  @override
  String get powerRestart => '원격으로 다시 시작';

  @override
  String get powerTargetOffline => '대상 PC가 오프라인이어서 종료하거나 다시 시작할 수 없습니다';

  @override
  String get preferredDisplay => '기본 모니터';

  @override
  String get preparingFileTransfer => '파일 전송 준비 중…';

  @override
  String get preparingRemoteConnection => '원격 연결 준비 중…';

  @override
  String get preventSleepWhileStreaming => '스트리밍 중 잠자기 방지';

  @override
  String nativeDisplayResolution(
    Object width,
    Object height,
    Object refreshRate,
  ) {
    return '기본 $width×$height @ ${refreshRate}Hz';
  }

  @override
  String get primary => ' (주)';

  @override
  String get primaryDisplay => '주 모니터';

  @override
  String get privacyScreen => '프라이버시 화면';

  @override
  String get privacyScreenWallpaper => '프라이버시 화면 배경';

  @override
  String get probingForADirectConnection => '직접 연결 경로 탐색 중';

  @override
  String get profileSecurity => '프로필 및 보안';

  @override
  String get profileUpdated => '프로필을 업데이트했습니다';

  @override
  String get qr => ' - 스캔';

  @override
  String get qrCodeExpired => 'QR 코드가 유효하지 않습니다';

  @override
  String get qrCodeExpiredLabel => 'QR 코드가 만료되었습니다. PC에서 새로고침한 후 다시 스캔하세요.';

  @override
  String get qrCodeSignIn => 'QR 코드 로그인';

  @override
  String get qrCodeSignatureCheckFailed => 'QR 코드 서명 검증 실패';

  @override
  String get qrSignInFailedRefreshTheCode =>
      'QR 코드 로그인에 실패했습니다. QR 코드를 새로고침하세요.';

  @override
  String get qrSignInHint =>
      '같은 계정의 휴대폰이나 태블릿에서 Osmium이 열려 있고 기기가 온라인인지 확인하세요.';

  @override
  String get qrSignInLocked => '계정이 잠겨 있어 QR 코드 로그인을 승인할 수 없습니다.';

  @override
  String get quality => '화질';

  @override
  String get quickLaunch => '빠른 시작';

  @override
  String get quickLaunchFailed => '시작하지 못했습니다. 네트워크와 대상 PC의 상태를 확인하고 다시 시도하세요.';

  @override
  String get quickLaunchIsDisabledOnTheTargetComputer =>
      '대상 PC에서 빠른 시작이 꺼져 있습니다';

  @override
  String get quickLaunchNoDevices =>
      '같은 계정의 온라인 PC 중 빠른 시작이 켜진 PC가 없습니다. 위의 프로그램 빠른 시작 허용 옵션이나 다른 PC의 설정에서 켜세요.';

  @override
  String get quickLaunchSignIn => '빠른 시작을 사용하려면 먼저 같은 계정으로 로그인하세요.';

  @override
  String get reEnterPassword => '비밀번호를 다시 입력하세요';

  @override
  String get received => '수신됨';

  @override
  String receivedFilesCount(Object count) {
    return '파일 $count개를 받았습니다';
  }

  @override
  String get receiverFailedToSaveFile => '수신 기기에서 파일을 저장하지 못했습니다';

  @override
  String get recentConnections => '최근 연결';

  @override
  String recommendedBitrate(Object mbps) {
    return '권장 ${mbps}Mbps';
  }

  @override
  String reconnectCooldown(Object seconds) {
    return '시도 횟수가 너무 많습니다. $seconds초 후 다시 시도하세요.';
  }

  @override
  String get reconnectDevice => '기기 다시 연결';

  @override
  String get recoveryEmail => '복구 이메일';

  @override
  String get recoveryEmailChangeLimit => '복구 이메일은 24시간에 한 번만 변경할 수 있습니다';

  @override
  String get recoveryEmailCode => '복구 이메일 인증 코드';

  @override
  String get recoveryEmailMustDifferFromPrimaryEmail =>
      '복구 이메일은 기본 이메일과 달라야 합니다';

  @override
  String recoveryEmailRetry(Object remaining) {
    return '$remaining 후에 복구 이메일을 변경하세요.';
  }

  @override
  String get reduceProbeTrafficHint =>
      '라우터에서 스트림이 자주 끊기거나 버벅일 때 켜면 동시 P2P 탐색 수가 줄어듭니다.';

  @override
  String get refresh => '새로고침';

  @override
  String get refreshCode => '인증 코드 갱신';

  @override
  String get refreshDevicesAfterFailure =>
      '작업에 실패했습니다. 기기 목록을 새로고침한 후 다시 시도하세요.';

  @override
  String get refreshFolder => '폴더 새로고침';

  @override
  String get refreshLabel => 'QR 코드 새로고침';

  @override
  String get refreshRemoteFolderHint => '원격 폴더가 변경되었거나 목록이 유효하지 않습니다. 새로고침하세요.';

  @override
  String get refreshingSignInState => '로그인 상태 갱신 중';

  @override
  String get registerSignIn => '가입 완료 후 로그인';

  @override
  String get relay => '릴레이';

  @override
  String relayQueuePosition(Object position, Object total) {
    return '릴레이 사용량이 한도에 도달했습니다. 총 $total명 중 $position번째로 대기 중입니다.';
  }

  @override
  String get releaseMouse => '마우스 잠금 해제';

  @override
  String get rememberRemoteAccessPermission => '원격 제어 권한 기억';

  @override
  String get remoteAccessUnavailableCheckAgain =>
      '현재 원격 제어를 사용할 수 없습니다. 다시 확인하세요.';

  @override
  String get remoteAssist => '원격 지원';

  @override
  String get remoteClipboardUnchanged => '원격 클립보드에 전송 안 됨';

  @override
  String remoteCommandSent(Object command) {
    return '$command 명령을 보냈습니다';
  }

  @override
  String get remoteControl => '원격 제어';

  @override
  String get remoteControlBlacklist => '원격 제어 차단 목록';

  @override
  String get remoteControlDisabled => '대상 PC에서 원격 제어를 허용하지 않았습니다';

  @override
  String get remoteDevice => '원격 기기';

  @override
  String get remoteDirectoryMissing => '대상 PC에 해당 폴더가 없습니다. 경로를 확인하세요.';

  @override
  String get remoteFileLimitReached => '원격 파일 목록 표시 한도에 도달했습니다';

  @override
  String get remoteHistoryPastYear => '최근 1년 원격 제어 기록';

  @override
  String remotePermissionsRequired(Object count, Object permissions) {
    return '원격 연결 허용(권한 $count개 더 필요 - $permissions)';
  }

  @override
  String get remotePower => '원격 전원 제어';

  @override
  String get remotePowerActionFailed => '원격 전원 작업 실패';

  @override
  String get remotePowerCanTBeAppliedToThisDevice =>
      '현재 기기에 원격 전원 명령을 보낼 수 없습니다';

  @override
  String get remotePowerDisabled => '대상 PC에서 원격 전원 제어를 켜지 않았습니다';

  @override
  String remotePowerFailure(Object reason) {
    return '원격 전원 작업 실패($reason)';
  }

  @override
  String get remotePowerLocked => '계정이 잠겨 있어 원격 전원 제어를 사용할 수 없습니다';

  @override
  String get remotePowerSameAccount => '원격 전원 제어는 같은 계정의 PC에서만 사용할 수 있습니다.';

  @override
  String get remotePowerSignIn => '원격 전원 제어를 사용하려면 먼저 같은 계정으로 로그인하세요.';

  @override
  String get remotePowerUnsupported =>
      '대상 기기가 아직 원격 전원 제어를 지원하지 않거나 네트워크 어댑터 MAC 주소를 받지 못했습니다.';

  @override
  String get remoteUpdate => '원격 업데이트';

  @override
  String get remoteUpdateBusy => '원격 기기가 사용 중입니다. 사용이 끝난 후 다시 시도하세요.';

  @override
  String get remoteUpdateCurrent => '원격 기기가 이미 최신 버전입니다.';

  @override
  String get remoteUpdateFailed => '원격 업데이트를 시작할 수 없습니다. 잠시 후 다시 시도하세요.';

  @override
  String remoteUpdatePrompt(Object device) {
    return '$device에서 업데이트를 확인하고 최신 버전을 설치할까요? 업데이트 중에는 기기가 잠시 오프라인 상태가 됩니다.';
  }

  @override
  String get remoteUpdateStarted => '원격 기기에서 업데이트를 시작했습니다.';

  @override
  String get remoteUpdateUnavailable => '기기가 오프라인이거나 아직 원격 업데이트를 지원하지 않습니다.';

  @override
  String get remoteUpdateUnconfirmed => '기기에서 확인 응답이 없습니다. 잠시 후 기기 상태를 확인하세요.';

  @override
  String get remoteUser => '원격 제어 사용자';

  @override
  String get remoteWakeNotes => '원격으로 PC 켜는 방법';

  @override
  String get removalFailed => '제거 실패';

  @override
  String get remove2Fa => '2FA 해제';

  @override
  String get removeDevice => '기기 삭제';

  @override
  String get removeFromBlocklist => '차단 목록에서 삭제할까요?';

  @override
  String removeItemPrompt(Object name) {
    return '‘$name’ 항목을 제거할까요?';
  }

  @override
  String get removeQuickLaunchApp => '빠른 시작 항목 삭제';

  @override
  String removeQuickLaunchPrompt(Object app) {
    return '$app 항목을 삭제할까요? 대상 PC의 프로그램 파일은 삭제되지 않습니다.';
  }

  @override
  String get removeRecoveryEmail => '복구 이메일을 삭제할까요?';

  @override
  String get rename => '이름 변경';

  @override
  String get renameDevice => '기기 이름 변경';

  @override
  String get renameFailed => '이름 변경 실패';

  @override
  String requestFailure(Object reason) {
    return '요청 실패($reason)';
  }

  @override
  String get requestingCloudRelay => '클라우드 릴레이 요청 중';

  @override
  String get resend => '다시 받기';

  @override
  String get resetPassword => '계정 복구 및 비밀번호 재설정';

  @override
  String get resetPasswordLabel => '비밀번호 재설정 확인';

  @override
  String get resetToBlack => '검은 화면으로 복원';

  @override
  String get resetToStandardControllerLayout => '표준 게임패드의 기본 배치를 복원했습니다';

  @override
  String get resolution => '해상도';

  @override
  String get resolutionLimitHint =>
      'Linux 디코딩 한도를 초과했습니다. 총 픽셀 수를 16,777,216 이하로 줄이세요.';

  @override
  String get restart => '다시 시작';

  @override
  String restartCommandSent(Object device, Object seconds) {
    return '‘$device’에 다시 시작 명령을 보냈습니다. 약 $seconds초 후 PC가 다시 시작됩니다.';
  }

  @override
  String get restore => '복원';

  @override
  String get restoreAccessibilityHint =>
      '현재 자동 잠금을 사용할 수 없습니다. Osmium의 손쉬운 사용 권한을 복원하세요.';

  @override
  String get restoreDefaults => '기본 배치 복원';

  @override
  String get restoreHostSpeakers => '호스트 스피커 음소거 해제';

  @override
  String get restoreTheDefaultLayout => '기본 배치로 복원할까요?';

  @override
  String resumeConnectionTo(Object target) {
    return '이전에 중단된 연결 복구 - $target';
  }

  @override
  String get resumeEnterCode => '원격 제어 코드를 다시 입력하세요.';

  @override
  String get resumeTransferFailed => '이전 전송을 이어갈 수 없습니다';

  @override
  String get reuseHostPermissions => '원격 제어를 다시 켤 때 기존 권한 우선 사용';

  @override
  String get reverseControlPrompt =>
      '현재 이 기기를 제어 중인 기기에는 연결할 수 없습니다. 먼저 해당 세션을 종료하세요.';

  @override
  String get reverseScrollDirection => '마우스 휠 방향 반전';

  @override
  String get revoke => '실행 취소';

  @override
  String get revokeLoginKey => '로그인 키를 취소할까요?';

  @override
  String get rightBumperRb => 'RB 오른쪽 범퍼';

  @override
  String get rightStickClickR3 => 'R3 오른쪽 스틱 누르기';

  @override
  String get rightStickXAxis => '오른쪽 스틱 X축';

  @override
  String get rightStickYAxis => '오른쪽 스틱 Y축';

  @override
  String get rightTriggerRt => 'RT 오른쪽 트리거';

  @override
  String get sameAccount => '같은 계정';

  @override
  String get sameAccountControlOnly => '같은 계정으로 로그인한 기기에서만 대상 PC를 조작할 수 있습니다';

  @override
  String get saveLoginKey => '로그인 키 저장';

  @override
  String get scanWithOsmiumMobileApp => '휴대폰의 Osmium 앱에서 코드를 스캔하세요.';

  @override
  String get scannedCompleteVerificationOnPhone =>
      '스캔했습니다. 휴대폰에서 보안 인증을 완료하세요.';

  @override
  String get screenCaptureTimedOut => '화면 캡처 시간이 초과되었습니다.';

  @override
  String get screenLockFailed =>
      '화면을 자동으로 잠그지 못했습니다. Osmium의 손쉬운 사용 권한을 확인하세요.';

  @override
  String get screenLocked => '화면 잠김';

  @override
  String get screenRecording => '화면 기록';

  @override
  String get screenRecordingPermissionHint =>
      '먼저 시스템 설정에서 Osmium에 화면 기록 권한을 허용하세요.';

  @override
  String get screenRecordingSettingsHint =>
      '현재 Osmium 사본에 화면 기록 권한이 없습니다. 이미 ‘화면 및 시스템 오디오 녹음’을 켰다면 완전히 종료한 후 다시 열거나 권한 도움말을 확인하세요.';

  @override
  String get screenSharing => '화면 공유';

  @override
  String get screenSharingCancelled =>
      '화면 공유 승인이 취소되었습니다. ‘원격 연결 허용’을 눌러 다시 요청할 수 있습니다.';

  @override
  String get screenSharingFailed =>
      '화면을 공유할 수 없습니다. 모니터 연결과 화면 기록 및 손쉬운 사용 권한을 확인하세요.';

  @override
  String get screenSharingStopped =>
      '화면 공유가 중단되었습니다. 권한을 확인하거나 ‘원격 제어 허용’을 다시 켜세요.';

  @override
  String screenSharingWith(Object controller) {
    return '화면 공유 중 - $controller';
  }

  @override
  String get secureAccountHint =>
      '‘내 정보’에서 이메일을 연결하고 로그인 비밀번호를 설정하면 원격 전원 제어를 사용할 수 있습니다.';

  @override
  String get securityCheckCancelled => '자동 입력 방지 인증 취소됨';

  @override
  String get securityVerification => '보안 인증';

  @override
  String get selectPc => 'PC 선택';

  @override
  String get sendClipboard => '클립보드 전송';

  @override
  String get sendCodeAndContinue => '인증 코드 받고 계속';

  @override
  String get sendFile => '파일 보내기';

  @override
  String get sendInvite => '초대 보내기';

  @override
  String get sent => '전송됨';

  @override
  String get sentToRemoteClipboard => '원격 클립보드에 보냈습니다';

  @override
  String get serverUnreachableTitle => '서버에 연결할 수 없습니다';

  @override
  String get serviceTemporarilyUnavailable =>
      '서비스를 일시적으로 사용할 수 없습니다. 잠시 후 다시 시도하세요.';

  @override
  String get sessionAccount => '로그인 및 계정';

  @override
  String get sessionActionsPaused => '이 기기가 제어를 받고 있어 원격 작업을 일시 중지했습니다';

  @override
  String sessionConnected(Object device) {
    return '연결됨 - $device';
  }

  @override
  String get sessionEncryptionMismatch =>
      '암호화 설정이 다릅니다. 호스트와 제어 기기 모두에서 암호화 전송을 켜거나 모두에서 끄세요.';

  @override
  String get sessionEnded => '세션 종료됨';

  @override
  String get sessionExpiredPleaseSignInAgain => '로그인이 만료되었습니다. 다시 로그인하세요.';

  @override
  String get sessionExpiredPleaseTryAgain => '인증이 만료되었습니다. 다시 시도하세요.';

  @override
  String get sessionLoadFailed =>
      '원격 제어 창에서 연결 정보를 가져오지 못했습니다. 창을 닫고 다시 연결하세요.';

  @override
  String get sessionNoLongerActive =>
      '원격 제어가 종료되었거나 제어 사용자가 변경되었습니다. 현재 세션을 확인하세요.';

  @override
  String get sessionResponseTimeout => '작업 결과를 받지 못했습니다. 현재 세션 상태를 확인하세요.';

  @override
  String get sessionStartUnavailable => '지금은 이 기기에서 원격 제어를 시작할 수 없습니다';

  @override
  String get sessionWindowAlreadyOpen => '이 기기의 원격 제어 창이 이미 열려 있습니다';

  @override
  String get setEmail => '이메일 설정';

  @override
  String get setPassword => '비밀번호 설정';

  @override
  String get setRecoveryEmail => '복구 이메일 설정';

  @override
  String get setUpTwoStepVerification => '2단계 인증 설정';

  @override
  String get settings => '설정';

  @override
  String shareDeviceCredentials(Object deviceId, Object accessCode) {
    return 'Osmium 기기 ID: $deviceId | 원격 제어 코드: $accessCode';
  }

  @override
  String get sharedFoldersHint =>
      '같은 계정의 기기에서 시스템 권한에 따라 파일을 탐색하고 업로드하거나 다운로드할 수 있습니다. 직접 켜면 원격 제어를 꺼도 파일을 전송할 수 있습니다. 이 옵션을 끄면 기존 독립 파일 연결이 끊기고 새 연결이 차단됩니다.';

  @override
  String sharedLayoutDescription(Object layout) {
    return '상대방이 ‘$layout’ 키 배치를 공유했습니다.';
  }

  @override
  String get sharingThisPc => '이 기기가 원격 제어를 받고 있습니다';

  @override
  String get showCode => '인증 코드 표시';

  @override
  String get showMenuBarIcon => '메뉴 막대에 아이콘 표시';

  @override
  String get showNotificationOnConnection => '연결 시 시스템 알림 표시';

  @override
  String get showPerformanceHudByDefault => '기본적으로 성능 모니터 오버레이 표시';

  @override
  String get showPerformanceStats => '성능 통계 표시';

  @override
  String get showSameAccountDevicesInSidebar => '사이드바에 같은 계정의 기기 표시';

  @override
  String showSidebarItem(Object item) {
    return '$item 사이드바 표시';
  }

  @override
  String get showThisDeviceInSidebar => '사이드바에 이 기기 표시';

  @override
  String get shutDown => '시스템 종료';

  @override
  String get shutDownLabel => '원격 종료';

  @override
  String shutdownCommandSent(Object device, Object seconds) {
    return '‘$device’에 종료 명령을 보냈습니다. 약 $seconds초 후 PC가 종료됩니다.';
  }

  @override
  String get sidebar => '사이드바 표시';

  @override
  String get signIn => '로그인하러 가기';

  @override
  String get signInCancelled => '이번 QR 코드 로그인을 취소했습니다';

  @override
  String get signInFailed => '로그인 실패';

  @override
  String get signInLabel => '기존 계정으로 로그인';

  @override
  String get signInMethodAlreadyLinked => '현재 계정에 이미 연결된 서비스입니다';

  @override
  String get signInMethodUnavailable =>
      '현재 이 로그인 방식을 사용할 수 없습니다. 나중에 다시 시도하거나 이메일로 로그인하세요.';

  @override
  String get signInNow => '로그인';

  @override
  String get signInRequired => '먼저 계정에 로그인하세요.';

  @override
  String get signInToInitiateRemoteControl => '원격 제어를 시작하려면 먼저 로그인하세요.';

  @override
  String get signInToTheSameAccountToEnable => '먼저 같은 계정으로 로그인한 후 파일 전송을 켜세요.';

  @override
  String get signInToTheSameAccountToUse =>
      '무선 확장 모니터를 사용하려면 같은 계정으로 로그인해야 합니다';

  @override
  String get signInToUseWirelessDisplays => '무선 확장 모니터를 사용하려면 먼저 로그인하세요.';

  @override
  String get signInToYourOsmiumAccountFirst => '먼저 Osmium 계정에 로그인하세요';

  @override
  String get signInWasNotCompletedPleaseTryAgain =>
      '로그인 승인이 완료되지 않았습니다. 다시 시도하세요.';

  @override
  String get signInWithLoginKey => '로그인 키로 로그인';

  @override
  String get signInWithTheSameAccountOnMobile =>
      '30일 이내에 같은 계정으로 휴대폰의 ‘내 정보 - 키 배치 공방 - 받은편지함’ 또는 Windows의 ‘키 배치 템플릿 - 템플릿 관리 - 받은편지함’을 여세요. 키를 확인한 후 ‘수신 확인’을 누르세요.';

  @override
  String get signOut => '로그아웃';

  @override
  String get signOutLabel => '기기에서 로그아웃';

  @override
  String get signOutOfThisAccount => '현재 계정에서 로그아웃할까요?';

  @override
  String signOutPrompt(Object account) {
    return '‘$account’에서 로그아웃할까요?';
  }

  @override
  String get signalingDisconnectedPleaseTryAgain => '서버 연결이 끊겼습니다. 다시 시도하세요.';

  @override
  String get signalingIsnTAvailableTryAgainShortly =>
      '지금은 서버에 연결할 수 없습니다. 잠시 후 다시 시도하세요.';

  @override
  String get signalingServer => '시그널링 서버';

  @override
  String get signalingServerDisconnected => '서버 연결 안 됨';

  @override
  String get signalingUnavailable => '서버에 연결할 수 없습니다. 네트워크를 확인하고 다시 시도하세요.';

  @override
  String get signalingUnavailableTryAgain => '서버에 연결할 수 없습니다. 다시 시도하세요.';

  @override
  String get signedInAccountDevices => '같은 계정으로 로그인한 기기';

  @override
  String get signingIn => '로그인 중…';

  @override
  String get softwareEncoding => '소프트웨어 인코딩';

  @override
  String get softwareUpdate => '소프트웨어 업데이트';

  @override
  String get sourceFileChanged => '원본 파일이 변경되었습니다';

  @override
  String get sourceFileChangedRefreshAndTryAgain =>
      '원본 파일이 변경되었습니다. 새로고침 후 다시 시도하세요.';

  @override
  String get standaloneFileTransfer => '독립 파일 전송';

  @override
  String get standaloneTransfersRequireTheSameAccount =>
      '독립 파일 전송은 같은 계정의 기기에서만 지원됩니다.';

  @override
  String get standardMode => '표준';

  @override
  String startFolder(Object path) {
    return '시작 폴더: $path';
  }

  @override
  String get startRemoteAssist => '원격 지원 시작';

  @override
  String get startRemoteControl => '원격 제어 시작';

  @override
  String get startViewing => '보기 시작';

  @override
  String get startingHardwareLowLatencyDecoding => '저지연 하드웨어 디코딩 시작 중';

  @override
  String get startingVideoDecoder => '비디오 디코딩 시작 중';

  @override
  String stepProgress(Object current, Object total) {
    return '$current / $total단계';
  }

  @override
  String get streamAuthenticationFailed => '스트리밍 인증 실패';

  @override
  String streamStats(Object lossPercent, Object decodeMillis) {
    return '패킷 손실 $lossPercent%  -  디코딩 ${decodeMillis}ms';
  }

  @override
  String get streamSystemAudio => '시스템 소리 전송';

  @override
  String get streamWindowMode => '스트리밍 창 모드';

  @override
  String get stunPort => 'STUN 포트';

  @override
  String get swapABAndXYFaceButtons => '게임패드 A/B 및 X/Y 버튼 맞바꾸기';

  @override
  String get smartMouseMode => '스마트 마우스';

  @override
  String get swapMouseButtons => '마우스 좌우 버튼 바꾸기';

  @override
  String switchingDisplay(Object display) {
    return '모니터 $display 전환 중';
  }

  @override
  String get syncThisClipboard => '로컬 클립보드 동기화 허용';

  @override
  String get syncingClipboard => '클립보드 동기화 중';

  @override
  String get systemScreenPickerHint => '시스템 팝업에서 공유할 화면을 선택하세요.';

  @override
  String get systemService => '무인 접속 시스템 서비스';

  @override
  String get systemServiceActionFailed => '시스템 서비스 업데이트 실패';

  @override
  String get systemServiceActive => '설치됨';

  @override
  String get systemServiceCredentialHint =>
      '부팅 후 로그인 전에 연결하려면 계정에 로그인하거나 고정 보안 코드를 켜세요.';

  @override
  String get systemServiceDescription =>
      '부팅하거나 로그아웃한 후에도 Osmium이 백그라운드에서 실행되어 macOS 로그인 화면에 원격으로 연결할 수 있습니다. FileVault가 켜져 있으면 먼저 디스크 잠금을 해제하세요.';

  @override
  String get systemServiceInactive => '설치 안 됨';

  @override
  String get systemServiceInstall => '설치';

  @override
  String get systemServiceInstalledToast => '시스템 서비스 설치됨';

  @override
  String get systemServiceMoveToApplications =>
      '먼저 Osmium을 ‘응용 프로그램’ 폴더로 이동하세요.';

  @override
  String get systemServiceNeedsRepair => '복구 필요';

  @override
  String get systemServiceNeedsRepairHint => '서비스 경로가 현재 앱과 달라 복구가 필요합니다';

  @override
  String get systemServiceReinstall => '다시 설치';

  @override
  String get systemServiceRepair => '복구';

  @override
  String get systemServiceUninstall => '제거';

  @override
  String get systemServiceUninstallMessage =>
      '제거하면 부팅 후 macOS에 로그인하기 전에는 이 Mac에 원격으로 연결할 수 없습니다';

  @override
  String get systemServiceUninstallTitle => '시스템 서비스를 제거할까요?';

  @override
  String get systemServiceUninstalledToast => '시스템 서비스를 제거했습니다';

  @override
  String get systemSettings => '시스템 설정';

  @override
  String get targetAddress => '대상 주소';

  @override
  String get targetAlreadyControlled => '다른 기기에서 대상 기기를 원격 제어하고 있습니다';

  @override
  String get targetComputerDoesNotBelongToYourAccount =>
      '대상 기기가 현재 계정에 속하지 않아 작업할 수 없습니다.';

  @override
  String get targetComputerIsCurrentlyOffline =>
      '대상 PC가 오프라인이어서 프로그램을 확인하고 실행할 수 없습니다.';

  @override
  String get targetConnectionTimeout => '연결 시간이 초과되었습니다. 대상 기기가 온라인인지 확인하세요.';

  @override
  String get targetDeviceHasDisabledRemoteControl => '대상 기기에서 원격 제어 허용을 껐습니다';

  @override
  String get targetOffline => '대상 기기가 오프라인 상태가 되었습니다';

  @override
  String get targetPort => '대상 포트';

  @override
  String get targetSessionBusy => '대상 PC에서 다른 원격 세션이 진행 중입니다. 잠시 후 다시 시도하세요.';

  @override
  String get taskManager => '작업 관리자';

  @override
  String get temporaryCode => '임시 인증 코드로 바로 연결';

  @override
  String get temporaryCodeRefreshPolicy => '임시 코드 갱신 방식';

  @override
  String terminalAccessPrompt(Object device) {
    return '기기 $device에서 이 기기의 터미널을 열도록 요청했습니다. 허용하면 상대방이 이 기기 사용자의 권한으로 명령을 실행할 수 있습니다.';
  }

  @override
  String get theAccountIsLockedUnlockItFirst => '계정이 잠겨 있습니다. 먼저 잠금을 해제하세요.';

  @override
  String get theCodeExpiredRequestANewOne => '인증 코드가 만료되었습니다. 새 코드를 받으세요.';

  @override
  String get theDeviceDidNotAcceptTheFileChannel => '대상 기기가 파일 채널을 수락하지 않았습니다';

  @override
  String get theDeviceIsBusyWithAnotherFile => '대상 기기가 다른 파일을 처리 중입니다';

  @override
  String get theHostDeclinedTheConnection => '대상 호스트가 연결을 거부했습니다';

  @override
  String get theHostRefusedTheTransfer => '호스트가 수신을 거부했습니다';

  @override
  String get theMailServerTimedOutTryAgainLater =>
      '메일 서버 응답 시간이 초과되었습니다. 잠시 후 다시 시도하세요.';

  @override
  String get theOtherSideDeclinedThisConnection => '상대방이 연결을 거부했습니다';

  @override
  String get theQrCodeChangedPleaseScanAgain => 'QR 코드 상태가 변경되었습니다. 다시 스캔하세요.';

  @override
  String get theRemoteDeviceDeclinedThisMapping => '호스트가 이 포워딩을 거부했습니다.';

  @override
  String get theTargetDeviceDidNotAuthorizeThisAction =>
      '대상 기기에서 이 작업을 허용하지 않았습니다';

  @override
  String get theTargetDeviceIsCurrentlyOffline => '대상 기기가 현재 오프라인입니다';

  @override
  String get themeColorReset => '기본값 복원';

  @override
  String get thirdPartySignInAccounts => '외부 계정 연결';

  @override
  String get thirdPartySignInIsTemporarilyUnavailable =>
      '현재 외부 로그인 방식을 불러올 수 없습니다';

  @override
  String get thisActionCannotBeUndone => '이 작업은 되돌릴 수 없습니다.';

  @override
  String get thisAppIsLocatedOnTheCurrentComputer =>
      '이 PC에 있는 프로그램이므로 이 기기에서 원격 제어할 수 없습니다. 같은 계정으로 로그인한 휴대폰이나 다른 PC에서 이 아이콘을 눌러 원격으로 실행하거나 이 PC에서 바로 여세요.';

  @override
  String get thisDevice => '이 기기';

  @override
  String get thisDeviceCannotHandleTheFilePath => '대상 기기에서 이 파일 경로를 처리할 수 없습니다';

  @override
  String thisDeviceDetails(Object name, Object deviceId) {
    return '$name - $deviceId - 이 기기';
  }

  @override
  String get thisDeviceDoesNotSupportWirelessDisplays =>
      '대상 기기가 무선 확장 모니터를 지원하지 않습니다';

  @override
  String get thisDeviceHasNoMappings => '이 기기에 설정된 포트 포워딩이 없습니다.';

  @override
  String thisDeviceLabel(Object device) {
    return '$device(이 기기)';
  }

  @override
  String get thisEmailAddressIsAlreadyRegistered => '이미 등록된 이메일 주소입니다';

  @override
  String get thisEmailIsAlreadyInUse => '이미 사용 중인 이메일 주소입니다';

  @override
  String get thisPcRemotePower => '이 PC의 원격 전원 제어';

  @override
  String get thisServerDoesnTAcceptSignUpsYet => '현재 이 서버에서는 가입할 수 없습니다';

  @override
  String get thisServerHasnTConfiguredEmailDeliveryYet =>
      '서버에 이메일 인증 코드 발송 서비스가 설정되지 않았습니다';

  @override
  String get thisSignInRequestWasCancelled => '로그인 요청이 취소되었습니다';

  @override
  String timeoutCountdown(Object seconds) {
    return '시간 초과까지 $seconds초';
  }

  @override
  String get todaysRegistrationLimitHasBeenReached => '오늘의 가입 가능 인원에 도달했습니다';

  @override
  String get toggleConfirmationPrompt => '접속 확인 팝업 전환';

  @override
  String get tooManyAttemptsTryAgainLater => '시도 횟수가 너무 많습니다. 잠시 후 다시 시도하세요.';

  @override
  String get tooManyIncorrectAttemptsTryAgainLater =>
      '이메일 주소 오류 횟수를 초과했습니다. 잠시 후 다시 시도하세요.';

  @override
  String get tooManyIncorrectCodesRequestANewOne =>
      '인증 코드 오류 횟수를 초과했습니다. 새 코드를 받으세요.';

  @override
  String get tooManyItemsInFolder => '폴더에 항목이 너무 많습니다';

  @override
  String get tooManyRequestsPleaseTryAgainShortly =>
      '요청이 너무 많습니다. 잠시 후 다시 시도하세요.';

  @override
  String get tools => '도구';

  @override
  String get transferFailed => '전송 실패';

  @override
  String get transferTimedOut => '전송 시간 초과';

  @override
  String get transferringClipboardFiles => '클립보드 파일 전송 중';

  @override
  String get turnOffEndToEndEncryption => '종단 간 암호화를 끌까요?';

  @override
  String get turnOffMicrophone => '마이크 끄기';

  @override
  String get turnOffTwoStepVerification => '2단계 인증을 끌까요?';

  @override
  String get twoFactorAuthentication2Fa => '2단계 인증(2FA)';

  @override
  String get unableToOpenTheDownloadLink => '다운로드 링크를 열 수 없습니다';

  @override
  String get unexpectedVerificationDomain => '인증 주소 도메인이 올바르지 않아 요청을 거부했습니다.';

  @override
  String get unknown => '알 수 없음';

  @override
  String get unknownLocation => '위치 알 수 없음';

  @override
  String get unlink => '연결 해제';

  @override
  String unlinkAccountPrompt(Object provider) {
    return '$provider 연결을 해제할까요?';
  }

  @override
  String get unlock => '잠금 해제';

  @override
  String get unlockAccount => '계정 잠금 해제';

  @override
  String get unlockUltraBitrate => '초고속 비트 전송률 제한 해제';

  @override
  String get unmute => '음소거 해제';

  @override
  String get unsafeDestinationVolume =>
      '대상 디스크가 안전한 파일 저장을 지원하지 않습니다. 다른 디스크를 선택하세요.';

  @override
  String get unsafeFileDestination =>
      '로컬 디스크가 안전한 파일 저장을 지원하지 않습니다. 다른 디스크를 선택하세요.';

  @override
  String get unsupportedEncoderConfig => '호스트에서 현재 인코딩 설정을 지원하지 않습니다';

  @override
  String get unsupportedSignInMethod => '지원되지 않는 로그인 방식입니다';

  @override
  String get up => '상위 폴더';

  @override
  String get upToDate => '최신 버전입니다';

  @override
  String get update => '업데이트';

  @override
  String get upload => '업로드';

  @override
  String get uploadComplete => '업로드 완료';

  @override
  String get uploadIncomplete => '업로드 미완료';

  @override
  String get useAsExtendedDisplay => '확장 모니터로 사용';

  @override
  String get useEvenDimensionsSuchAs19201080 =>
      '1920×1080과 같이 짝수로 된 유효한 해상도를 입력하세요.';

  @override
  String get username => '사용자 이름';

  @override
  String get verification => '이메일 인증';

  @override
  String verificationCodeSentTo(Object email) {
    return '$email에 해당하는 6자리 인증 코드를 입력하세요.';
  }

  @override
  String get verificationEmailFailed => '인증 이메일을 보내지 못했습니다. 잠시 후 다시 시도하세요.';

  @override
  String get mailRejected =>
      '수신 서버에서 이메일을 거부했습니다. 이메일 주소를 확인하거나 다른 인증 방식을 선택하세요.';

  @override
  String get errorCodeReference => '오류 코드 목록';

  @override
  String get errorCodeReferenceOpen => '목록 보기';

  @override
  String get errorCodeReferenceUnavailable => '로컬 오류 코드 목록을 읽을 수 없습니다.';

  @override
  String get verificationExpired => '인증 만료됨';

  @override
  String get verificationExpiredPleaseTryAgain => '인증이 만료되었습니다. 다시 시도하세요.';

  @override
  String get verificationFailed => '인증 실패';

  @override
  String get verificationLabel => '인증 방식:';

  @override
  String get verificationRateLimit => '인증 코드를 너무 자주 보냈습니다. 잠시 후 다시 시도하세요.';

  @override
  String get verifySignIn => '인증 후 로그인';

  @override
  String get verifyingTheSecurityKey => '보안 키 확인 중';

  @override
  String get version => '소프트웨어 버전';

  @override
  String get video => '화면';

  @override
  String get videoBitrate => '비디오 비트 전송률';

  @override
  String get videoChangesHint =>
      '화질, 프레임 속도 및 인코딩 설정을 조정할 수 있으며 다음 연결부터 적용됩니다. 접근 권한과 보안 설정은 연결을 끊은 후에만 변경할 수 있습니다.';

  @override
  String get videoCodec => '비디오 코덱';

  @override
  String get viewBack => 'View 보기 버튼';

  @override
  String get viewOnly => '보기 전용';

  @override
  String get viewOnlyLabel => '보기 전용';

  @override
  String get viewOnlyMode => '보기 모드';

  @override
  String get viewOnlyReconnectForInput => '보기 전용(입력 요청 시 재연결 필요)';

  @override
  String get viewRequest => '화면 보기 요청';

  @override
  String get viewThisScreen => '이 기기의 화면 보기';

  @override
  String get virtualAudioAttachFailed =>
      '호스트에서 가상 오디오 장치를 연결하지 못했습니다. 다시 시도하세요.';

  @override
  String get virtualDisplayCreationFailed =>
      '호스트에서 가상 확장 모니터를 만들지 못했습니다. 다시 시도하세요.';

  @override
  String virtualDisplayDetails(
    Object width,
    Object height,
    Object refreshRate,
    Object index,
    Object suffix,
  ) {
    return '$width × $height - ${refreshRate}Hz - 가상 화면 #$index$suffix';
  }

  @override
  String get virtualDisplayRequirements =>
      '호스트에 가상 확장 모니터 드라이버가 없거나 화면 기록 권한이 없습니다.';

  @override
  String get virtualDisplaysRequireMacos123OrLater =>
      '현재 macOS 버전은 가상 확장 모니터를 지원하지 않습니다(macOS 12.3 이상 필요).';

  @override
  String get visualControllerMapperLiveTester => '그림으로 버튼 매핑 및 실시간 테스트';

  @override
  String waitSeconds(Object seconds) {
    return '$seconds초 대기';
  }

  @override
  String get waitingForBrowserAuthorization => '브라우저 승인 대기 중';

  @override
  String get waitingForRelayPeer => '릴레이 상대 기기 대기 중';

  @override
  String get waitingForSystemPermission => '시스템 승인 대기 중…';

  @override
  String get waitingForTheOtherDeviceToPaste => '상대방이 파일을 붙여넣기를 기다리는 중';

  @override
  String wakeAlreadyOnline(Object device) {
    return '‘$device’ 기기가 이미 온라인 상태이므로 깨울 필요가 없습니다.';
  }

  @override
  String get wakeOnLanRequirements =>
      '네트워크로 깨우려면 유선 네트워크에 연결하고 macOS 시스템 설정에서 ‘네트워크 연결 시 깨우기’를 켜세요.';

  @override
  String get wakeUpWol => '원격 전원 켜기';

  @override
  String wakeViaLan(Object device) {
    return '이 로컬 네트워크를 통해 ‘$device’에 깨우기 신호를 보냈습니다. 다른 Wi-Fi나 로컬 네트워크에 있다면 해당 네트워크에 같은 계정의 온라인 PC가 필요합니다.';
  }

  @override
  String wakeViaPeers(Object device, Object count) {
    return '이 기기의 로컬 네트워크와 온라인 기기 $count대를 통해 ‘$device’에 깨우기 신호를 보냈습니다. 15~60초 기다리세요.';
  }

  @override
  String get waylandPortalHint =>
      'Wayland 화면 공유를 켤 수 없습니다. 현재 데스크톱의 원격 제어 포털을 확인하고 다시 시도하세요.';

  @override
  String get dismissForSession => '이번 세션에서 다시 표시 안 함';

  @override
  String get showNetworkQualityWarnings => '네트워크 품질 경고 표시';

  @override
  String get weakNetworkNotice => '네트워크가 불안정해 화면과 조작이 지연될 수 있습니다.';

  @override
  String get wechat => ' - WeChat';

  @override
  String get wechatLabel => 'WeChat';

  @override
  String get window => '창';

  @override
  String windowsFrameRateLimit(Object requested, Object limit) {
    return '스트리밍 속도가 ${requested}fps로 설정되어 Windows 호스트의 한도인 ${limit}fps를 초과합니다.';
  }

  @override
  String get wirelessDisplayEligibility =>
      '같은 계정의 휴대폰, 태블릿 또는 macOS 기기만 무선 확장 모니터로 사용할 수 있습니다.';

  @override
  String get wirelessDisplayInvitation => '무선 확장 화면 초대';

  @override
  String wirelessDisplayInvite(Object device, Object deviceId) {
    return '같은 계정의 기기 ‘$device’($deviceId)에서 이 Mac을 무선 확장 모니터로 초대했습니다.\n\n수락하면 해당 기기의 확장 데스크톱이 전체 화면 또는 창에 표시됩니다. 허용할까요?';
  }

  @override
  String wirelessDisplayLimit(Object limit) {
    return '무선 확장 화면의 최대 수량인 $limit대에 도달했습니다';
  }

  @override
  String get wirelessDisplayLimitHint =>
      '같은 계정의 휴대폰이나 태블릿을 이 기기의 무선 확장 화면으로 사용합니다(최대 8대).';

  @override
  String get wirelessExtendedDisplayConnected => '무선 확장 모니터 연결됨';

  @override
  String get wirelessExtendedDisplays => '무선 확장 모니터';

  @override
  String get working => '처리 중…';

  @override
  String get youAcceptedThisLayout => '이미 받은 배치입니다.';

  @override
  String get youCanTStartARemoteSessionOnThisDevice =>
      '현재 기기에 원격 제어를 시작할 수 없습니다';

  @override
  String get yourSignInCredentialsExpired => '로그인 자격 증명이 만료되었습니다';

  @override
  String get hostDisplaySettings => '호스트 Windows 디스플레이 설정';

  @override
  String get hostDisplayScale => '시스템 배율';

  @override
  String get hostDisplayRefreshRate => '모니터 주사율';

  @override
  String get hostDisplayOrientation => '호스트 화면 방향';

  @override
  String get hostDisplayHdr => '시스템 HDR';

  @override
  String get hostDisplayUpdated => '호스트 디스플레이 설정을 변경했습니다';

  @override
  String get hostDisplayFailed => '호스트 디스플레이 설정을 변경할 수 없습니다';

  @override
  String get rotateDefault => '기본 방향';

  @override
  String get rotateClockwise => '시계 방향 90°';

  @override
  String get rotateHalfTurn => '180° 회전';

  @override
  String get rotateCounterclockwise => '시계 반대 방향 90°';

  @override
  String get sessionVirtualDisplay => '가상 화면';

  @override
  String get createVirtualDisplay => '가상 화면 만들기';

  @override
  String get configureVirtualDisplay => '가상 화면 조정';

  @override
  String get removeVirtualDisplay => '가상 화면 끄기';

  @override
  String get virtualDisplayWidth => '너비(픽셀)';

  @override
  String get virtualDisplayHeight => '높이(픽셀)';

  @override
  String get virtualDisplayRefresh => '주사율(Hz)';

  @override
  String get virtualDisplayLimits =>
      '최대 3840×2160, 240Hz입니다. 실제 스트리밍 성능은 호스트 성능과 연결 상태에 따라 달라집니다.';

  @override
  String get virtualDisplayAdjustHint =>
      '조정 시 가상 화면을 다시 연결합니다. Windows에서 열린 앱을 다른 화면으로 이동할 수 있습니다.';

  @override
  String get virtualDisplayInvalidMode =>
      '너비와 높이는 모두 320픽셀 이상의 짝수여야 합니다. 긴 변은 최대 3840픽셀, 짧은 변은 최대 2160픽셀입니다. 주사율은 30~240Hz 사이의 정수여야 합니다.';

  @override
  String get virtualDisplayDriverRequired =>
      '원격 Windows 기기의 설정에서 가상 확장 모니터 드라이버를 설치한 후 다시 시도하세요.';

  @override
  String get virtualDisplayApplying => '가상 화면 설정 중…';

  @override
  String get virtualDisplayRemoving => '가상 화면 끄는 중…';

  @override
  String virtualDisplayReady(Object width, Object height, Object refreshRate) {
    return '가상 화면 준비 완료, $width×$height, ${refreshRate}Hz';
  }

  @override
  String get virtualDisplayRemoved => '가상 화면을 껐습니다';

  @override
  String get virtualDisplayFailed => '호스트에서 가상 화면 변경 사항을 적용하지 못했습니다';

  @override
  String get virtualDisplayStreamFailed => '가상 화면 스트리밍을 시작하지 못해 다른 모니터로 돌아갔습니다';

  @override
  String get virtualDisplayRestricted =>
      '두 기기에서 같은 계정으로 로그인하고 Windows 호스트 잠금을 해제해야 가상 화면을 조작할 수 있습니다';

  @override
  String get virtualDisplayTimedOut =>
      '호스트가 가상 화면 변경을 아직 확인하지 않았습니다. 모니터 목록을 확인하고 다시 시도하세요.';

  @override
  String get mainBackground => '기본 창 배경 이미지';

  @override
  String get chooseBackground => '이미지 선택';

  @override
  String get changeBackground => '이미지 변경';

  @override
  String get backgroundFile => '기기에서 이미지 선택';

  @override
  String get backgroundUrl => '이미지 링크 사용';

  @override
  String get backgroundUrlHint => 'https:// 또는 http://로 시작하는 이미지 직접 링크 입력';

  @override
  String get backgroundRemove => '삭제';

  @override
  String get backgroundError =>
      '배경 이미지를 불러올 수 없습니다. 이미지나 링크를 확인하세요. 파일 크기는 64MB 이하여야 합니다.';

  @override
  String get backgroundDeleteError =>
      '배경 이미지 사본을 삭제할 수 없습니다. 파일 권한을 확인하고 다시 시도하세요.';

  @override
  String get backgroundAccent => '배경 이미지에서 색상 자동 추출';

  @override
  String get backgroundAccentNeutral => '뚜렷한 색상을 찾지 못해 기존 테마 색상을 유지합니다';

  @override
  String get accentColor => '테마 색상';

  @override
  String get accentReset => '기본값 복원';

  @override
  String get accentPresets => '기본 제공 색상';

  @override
  String get accentHex => '16진수 색상값';

  @override
  String get shellAssistance => '셸 지원';

  @override
  String shellWindowTitle(Object device) {
    return '원격 셸 - $device';
  }

  @override
  String get shellWaitingForApproval => '호스트의 원격 셸 요청 승인 대기 중…';

  @override
  String shellConnected(Object device) {
    return '원격 - $device';
  }

  @override
  String get shellDisconnected => '원격 셸 연결이 끊겼습니다';

  @override
  String get shellConnectionFailed => '원격 셸 열기 실패';

  @override
  String get shellTerminalLabel => '원격 터미널';

  @override
  String get shellErrorSessionEnded => '원격 세션이 종료되었습니다';

  @override
  String get shellErrorUnavailable => '상대 기기에서 셸 지원 기능을 사용할 수 없거나 전송 채널이 없습니다';

  @override
  String get shellErrorDenied => '호스트가 셸 지원을 거부했습니다';

  @override
  String get shellErrorBusy => '지금은 호스트에서 셸 지원을 받을 수 없습니다';

  @override
  String get shellErrorApprovalTimeout => '호스트 승인 대기 시간 초과';

  @override
  String get shellCredentials => '셸 로그인 자격 증명';

  @override
  String get shellManageCredentials => '관리';

  @override
  String get shellDeleteSelectedCredential => '선택한 저장 항목 삭제';

  @override
  String get shellSelectedCredentialDeleted => '선택한 저장 항목을 삭제했습니다';

  @override
  String get shellCredentialDeleteFailed => '삭제 실패';

  @override
  String get shellCloudCredential => '클라우드';

  @override
  String get shellLocalCredential => '로컬';

  @override
  String get shellCloudLoadFailed => '클라우드 저장 항목을 불러올 수 없습니다';

  @override
  String get shellNoCredentials => '저장된 항목 없음';

  @override
  String get actionClose => '닫기';

  @override
  String get layoutsTitle => '키 배치 템플릿';

  @override
  String get layoutsManage => '템플릿 관리';

  @override
  String get layoutsMy => '내 템플릿';

  @override
  String get layoutsInbox => '받은편지함';

  @override
  String get layoutsMarket => '템플릿 스토어';

  @override
  String get layoutsMine => '게시 기록';

  @override
  String get layoutsGame => '게임 검색';

  @override
  String get layoutsAllGames => '모든 게임';

  @override
  String get layoutsSearch => '이름 또는 ID 검색';

  @override
  String get layoutsSearchButton => '검색';

  @override
  String get layoutsName => '템플릿 이름';

  @override
  String get layoutsSelectButton => '키 선택';

  @override
  String layoutsButtonChoice(Object index, Object label) {
    return '$index - $label';
  }

  @override
  String get layoutsButtonName => '키 이름';

  @override
  String get layoutsButtonNameInvalid => '키 이름은 1~32자여야 합니다.';

  @override
  String get layoutsButtonTextRejected =>
      '키 문구가 심사를 통과하지 못했습니다. 수정 후 다시 시도하세요.';

  @override
  String get layoutsBack => '목록으로 돌아가기';

  @override
  String get layoutsDelete => '템플릿 삭제';

  @override
  String get layoutsDeletePrompt => '계정에서 이 템플릿을 삭제할까요?';

  @override
  String get layoutsPublished => '게시됨';

  @override
  String get layoutsRejected => '심사 반려';

  @override
  String get layoutsIconPending => '아이콘 심사 중입니다. 승인되면 자동으로 게시됩니다.';

  @override
  String get layoutsIconUnavailable => '일시적으로 아이콘을 심사할 수 없습니다. 나중에 다시 제출하세요.';

  @override
  String get layoutsIconUpdateRejected => '새 아이콘이 반려되어 기존 배치를 유지했습니다.';

  @override
  String get layoutsDeleteListing => '게시물 삭제';

  @override
  String get layoutsDeleteListingPrompt => '공개용으로 제출한 배치를 삭제할까요?';

  @override
  String get layoutsListingDeleted => '공개 배치를 삭제했습니다.';

  @override
  String get layoutsAccept => '수신 확인';

  @override
  String get layoutsAcceptPrompt => '이 키 배치 템플릿을 받아 내 템플릿에 추가할까요?';

  @override
  String get layoutsAdd => '내 템플릿에 추가';

  @override
  String get layoutsImported => '내 템플릿에 추가했습니다.';

  @override
  String get layoutsEmpty => '일치하는 템플릿이 없습니다';

  @override
  String get layoutsConflict => '템플릿이 변경되었습니다. 새로고침한 후 다시 시도하세요.';

  @override
  String layoutsIdentifier(Object id) {
    return '템플릿 ID - $id';
  }

  @override
  String layoutsEngagement(Object game, Object uses, Object shares) {
    return '$game - 사용자 $uses명 - 공유받은 사람 $shares명';
  }

  @override
  String zeroOrRange(Object min, Object max) {
    return '0 또는 $min~$max 범위로 입력하세요.';
  }

  @override
  String get lockPinMenu => '잠금 화면 PIN…';

  @override
  String get lockPinTitle => 'Windows 잠금 화면 PIN';

  @override
  String get lockPinPausedHint =>
      '지난번 자동 잠금 해제가 완료되지 않아 자동 입력을 일시 중지했습니다. PIN을 다시 저장하면 재개됩니다.';

  @override
  String get lockPinSavedHint =>
      '이 기기의 Windows 잠금 화면 PIN을 암호화하여 저장했습니다. 화면이 잠기면 자동으로 입력됩니다.';

  @override
  String get lockPinEmptyHint =>
      '로컬 키체인에만 암호화하여 저장합니다. 같은 계정의 잠긴 Windows 기기에 연결할 때 자동으로 잠금을 해제하는 데 사용합니다.';

  @override
  String get lockPinPlaceholder => '4~127자리 숫자 PIN 입력';

  @override
  String get lockPinInvalid => '숫자로만 된 4~127자리 PIN을 입력하세요.';

  @override
  String get lockPinRemoved => '이 기기의 잠금 화면 PIN을 삭제했습니다';

  @override
  String get lockPinSaved => '이 기기의 잠금 화면 PIN을 저장했습니다';

  @override
  String get lockPinKeychainError => '로컬 키체인에 접근할 수 없어 잠금 화면 PIN을 저장하지 못했습니다.';

  @override
  String get lockPinOpenInputFailed =>
      'Windows 잠금 화면의 PIN 입력란을 열지 못했습니다. 직접 잠금을 해제하세요.';

  @override
  String get lockPinAutofillFailed => '잠금 화면 PIN 자동 입력에 실패했습니다. 직접 입력하세요.';

  @override
  String get lockPinAutofillPausedNotice =>
      '지난번 자동 잠금 해제가 완료되지 않아 잠금 화면 PIN 자동 입력을 일시 중지했습니다. 다시 저장하면 재개됩니다.';

  @override
  String get lockPinStateUpdateFailed => '이 기기의 잠금 화면 PIN 상태를 업데이트할 수 없습니다';

  @override
  String get yuv444FallbackSuffix => ' (4:2:0으로 전환됨)';

  @override
  String get yuv444FallbackToast =>
      '현재 디코더가 YUV 4:4:4를 지원하지 않아 YUV 4:2:0으로 자동 전환했습니다';

  @override
  String get yuv444Hint =>
      '색차 정보를 모두 유지해 글자와 코드가 더 선명해집니다. 더 높은 비트 전송률이 필요하며 디코더가 지원하지 않으면 4:2:0으로 자동 전환합니다.';

  @override
  String get outputVolume => '출력 볼륨';

  @override
  String nativeResolutionOption(Object width, Object height) {
    return '$width × $height(기본)';
  }

  @override
  String nativeFpsOption(Object fps) {
    return '$fps FPS(기본)';
  }

  @override
  String confirmTargetAction(Object action, Object target) {
    return '$action “$target”?';
  }

  @override
  String get listSeparator => '、';

  @override
  String get loginLinkConfirm => '브라우저의 로그인 링크로 로그인할까요?';

  @override
  String get uiQrExternal => '외부 QR 코드 로그인';

  @override
  String uiQrLocation(String location) {
    return '위치: $location';
  }

  @override
  String uiQrDevice(String id) {
    return '기기: $id';
  }

  @override
  String get uiTrayShow => 'Osmium 보기';

  @override
  String get uiTrayQuit => 'Osmium 종료';

  @override
  String get uiShareFolder => '같은 계정의 기기에서 이 폴더 접근 허용';

  @override
  String get uiFolderAllow => '허용';

  @override
  String get uiRemoteJoined => '원격 제어 연결 수신';

  @override
  String uiRemoteFrom(String peer) {
    return '$peer에서 이 Mac에 연결했습니다.';
  }

  @override
  String get uiPasteChoose => '붙여넣을 위치 선택';

  @override
  String get uiPasteHere => '여기에 붙여넣기';

  @override
  String get uiPasteCancel => '취소';

  @override
  String get uiTextureFailure => '비디오 텍스처를 만들 수 없습니다';
}
