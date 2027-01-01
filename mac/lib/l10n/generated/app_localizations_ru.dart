import 'app_localizations.dart';

class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get serverPlanCert => 'Недоверенный сертификат';

  @override
  String get serverPlanHostMismatch => 'Домен не совпадает с сертификатом';

  @override
  String get serverPlanCertHelp =>
      'Не удалось проверить сертификат сервера (код -5). В учебной, рабочей или общедоступной сети Wi-Fi сертификат мог быть заменён. Войдите в сеть, проверьте системное время и настройки прокси или выберите доверенную сеть.';

  @override
  String get serverPlanMismatchHelp =>
      'Сертификат сервера не соответствует домену (код -5). Соединение могла перехватить страница входа в сеть, например в кампусе. Войдите в сеть, проверьте DNS и прокси или выберите доверенную сеть.';

  @override
  String get serverPlanPortalHelp =>
      'Войдите в текущую сеть в системных настройках сети и повторите попытку.';

  @override
  String get serverPlanNetworkHelp =>
      'Не удалось подключиться к серверу. Повторите попытку или смените маршрут.';

  @override
  String get serverPlanTryAgain => 'Повторить';

  @override
  String get serverPlanRestricted => 'В сети возможны ограничения';

  @override
  String get serverPlanRestrictedBody =>
      'Международное ускорение может быть недоступно. Войдите в сеть или обратитесь к её администратору.';

  @override
  String get serverPlanUnsafe =>
      'Не удалось подтвердить безопасность соединения. Проверьте системное время и настройки сертификатов или выберите доверенную сеть.';

  @override
  String get serverPlanVerify => 'Не удалось проверить ответ сервера';

  @override
  String get serverPlanRegionMismatch =>
      'Точки выхода в интернет по IPv4 и IPv6 находятся в разных регионах.';

  @override
  String get serverPlanLimited => 'Режим ограниченной сети';

  @override
  String get serverPlanRules => 'Скопировать домен прямого подключения';

  @override
  String get serverPlanClosed => 'Закрыть';

  @override
  String get serverPlanUnknownDelay => 'Нет данных';

  @override
  String get networkTestOpen => 'Начать диагностику';

  @override
  String get networkTestTesting => 'Диагностика сети';

  @override
  String get networkTestComplete => 'Диагностика завершена';

  @override
  String get networkTestRelaysRunning => 'Проверка ретрансляторов';

  @override
  String get networkTestChecks => 'Проверки';

  @override
  String get networkTestRetry => 'Повторить диагностику';

  @override
  String get networkTestCopy => 'Скопировать журнал';

  @override
  String get networkTestCopied => 'Скопировано';

  @override
  String get networkTestCopyFailed =>
      'Не удалось скопировать. Выделите журнал и скопируйте вручную.';

  @override
  String get networkTestExpandAll => 'Развернуть всё';

  @override
  String get networkTestCollapseAll => 'Свернуть всё';

  @override
  String get networkTestExpand => 'Развернуть журнал';

  @override
  String get networkTestCollapse => 'Свернуть журнал';

  @override
  String get networkTestProblems => 'Некоторые проверки выявили проблемы';

  @override
  String get networkTestHelp =>
      'Разверните непрошедшие проверки, чтобы узнать подробности. Проверьте сеть или прокси и повторите попытку.';

  @override
  String get networkTestRelayHelp =>
      'Соединение с некоторыми ретрансляторами нестабильно. Разверните узел для подробностей.';

  @override
  String get networkTestAccess => 'Доступ к сети и разрешения';

  @override
  String get networkTestSignal => 'Уровень сигнала';

  @override
  String get networkTestDns => 'Разрешение имён DNS';

  @override
  String get networkTestSecurity => 'Защищённое соединение';

  @override
  String get networkTestMainlandLatency =>
      'Ускорение в материковом Китае - задержка';

  @override
  String get networkTestInternationalLatency =>
      'Международное ускорение - задержка';

  @override
  String get networkTestMainlandHealth =>
      'Ускорение в материковом Китае - состояние сервиса';

  @override
  String get networkTestInternationalHealth =>
      'Международное ускорение - состояние сервиса';

  @override
  String get networkTestRelays => 'Возможные ретрансляторы';

  @override
  String get networkTestAllRelays => 'Ретрансляторы по всему миру';

  @override
  String get networkTestRunGlobal => 'Проверить узлы по всему миру';

  @override
  String get networkTestRunCandidates => 'Проверить только кандидатов';

  @override
  String get networkTestCandidate => 'Кандидат';

  @override
  String get networkTestStop => 'Остановить проверку';

  @override
  String get networkTestStopped => 'Остановлено';

  @override
  String get networkTestConnected => 'Подключено';

  @override
  String get networkTestOffline => 'Нет сети';

  @override
  String get networkTestPortal => 'Нужен вход в сеть';

  @override
  String get networkTestDenied => 'Нет разрешения на доступ к сети';

  @override
  String get networkTestUnknown => 'Нет данных от системы';

  @override
  String get networkTestUnknownRegion => 'Регион неизвестен';

  @override
  String get networkTestWired => 'Неприменимо';

  @override
  String get networkTestPassed => 'В норме';

  @override
  String get networkTestPartial => 'Пройдено частично';

  @override
  String get networkTestFailed => 'Ошибка';

  @override
  String get networkTestCertificate => 'Ошибка сертификата (-5)';

  @override
  String get networkTestAvailable => 'Доступно';

  @override
  String get networkTestUnavailable => 'Недоступно';

  @override
  String get networkTestNoReport => 'Статус не получен';

  @override
  String get networkTestRunning => 'Проверка';

  @override
  String get networkTestDisconnected => 'Нет подключения к серверу';

  @override
  String get networkTestLogin => 'Сначала войдите';

  @override
  String get networkTestBusy => 'Повторите позже';

  @override
  String get networkTestTimeout => 'Время ожидания истекло';

  @override
  String get networkTestNoNodes => 'Нет узлов для проверки';

  @override
  String get networkTestNodeOffline => 'Не в сети';

  @override
  String get networkTestIneligible => 'Проверка пока недоступна';

  @override
  String get networkTestPaused => 'Приостановлено';

  @override
  String get networkTestLatency => 'ms';

  @override
  String get networkTestDbm => 'dBm';

  @override
  String get networkTestBars => 'дел.';

  @override
  String get networkTestReachable => 'Доступен';

  @override
  String get networkTestLoginHelp =>
      'Войдите, чтобы проверить узлы по всему миру.';

  @override
  String get networkTestDisconnectedHelp =>
      'Не удалось получить список ретрансляторов. Подключитесь к серверу и повторите попытку.';

  @override
  String get networkTestTestingLog => 'Waiting for results...';

  @override
  String get serverPlanTitle => 'Выберите маршрут подключения';

  @override
  String get serverPlanSubtitle =>
      'У обоих маршрутов общий аккаунт и список устройств. Менять маршрут можно в настройках.';

  @override
  String get serverPlanOptimized => 'Ускорение в материковом Китае';

  @override
  String get serverPlanInternational => 'Международное ускорение';

  @override
  String get serverPlanOptimizedDetail =>
      'Доступно по всему миру. Оптимизировано для материкового Китая, Гонконга и Макао.';

  @override
  String get serverPlanInternationalDetail =>
      'Оптимизировано для Азиатско-Тихоокеанского региона, включая Тайвань, запада США и Европы.';

  @override
  String get serverPlanSelect => 'Использовать этот маршрут';

  @override
  String get serverPlanCurrent => 'Используется';

  @override
  String get serverPlanChange => 'Сменить маршрут';

  @override
  String get serverPlanCustom => 'Свой адрес';

  @override
  String get serverPlanCustomTitle => 'Свой сервер';

  @override
  String get serverPlanPrivateWarning =>
      'Сервером управляет третья сторона. Войдите с отдельным аккаунтом. Не используйте пароль официального аккаунта.';

  @override
  String get serverPlanIdentityError =>
      'Не удалось подтвердить подлинность сервера. Проверьте адрес и системное время или уточните версию и ключ сервера у администратора.';

  @override
  String get serverPlanUseHttps => 'Использовать HTTPS';

  @override
  String get serverPlanHttpWarning =>
      'HTTP не шифрует данные входа. Другие пользователи сети могут прочитать или изменить пароль, коды подтверждения и данные устройства. Используйте HTTP только в доверенной сети. Никогда не вводите пароль официального аккаунта.';

  @override
  String get serverPlanCustomHint =>
      'Введите домен или адрес своего сервера. Можно указать порт.';

  @override
  String get serverPlanInvalidAddress =>
      'Проверьте адрес и порт сервера. Официальные серверы поддерживают только HTTPS.';

  @override
  String get serverPlanTcpPing => 'TCPing';

  @override
  String get serverPlanPing => 'Ping';

  @override
  String get serverPlanEdgeRegion => 'Регион подключения к CDN';

  @override
  String get serverPlanEdgeCandidate => 'Возможные узлы CDN';

  @override
  String get serverPlanEdgeIndirect =>
      'Для этого маршрута нет публичного адреса узла';

  @override
  String get serverPlanEdgeUnverified =>
      'Не удалось проверить узел CDN. Повторите попытку.';

  @override
  String get serverPlanPingNoReply => 'Нет ответа';

  @override
  String get serverPlanMetricUnavailable => 'Нет замера';

  @override
  String get serverPlanResponse => 'Ответ API';

  @override
  String get serverPlanChecking => 'Сравнение маршрутов';

  @override
  String get serverPlanCheckingShort => 'Подключение';

  @override
  String get serverPlanRetry => 'Сравнить снова';

  @override
  String get serverPlanDetails => 'Диагностика сети';

  @override
  String get serverPlanHide => 'Свернуть диагностику';

  @override
  String get serverPlanCopy => 'Скопировать результаты';

  @override
  String get serverPlanCopied => 'Скопировано';

  @override
  String get serverPlanSamples => 'Успешные запросы';

  @override
  String get serverPlanFirst => 'Первый ответ';

  @override
  String get serverPlanLocal => 'Регион текущей сети';

  @override
  String get serverPlanGateway => 'Регион выхода маршрута';

  @override
  String get serverPlanMainland => 'Материковый Китай';

  @override
  String get serverPlanHongKongMacau => 'Гонконг или Макао';

  @override
  String get serverPlanTaiwan => 'Тайвань';

  @override
  String get serverPlanOther => 'Другие регионы';

  @override
  String get serverPlanUnknown => 'Неизвестно';

  @override
  String get serverPlanDns => 'Не удалось определить адрес домена';

  @override
  String get serverPlanTimeout => 'Время подключения истекло';

  @override
  String get serverPlanTls => 'Ошибка сертификата или защищённого соединения';

  @override
  String get serverPlanRedirect => 'Возможно, требуется вход в сеть';

  @override
  String get serverPlanDenied => 'Запрос ограничен';

  @override
  String get serverPlanService => 'Сервис временно недоступен';

  @override
  String get serverPlanNetwork => 'Не удалось подключиться';

  @override
  String get serverPlanInvalid => 'Некорректный ответ';

  @override
  String get serverPlanOffline =>
      'Оба маршрута недоступны. Повторите попытку или сохраните выбор на будущее.';

  @override
  String get serverPlanSplit =>
      'Маршруты выходят в сеть в разных регионах. Возможно, дело в правилах прокси.';

  @override
  String get serverPlanWarnIntl =>
      'Всё равно использовать международное ускорение?';

  @override
  String get serverPlanWarnIntlBody =>
      'В материковом Китае с международным ускорением вход может занять больше времени, а соединение может быть нестабильным.';

  @override
  String get serverPlanWarnProxy => 'Возможен обходной маршрут';

  @override
  String get serverPlanWarnProxyBody =>
      'Этот маршрут может проходить через другие страны. Если вы используете правила прокси, настройте прямое подключение к api.osmium.org.cn и повторите попытку.';

  @override
  String get serverPlanWarnSlow => 'Медленный отклик на этом маршруте';

  @override
  String get serverPlanWarnSlowBody =>
      'Вход или загрузка списка устройств могут занять больше времени.';

  @override
  String get serverPlanWarnUnavailable => 'Подключение временно недоступно';

  @override
  String get serverPlanWarnUnavailableBody =>
      'Смените маршрут или сохраните выбор и повторите попытку позже.';

  @override
  String get serverPlanProceed => 'Продолжить';

  @override
  String get serverPlanBack => 'Вернуться к выбору';

  @override
  String get serverPlanCancel => 'Отмена';

  @override
  String get serverPlanSaveError =>
      'Не удалось сохранить настройки маршрута. Повторите попытку.';

  @override
  String get serverPlanBusy =>
      'Перед сменой маршрута завершите удалённое управление.';

  @override
  String get serverPlanSummary => 'Маршрут подключения';

  @override
  String get serverPlanMs => 'мс';

  @override
  String get sessionSignOut => 'Выходить из системы после сеанса';

  @override
  String get sessionSignOutConfirm =>
      'Начиная с этого сеанса, при каждом завершении удалённого управления Osmium будет пытаться выйти из системной учётной записи компьютера. Открытые программы закроются, несохранённые данные могут быть потеряны. Включить?';

  @override
  String get sessionSignOutUnavailable =>
      'Это подключение не поддерживает выход из системы после сеанса.';

  @override
  String get sessionSignOutPending =>
      'Ожидание подтверждения от хоста. Пока не отключайтесь.';

  @override
  String get sessionSignOutFailed =>
      'Не удалось выйти из системы. Проверьте системные разрешения на этом устройстве.';

  @override
  String get allowSessionClipboard =>
      'Разрешить общий буфер при удалённом управлении';

  @override
  String get sessionClipboardScope =>
      'Действует и в роли клиента, и в роли хоста. При отключении синхронизация текста, изображений и вставка файлов прекратятся. Настройки отдельных устройств сохранятся. Независимая передача файлов продолжит работать.';

  @override
  String get sessionClipboardLocked =>
      'Во время входящего сеанса общий доступ можно только отключить. Включить его снова можно после сеанса.';

  @override
  String get cloudProviderLabel => 'Поставщики облачных услуг';

  @override
  String get cloudProviderLambda => 'Λ Lambda';

  @override
  String get cloudProviderAnd => 'и';

  @override
  String get cloudProviderAliyun => 'Aliyun';

  @override
  String get hardwareKeyTitle => 'Аппаратный ключ';

  @override
  String get hardwareKeyCreate => 'Добавить аппаратный ключ';

  @override
  String get hardwareKeySignIn => 'Войти с аппаратным ключом';

  @override
  String get hardwareKeyPick => 'Выбрать аппаратный ключ';

  @override
  String get hardwareKeyLabel => 'Название ключа';

  @override
  String get hardwareKeyCreateHelp =>
      'Введите пароль для входа и следуйте системным подсказкам, чтобы создать ключ на этом устройстве.';

  @override
  String get hardwareKeyNoLocal =>
      'На устройстве нет подходящих ключей. Войдите другим способом и добавьте аппаратный ключ в разделе «Аккаунт и безопасность».';

  @override
  String get hardwareKeyFailed =>
      'Проверка аппаратного ключа не завершена. Убедитесь, что устройство поддерживает блокировку экрана и она настроена, или войдите другим способом.';

  @override
  String get hardwareKeyAdded =>
      'Аппаратный ключ добавлен. Теперь доступен быстрый вход.';

  @override
  String get hardwareKeyNameLimit =>
      'Введите название ключа длиной до 40 символов.';

  @override
  String get termAdmin => 'Запросить права администратора';

  @override
  String get termAdminHost => 'Запросить права администратора в этом терминале';

  @override
  String get termAdminPrompt =>
      'Другая сторона запрашивает права администратора в этом терминале. Разрешайте только тем, кому доверяете. Также потребуется авторизация в системе. Для возврата к обычным правам введите exit.';

  @override
  String get termAdminInfo =>
      'После авторизации работа продолжится в этом терминале. В Windows подтвердите запрос на хосте. В macOS и Linux следуйте подсказкам терминала. Для возврата к обычным правам введите exit.';

  @override
  String get termAdminDenied =>
      'Система не выдала разрешение или другое устройство не поддерживает это действие.';

  @override
  String get termAdminRequested =>
      'Запрос отправлен. Следуйте подсказкам системы.';

  @override
  String get termLeftKey => '←';

  @override
  String get termRightKey => '→';

  @override
  String get termUpKey => '↑';

  @override
  String get termDownKey => '↓';

  @override
  String get termTitle => 'Терминал';

  @override
  String get termList => 'Список терминалов';

  @override
  String get termLocal => 'Локальный терминал';

  @override
  String get termNew => 'Создать терминал';

  @override
  String get termRefresh => 'Обновить';

  @override
  String get termOpen => 'Открыть';

  @override
  String get termDetach => 'Оставить и вернуться';

  @override
  String get termTerminate => 'Завершить';

  @override
  String get termEndConfirm =>
      'Терминал и все выполняемые в нём задачи немедленно завершатся. Восстановить их будет нельзя.';

  @override
  String get termCancel => 'Отмена';

  @override
  String get termOK => 'ОК';

  @override
  String get termEmpty => 'Нет терминалов';

  @override
  String get termLoading => 'Загрузка списка терминалов';

  @override
  String get termDefault => 'Терминал по умолчанию';

  @override
  String get termPowerShell => 'PowerShell';

  @override
  String get termCmd => 'Командная строка';

  @override
  String get termShell => 'Системная оболочка';

  @override
  String get termGit => 'Терминал Git';

  @override
  String get termGitBash => 'Git Bash';

  @override
  String get termAttached => 'Используется';

  @override
  String get termIdle => 'Сохранён';

  @override
  String get termUnavailable =>
      'Терминал пока недоступен. Убедитесь, что включены шифрование и управление вводом.';

  @override
  String get termDenied => 'Хост не разрешил это действие с терминалом.';

  @override
  String get termBusy => 'Терминал занят или достигнут лимит терминалов.';

  @override
  String get termWait => 'Ожидание подтверждения хоста';

  @override
  String get termEnded => 'Текущий терминал отключён.';

  @override
  String get termTimeout => 'Время подтверждения истекло. Повторите попытку.';

  @override
  String get termOld =>
      'Версия на другой стороне поддерживает одно подключение к терминалу. При закрытии окна терминал завершится.';

  @override
  String get termIdleTime => 'Время простоя терминала';

  @override
  String get termIdleInfo =>
      'Через сколько минут простоя после отключения закрывать терминал? От 1 до 10 080 минут, по умолчанию 1440.';

  @override
  String get termMinutes => 'мин';

  @override
  String get termHours => 'ч';

  @override
  String get termSeconds => 'с';

  @override
  String get termRetained => 'Время простоя до завершения после отключения';

  @override
  String get termElapsed => 'Время работы';

  @override
  String get termLeft => 'Осталось';

  @override
  String get termManage => 'Управление терминалами';

  @override
  String get termBack => 'Вернуться к списку';

  @override
  String get termKeys => 'Быстрые действия';

  @override
  String get termCopy => 'Копировать выделенное';

  @override
  String get termPaste => 'Вставить';

  @override
  String get termPasteConfirm =>
      'В буфере обмена есть переводы строк или управляющие символы. При вставке команды могут выполниться сразу. Продолжить?';

  @override
  String get termClear => 'Очистить экран';

  @override
  String get termInterrupt => 'Прервать';

  @override
  String get termUp => 'Предыдущая команда';

  @override
  String get termDown => 'Следующая команда';

  @override
  String get termFind => 'Найти';

  @override
  String get termZoomIn => 'Увеличить шрифт';

  @override
  String get termZoomOut => 'Уменьшить шрифт';

  @override
  String get termResetFont => 'Восстановить размер шрифта';

  @override
  String get termKeyboard => 'Клавиатура';

  @override
  String get termExpired => 'Терминал завершён. Обновите список.';

  @override
  String get termDefaultInfo =>
      'Использовать PowerShell, а если он недоступен - cmd.';

  @override
  String get termQuick => 'Частые клавиши';

  @override
  String get termAuth =>
      'Разрешить другой стороне управлять терминалами этого компьютера? После отключения терминалы продолжат работу до истечения времени простоя. Только проверенные устройства того же аккаунта смогут подключиться повторно без подтверждения.';

  @override
  String get termLocalInfo =>
      'Управление оставленными на компьютере терминалами. При завершении терминала остановятся и запущенные в нём задачи.';

  @override
  String get termMore => 'Другие действия';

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
  String get termSwitch => 'Сменить терминал';

  @override
  String get termTooLong =>
      'Размер вставки превышает 128 КиБ. Вставляйте по частям.';

  @override
  String get termSession => 'Сеансы терминала';

  @override
  String get termLocalOnly => 'Управляйте терминалами на этом компьютере.';

  @override
  String get inkMode => 'Пометки';

  @override
  String get inkPencil => 'Карандаш';

  @override
  String get inkWatercolor => 'Акварельная кисть';

  @override
  String get inkCrayon => 'Восковой мелок';

  @override
  String get inkArrow => 'Стрелка';

  @override
  String get inkRectangle => 'Прямоугольник';

  @override
  String get inkOval => 'Эллипс';

  @override
  String get inkErase => 'Ластик';

  @override
  String get inkUndo => 'Отменить';

  @override
  String get inkRedo => 'Повторить';

  @override
  String get inkColor => 'Цвет';

  @override
  String get inkWidth => 'Толщина';

  @override
  String get inkClear => 'Очистить пометки';

  @override
  String get inkClose => 'Завершить разметку';

  @override
  String get inkShared => 'Видно на хосте';

  @override
  String get inkPrivate => 'Видно только мне';

  @override
  String get inkThrough => 'Передавать нажатия сквозь пометки';

  @override
  String get inkDraw => 'Продолжить рисование';

  @override
  String get inkMove => 'Переместить панель инструментов';

  @override
  String get inkTools => 'Кисти и фигуры';

  @override
  String get inkLocalOnly => 'Пока пометки видны только на этом устройстве';

  @override
  String get steamAccount => 'Войти в Steam или сменить аккаунт';

  @override
  String get steamSwitch => 'Выбрать аккаунт и запустить';

  @override
  String get steamGuest =>
      'На удалённом компьютере откроется выбор аккаунта Steam. При необходимости Steam перезапустится, если он не занят. Входите временно только на доверенных компьютерах. Выберите «Добавить аккаунт», снимите флажок «Запомнить меня» и отсканируйте код в мобильном приложении Steam. При отключении от компьютера вы останетесь в Steam. Выйдите из аккаунта вручную до конца сеанса.';

  @override
  String get steamLibrary => 'Библиотека Steam';

  @override
  String get steamLibraryHint =>
      'Игры и программы Steam, установленные на устройстве Windows';

  @override
  String get steamSearch => 'Поиск по названию или ID приложения Steam';

  @override
  String get steamRefresh => 'Сканировать заново';

  @override
  String get steamInstalled => 'Установлено';

  @override
  String get steamAdded => 'Добавлено';

  @override
  String get steamSelect => 'Выбрать приложение';

  @override
  String get steamAdd => 'Добавить в быстрый запуск';

  @override
  String get steamEmpty => 'Подходящих установленных приложений нет.';

  @override
  String get steamPartial =>
      'Некоторые библиотеки недоступны. Показаны приложения из остальных.';

  @override
  String get steamMissing =>
      'Steam не найден. Сначала установите его на удалённом компьютере.';

  @override
  String get steamGameMissing =>
      'На компьютере нет этого приложения. Снова просканируйте библиотеку Steam.';

  @override
  String get steamOfflineHost =>
      'Устройство не в сети. Прочитать библиотеку Steam пока нельзя.';

  @override
  String get steamNotSupported =>
      'Обновите Osmium на компьютере Windows до версии с поддержкой библиотеки Steam.';

  @override
  String get steamUnavailable =>
      'Не удалось прочитать данные Steam. Повторите позже.';

  @override
  String get steamDisabled =>
      'Включите быстрый запуск на компьютере Windows и убедитесь, что вошли в тот же аккаунт.';

  @override
  String get steamBusy =>
      'В Steam запущено приложение или идёт обновление. Завершите его на удалённом компьютере перед сменой режима.';

  @override
  String get steamRestart =>
      'Безопасно переключить режим не удалось. Завершите работу Steam на удалённом компьютере обычным способом и повторите попытку.';

  @override
  String get accountPickerTitle => 'Сменить аккаунт';

  @override
  String get accountPickerAdd => 'Добавить аккаунт';

  @override
  String get accountPickerCurrent => 'Текущий аккаунт';

  @override
  String get accountPickerSwitch => 'Переключить';

  @override
  String get accountPickerRemove => 'Удалить с этого устройства';

  @override
  String get accountPickerForget =>
      'После удаления потребуется снова войти. Сам аккаунт и данные в облаке сохранятся.';

  @override
  String get accountPickerFailed =>
      'Не удалось проверить аккаунт или сохранить данные входа. Повторите позже.';

  @override
  String get accountPickerBusy =>
      'Сначала завершите удалённое управление или текущее действие с аккаунтом.';

  @override
  String get accountPickerExpired => 'Сеанс истёк. Войдите снова.';

  @override
  String get accountPickerNoEmail => 'Почта не привязана';

  @override
  String get accountPickerEmpty => 'Других аккаунтов на устройстве нет.';

  @override
  String get steamOfflineUnavailable =>
      'Не удалось подтвердить переход Steam в автономный режим. Войдите на удалённом компьютере и обновите игру.';

  @override
  String get steamInvalidClient =>
      'Не удалось проверить подпись Valve у клиента Steam. Запуск отменён.';

  @override
  String get steamTitle => 'Режим запуска Steam';

  @override
  String get steamGlobal => 'Общий режим запуска';

  @override
  String get steamSpecific => 'Режим запуска приложения';

  @override
  String get steamInherit => 'Как в общих настройках';

  @override
  String get steamAsk => 'Спрашивать каждый раз';

  @override
  String get steamOnline => 'Запуск в сети';

  @override
  String get steamOffline => 'Автономный запуск';

  @override
  String get steamRemember => 'Запомнить выбор для приложения';

  @override
  String get steamNote =>
      'Для смены режима может потребоваться перезапуск Steam. Чтобы играть без сети, заранее войдите и завершите обновления. Отдельным приложениям всё равно потребуется проверка через интернет.';

  @override
  String get steamPolicyHint =>
      'Настройки общие для всех устройств аккаунта. Параметры приложения имеют приоритет над общими.';

  @override
  String get steamSettings => 'Настройки запуска Steam';

  @override
  String get steamOverrides => 'Приложения с отдельными настройками';

  @override
  String get steamSaveFailed =>
      'Не удалось синхронизировать настройки запуска Steam. Повторите позже.';

  @override
  String get steamChoose => 'Выберите режим запуска';

  @override
  String get steamConfirm => 'Подтвердить';

  @override
  String get steamCancel => 'Отмена';

  @override
  String get steamBack => 'Назад';

  @override
  String get steamNext => 'Следующая страница';

  @override
  String get steamPrevious => 'Предыдущая страница';

  @override
  String get steamManage => 'Управление';

  @override
  String get steamLaunch => 'Запустить';

  @override
  String get steamPublisher => 'Издатель';

  @override
  String get steamVersion => 'Версия файла';

  @override
  String get steamBuild => 'Номер сборки Steam';

  @override
  String get steamSize => 'Размер на диске';

  @override
  String get steamId => 'ID приложения';

  @override
  String get steamAbout => 'Описание';

  @override
  String get steamCommunity => 'Центр сообщества';

  @override
  String get steamWorkshop => 'Мастерская';

  @override
  String get steamOpenWorkshop => 'Открыть мастерскую в Steam';

  @override
  String get steamNoWorkshop => 'Приложение не поддерживает мастерскую Steam';

  @override
  String get steamNoDescription =>
      'Описание из магазина пока недоступно. Можно попробовать запустить приложение.';

  @override
  String get steamUnknown => 'Нет данных';

  @override
  String get steamAuthHint =>
      'При необходимости войдите или выберите вариант запуска в окне Steam на удалённом компьютере.';

  @override
  String get steamTarget => 'Удалённый компьютер';

  @override
  String get steamNoHost =>
      'Нет компьютеров Windows в сети с включённым быстрым запуском.';

  @override
  String get steamLoading => 'Чтение библиотеки Steam';

  @override
  String get steamOpenError => 'Не удалось открыть ссылку. Повторите позже.';

  @override
  String get steamDetails => 'Подробнее';

  @override
  String get steamAlreadyAdded =>
      'Приложение уже в быстром запуске этого компьютера.';

  @override
  String get steamSaved => 'Сохранено';

  @override
  String get crashReporting => 'Отправлять отчёты об ошибках и сбоях';

  @override
  String get crashReportingHint =>
      'После входа администратору отправляются UID аккаунта, способ входа, исходный текст ошибки, стек вызовов и данные среды выполнения. При отключении неотправленные отчёты удаляются.';

  @override
  String get crashReportingFailed =>
      'Не удалось сохранить настройки отчётов. Проверьте разрешения на доступ к хранилищу.';

  @override
  String get factorPassword => 'Пароль для входа';

  @override
  String get factorOtp => 'Шестизначный код из приложения-аутентификатора';

  @override
  String get factorFailed => 'Проверка не завершена. Повторите позже.';

  @override
  String get factorPhoneTitle => 'Подтверждение входа на телефоне';

  @override
  String get factorPhoneDenied => 'Этот вход отклонён.';

  @override
  String get factorPhoneExpired =>
      'Запрос на подтверждение истёк. Начните вход заново.';

  @override
  String get factorPhoneDisable => 'Отключить подтверждение на телефоне';

  @override
  String get factorPhoneDisabled => 'Подтверждение на телефоне отключено.';

  @override
  String get factorPhoneConfirm => 'Подтвердить';

  @override
  String get factorPhoneSeconds => 'Осталось времени';

  @override
  String get factorPhoneUseCode => 'Использовать приложение-аутентификатор';

  @override
  String get hardwareKeyCancel => 'Отмена';

  @override
  String get hardwareKeyLinuxHint =>
      'Подключите ключ безопасности FIDO2. При необходимости введите ПИН-код ключа и коснитесь его. Если у ключа есть сканер отпечатков, поле можно оставить пустым.';

  @override
  String get hardwareKeyLinuxPin =>
      'ПИН-код ключа безопасности (необязательно)';

  @override
  String get hardwareKeyLinuxFailed =>
      'Не удалось использовать ключ безопасности. Убедитесь, что установлен libfido2, подключите только один ключ FIDO2 с проверкой пользователя и повторите попытку.';

  @override
  String get factorPhoneSend => 'Отправить на телефон для подтверждения';

  @override
  String get factorPhoneInstructions =>
      'Откройте Osmium на привязанном телефоне. Проверьте устройство, с которого выполняется вход, введите число ниже и подтвердите.';

  @override
  String get factorPhoneWaiting => 'Ожидание подтверждения на телефоне';

  @override
  String get factorEmailSend => 'Получить код по почте';

  @override
  String get factorEmailCode => 'Код из письма';

  @override
  String get factorEmailSent =>
      'Введите шестизначный код для указанного ниже адреса почты.';

  @override
  String get factorEmailRetry => 'Отправить код повторно';

  @override
  String get factorEmailWrong => 'Код из письма недействителен или устарел.';

  @override
  String get factorEmailExisting => 'Ввести полученный по почте код';

  @override
  String get factorPhoneSetupOnMobile =>
      'Привяжите телефон в разделе «Аккаунт и безопасность» мобильного приложения.';

  @override
  String get factorPhoneManage => 'Настроить подтверждение на телефоне';

  @override
  String get feedbackTitle => 'Сообщить о проблеме';

  @override
  String get feedbackSuggest => 'Предложить функцию';

  @override
  String get feedbackNew => 'Написать отзыв';

  @override
  String get feedbackMine => 'Мои обращения';

  @override
  String get feedbackUpdate => 'Дополнить публикацию';

  @override
  String get feedbackUpload => 'Загрузить и продолжить';

  @override
  String get feedbackLatest => 'Загрузить последний журнал';

  @override
  String get feedbackLocal => 'Локальные журналы сеансов (до 6, всего 10 МБ)';

  @override
  String get feedbackHint =>
      'При продолжении будут загружены полные журналы выбранных сеансов. Их увидите только вы и администраторы. Публичные IP-адреса будут скрыты, локальные адреса и остальные данные сохранятся. На странице обратной связи можно просмотреть журналы и прикрепить их к новой или существующей публикации.';

  @override
  String get feedbackSizeExceeded =>
      'Общий размер журналов превышает 10 МБ. Выберите меньше журналов и повторите попытку.';

  @override
  String get feedbackLegacy => 'Старый журнал, аккаунт не проверен';

  @override
  String get feedbackHost => 'Хост';

  @override
  String get feedbackController => 'Клиент';

  @override
  String get feedbackEmpty =>
      'На устройстве пока нет журналов сеансов. Можно сразу написать отзыв.';

  @override
  String get feedbackManual =>
      'Войти в Osmium можно на странице обратной связи. Чтобы прикрепить локальные журналы, сначала войдите на официальный сервер в приложении.';

  @override
  String get feedbackOpenFailed =>
      'Не удалось открыть страницу обратной связи. Повторите попытку или войдите вручную и отправьте отзыв без журналов.';

  @override
  String get feedbackWeb => 'Войти вручную';

  @override
  String get feedbackReadFailed =>
      'Не удалось прочитать локальные журналы. Можно сразу написать отзыв.';

  @override
  String get superScreen => 'Суперэкран';

  @override
  String get superScreenStart => 'Включить суперэкран';

  @override
  String get superScreenAdjust => 'Настроить суперэкран';

  @override
  String get superScreenExit => 'Выйти из режима суперэкрана';

  @override
  String get superScreenHint =>
      'Будет использоваться только виртуальный экран. Физические мониторы хоста погаснут и могут ненадолго загореться при изменении параметров. При выходе или отключении прежняя схема восстановится. Только для устройств одного аккаунта. Частота 30–240 Гц, в 4K до 144 Гц.';

  @override
  String get superScreenLocal => 'Локальный экран';

  @override
  String get superScreenPreset =>
      'Выберите готовый вариант или задайте параметры ниже';

  @override
  String get superScreenInvalid =>
      'Введите чётное значение от 320 до 3840 пикселей. Короткая сторона - до 2160. Частота 30–240 Гц, максимальная скорость вывода пикселей соответствует 4K при 144 Гц.';

  @override
  String get aBXYFaceSwapActive => 'Кнопки A/B и X/Y поменяны местами';

  @override
  String get about => 'О приложении';

  @override
  String get absoluteMouseMode => 'Абсолютное позиционирование мыши';

  @override
  String get accessCode => 'Введите код доступа';

  @override
  String get accessCodeLabel => 'Код доступа';

  @override
  String get accessDeniedWhileReadingTheTargetFolder =>
      'Нет доступа к этой папке на удалённом компьютере';

  @override
  String get accessSecurity => 'Доступ и безопасность';

  @override
  String get accessibility => 'Универсальный доступ';

  @override
  String get accessibilityPermissionHint =>
      'В «Системных настройках» откройте «Универсальный доступ» и разрешите Osmium управлять клавиатурой и мышью.';

  @override
  String accessibleFoldersHint(Object folders) {
    return 'Доступны папка $folders и её подпапки.';
  }

  @override
  String get accessibleRootHint =>
      'Доступны корневой каталог и подключённые внешние диски, кроме отдельных виртуальных системных каталогов.';

  @override
  String get account => 'Управление аккаунтом';

  @override
  String accountActionPrompt(Object action) {
    return 'Действие с аккаунтом: $action?';
  }

  @override
  String get accountEmail => 'Почта аккаунта';

  @override
  String get accountLinkedElsewhere =>
      'Этот аккаунт уже привязан к другому аккаунту Osmium';

  @override
  String get accountLockedHint =>
      'Действует защитная блокировка. Сначала разблокируйте аккаунт.';

  @override
  String get accountRequiredForSession =>
      'Начать управление можно только после входа в действующий аккаунт. На хосте вход не нужен.';

  @override
  String get accountSecurity => 'Аккаунт и безопасность';

  @override
  String get accountSecurityLock => 'Защитная блокировка аккаунта';

  @override
  String get accountServiceUnavailable => 'Нет связи с сервисом аккаунтов';

  @override
  String get actionCancel => 'Отмена';

  @override
  String get actionConfirm => 'ОК';

  @override
  String get actionContinue => 'Продолжить';

  @override
  String get actionDelete => 'Удалить';

  @override
  String get actionFailedTryAgain => 'Ошибка операции. Повторите попытку.';

  @override
  String get actionOk => 'ОК';

  @override
  String get actionRemove => 'Удалить';

  @override
  String get actionRetry => 'Повторить';

  @override
  String get actionSave => 'Сохранить';

  @override
  String get active => ' (действует)';

  @override
  String get activeLabel => 'Всё в порядке';

  @override
  String get activityMonitor => 'Мониторинг системы';

  @override
  String get add => 'Добавить';

  @override
  String get addAndManage => 'Добавление и управление';

  @override
  String get addApp => 'Добавить программу';

  @override
  String get addDisplay => 'Добавить дополнительный экран';

  @override
  String get addFolder => 'Добавить папку';

  @override
  String get addMapping => 'Добавить проброс порта';

  @override
  String get addPermissionHint =>
      'Нажмите + под списком разрешений, чтобы добавить приложение. После выдачи разрешения на запись экрана перезапустите Osmium.';

  @override
  String get addQuickLaunchApp => 'Добавить программу в быстрый запуск';

  @override
  String get addRule => 'Добавить правило';

  @override
  String get advancedOptions => 'Дополнительные параметры';

  @override
  String get afterEachSession => 'Обновлять после каждого сеанса';

  @override
  String get allComputers => 'Все компьютеры';

  @override
  String get allow => 'Разрешить';

  @override
  String get allowCaptureSettingsDuringSession =>
      'Разрешить изменение настроек захвата во время сеанса';

  @override
  String get allowControllerFileTransfers =>
      'Разрешить клиенту передавать файлы';

  @override
  String get allowFileTransfersBetweenMyDevices =>
      'Разрешить передачу файлов устройствам аккаунта';

  @override
  String get allowKeyboardAndMouseControl =>
      'Разрешить управление клавиатурой и мышью';

  @override
  String get allowScreenRecording => 'Разрешить запись экрана';

  @override
  String get macPermissionHelp => 'Разрешение выдано, но не действует?';

  @override
  String get macPermissionRepairHint =>
      'В разделе «Конфиденциальность и безопасность» системных настроек выберите «Запись экрана и системного звука» для записи экрана или «Универсальный доступ» для клавиатуры и мыши.\n\nРазрешения могут относиться к другой копии приложения. Если приложение изменено или подписано заново, сначала установите исходную подписанную версию в «Программы». Нажмите «-», чтобы удалить старую запись Osmium, затем «+», чтобы добавить текущее приложение, и включите разрешения. Полностью закройте все копии и откройте только что добавленную.';

  @override
  String get macPermissionInstallHint =>
      'Скопируйте Osmium в «Программы», закройте текущую копию, откройте приложение из «Программ» и выдайте разрешения.';

  @override
  String get revealCurrentApp => 'Показать текущее приложение в Finder';

  @override
  String get allowLabel => 'Разрешить подключение';

  @override
  String get allowMapping => 'Разрешить проброс';

  @override
  String get allowMyDevicesToAccessThisFolder =>
      'Разрешить устройствам аккаунта доступ к этой папке';

  @override
  String get allowOpenAtLoginInSystemSettings =>
      'Разрешите открытие при входе в системных настройках.';

  @override
  String get allowPortMapping => 'Разрешить проброс порта?';

  @override
  String get allowPrivacyScreen => 'Разрешить скрытие экрана';

  @override
  String get allowQuickLaunch => 'Разрешить быстрый запуск программ';

  @override
  String get allowRemoteAssist => 'Разрешить удалённую помощь';

  @override
  String get allowRemoteInputControl =>
      'Разрешить удалённый ввод с клавиатуры, мыши и геймпада';

  @override
  String get allowRemotePowerControlFromSameAccount =>
      'Разрешить устройствам аккаунта удалённо включать, выключать и перезагружать компьютер';

  @override
  String get allowRemoteShellAssistance =>
      'Разрешить удалённую помощь через оболочку?';

  @override
  String get allowViewingOnly => 'Разрешить просмотр без управления';

  @override
  String get alternateSignInHint =>
      'По-прежнему можно войти по почте, QR-коду или ключу входа.';

  @override
  String get appReadyForRemoteControl =>
      'Окно программы на переднем плане. Запуск удалённого управления…';

  @override
  String get appUpgradeRequired =>
      'Эта версия клиента отключена. Обновите до последней версии.';

  @override
  String get appearance => 'Тема оформления';

  @override
  String get audio => 'Звук';

  @override
  String get audioInput => 'Звук и ввод';

  @override
  String get audioOn => 'Звук включён';

  @override
  String get audioPermissions => 'Звук и разрешения';

  @override
  String get authenticatingFileChannel =>
      'Проверка подлинности файлового канала';

  @override
  String get authorizationExpired => 'Срок авторизации истёк';

  @override
  String get authorizationTimedOutPleaseTryAgain =>
      'Время подтверждения входа истекло. Повторите попытку.';

  @override
  String get authorizationWasnTCompletedPleaseTryAgain =>
      'Авторизация не завершена. Повторите попытку.';

  @override
  String get authorizeRemoteAccess => 'Разрешить удалённое подключение';

  @override
  String get authorizeRemoteAccess1PermissionNeeded =>
      'Разрешить подключение (нужно ещё 1 разрешение)';

  @override
  String get authorizeRemoteAccess2PermissionsNeeded =>
      'Разрешить подключение (нужно ещё 2 разрешения)';

  @override
  String get auto => 'Автоматически';

  @override
  String get autoAdjustBitrate =>
      'Автоматически подбирать рекомендуемый битрейт';

  @override
  String get autoGeneratedOrCustomUsername =>
      'Создайте имя автоматически или введите своё';

  @override
  String get autoLabel => 'Автовыбор';

  @override
  String automaticOrByteRange(Object min, Object max) {
    return '0 - автоматически или от $min до $max байт';
  }

  @override
  String get automationPermissionHint =>
      'В системных настройках раздела «Автоматизация» разрешите Osmium управлять System Events.';

  @override
  String get av1HardwareUnsupported =>
      'Этот Mac не поддерживает аппаратное декодирование AV1. Смените кодек в настройках.';

  @override
  String get av1Unavailable => 'AV1 (недоступно)';

  @override
  String get avatar => 'Фото профиля';

  @override
  String get avatarChangeCooldown => 'Фото недавно изменено. Повторите позже.';

  @override
  String avatarRetry(Object remaining) {
    return 'Изменить фото можно через $remaining.';
  }

  @override
  String get avatarReviewApproved => 'Фото профиля одобрено и обновлено.';

  @override
  String get avatarReviewRejected =>
      'Фото не прошло проверку. Откройте центр сообщений.';

  @override
  String get avatarReviewRejectedBody =>
      'Новое фото профиля не прошло проверку. Прежнее фото сохранено. Выберите чёткое статичное изображение, соответствующее правилам сообщества, и загрузите его в настройках аккаунта.';

  @override
  String get avatarReviewRejectedTitle => 'Фото профиля не прошло проверку';

  @override
  String get avatarReviewUnavailable =>
      'Проверка фото временно недоступна. Загрузите фото позже.';

  @override
  String get avatarSizeOrFormatError =>
      'Недопустимое фото профиля или слишком большой файл';

  @override
  String get avatarZoom => 'Масштаб фото';

  @override
  String get back => 'Назад';

  @override
  String get beingControlled => 'Этим устройством управляют удалённо';

  @override
  String get blacklistedByHost =>
      'Владелец аккаунта на хосте заблокировал вас. Удалённое управление недоступно.';

  @override
  String blankUsesDefault(Object defaultValue) {
    return 'Пусто - по умолчанию ($defaultValue)';
  }

  @override
  String get block => 'Заблокировать';

  @override
  String get blockController => 'Заблокировать управляющего пользователя…';

  @override
  String get blockTheCurrentController =>
      'Заблокировать пользователя, который сейчас управляет устройством?';

  @override
  String get blocklist => 'Заблокированные';

  @override
  String get blocklistIsEmpty => 'Список блокировок пуст';

  @override
  String get bossKey => 'Клавиша быстрого скрытия';

  @override
  String get bossKeyCaptureHint => 'Нажмите сочетание клавиш…';

  @override
  String get bossKeyConflict =>
      'Конфликт со встроенным сочетанием клавиш сеанса';

  @override
  String get bossKeyInvalid =>
      'Используйте модификатор вместе с A–Z, 0–9 или F1–F24.';

  @override
  String get bossKeyRegisterFailed =>
      'Не удалось назначить сочетание. Выберите другое.';

  @override
  String get bossKeyResetDefault => 'Восстановить по умолчанию';

  @override
  String get bossKeyShortcutTitle => 'Настроить клавишу быстрого скрытия';

  @override
  String get bounceDockIconOnConnection => 'Уведомлять о подключении в Dock';

  @override
  String get browserVerificationHint =>
      'После проверки в браузере Osmium продолжит вход.';

  @override
  String get buttonA => 'Кнопка A';

  @override
  String get buttonB => 'Кнопка B';

  @override
  String get buttonX => 'Кнопка X';

  @override
  String get buttonY => 'Кнопка Y';

  @override
  String get bypassLocalProxy => 'Обходить локальный прокси';

  @override
  String byteCount(Object count) {
    return '$count байт';
  }

  @override
  String get canTFindOsmiumInTheList => 'Osmium нет в списке?';

  @override
  String get canTStartTheMicrophone => 'Не удалось включить микрофон';

  @override
  String get cancel => 'Отменить ожидание';

  @override
  String get cancelLabel => 'Отменить подключение';

  @override
  String get cannotAccessThisFolderChooseAnotherFolder =>
      'Нет доступа к папке. Выберите другую.';

  @override
  String get cannotConnectToThisDeviceItself =>
      'Нельзя подключиться к самому себе';

  @override
  String get cannotEstablishAnEncryptedFileChannel =>
      'Не удалось установить зашифрованный файловый канал';

  @override
  String get cannotReadFolder => 'Не удалось прочитать папку';

  @override
  String get captureEncoding => 'Захват и кодирование';

  @override
  String get captureGamepadInBackground =>
      'Принимать ввод с геймпада и в неактивном окне';

  @override
  String get captureLocalCursor => 'Захватывать локальный указатель мыши';

  @override
  String get capturePolicy => 'Параметры захвата';

  @override
  String get captureSecurity => 'Захват и безопасность';

  @override
  String get captureSystemKeys => 'Перехватывать системные сочетания клавиш';

  @override
  String get change => 'Изменить';

  @override
  String get changeAvatar => 'Сменить фото';

  @override
  String get changeEmail => 'Сменить почту';

  @override
  String get changeImage => 'Сменить изображение';

  @override
  String characterLimit(Object max) {
    return 'До $max символов';
  }

  @override
  String get checkForUpdates => 'Проверить обновления';

  @override
  String get checkRemoteAccessAgain => 'Проверить удалённое подключение снова';

  @override
  String get checkTheSignInDetailsBeforeConfirming =>
      'Перед подтверждением проверьте данные входа.';

  @override
  String get checking => 'Проверка…';

  @override
  String get chooseADeviceToUseAsADisplay =>
      'Выберите устройство для дополнительного экрана';

  @override
  String get chooseAJpgPngOrBmpImageUp =>
      'Не удалось импортировать изображение. Выберите JPG, PNG или BMP размером до 64 МБ.';

  @override
  String get chooseAppOrFolder =>
      'Сначала выберите или укажите папку и путь к программе.';

  @override
  String get chooseFolder => 'Выбрать папку';

  @override
  String get chooseImage => 'Выбрать изображение';

  @override
  String get chooseSaveLocation => 'Выбрать место сохранения';

  @override
  String get clear => 'Очистить историю';

  @override
  String get clearBinding => 'Снять назначение';

  @override
  String get clearRecentConnections => 'Очистить историю недавних подключений?';

  @override
  String get clientUpdateRequired => 'Требуется обновление клиента';

  @override
  String get clipboard => 'Буфер обмена';

  @override
  String get clipboardFileDirection =>
      'Направление передачи файлов через буфер';

  @override
  String get clipboardLimitMib => 'Лимит буфера обмена (МиБ)';

  @override
  String clipboardReadyToPaste(Object name) {
    return 'Файл $name готов к вставке';
  }

  @override
  String get clipboardSizeLimit => 'Лимит размера буфера обмена';

  @override
  String get clipboardSync => 'Состояние синхронизации буфера';

  @override
  String get clipboardSyncCanceled => 'Синхронизация буфера отменена';

  @override
  String get clipboardSyncDenied => 'Хост не разрешает синхронизацию буфера';

  @override
  String get clipboardSyncDisabled => 'Буфер обмена отключён';

  @override
  String get clipboardSyncEnabled => 'Синхронизация буфера включена';

  @override
  String get clipboardSyncFailed => 'Ошибка синхронизации буфера';

  @override
  String get clipboardSyncHint =>
      'Текст, изображения и другие данные, кроме файлов, нельзя вставить при превышении лимита.';

  @override
  String get clipboardSyncPaused => 'Синхронизация буфера приостановлена';

  @override
  String get clipboardSyncPending =>
      'Включено локально. Нет подтверждения с другой стороны.';

  @override
  String clipboardSyncStatusLabel(Object prefix) {
    return '$prefixПоказывать состояние синхронизации буфера';
  }

  @override
  String get clipboardSyncedFromHost => 'Буфер обмена получен с хоста';

  @override
  String get clipboardSyncedToHost => 'Буфер обмена передан на хост';

  @override
  String get clipboardTooLargeToPaste =>
      'Содержимое буфера слишком велико для вставки';

  @override
  String get clipboardTransferFailed => 'Буфер обмена не синхронизирован';

  @override
  String get closeAndDisconnect => 'Закрыть и отключиться';

  @override
  String get closeRemoteWindowPrompt =>
      'При закрытии окна это соединение прервётся.';

  @override
  String get closeTheFileTransferWindowAndTryAgain =>
      'Не удалось открыть окно передачи файлов. Закройте его и повторите попытку.';

  @override
  String get closeTheRemoteWindow => 'Закрыть окно управления?';

  @override
  String get cloudRelayConnectionTimedOut =>
      'Время подключения к облачному ретранслятору истекло';

  @override
  String get cloudRelayOnly => 'Только облачный ретранслятор';

  @override
  String get code => 'Код подтверждения:';

  @override
  String get codeConfirmation => 'Код и подтверждение на устройстве';

  @override
  String get commandKeyMapping => 'Назначение клавиши Command';

  @override
  String get compact => 'Кратко';

  @override
  String get completeYourAccountSecuritySetup =>
      'Завершите настройку защиты аккаунта.';

  @override
  String get confirm => 'Подтвердить добавление';

  @override
  String get confirmBeforeClosingARemoteWindow =>
      'Подтверждать закрытие окна сеанса';

  @override
  String get confirmPassword => 'Подтверждение пароля';

  @override
  String get confirmPasswordLabel => 'Подтвердить пароль аккаунта';

  @override
  String get confirmRecoveryEmail => 'Подтвердить резервную почту';

  @override
  String get confirmSignInOnYourPhone => 'Подтвердите вход на телефоне.';

  @override
  String get confirmUpload => 'Подтвердить и загрузить';

  @override
  String get confirmationTimedOut => 'Время ожидания подтверждения истекло.';

  @override
  String get connect => 'Подключиться';

  @override
  String get connectADeviceToAddAMapping =>
      'Подключитесь к устройству, чтобы добавить правила проброса портов.';

  @override
  String get connectAsDisplay => 'Подключить как дополнительный экран';

  @override
  String get connectDevice => 'Начать помощь';

  @override
  String get connectToADeviceToEnableMappings =>
      'Перед включением проброса портов подключитесь к устройству.';

  @override
  String get connected => 'Подключено';

  @override
  String connectedCount(Object count) {
    return 'Подключено экранов: $count';
  }

  @override
  String get connecting => ' - подключение…';

  @override
  String get connectingLabel => 'Подключение…';

  @override
  String connectingTo(Object device) {
    return 'Подключение - $device';
  }

  @override
  String get connectingToTheCloudRelay =>
      'Подключение к облачному ретранслятору';

  @override
  String connectionException(Object error) {
    return 'Ошибка соединения: $error';
  }

  @override
  String get connectionFailed => 'Не удалось подключиться';

  @override
  String get connectionLost => 'Соединение прервано';

  @override
  String get connectionPromptsOff =>
      'Запрос подтверждения подключения отключён';

  @override
  String get connectionPromptsOn => 'Запрос подтверждения подключения включён';

  @override
  String connectionRejectedReason(Object reason) {
    return 'Подключение отклонено - $reason';
  }

  @override
  String get ipv6Direct => 'Напрямую по IPv6';

  @override
  String get ipv6DirectHint =>
      'Для новых прямых соединений по IPv6 включите параметр на обоих устройствах. По умолчанию используется IPv4 P2P, в локальной сети всегда IPv4.';

  @override
  String get conservativeNatPunch => 'Щадящий режим обхода NAT';

  @override
  String get constantFrameRateHint =>
      'Передавать с заданной частотой даже неподвижное изображение.';

  @override
  String get contactingTheHost => 'Связь с удалённым хостом';

  @override
  String get continueLabel => 'Далее';

  @override
  String get controlling => 'Управление активно';

  @override
  String get controlCenter => 'Центр управления';

  @override
  String get controlPartnerDevice => 'Управление устройством партнёра';

  @override
  String get controlThisDevice => 'Удалённое управление этим устройством';

  @override
  String get controller => 'Выберите контроллер';

  @override
  String controllerAndHost(Object controller, Object host) {
    return '$controller управляет устройством $host';
  }

  @override
  String get controllerBehavior => 'Настройки управления геймпадом';

  @override
  String get controllerHostOnly => 'Только клиент → хост';

  @override
  String get copied => 'Скопировано ✓';

  @override
  String get copyAndPasteBothWays => 'Копирование и вставка в обе стороны';

  @override
  String get copyClose => 'Скопировать и закрыть';

  @override
  String get copyDeviceId => 'Скопировать идентификатор';

  @override
  String get copySetupKey => 'Скопировать ключ настройки';

  @override
  String get copyShare => 'Скопировать и поделиться';

  @override
  String get couldNotChangeThisMacosSetting =>
      'Не удалось изменить этот параметр macOS.';

  @override
  String get couldNotCheckForUpdates => 'Не удалось проверить обновления';

  @override
  String get couldNotConnectToCloudRelay =>
      'Не удалось подключиться к облачному ретранслятору';

  @override
  String get couldNotConnectToTheRemoteDevice =>
      'Не удалось подключиться для удалённого управления.';

  @override
  String get couldNotGenerateQrCode => 'Не удалось создать QR-код';

  @override
  String get couldNotGetTheTwoStepVerificationKey =>
      'Не удалось получить ключ двухэтапной проверки';

  @override
  String get couldNotLoadHistory => 'Не удалось получить записи';

  @override
  String get couldNotLoadTheNativeEngine =>
      'Не удалось загрузить модуль управления. Перезапустите Osmium и повторите попытку.';

  @override
  String get couldNotOpenBrowser => 'Не удалось открыть браузер';

  @override
  String get couldNotOpenFileTransfer =>
      'Не удалось открыть окно передачи файлов';

  @override
  String get couldNotOpenSessionWindow => 'Не удалось открыть окно управления';

  @override
  String get couldNotOpenSystemSettings =>
      'Не удалось открыть системные настройки';

  @override
  String get couldNotOpenTheFolderPicker =>
      'Не удалось открыть окно выбора папки.';

  @override
  String get couldNotOpenTheLink => 'Не удалось открыть ссылку';

  @override
  String get couldNotReadAppVersion => 'Не удалось прочитать версию приложения';

  @override
  String get couldNotReadHostPermissionsTryAgain =>
      'Не удалось проверить разрешения хоста. Повторите попытку.';

  @override
  String get couldNotReadImage => 'Не удалось прочитать изображение';

  @override
  String get couldNotReadImageChooseADifferentImage =>
      'Не удалось прочитать выбранное изображение. Попробуйте другое.';

  @override
  String get couldNotSignOutThisDevice => 'Не удалось выйти на устройстве';

  @override
  String get couldNotStartLinking => 'Не удалось начать привязку';

  @override
  String get couldNotStartTheExtendedDisplayStream =>
      'Не удалось запустить трансляцию дополнительного экрана на хосте';

  @override
  String get couldnTCreateTheLoginKey => 'Не удалось создать ключ входа';

  @override
  String get couldnTFindTheAccount => 'Не удалось найти аккаунт';

  @override
  String get couldnTGetTheLoginKey => 'Не удалось получить ключ входа';

  @override
  String get couldnTLoadLinkedPlatformAccounts =>
      'Не удалось получить данные о привязке сторонних аккаунтов';

  @override
  String get couldnTLoadQuickLaunchApps =>
      'Не удалось загрузить список быстрого запуска';

  @override
  String get couldnTLoadTheAccount => 'Не удалось получить данные аккаунта';

  @override
  String get couldnTLoadTheDeviceList =>
      'Не удалось загрузить список устройств';

  @override
  String get couldnTRemoveTheLoginKey => 'Не удалось удалить ключ входа';

  @override
  String get couldnTRemoveTheRecoveryEmail =>
      'Не удалось удалить резервную почту';

  @override
  String get couldnTSend => 'Ошибка отправки';

  @override
  String get couldnTSendTheCode => 'Не удалось отправить код';

  @override
  String get couldnTSetThePassword => 'Не удалось задать пароль';

  @override
  String get couldnTStartLinkingPleaseTryAgain =>
      'Не удалось начать привязку. Повторите попытку.';

  @override
  String get couldnTStartTheSignInPleaseTryAgain =>
      'Не удалось начать вход. Повторите попытку.';

  @override
  String get couldnTUnlinkPleaseTryAgain =>
      'Не удалось отменить привязку. Повторите попытку.';

  @override
  String get couldnTUpdateTheEmail => 'Не удалось обновить почту';

  @override
  String get couldnTUpdateTheProfile => 'Не удалось обновить профиль';

  @override
  String get couldnTUpdateTheRecoveryEmail =>
      'Не удалось обновить резервную почту';

  @override
  String get create => 'Создать';

  @override
  String get createAccount => 'Создать аккаунт';

  @override
  String get cropAvatar => 'Обрезать фото';

  @override
  String get cropAvatarReset => 'Сбросить';

  @override
  String get cropAvatarRotate => 'Повернуть';

  @override
  String get currentEmail => 'Текущая почта';

  @override
  String get custom => 'Своё значение';

  @override
  String get customFrameRate => 'Своя частота кадров';

  @override
  String get customResolution => 'Своё разрешение';

  @override
  String customResolutionLabel(Object width, Object height) {
    return 'Своё - $width×$height';
  }

  @override
  String get dPadDown => 'Крестовина ↓';

  @override
  String get dPadLeft => 'Крестовина ←';

  @override
  String get dPadRight => 'Крестовина →';

  @override
  String get dPadUp => 'Крестовина ↑';

  @override
  String get dailySessionLimit =>
      'Сегодня было много сеансов. Подтвердите, что вы человек, чтобы продолжить.';

  @override
  String get dark => 'Тёмная';

  @override
  String defaultServerName(Object server) {
    return 'Официальный сервер ($server)';
  }

  @override
  String get deleteAccount => 'Удалить аккаунт';

  @override
  String deleteItemPrompt(Object name) {
    return 'Удалить «$name»?';
  }

  @override
  String get deny => 'Отклонить';

  @override
  String get destinationExistsOrFolderChanged =>
      'Файл уже существует или папка изменилась';

  @override
  String get destinationFolderChanged => 'Папка назначения изменилась';

  @override
  String get detailsMode => 'Подробно';

  @override
  String get detectedNetworkAdapter =>
      'Обнаруженные физические сетевые адаптеры';

  @override
  String get device => 'Устройства';

  @override
  String get deviceAnnotationsSaveFailed =>
      'Не удалось сохранить. Повторите позже.';

  @override
  String get deviceConfirmationTimedOut =>
      'Время ожидания подтверждения устройства истекло';

  @override
  String get deviceDisplayName => 'Отображаемое имя устройства';

  @override
  String deviceFingerprint(Object fingerprint) {
    return 'Отпечаток устройства  $fingerprint';
  }

  @override
  String get deviceId => 'ID этого устройства';

  @override
  String get deviceIdConflictPleaseTryAgain =>
      'Конфликт ID устройств. Повторите попытку.';

  @override
  String get deviceNameUpdated => 'Имя устройства обновлено';

  @override
  String get deviceNote => 'Заметка об устройстве';

  @override
  String get deviceOperationFailed =>
      'Не удалось завершить действие. Проверьте сеть и состояние компьютера, затем повторите попытку.';

  @override
  String get deviceRemoved => 'Устройство удалено';

  @override
  String get deviceSignedOut => 'Выход на устройстве выполнен';

  @override
  String get deviceStatusChangedRefreshAndTryAgain =>
      'Состояние устройства изменилось. Обновите список и повторите попытку.';

  @override
  String get deviceTagBlue => 'Синий';

  @override
  String get deviceTagColor => 'Цвет метки';

  @override
  String get deviceTagGreen => 'Зелёный';

  @override
  String get deviceTagNone => 'Цвет по умолчанию';

  @override
  String get deviceTagOrange => 'Оранжевый';

  @override
  String get deviceTagPurple => 'Фиолетовый';

  @override
  String get deviceTagRed => 'Красный';

  @override
  String get deviceUnavailable => 'Устройство сейчас недоступно';

  @override
  String get devices => 'Управление устройствами';

  @override
  String directAndRelayFailed(Object directError, Object relayError) {
    return 'Ошибка подключения ($directError, $relayError)';
  }

  @override
  String directConnectionRetry(Object attempt, Object total) {
    return 'Повторное прямое подключение (попытка $attempt из $total)...';
  }

  @override
  String get directP2PConnectionFailed =>
      'Не удалось подключиться напрямую или по P2P';

  @override
  String get directVideoUdpPacketSize =>
      'Размер UDP-пакета видео при прямом подключении';

  @override
  String get directoryListingExpired =>
      'Удалённая папка изменилась или список устарел. Обновите список.';

  @override
  String get disablePrivacyScreen => 'Восстановить изображение';

  @override
  String get disabled => 'Выключено';

  @override
  String get disconnect => 'Отключить';

  @override
  String get disconnectAndBlockHint =>
      'Сеанс завершится. Этот аккаунт больше не сможет управлять устройствами вашего аккаунта.';

  @override
  String get disconnectDisplay => 'Отключить дополнительный экран';

  @override
  String get disconnectLabel => 'Разорвать удалённое соединение';

  @override
  String get disconnectRemoteControl => 'Завершить управление';

  @override
  String get displayAlreadyConnected =>
      'Устройство уже подключено как дополнительный экран';

  @override
  String displayAlreadyConnectedLabel(Object device) {
    return '«$device» подключено как дополнительный экран';
  }

  @override
  String get displayDeviceBusy =>
      'Устройство занято и не может служить дополнительным экраном.';

  @override
  String get displayInvitationDeclined =>
      'Другая сторона отказалась подключиться как дополнительный экран';

  @override
  String displayInviteAccepted(Object device) {
    return '«$device» приняло приглашение. Подключение экрана…';
  }

  @override
  String displayInviteFailed(Object error) {
    return 'Не удалось пригласить: $error';
  }

  @override
  String displayInviteSent(Object device) {
    return 'Запрос на подключение экрана отправлен на «$device». Подтвердите его на устройстве…';
  }

  @override
  String get displayMenu => 'Монитор';

  @override
  String get displayName => 'Отображаемое имя';

  @override
  String get displayNameChangeCooldown =>
      'Имя недавно изменено. Повторите позже.';

  @override
  String displayNameRetry(Object remaining) {
    return 'Изменить имя можно через $remaining.';
  }

  @override
  String get displaySettings => 'Системные настройки дисплея';

  @override
  String get download => 'Скачать';

  @override
  String get downloadComplete => 'Загрузка завершена';

  @override
  String get downloadIncompleteOrFileAlreadyExists =>
      'Загрузка не завершена или файл уже существует';

  @override
  String get dragToRepositionScrollOrSlideToZoom =>
      'Перетащите фото для перемещения. Меняйте масштаб колёсиком или ползунком.';

  @override
  String get drives => 'Список дисков';

  @override
  String get duplicateFilename => 'Имя файла уже используется';

  @override
  String durationHours(Object hours) {
    return '$hours ч';
  }

  @override
  String durationHoursMinutes(Object hours, Object minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String durationMinutes(Object minutes) {
    return '$minutes мин';
  }

  @override
  String durationMinutesSeconds(Object minutes, Object seconds) {
    return '$minutes мин $seconds с';
  }

  @override
  String durationSeconds(Object seconds) {
    return '$seconds с';
  }

  @override
  String get edit => 'Изменить';

  @override
  String get editDeviceAnnotations => 'Заметка и цветовая метка';

  @override
  String get editMapping => 'Изменить проброс порта';

  @override
  String get editMappingText => 'Изменить текст назначений';

  @override
  String get editText => 'Изменить текст';

  @override
  String get email => 'Почта';

  @override
  String get emailAddress => 'Электронная почта';

  @override
  String get emailAddressDoesNotMatch =>
      'Адреса электронной почты не совпадают';

  @override
  String emailChangeCooldown(Object remaining) {
    return 'Почту можно менять раз в 24 часа. Повторите через $remaining.';
  }

  @override
  String get emailChangeLimit =>
      'Почту можно менять раз в 24 часа. Повторите позже.';

  @override
  String get emailNotLinked => 'Почта не привязана';

  @override
  String get emailVerificationCode => 'Код из письма';

  @override
  String get emailCodeSpamHint =>
      'Если вы запросили код, но письмо не пришло, проверьте папку «Спам».';

  @override
  String get enable2Fa => 'Включить 2FA';

  @override
  String get enableClipboardFilePastingByDefault =>
      'Включать вставку файлов из буфера по умолчанию';

  @override
  String get enableFixedSecurityCode => 'Включить постоянный код безопасности';

  @override
  String enableGamepadMapping(Object mapping) {
    return 'Включить проброс $mapping';
  }

  @override
  String get enableInput => 'Включить ввод';

  @override
  String get enableMicrophoneMayPlayOnHost =>
      'Включить микрофон (звук может быть слышен на хосте)';

  @override
  String get enablePrivacyScreen => 'Скрыть экран';

  @override
  String get enableSharedClipboardByDefault =>
      'Включать общий буфер обмена по умолчанию';

  @override
  String get enableTargetFileTransfer =>
      'Включите независимую передачу файлов на удалённом устройстве. Если она включена, убедитесь, что устройство и сервер поддерживают передачу файлов при отключённом удалённом управлении.';

  @override
  String get enableWindowsFileTransfer =>
      'Независимая передача файлов отключена. На компьютере Windows откройте «Настройки → Независимая передача файлов» и включите её.';

  @override
  String get encoderMode => 'Режим кодирования';

  @override
  String get encodingScaleHint =>
      'Если разрешение выше, видео уменьшается с сохранением пропорций. Физическое разрешение монитора не меняется.';

  @override
  String get encodingSizeHint =>
      'При превышении лимита видео уменьшается пропорционально. Разрешение удалённого монитора не меняется.';

  @override
  String get encryptedTransport => 'Шифрование передачи';

  @override
  String get encryptionScopeHint =>
      'Если сервер требует шифрования, соединение шифруется и при выключенной настройке.';

  @override
  String get engineIsnTReady => 'Движок не готов';

  @override
  String get enter065535 => 'Введите от 0 до 65535';

  @override
  String get enter6DigitCode => 'Введите шестизначный код подтверждения.';

  @override
  String get enterAFolderOrApplicationPathExeApp =>
      'Введите путь к папке или приложению (.exe, .app)';

  @override
  String get enterANameAValidHostAndPorts =>
      'Укажите название, действительный адрес назначения и порт от 1 до 65535.';

  @override
  String get enterAValidEmailAddress => 'Введите действительный адрес почты';

  @override
  String get enterAnAbsoluteLocalFolderPath =>
      'Введите абсолютный путь к локальной папке';

  @override
  String get enterAnotherDeviceS9DigitId =>
      'Введите 9-значный ID другого устройства';

  @override
  String get enterAtLeast8Characters =>
      'Введите пароль из 8 или более символов';

  @override
  String get enterDeviceId => 'Введите ID устройства';

  @override
  String get enterEmailAddress => 'Введите адрес почты';

  @override
  String enterFpsRange(Object min, Object max) {
    return 'Введите значение от $min до $max кадр/с';
  }

  @override
  String get enterLoginKeyStartingWithOsmk =>
      'Введите ключ входа, начинающийся с osmk_';

  @override
  String get enterPassword => 'Введите пароль';

  @override
  String enterRangeFromOne(Object max) {
    return 'Введите от 1 до $max';
  }

  @override
  String get enterRecoveryEmail => 'Введите резервный адрес почты';

  @override
  String get enterText => 'Ввести текст';

  @override
  String get enterTextLabel => 'Введите текст…';

  @override
  String get enterThe6DigitEmailCode => 'Введите шестизначный код из письма.';

  @override
  String get enterTheCodeFromYourAuthenticator =>
      'Введите код из приложения-аутентификатора';

  @override
  String get enterYourLoginKey => 'Введите ключ входа.';

  @override
  String get escReleasesTheMouse => 'Esc - освободить мышь';

  @override
  String get establishingADirectConnection => 'Установка прямого соединения';

  @override
  String get exitFullscreen => 'Выйти из полноэкранного режима';

  @override
  String get exitPrivacyModeShortcut =>
      'Нажмите ⌃⌥⇧P на этом компьютере, чтобы вернуть изображение и разорвать соединение.';

  @override
  String get extendThisScreen => 'Как дополнительный экран этого компьютера';

  @override
  String get extendedDisplay => 'Дополнительный монитор';

  @override
  String get extendedDisplayChange => 'Изменить';

  @override
  String get extendedDisplaySameAccount =>
      'Беспроводной дополнительный монитор доступен только устройствам одного аккаунта.';

  @override
  String get externalQr => ' - внешнее сканирование';

  @override
  String get failedToInitializeTheTransport =>
      'Не удалось начать сетевую передачу';

  @override
  String get failedToInitializeTheVideoCanvas =>
      'Не удалось показать удалённый экран. Подключитесь заново.';

  @override
  String get failedToStartTheDecoder => 'Не удалось начать сеанс декодирования';

  @override
  String get fileAccess => 'Доступ к файлам';

  @override
  String get fileAccessRevoked => 'Разрешение на передачу файлов отозвано';

  @override
  String get fileAlreadyExistsChooseAnotherLocalFolder =>
      'Файл с таким именем уже есть на устройстве. Выберите другую папку.';

  @override
  String get fileChangedBeforeTransfer => 'Файл изменился до начала передачи';

  @override
  String get fileChannelConnected => 'Файловый канал подключён';

  @override
  String get fileChannelDisconnected => 'Файловый канал отключён';

  @override
  String get fileDirectConnectionFailed =>
      'Прямое P2P-соединение не установлено. Передача файлов доступна только по P2P.';

  @override
  String get fileOperationTimedOut =>
      'Время ожидания операции с файлом истекло';

  @override
  String get fileProviderSettingsHint =>
      'В разделе «Объекты входа и расширения» включите файловый провайдер Osmium, чтобы видеть ход передачи в Finder.';

  @override
  String get fileReadyToPaste => 'Файл готов к вставке';

  @override
  String get fileSaveConflict =>
      'Файл уже существует или диск недоступен. Сохранить не удалось.';

  @override
  String get fileTooLarge => 'Файл слишком большой';

  @override
  String get fileTransfer => 'Передача файлов';

  @override
  String get fileTransferComplete => 'Передача файлов завершена';

  @override
  String get fileTransferDisconnected =>
      'Соединение для передачи файлов прервано';

  @override
  String get fileTransferFailed => 'Ошибка передачи файла';

  @override
  String fileTransferTitle(Object device) {
    return 'Передача файлов - $device';
  }

  @override
  String get fixedCodeLengthHint =>
      'Постоянный код безопасности должен содержать не менее 4 символов.';

  @override
  String get fixedFrameRate => 'Постоянная частота кадров';

  @override
  String get fixedSecurityCode => 'Использовать постоянный код безопасности';

  @override
  String get fixedSecurityCodeLabel => 'Постоянный код безопасности';

  @override
  String get folderPath => 'Путь к папке';

  @override
  String get folderUnavailable => 'Папка недоступна';

  @override
  String get frameRateLimit => 'Лимит частоты кадров';

  @override
  String get fullControl => 'Доступны мышь и клавиатура';

  @override
  String get fullscreen => 'Во весь экран';

  @override
  String get fullscreenLabel => 'Во весь экран';

  @override
  String gamepadBindingAssigned(Object button, Object target) {
    return 'Для [$button] назначено $target';
  }

  @override
  String gamepadBindingCleared(Object button) {
    return 'Назначение [$button] снято';
  }

  @override
  String gamepadListening(Object button) {
    return 'Ожидание ввода [$button] - нажмите кнопку или отклоните стик на геймпаде...';
  }

  @override
  String get gamepadMapper => 'Перенаправление геймпада';

  @override
  String get gamepadTestHint =>
      'Нажмите кнопку или стик на схеме геймпада, чтобы изменить назначение.';

  @override
  String get general => 'Основные';

  @override
  String get generate => 'Случайное имя';

  @override
  String get generatedMapping => 'Предпросмотр назначений';

  @override
  String get grantAccess => 'Выдать разрешение';

  @override
  String get grantFileAccess => 'Разрешить доступ к файлам';

  @override
  String get grantMicrophoneAccess => 'Разрешите доступ к микрофону.';

  @override
  String get granted => 'Доступ разрешён';

  @override
  String get guide => 'Кнопка Guide';

  @override
  String get hardwareEncoderUnavailable =>
      'На хосте недоступно аппаратное кодирование. Выберите автоматический режим или проверьте видеодрайвер.';

  @override
  String get hardwareEncoding => 'Аппаратное кодирование';

  @override
  String get hdrStreaming => 'Трансляция HDR';

  @override
  String get hdrStreamingHint =>
      'При включённом HDR на хосте передавать поток в 10-битном PQ с автоматическим тональным отображением.';

  @override
  String get hideCode => 'Скрыть код';

  @override
  String get hidePerformanceStats => 'Скрыть статистику производительности';

  @override
  String get holdStartForGamepadMouse =>
      'Удерживать Start для управления мышью с геймпада';

  @override
  String hostCodecUnsupported(Object codec) {
    return 'Хост не поддерживает текущий режим кодирования $codec';
  }

  @override
  String get hostControllerOnly => 'Только хост → клиент';

  @override
  String get hostDirectVideoUdpPacketSize =>
      'Размер UDP-пакета видео на хосте при прямом подключении';

  @override
  String hostEncoderInitFailed(Object codec) {
    return 'Не удалось инициализировать видеокодер $codec на хосте';
  }

  @override
  String get hostEncoderStopped =>
      'Видеокодер хоста перестал отвечать. Сеанс завершён. Подключитесь заново.';

  @override
  String hostEncoderUnavailable(Object codec) {
    return 'Хост не поддерживает аппаратное кодирование $codec или не может запустить его. Смените кодек или включите автоматический режим.';
  }

  @override
  String get hostEncryptionMismatch =>
      'Настройки шифрования не совпадают. Включите или отключите шифрование на обоих устройствах.';

  @override
  String get hostEndedTheSession => 'Хост завершил соединение';

  @override
  String get hostEngineUnavailable => 'Модуль хоста недоступен.';

  @override
  String get hostPermissionsExpired =>
      'Разрешения хоста истекли. Нажмите «Разрешить удалённое подключение».';

  @override
  String get hostScreenCaptureInitializationFailed =>
      'Не удалось начать захват экрана на хосте';

  @override
  String get hostTimedOut => 'Время ожидания ответа хоста истекло';

  @override
  String get hostTransferPermissionHint =>
      'На устройстве отключена независимая передача файлов. Проверьте разрешения в его настройках.';

  @override
  String get hostVideoEncoderInitializationFailed =>
      'Не удалось инициализировать видеокодер на хосте';

  @override
  String get hostVirtualAudioDriverIsUnavailable =>
      'Виртуальный аудиодрайвер хоста ещё не готов к включению';

  @override
  String get hostingRequiresMacos123OrLater =>
      'Для управления этим Mac нужна macOS 12.3 или новее.';

  @override
  String get imagesMustBe20MbOrSmaller => 'Размер изображения - до 20 МБ';

  @override
  String get inProgress => 'В процессе';

  @override
  String get inReview => 'На проверке';

  @override
  String get inUse => 'Под управлением';

  @override
  String get incoming => 'Хост';

  @override
  String get incomingConnectionAlerts => 'Уведомление о входящем подключении';

  @override
  String incomingConnectionPrompt(
    Object device,
    Object deviceId,
    Object action,
    Object ip,
  ) {
    return 'Устройство «$device» - $deviceId запрашивает действие «$action».\nIP-адрес источника: $ip\n\nРазрешить подключение?';
  }

  @override
  String get incomingRemoteControlRequest => 'Запрос на удалённое управление';

  @override
  String get incompatibleRemoteVersions =>
      'Версии Osmium несовместимы. Обновите Osmium на обоих устройствах и повторите попытку.';

  @override
  String get incorrect2FaCodePleaseTryAgain =>
      'Неверный одноразовый код. Повторите попытку.';

  @override
  String get incorrectAccessCode =>
      'Неверный код доступа. Удалённое устройство отклонило подключение.';

  @override
  String get incorrectCode => 'Неверный код подтверждения';

  @override
  String get incorrectEmailOrPassword => 'Неверный адрес почты или пароль';

  @override
  String get inputControlNotAllowed =>
      'Устройство ещё не разрешило управление мышью и клавиатурой';

  @override
  String get interfaceLanguage => 'Язык интерфейса';

  @override
  String get invalidAccessCode => 'Неверный код доступа';

  @override
  String get invalidAuthorizationSession =>
      'Недействительный сеанс авторизации';

  @override
  String get invalidDeviceId => 'Неверный идентификатор устройства';

  @override
  String get invalidOrRevokedLoginKey => 'Ключ входа недействителен или удалён';

  @override
  String get invalidQrSession => 'Недействительный сеанс сканирования';

  @override
  String get invalidResumeRequest =>
      'Недействительный запрос на возобновление передачи';

  @override
  String get invalidServerAddress =>
      'Введите действительный адрес сервера или оставьте поле пустым для официального сервера по умолчанию.';

  @override
  String get invalidSessionOrAccessDenied =>
      'Сеанс недействителен или нет прав на управление устройством';

  @override
  String get invalidSignInQrCode =>
      'QR-код входа отсутствует или недействителен';

  @override
  String invertedAxis(Object axis) {
    return '$axis (обратно)';
  }

  @override
  String get inviting => 'Отправка приглашения…';

  @override
  String itemCount(Object count) {
    return 'Элементов: $count';
  }

  @override
  String get keyGenerationFailed => 'Не удалось создать ключ';

  @override
  String get keyNegotiationFailed => 'Не удалось согласовать ключ';

  @override
  String get keyboardAndMouse => 'Управление клавиатурой и мышью';

  @override
  String get keyboardMousePermissionHint =>
      'В системном окне разрешите управление и клавиатурой, и мышью.';

  @override
  String get lanAddress => 'Локальный IPv4-адрес компьютера';

  @override
  String get lanAllow => 'Коды совпадают. Разрешить сопряжение';

  @override
  String get lanAllowControl =>
      'Разрешить управление этим устройством по локальной сети';

  @override
  String get lanAuthorized => 'Устройства с правом управления';

  @override
  String get lanBusy => 'Устройство занято. Повторите позже.';

  @override
  String get lanPairingRateLimited =>
      'Слишком много запросов на сопряжение. Повторите позже.';

  @override
  String get lanInvalidPairingCode =>
      'QR-код сопряжения устарел. Снова отсканируйте код с экрана компьютера.';

  @override
  String get lanConnected => 'Локальная сеть подключена';

  @override
  String get lanConnecting => 'Прямое подключение по локальной сети';

  @override
  String get lanControlHint =>
      'Устройства поблизости смогут запрашивать сопряжение. Подключение возможно только после сверки кода и вашего разрешения.';

  @override
  String get lanDenied => 'Сопряжение или подключение отменено.';

  @override
  String get lanDirectHint => 'Не найдено. Попробуйте подключиться напрямую.';

  @override
  String get lanDisconnected => 'Соединение по локальной сети прервано';

  @override
  String get lanEnableHostFirst =>
      'Разрешите управление этим устройством и выдайте системные разрешения.';

  @override
  String get lanForgetHint =>
      'При следующем подключении потребуется повторное сопряжение.';

  @override
  String get lanFull =>
      'Список сопряжений заполнен. Удалите неиспользуемые устройства.';

  @override
  String get lanHostOnly => 'Разрешено только управление этим устройством';

  @override
  String get lanShowPairingQr => 'Сопряжение с телефоном по QR-коду';

  @override
  String get lanHidePairingQr => 'Скрыть QR-код';

  @override
  String get lanPairingQrHint =>
      'Откройте сканер Osmium на телефоне в той же локальной сети. Сканирование сразу разрешает сопряжение. Показывайте код только доверенным устройствам. Он обновляется каждую минуту и перестаёт действовать после использования или скрытия.';

  @override
  String get lanPairingQrNoNetwork =>
      'Не найден локальный адрес IPv4. Подключитесь к локальной сети.';

  @override
  String get lanIdentityMismatch =>
      'Сертификат устройства не совпадает. Проверьте подлинность другого устройства.';

  @override
  String get lanIncoming => 'Запрос сопряжения по локальной сети';

  @override
  String get lanIncomingHint =>
      'После сопряжения устройство получит доступ к этому компьютеру по локальной сети. Разрешайте сопряжение, только если на управляющем устройстве виден тот же код.';

  @override
  String get lanInvalidAddress =>
      'Используйте IPv4-адрес из той же локальной сети и порт от 1024 до 65535.';

  @override
  String get lanMedia =>
      'Не удалось запустить зашифрованную трансляцию по локальной сети.';

  @override
  String get lanNearbyAndPaired => 'Компьютеры поблизости и сопряжённые';

  @override
  String get lanNoPeers =>
      'Компьютер не найден. Включите на нём управление по локальной сети или введите его локальный адрес.';

  @override
  String get lanNotPaired => 'Не сопряжено';

  @override
  String get lanPair => 'Сопряжение';

  @override
  String get lanPairClosed =>
      'На хосте со старой версией разрешите сопряжение новых устройств или обновите клиент.';

  @override
  String get lanPort => 'Порт';

  @override
  String get lanProbe => 'Проверить';

  @override
  String get lanReject => 'Отменить сопряжение';

  @override
  String get lanRevoke => 'Отозвать доступ';

  @override
  String get lanRevoked =>
      'Устройство не авторизовано. Удалите старое сопряжение и создайте новое.';

  @override
  String get lanSaved => 'Сопряжено';

  @override
  String get lanScanning => 'Проверка';

  @override
  String get lanSearch => 'Проверить снова';

  @override
  String get lanSearchFailed =>
      'Ошибка поиска. Проверьте разрешения на доступ к локальной сети и подключение.';

  @override
  String get lanStorage =>
      'Не удалось прочитать или сохранить данные сопряжения. Проверьте системное хранилище ключей.';

  @override
  String get lanSuccess => 'Сопряжение выполнено';

  @override
  String get lanTimeout => 'Время запроса по локальной сети истекло.';

  @override
  String get lanUnavailable =>
      'Ошибка подключения. Проверьте разрешения на доступ к локальной сети и настройки сети на другой стороне.';

  @override
  String get lanVerify => 'Ожидание подтверждения сопряжения на компьютере';

  @override
  String get lanVerifyHint =>
      'Сверьте код на управляемом компьютере и разрешите сопряжение. Если коды не совпадают, отмените его.';

  @override
  String get lanVerifying => 'Проверка устройства в локальной сети';

  @override
  String get lanWaiting =>
      'Ожидание возвращения сопряжённого устройства в локальную сеть…';

  @override
  String get languageName => 'Русский';

  @override
  String get languageSystem => 'Как в системе';

  @override
  String largeFolderLimit(Object count) {
    return 'Большая папка. Показано до $count элементов.';
  }

  @override
  String get lastActiveTime => 'Последняя активность';

  @override
  String get lastLoginIp => 'IP-адрес последнего входа';

  @override
  String get launchAtStartup => 'Запускать при включении компьютера';

  @override
  String get launchAtStartupDescription =>
      'Автоматически запускать Osmium при входе в систему.';

  @override
  String get launchExitedEarly => 'Программа завершилась до открытия окна.';

  @override
  String get launchLocally => 'Запустить на этом компьютере';

  @override
  String get launchRemoteControl => 'Запустить и начать управление';

  @override
  String get launchTargetNotFound =>
      'В папке нет подходящих исполняемых файлов';

  @override
  String get launchVerifying =>
      'Проверка доступности компьютера, разрешений и папки программы…';

  @override
  String get launchWaitingForWindow =>
      'Проверка пройдена. Запуск программы и ожидание появления окна на переднем плане…';

  @override
  String get launchWindowTimeout =>
      'Окно не вышло на передний план вовремя. Проверьте состояние компьютера.';

  @override
  String launchingApp(Object app) {
    return 'Запуск $app';
  }

  @override
  String get layoutExchangeMore => 'Следующая страница';

  @override
  String get layoutExchangePrevious => 'Предыдущая страница';

  @override
  String get layoutIconRejectedBody =>
      'Ваш значок раскладки не прошёл проверку. Изменения не опубликованы. В истории публикаций замените значок на соответствующий правилам сообщества и отправьте раскладку повторно.';

  @override
  String get layoutIconRejectedTitle => 'Значок раскладки не прошёл проверку';

  @override
  String get layoutShareMessageTitle => 'Получена новая раскладка';

  @override
  String get layoutShareSender => 'Отправитель';

  @override
  String get leftBumperLb => 'LB - левый бампер';

  @override
  String get leftStickClickL3 => 'L3 - нажатие левого стика';

  @override
  String get leftStickXAxis => 'Левый стик, ось X';

  @override
  String get leftStickYAxis => 'Левый стик, ось Y';

  @override
  String get leftTriggerLt => 'LT - левый триггер';

  @override
  String get light => 'Светлая';

  @override
  String get limitFrameRateAndBitrate => 'Ограничить частоту кадров и битрейт';

  @override
  String get link => 'Привязать';

  @override
  String get linkEmail => 'Привязать почту';

  @override
  String get linkEmailAndPasswordHint =>
      'Сначала привяжите почту и задайте пароль для входа.';

  @override
  String get linked => 'Привязано';

  @override
  String get linkedAccountsLoadFailed =>
      'Не удалось проверить привязку сторонних аккаунтов. Повторите позже.';

  @override
  String get linkingIncomplete => 'Привязка не завершена';

  @override
  String linuxDecoderResolutionLimit(Object width, Object height) {
    return 'Исходное разрешение превышает предел декодирования Linux. Запрошен поток $width×$height.';
  }

  @override
  String get linuxDisplayRequirements =>
      'Эта среда рабочего стола не поддерживает удалённое управление. Используйте X11 или Wayland с порталом удалённого управления.';

  @override
  String loadMoreCount(Object count) {
    return 'Загрузить ещё (показано $count)';
  }

  @override
  String get loadingApps => 'Загрузка списка программ…';

  @override
  String get loadingLinkedAccounts => 'Проверка привязки сторонних аккаунтов…';

  @override
  String get local => 'Это устройство';

  @override
  String localDeviceLabel(Object device) {
    return '$device (это устройство)';
  }

  @override
  String get localListenerClosed => 'Локальное прослушивание остановлено.';

  @override
  String get localListenerFailed =>
      'Не удалось начать локальное прослушивание.';

  @override
  String get localNetworkDevices => 'Устройства в локальной сети';

  @override
  String get localPort => 'Локальный порт';

  @override
  String get localPortListenFailed =>
      'Не удалось прослушивать локальный порт. Проверьте, не занят ли он.';

  @override
  String get lock => 'Заблокировать';

  @override
  String get lockAccount => 'Заблокировать аккаунт';

  @override
  String get lockAppWindowWhileControlled =>
      'Блокировать окно приложения при входящем сеансе';

  @override
  String get lockLabel => 'Заблокировать экран';

  @override
  String get lockMouse => 'Захват мыши';

  @override
  String get lockOnDisconnectHint =>
      'Блокировать экран по завершении входящей трансляции. Osmium нужен доступ к функциям универсального доступа.';

  @override
  String get lockScreenAfterAnIncomingStreamEnds =>
      'Автоблокировка экрана после трансляции';

  @override
  String get locked => 'Заблокирован';

  @override
  String get loggedInDevices => 'Устройства с активным входом';

  @override
  String get loginHistoryPastYear => 'История входов за год';

  @override
  String get loginKey => 'Ключ входа';

  @override
  String get loginPassword => 'Пароль для входа';

  @override
  String get loginPasswordAlreadySet => 'Для этого аккаунта уже задан пароль';

  @override
  String get manageBlacklist => 'Управление блокировками';

  @override
  String get manageKeys => 'Управление ключами';

  @override
  String get manualOnly => 'Только вручную';

  @override
  String get mappingPairHint =>
      'Разделяйте пары «выход:вход» запятыми. Выходы не должны повторяться.';

  @override
  String get maximumCaptureFrameRate => 'Максимальная частота захвата';

  @override
  String get maximumCaptureResolution => 'Максимальное разрешение захвата';

  @override
  String get maximumLimitOf10LoginKeysReached =>
      'Достигнут лимит ключей входа (10)';

  @override
  String get maximumQuickLaunchAppLimitReached100Apps =>
      'Достигнут лимит быстрого запуска (100 программ)';

  @override
  String get maximumVideoBitrate => 'Максимальный битрейт видео';

  @override
  String get menuStart => 'Кнопка Menu';

  @override
  String get messageCenter => 'Центр сообщений';

  @override
  String get messageCenterDelete => 'Удалить сообщение';

  @override
  String get messageCenterDeleteBody =>
      'Сообщение будет удалено из облачного центра сообщений и со всех устройств, на которых выполнен вход. Восстановить его будет нельзя.';

  @override
  String get messageCenterDeleteFailed =>
      'Не удалось удалить сообщение. Обновите список и повторите попытку.';

  @override
  String get messageCenterDeleteSignIn => 'Войдите, чтобы удалить сообщение.';

  @override
  String get messageCenterDeleteTitle => 'Навсегда удалить это сообщение?';

  @override
  String get messageCenterEmpty => 'Нет сообщений';

  @override
  String get messageCenterLoadFailed =>
      'Не удалось загрузить сообщения. Повторите попытку.';

  @override
  String get messageCenterMarkAllRead => 'Отметить всё как прочитанное';

  @override
  String get messageCenterMore => 'Загрузить ещё';

  @override
  String get messageNoEmail => 'Почта не привязана';

  @override
  String get microphone => 'Микрофон';

  @override
  String get microphonePassthrough => 'Передача звука с микрофона';

  @override
  String get min4Characters => 'Не менее 4 символов';

  @override
  String get missingLoginCredentials => 'Нет данных входа';

  @override
  String get missingSignInCredentialsPleaseTryAgain =>
      'Нет данных входа. Повторите попытку.';

  @override
  String get more => 'Ещё';

  @override
  String get mouseInput => 'Мышь и управление';

  @override
  String get multiControllerSupport => 'Поддержка нескольких геймпадов';

  @override
  String get muteHostFailed =>
      'Не удалось переключить звук на хосте. Повторите попытку.';

  @override
  String get muteHostSpeakers => 'Отключить динамики хоста';

  @override
  String get muteHostSpeakersOnConnection =>
      'Отключать динамики хоста при подключении';

  @override
  String get muteWhenUnfocused => 'Без звука в неактивном окне';

  @override
  String get muted => 'Звук выключен';

  @override
  String get mutedLabel => 'Без звука';

  @override
  String get myDevice => 'Локальное устройство';

  @override
  String get myDevices => 'Мои устройства';

  @override
  String get name => 'Название';

  @override
  String get navigationBack => 'Назад';

  @override
  String get network => 'Сеть';

  @override
  String get networkOsd => 'Панель мониторинга сети';

  @override
  String get networkOsdLarge => 'Большой';

  @override
  String get networkOsdMedium => 'Средний';

  @override
  String get networkOsdSize => 'Размер панели сети';

  @override
  String get networkOsdSmall => 'Малый';

  @override
  String osdSignalProtocol(String protocol) {
    return 'Сигнализация $protocol';
  }

  @override
  String osdRelayProtocol(String protocol) {
    return 'Ретранслятор $protocol';
  }

  @override
  String get networkOsdTitle => 'Сеть';

  @override
  String osdLossPercent(Object percent) {
    return 'Потери $percent%';
  }

  @override
  String get osdPositionLocked => 'Закрепить положение панели';

  @override
  String get osdPositionReset => 'Сбросить положение панели';

  @override
  String get performanceOverlay => 'Панель производительности';

  @override
  String get networkAdapterWakeEnvironment =>
      'Сетевой адаптер и условия пробуждения';

  @override
  String networkException(Object error) {
    return 'Ошибка сети: $error';
  }

  @override
  String get networkInterrupted => 'Соединение с сетью прервано';

  @override
  String get networkReconnecting =>
      'Соединение с сетью потеряно. Повторное подключение…';

  @override
  String get newLoginKey => 'Новый ключ входа';

  @override
  String get newPassword => 'Новый пароль';

  @override
  String get newPasswordLabel => 'Задать новый пароль';

  @override
  String newVersionAvailable(Object version) {
    return 'Доступна версия $version';
  }

  @override
  String get noAccountFoundForThisEmailAddress =>
      'Аккаунт с таким адресом не найден';

  @override
  String get noAppsAddedYet => 'Программы ещё не добавлены';

  @override
  String get noControllerDetected => 'Геймпад не подключён';

  @override
  String get noDisplaysAvailable =>
      'Нет доступных устройств для дополнительного экрана';

  @override
  String get noDownloadLinkAvailable => 'Ссылка для загрузки пока недоступна.';

  @override
  String get noFoldersAvailable => 'Нет доступных папок.';

  @override
  String get noLoginKeys => 'Нет ключей входа';

  @override
  String get noLoginRecordsInThePastYear => 'За последний год входов не было';

  @override
  String get noRecentConnections => 'История подключений пуста';

  @override
  String get noRecoveryEmailSet => 'Резервная почта не указана';

  @override
  String get noRemoteControlRecordsInThePastYear =>
      'За последний год сеансов не было';

  @override
  String get noVideoReceived =>
      'Нет изображения. Проверьте сеть или смените видеокодек и повторите попытку.';

  @override
  String get notConnectedToSignalingYetTryAgainShortly =>
      'Сервер временно недоступен. Повторите позже.';

  @override
  String get notGranted => 'Нет разрешения';

  @override
  String get notLinked => 'Не привязано';

  @override
  String get notSet => 'Не задано';

  @override
  String get notSignedIn => 'Вход не выполнен';

  @override
  String get notSignedInLabel => 'Вход не выполнен';

  @override
  String noteCharacterLimit(Object max) {
    return 'Заметка - до $max символов';
  }

  @override
  String get off => 'Закрыть';

  @override
  String get offLabel => 'Выключено';

  @override
  String get offline => 'Не в сети';

  @override
  String get onStartupAndAfterSessions =>
      'Обновлять при запуске и после каждого сеанса';

  @override
  String get onTheMacHostChooseAFolderUnder =>
      'Независимая передача файлов не разрешена. На удалённом Mac откройте «Захват и безопасность → Доступ к файлам», выберите папку и включите независимую передачу файлов.';

  @override
  String get online => 'В сети';

  @override
  String get onlyRegularFilesCanBeUploaded =>
      'Отправлять можно только обычные файлы';

  @override
  String get open => 'Открыть';

  @override
  String get openLabel => 'Перейти';

  @override
  String get openRemoteAssist => 'Открыть удалённую помощь';

  @override
  String get openSystemSettings => 'Открыть системные настройки';

  @override
  String get openVerificationPage => 'Открыть страницу проверки';

  @override
  String get operatingSystem => 'Операционная система';

  @override
  String get operationFailed => 'Ошибка операции';

  @override
  String get option0ForAuto => '0 - автоматически';

  @override
  String get option2FaSessionExpiredPleaseSignInAgain =>
      'Время двухэтапной проверки истекло. Войдите снова.';

  @override
  String get option6DigitCode => 'Одноразовый код';

  @override
  String get option6DigitVerificationCode => 'Код из 6 цифр';

  @override
  String get orContinueWith => 'Другие способы входа';

  @override
  String get outgoing => 'Клиент';

  @override
  String get p2PDirect => 'Прямое P2P-соединение';

  @override
  String get parentFolder => 'Родительская папка';

  @override
  String get partialFileExpired => 'Срок хранения временного файла истёк';

  @override
  String get partnerDeviceId => 'ID устройства партнёра';

  @override
  String get password => 'Пароль аккаунта';

  @override
  String get passwordLabel => 'Проверить пароль';

  @override
  String get passwordMatchesAccount =>
      'Пароль не должен совпадать с именем пользователя или адресом почты.';

  @override
  String get passwordMustBeBetween8And128Characters =>
      'Пароль должен содержать от 8 до 128 символов.';

  @override
  String passwordResetCooldown(Object remaining) {
    return 'Пароль можно сбрасывать раз в 24 часа. Повторите через $remaining.';
  }

  @override
  String get passwordResetFailed => 'Не удалось сбросить пароль';

  @override
  String get passwordResetLimit =>
      'Сброс пароля возможен раз в 24 часа. Повторите позже.';

  @override
  String get passwordResetSuccess => 'Пароль сброшен. Войдите с новым паролем.';

  @override
  String get passwordsDoNotMatch => 'Пароли не совпадают';

  @override
  String get passwordsDoNotMatchLabel => 'Пароли не совпадают.';

  @override
  String get pasteFilesInFinder => 'Вставка файлов в Finder';

  @override
  String get peerResponseTimeout =>
      'Время ожидания подтверждения хоста истекло';

  @override
  String get permanentlyDeleteAccount => 'Удалить аккаунт навсегда?';

  @override
  String get physicalKeyboardShortcutsEnabled => 'Включено';

  @override
  String get pickExecutable =>
      'В папке несколько исполняемых файлов. Выберите программу для запуска.';

  @override
  String get playHostAudio => 'Воспроизводить звук хоста';

  @override
  String get playMicrophoneAudioOnHost =>
      'Воспроизводить звук микрофона на хосте';

  @override
  String get pleaseEnterAValidEmailAddress =>
      'Введите действительный адрес электронной почты.';

  @override
  String get pleaseEnterAValidUsername =>
      'Введите допустимое имя пользователя.';

  @override
  String get pleaseEnterThe6DigitAuthenticatorCode =>
      'Введите одноразовый код из 6 цифр.';

  @override
  String get pleaseLinkAnEmailAddressFirst => 'Сначала привяжите почту';

  @override
  String portAccessPrompt(Object device, Object target) {
    return 'Устройство «$device» запрашивает доступ к $target через этот компьютер.';
  }

  @override
  String get portEnabled => 'Включено';

  @override
  String get portMapping => 'Проброс портов';

  @override
  String get portMappingRequirements =>
      'Для проброса нужен зашифрованный сеанс с правом управления.';

  @override
  String get portMappingUnavailable =>
      'Хост временно не может включить этот проброс порта.';

  @override
  String get portMappingUnsupported =>
      'Другая сторона не поддерживает проброс портов или канал передачи недоступен.';

  @override
  String get portPending => 'Ожидание подтверждения';

  @override
  String get portRuleAlreadyExists =>
      'Для этого устройства уже есть правило с таким локальным портом.';

  @override
  String get powerCommandRateLimit =>
      'Слишком много команд питания. Повторите через несколько секунд.';

  @override
  String get powerRestart => 'Перезагрузить удалённо';

  @override
  String get powerTargetOffline =>
      'Компьютер не в сети. Выключить или перезагрузить его нельзя.';

  @override
  String get preferredDisplay => 'Предпочитаемый монитор';

  @override
  String get preparingFileTransfer => 'Подготовка передачи файлов…';

  @override
  String get preparingRemoteConnection => 'Подготовка удалённого подключения…';

  @override
  String get preventSleepWhileStreaming =>
      'Не переходить в спящий режим при трансляции';

  @override
  String nativeDisplayResolution(
    Object width,
    Object height,
    Object refreshRate,
  ) {
    return 'Исходное $width×$height, $refreshRate Гц';
  }

  @override
  String get primary => ' (основной)';

  @override
  String get primaryDisplay => 'Основной монитор';

  @override
  String get privacyScreen => 'Скрытие экрана';

  @override
  String get privacyScreenWallpaper => 'Фон скрытого экрана';

  @override
  String get probingForADirectConnection => 'Проверка прямого маршрута';

  @override
  String get profileSecurity => 'Профиль и безопасность';

  @override
  String get profileUpdated => 'Профиль обновлён';

  @override
  String get qr => ' - сканирование';

  @override
  String get qrCodeExpired => 'QR-код недействителен';

  @override
  String get qrCodeExpiredLabel =>
      'QR-код устарел. Обновите его на компьютере и отсканируйте заново.';

  @override
  String get qrCodeSignIn => 'Вход по QR-коду';

  @override
  String get qrCodeSignatureCheckFailed =>
      'Не удалось проверить подпись QR-кода';

  @override
  String get qrSignInFailedRefreshTheCode =>
      'Не удалось войти по QR-коду. Обновите код.';

  @override
  String get qrSignInHint =>
      'Убедитесь, что на телефоне или планшете этого аккаунта открыт Osmium и устройство в сети.';

  @override
  String get qrSignInLocked =>
      'Аккаунт заблокирован. Подтвердить вход по QR-коду нельзя.';

  @override
  String get quality => 'Качество видео';

  @override
  String get quickLaunch => 'Быстрый запуск';

  @override
  String get quickLaunchFailed =>
      'Не удалось запустить. Проверьте сеть и состояние компьютера, затем повторите попытку.';

  @override
  String get quickLaunchIsDisabledOnTheTargetComputer =>
      'На компьютере отключён быстрый запуск';

  @override
  String get quickLaunchNoDevices =>
      'Нет компьютеров этого аккаунта в сети с включённым быстрым запуском. Включите его выше или в настройках другого компьютера.';

  @override
  String get quickLaunchSignIn =>
      'Для быстрого запуска войдите в тот же аккаунт.';

  @override
  String get reEnterPassword => 'Повторите пароль';

  @override
  String get received => 'Получено';

  @override
  String receivedFilesCount(Object count) {
    return 'Получено файлов: $count';
  }

  @override
  String get receiverFailedToSaveFile => 'Получателю не удалось сохранить файл';

  @override
  String get recentConnections => 'Недавние подключения';

  @override
  String recommendedBitrate(Object mbps) {
    return 'Рекомендуется $mbps Мбит/с';
  }

  @override
  String reconnectCooldown(Object seconds) {
    return 'Слишком много попыток. Повторите через $seconds с.';
  }

  @override
  String get reconnectDevice => 'Подключиться заново';

  @override
  String get recoveryEmail => 'Резервная почта';

  @override
  String get recoveryEmailChangeLimit =>
      'Резервную почту можно менять раз в 24 часа';

  @override
  String get recoveryEmailCode => 'Код из письма на резервную почту';

  @override
  String get recoveryEmailMustDifferFromPrimaryEmail =>
      'Резервный адрес должен отличаться от основного';

  @override
  String recoveryEmailRetry(Object remaining) {
    return 'Изменить резервную почту можно через $remaining.';
  }

  @override
  String get reduceProbeTrafficHint =>
      'При частых обрывах или зависаниях из-за роутера включите для сокращения числа одновременных проверок P2P.';

  @override
  String get refresh => 'Обновить';

  @override
  String get refreshCode => 'Обновить код';

  @override
  String get refreshDevicesAfterFailure =>
      'Не удалось выполнить действие. Обновите список устройств и повторите попытку.';

  @override
  String get refreshFolder => 'Обновить папку';

  @override
  String get refreshLabel => 'Обновить QR-код';

  @override
  String get refreshRemoteFolderHint =>
      'Удалённая папка изменилась или список недействителен. Обновите список.';

  @override
  String get refreshingSignInState => 'Обновление состояния входа';

  @override
  String get registerSignIn => 'Зарегистрироваться и войти';

  @override
  String get relay => 'Ретранслятор';

  @override
  String relayQueuePosition(Object position, Object total) {
    return 'Ретранслятор загружен. Вы в очереди на месте $position из $total.';
  }

  @override
  String get releaseMouse => 'Освободить мышь';

  @override
  String get rememberRemoteAccessPermission =>
      'Запомнить разрешение на удалённое управление';

  @override
  String get remoteAccessUnavailableCheckAgain =>
      'Удалённое управление пока недоступно. Проверьте ещё раз.';

  @override
  String get remoteAssist => 'Удалённая помощь';

  @override
  String get remoteClipboardUnchanged =>
      'Не отправлено в удалённый буфер обмена';

  @override
  String remoteCommandSent(Object command) {
    return 'Команда «$command» отправлена';
  }

  @override
  String get remoteControl => 'Удалённое управление';

  @override
  String get remoteControlBlacklist => 'Блокировка удалённого управления';

  @override
  String get remoteControlDisabled =>
      'Компьютер не разрешает удалённое управление';

  @override
  String get remoteDevice => 'Удалённые устройства';

  @override
  String get remoteDirectoryMissing =>
      'Папки на компьютере нет. Проверьте путь.';

  @override
  String get remoteFileLimitReached =>
      'Достигнут лимит отображения удалённых файлов';

  @override
  String get remoteHistoryPastYear => 'История сеансов за год';

  @override
  String remotePermissionsRequired(Object count, Object permissions) {
    return 'Разрешить удалённое подключение (нужно ещё разрешений: $count - $permissions)';
  }

  @override
  String get remotePower => 'Удалённое включение и выключение';

  @override
  String get remotePowerActionFailed => 'Ошибка удалённого управления питанием';

  @override
  String get remotePowerCanTBeAppliedToThisDevice =>
      'Удалённое управление питанием этого устройства недоступно';

  @override
  String get remotePowerDisabled =>
      'На компьютере отключено удалённое управление питанием';

  @override
  String remotePowerFailure(Object reason) {
    return 'Ошибка удалённого управления питанием ($reason)';
  }

  @override
  String get remotePowerLocked =>
      'Аккаунт заблокирован. Удалённое управление питанием недоступно.';

  @override
  String get remotePowerSameAccount =>
      'Удалённое питание доступно только для компьютеров этого аккаунта.';

  @override
  String get remotePowerSignIn =>
      'Для удалённого управления питанием войдите в тот же аккаунт.';

  @override
  String get remotePowerUnsupported =>
      'Устройство пока не поддерживает удалённое управление питанием или ещё не получен MAC-адрес адаптера.';

  @override
  String get remoteUpdate => 'Удалённое обновление';

  @override
  String get remoteUpdateBusy =>
      'Удалённое устройство занято. Повторите попытку, когда оно освободится.';

  @override
  String get remoteUpdateCurrent =>
      'На удалённом устройстве уже установлена последняя версия.';

  @override
  String get remoteUpdateFailed =>
      'Не удалось запустить удалённое обновление. Повторите попытку позже.';

  @override
  String remoteUpdatePrompt(Object device) {
    return 'Проверить наличие обновлений на устройстве «$device» и установить последнюю доступную версию? Устройство ненадолго отключится от сети.';
  }

  @override
  String get remoteUpdateStarted =>
      'Обновление на удалённом устройстве началось.';

  @override
  String get remoteUpdateUnavailable =>
      'Устройство не в сети или пока не поддерживает удалённое обновление.';

  @override
  String get remoteUpdateUnconfirmed =>
      'Устройство не подтвердило запрос. Проверьте его состояние позже.';

  @override
  String get remoteUser => 'Пользователь удалённого управления';

  @override
  String get remoteWakeNotes => 'Как включать компьютер удалённо';

  @override
  String get removalFailed => 'Не удалось удалить';

  @override
  String get remove2Fa => 'Отключить 2FA';

  @override
  String get removeDevice => 'Удалить устройство';

  @override
  String get removeFromBlocklist => 'Убрать из списка заблокированных?';

  @override
  String removeItemPrompt(Object name) {
    return 'Удалить «$name»?';
  }

  @override
  String get removeQuickLaunchApp => 'Удалить из быстрого запуска';

  @override
  String removeQuickLaunchPrompt(Object app) {
    return 'Удалить $app из списка? Файлы программы на компьютере останутся.';
  }

  @override
  String get removeRecoveryEmail => 'Удалить резервную почту?';

  @override
  String get rename => 'Переименовать';

  @override
  String get renameDevice => 'Переименовать устройство';

  @override
  String get renameFailed => 'Не удалось переименовать';

  @override
  String requestFailure(Object reason) {
    return 'Ошибка запроса ($reason)';
  }

  @override
  String get requestingCloudRelay => 'Запрос облачного ретранслятора';

  @override
  String get resend => 'Запросить снова';

  @override
  String get resetPassword => 'Восстановление доступа и сброс пароля';

  @override
  String get resetPasswordLabel => 'Подтвердить сброс пароля';

  @override
  String get resetToBlack => 'Вернуть чёрный экран';

  @override
  String get resetToStandardControllerLayout =>
      'Исходная раскладка стандартного геймпада восстановлена';

  @override
  String get resolution => 'Разрешение';

  @override
  String get resolutionLimitHint =>
      'Превышен предел декодирования Linux. Уменьшите число пикселей до 16 777 216 или меньше.';

  @override
  String get restart => 'Перезагрузить';

  @override
  String restartCommandSent(Object device, Object seconds) {
    return 'Команда перезагрузки отправлена на «$device». Компьютер перезагрузится примерно через $seconds с.';
  }

  @override
  String get restore => 'Восстановить';

  @override
  String get restoreAccessibilityHint =>
      'Автоблокировка временно недоступна. Верните Osmium разрешение на универсальный доступ.';

  @override
  String get restoreDefaults => 'Восстановить исходную раскладку';

  @override
  String get restoreHostSpeakers => 'Включить динамики хоста';

  @override
  String get restoreTheDefaultLayout => 'Вернуть исходную раскладку?';

  @override
  String resumeConnectionTo(Object target) {
    return 'Восстановить прерванное соединение - $target';
  }

  @override
  String get resumeEnterCode => 'Введите код доступа заново.';

  @override
  String get resumeTransferFailed =>
      'Не удалось продолжить предыдущую передачу';

  @override
  String get reuseHostPermissions =>
      'При следующем включении управления использовать имеющиеся разрешения в первую очередь';

  @override
  String get reverseControlPrompt =>
      'Нельзя подключиться к устройству, которое управляет этим компьютером. Сначала завершите тот сеанс.';

  @override
  String get reverseScrollDirection => 'Инвертировать прокрутку колеса мыши';

  @override
  String get revoke => 'Отменить';

  @override
  String get revokeLoginKey => 'Отозвать ключ входа?';

  @override
  String get rightBumperRb => 'RB - правый бампер';

  @override
  String get rightStickClickR3 => 'R3 - нажатие правого стика';

  @override
  String get rightStickXAxis => 'Правый стик, ось X';

  @override
  String get rightStickYAxis => 'Правый стик, ось Y';

  @override
  String get rightTriggerRt => 'RT - правый триггер';

  @override
  String get sameAccount => 'Один аккаунт';

  @override
  String get sameAccountControlOnly =>
      'Управлять компьютером можно только с устройств этого аккаунта.';

  @override
  String get saveLoginKey => 'Сохранить ключ входа';

  @override
  String get scanWithOsmiumMobileApp =>
      'Отсканируйте код в Osmium на телефоне.';

  @override
  String get scannedCompleteVerificationOnPhone =>
      'Код отсканирован. Пройдите проверку безопасности на телефоне.';

  @override
  String get screenCaptureTimedOut => 'Время захвата экрана истекло.';

  @override
  String get screenLockFailed =>
      'Не удалось автоматически заблокировать экран. Проверьте разрешение Osmium на универсальный доступ.';

  @override
  String get screenLocked => 'Экран заблокирован';

  @override
  String get screenRecording => 'Запись экрана';

  @override
  String get screenRecordingPermissionHint =>
      'В системных настройках разрешите Osmium записывать экран.';

  @override
  String get screenRecordingSettingsHint =>
      'У этой копии Osmium нет права на запись экрана. Если «Запись экрана и системного звука» уже включена, полностью закройте приложение и откройте заново или изучите справку по разрешениям.';

  @override
  String get screenSharing => 'Общий доступ к экрану';

  @override
  String get screenSharingCancelled =>
      'Разрешение на показ экрана отменено. Нажмите «Разрешить удалённое подключение», чтобы запросить его снова.';

  @override
  String get screenSharingFailed =>
      'Не удалось показать экран. Проверьте подключение монитора и разрешения на запись экрана и универсальный доступ.';

  @override
  String get screenSharingStopped =>
      'Показ экрана остановлен. Проверьте разрешения или снова включите «Разрешить удалённое управление».';

  @override
  String screenSharingWith(Object controller) {
    return 'Идёт показ экрана - $controller';
  }

  @override
  String get secureAccountHint =>
      'Чтобы управлять питанием удалённо, привяжите почту и задайте пароль в разделе «Профиль».';

  @override
  String get securityCheckCancelled => 'Проверка на робота отменена';

  @override
  String get securityVerification => 'Проверка безопасности';

  @override
  String get selectPc => 'Выбрать компьютер';

  @override
  String get sendClipboard => 'Отправить содержимое буфера';

  @override
  String get sendCodeAndContinue => 'Получить код и продолжить';

  @override
  String get sendFile => 'Отправить файл';

  @override
  String get sendInvite => 'Отправить приглашение';

  @override
  String get sent => 'Отправлено';

  @override
  String get sentToRemoteClipboard => 'Отправлено в удалённый буфер обмена';

  @override
  String get serverUnreachableTitle => 'Не удалось подключиться к серверу';

  @override
  String get serviceTemporarilyUnavailable =>
      'Сервис временно недоступен. Повторите позже.';

  @override
  String get sessionAccount => 'Вход и аккаунт';

  @override
  String get sessionActionsPaused =>
      'Этим устройством управляют удалённо. Удалённые операции приостановлены.';

  @override
  String sessionConnected(Object device) {
    return 'Подключено - $device';
  }

  @override
  String get sessionEncryptionMismatch =>
      'Настройки шифрования различаются. Включите или выключите шифрование одновременно на хосте и клиенте.';

  @override
  String get sessionEnded => 'Сеанс завершён';

  @override
  String get sessionExpiredPleaseSignInAgain =>
      'Сеанс недействителен. Войдите снова.';

  @override
  String get sessionExpiredPleaseTryAgain =>
      'Срок действия проверки истёк. Повторите попытку.';

  @override
  String get sessionLoadFailed =>
      'Окно управления не получило данные подключения. Закройте его и подключитесь заново.';

  @override
  String get sessionNoLongerActive =>
      'Управление завершено или пользователь сменился. Проверьте текущий сеанс.';

  @override
  String get sessionResponseTimeout =>
      'Результат действия не получен. Проверьте состояние сеанса.';

  @override
  String get sessionStartUnavailable =>
      'С этого устройства пока нельзя начать удалённое управление';

  @override
  String get sessionWindowAlreadyOpen =>
      'Окно управления этим устройством уже открыто';

  @override
  String get setEmail => 'Указать почту';

  @override
  String get setPassword => 'Задать пароль';

  @override
  String get setRecoveryEmail => 'Указать резервную почту';

  @override
  String get setUpTwoStepVerification => 'Настроить двухэтапную проверку';

  @override
  String get settings => 'Настройки';

  @override
  String shareDeviceCredentials(Object deviceId, Object accessCode) {
    return 'ID устройства Osmium: $deviceId | Код доступа: $accessCode';
  }

  @override
  String get sharedFoldersHint =>
      'Устройства этого аккаунта могут просматривать, отправлять и скачивать файлы в пределах системных разрешений. Если включить передачу вручную, она будет доступна и при отключённом управлении. При выключении все отдельные файловые соединения прервутся, а новые будут запрещены.';

  @override
  String sharedLayoutDescription(Object layout) {
    return 'С вами поделились раскладкой «$layout».';
  }

  @override
  String get sharingThisPc => 'Этим устройством управляют удалённо';

  @override
  String get showCode => 'Показать код';

  @override
  String get showMenuBarIcon => 'Показывать значок в строке меню';

  @override
  String get showNotificationOnConnection =>
      'Показывать системное уведомление при подключении';

  @override
  String get showPerformanceHudByDefault =>
      'Показывать показатели производительности по умолчанию';

  @override
  String get showPerformanceStats => 'Показывать статистику производительности';

  @override
  String get showSameAccountDevicesInSidebar =>
      'Показывать устройства аккаунта на боковой панели';

  @override
  String showSidebarItem(Object item) {
    return '$item На боковой панели';
  }

  @override
  String get showThisDeviceInSidebar =>
      'Показывать это устройство на боковой панели';

  @override
  String get shutDown => 'Выключить';

  @override
  String get shutDownLabel => 'Выключить удалённо';

  @override
  String shutdownCommandSent(Object device, Object seconds) {
    return 'Команда выключения отправлена на «$device». Компьютер выключится примерно через $seconds с.';
  }

  @override
  String get sidebar => 'На боковой панели';

  @override
  String get signIn => 'Перейти ко входу';

  @override
  String get signInCancelled => 'Вход по этому QR-коду отменён';

  @override
  String get signInFailed => 'Не удалось войти';

  @override
  String get signInLabel => 'Войти в существующий аккаунт';

  @override
  String get signInMethodAlreadyLinked =>
      'К этому аккаунту уже привязан профиль этой платформы';

  @override
  String get signInMethodUnavailable =>
      'Этот способ входа пока недоступен. Повторите позже или войдите по почте.';

  @override
  String get signInNow => 'Войти';

  @override
  String get signInRequired => 'Сначала войдите в аккаунт.';

  @override
  String get signInToInitiateRemoteControl =>
      'Сначала войдите, чтобы начать удалённое управление.';

  @override
  String get signInToTheSameAccountToEnable =>
      'Войдите в тот же аккаунт, чтобы включить передачу файлов.';

  @override
  String get signInToTheSameAccountToUse =>
      'Для беспроводного дополнительного монитора войдите в тот же аккаунт.';

  @override
  String get signInToUseWirelessDisplays =>
      'Войдите в аккаунт, чтобы использовать беспроводной дополнительный монитор.';

  @override
  String get signInToYourOsmiumAccountFirst => 'Сначала войдите в Osmium';

  @override
  String get signInWasNotCompletedPleaseTryAgain =>
      'Вход не подтверждён. Повторите попытку.';

  @override
  String get signInWithLoginKey => 'Войти с ключом входа';

  @override
  String get signInWithTheSameAccountOnMobile =>
      'В течение 30 дней войдите в тот же аккаунт и откройте «Профиль - Мастерская раскладок - Входящие» на телефоне или «Шаблоны раскладки - Управление шаблонами - Входящие» в Windows. Проверьте клавиши и нажмите «Подтвердить получение».';

  @override
  String get signOut => 'Выйти';

  @override
  String get signOutLabel => 'Выйти на устройстве';

  @override
  String get signOutOfThisAccount => 'Выйти из текущего аккаунта?';

  @override
  String signOutPrompt(Object account) {
    return 'Выйти из «$account»?';
  }

  @override
  String get signalingDisconnectedPleaseTryAgain =>
      'Соединение с сервером прервано. Повторите попытку.';

  @override
  String get signalingIsnTAvailableTryAgainShortly =>
      'Сервер временно недоступен. Повторите позже.';

  @override
  String get signalingServer => 'Сервер сигнализации';

  @override
  String get signalingServerDisconnected => 'Нет подключения к серверу';

  @override
  String get signalingUnavailable =>
      'Нет связи с сервером. Проверьте сеть и повторите попытку.';

  @override
  String get signalingUnavailableTryAgain =>
      'Не удалось подключиться к серверу. Повторите попытку.';

  @override
  String get signedInAccountDevices =>
      'Устройства, на которых выполнен вход в этот аккаунт';

  @override
  String get signingIn => 'Вход в аккаунт…';

  @override
  String get softwareEncoding => 'Программное кодирование';

  @override
  String get softwareUpdate => 'Обновление приложения';

  @override
  String get sourceFileChanged => 'Исходный файл изменился';

  @override
  String get sourceFileChangedRefreshAndTryAgain =>
      'Исходный файл изменился. Обновите список и повторите попытку.';

  @override
  String get standaloneFileTransfer => 'Независимая передача файлов';

  @override
  String get standaloneTransfersRequireTheSameAccount =>
      'Независимая передача файлов доступна только устройствам одного аккаунта.';

  @override
  String get standardMode => 'Стандартно';

  @override
  String startFolder(Object path) {
    return 'Начальная папка: $path';
  }

  @override
  String get startRemoteAssist => 'Начать удалённую помощь';

  @override
  String get startRemoteControl => 'Начать управление';

  @override
  String get startViewing => 'Начать просмотр';

  @override
  String get startingHardwareLowLatencyDecoding =>
      'Запуск аппаратного декодирования с низкой задержкой';

  @override
  String get startingVideoDecoder => 'Запуск декодирования видео';

  @override
  String stepProgress(Object current, Object total) {
    return 'Шаг $current из $total';
  }

  @override
  String get streamAuthenticationFailed =>
      'Не удалось подтвердить доступ к потоку';

  @override
  String streamStats(Object lossPercent, Object decodeMillis) {
    return 'Потери $lossPercent%  -  декодирование $decodeMillis мс';
  }

  @override
  String get streamSystemAudio => 'Передавать системный звук';

  @override
  String get streamWindowMode => 'Режим окна трансляции';

  @override
  String get stunPort => 'Порт STUN';

  @override
  String get swapABAndXYFaceButtons =>
      'Поменять местами A и B, X и Y на геймпаде';

  @override
  String get smartMouseMode => 'Умная мышь';

  @override
  String get swapMouseButtons => 'Поменять местами кнопки мыши';

  @override
  String switchingDisplay(Object display) {
    return 'Переключение на монитор $display';
  }

  @override
  String get syncThisClipboard =>
      'Разрешить синхронизацию буфера обмена этого устройства';

  @override
  String get syncingClipboard => 'Синхронизация буфера обмена';

  @override
  String get systemScreenPickerHint =>
      'В системном окне выберите экран для показа.';

  @override
  String get systemService =>
      'Системная служба доступа без участия пользователя';

  @override
  String get systemServiceActionFailed =>
      'Не удалось обновить системную службу';

  @override
  String get systemServiceActive => 'Установлено';

  @override
  String get systemServiceCredentialHint =>
      'Для подключения до входа в систему войдите в аккаунт или включите постоянный код безопасности.';

  @override
  String get systemServiceDescription =>
      'После включения компьютера или выхода из системы Osmium работает в фоне. Можно подключиться к экрану входа macOS. Если включён FileVault, сначала разблокируйте диск.';

  @override
  String get systemServiceInactive => 'Не установлено';

  @override
  String get systemServiceInstall => 'Установить';

  @override
  String get systemServiceInstalledToast => 'Системная служба установлена';

  @override
  String get systemServiceMoveToApplications =>
      'Сначала переместите Osmium в папку «Программы».';

  @override
  String get systemServiceNeedsRepair => 'Требуется восстановление';

  @override
  String get systemServiceNeedsRepairHint =>
      'Путь службы не совпадает с путём приложения. Требуется восстановление.';

  @override
  String get systemServiceReinstall => 'Переустановить';

  @override
  String get systemServiceRepair => 'Исправить';

  @override
  String get systemServiceUninstall => 'Удалить';

  @override
  String get systemServiceUninstallMessage =>
      'После удаления подключиться к этому Mac до входа в macOS будет нельзя.';

  @override
  String get systemServiceUninstallTitle => 'Удалить системную службу?';

  @override
  String get systemServiceUninstalledToast => 'Системная служба удалена';

  @override
  String get systemSettings => 'Системные настройки';

  @override
  String get targetAddress => 'Адрес назначения';

  @override
  String get targetAlreadyControlled =>
      'Устройством уже управляют с другого устройства';

  @override
  String get targetComputerDoesNotBelongToYourAccount =>
      'Устройство не принадлежит текущему аккаунту. Действие недоступно.';

  @override
  String get targetComputerIsCurrentlyOffline =>
      'Компьютер не в сети. Проверить и запустить программу нельзя.';

  @override
  String get targetConnectionTimeout =>
      'Время подключения истекло. Убедитесь, что устройство в сети.';

  @override
  String get targetDeviceHasDisabledRemoteControl =>
      'На устройстве отключено удалённое управление';

  @override
  String get targetOffline => 'Устройство отключилось от сети';

  @override
  String get targetPort => 'Порт назначения';

  @override
  String get targetSessionBusy =>
      'На компьютере уже активен другой сеанс. Повторите позже.';

  @override
  String get taskManager => 'Диспетчер задач';

  @override
  String get temporaryCode => 'Подключение по временному коду';

  @override
  String get temporaryCodeRefreshPolicy => 'Обновление временного кода';

  @override
  String terminalAccessPrompt(Object device) {
    return 'Устройство $device запрашивает доступ к локальному терминалу. Если разрешить, другая сторона сможет выполнять команды с правами местного пользователя.';
  }

  @override
  String get theAccountIsLockedUnlockItFirst =>
      'Аккаунт заблокирован. Сначала разблокируйте его.';

  @override
  String get theCodeExpiredRequestANewOne =>
      'Срок действия кода истёк. Запросите новый.';

  @override
  String get theDeviceDidNotAcceptTheFileChannel =>
      'Устройство не приняло файловый канал';

  @override
  String get theDeviceIsBusyWithAnotherFile =>
      'На устройстве обрабатываются другие файлы';

  @override
  String get theHostDeclinedTheConnection => 'Хост отклонил подключение';

  @override
  String get theHostRefusedTheTransfer => 'Хост отказался принять файл';

  @override
  String get theMailServerTimedOutTryAgainLater =>
      'Почтовый сервер не ответил вовремя. Повторите позже.';

  @override
  String get theOtherSideDeclinedThisConnection =>
      'Другая сторона отклонила подключение';

  @override
  String get theQrCodeChangedPleaseScanAgain =>
      'Состояние QR-кода изменилось. Отсканируйте заново.';

  @override
  String get theRemoteDeviceDeclinedThisMapping =>
      'Хост отклонил этот проброс порта.';

  @override
  String get theTargetDeviceDidNotAuthorizeThisAction =>
      'Устройство не разрешило это действие';

  @override
  String get theTargetDeviceIsCurrentlyOffline => 'Устройство сейчас не в сети';

  @override
  String get themeColorReset => 'Восстановить по умолчанию';

  @override
  String get thirdPartySignInAccounts => 'Сторонние аккаунты';

  @override
  String get thirdPartySignInIsTemporarilyUnavailable =>
      'Не удалось получить способы входа через другие сервисы';

  @override
  String get thisActionCannotBeUndone => 'Это действие нельзя отменить.';

  @override
  String get thisAppIsLocatedOnTheCurrentComputer =>
      'Программа находится на этом компьютере. Управлять им с него самого нельзя. Для удалённого запуска нажмите значок на телефоне или другом компьютере с тем же аккаунтом. Можно также открыть программу здесь.';

  @override
  String get thisDevice => 'Это устройство';

  @override
  String get thisDeviceCannotHandleTheFilePath =>
      'Устройство не может обработать этот путь к файлу';

  @override
  String thisDeviceDetails(Object name, Object deviceId) {
    return '$name - $deviceId - это устройство';
  }

  @override
  String get thisDeviceDoesNotSupportWirelessDisplays =>
      'Устройство не поддерживает беспроводной дополнительный монитор';

  @override
  String get thisDeviceHasNoMappings =>
      'Для этого устройства проброс портов ещё не настроен.';

  @override
  String thisDeviceLabel(Object device) {
    return '$device (это устройство)';
  }

  @override
  String get thisEmailAddressIsAlreadyRegistered =>
      'Этот адрес уже зарегистрирован';

  @override
  String get thisEmailIsAlreadyInUse => 'Этот адрес уже используется';

  @override
  String get thisPcRemotePower =>
      'Удалённое управление питанием этого компьютера';

  @override
  String get thisServerDoesnTAcceptSignUpsYet =>
      'Регистрация на этом сервере пока закрыта';

  @override
  String get thisServerHasnTConfiguredEmailDeliveryYet =>
      'На сервере не настроена отправка кодов по почте';

  @override
  String get thisSignInRequestWasCancelled => 'Запрос на вход отменён';

  @override
  String timeoutCountdown(Object seconds) {
    return 'До истечения времени ожидания $seconds с';
  }

  @override
  String get todaysRegistrationLimitHasBeenReached =>
      'Достигнут дневной лимит регистраций';

  @override
  String get toggleConfirmationPrompt =>
      'Показать или скрыть запрос на подтверждение подключения';

  @override
  String get tooManyAttemptsTryAgainLater =>
      'Слишком много попыток. Повторите позже.';

  @override
  String get tooManyIncorrectAttemptsTryAgainLater =>
      'Слишком много ошибок в адресе почты. Повторите позже.';

  @override
  String get tooManyIncorrectCodesRequestANewOne =>
      'Слишком много неверных попыток. Запросите новый код.';

  @override
  String get tooManyItemsInFolder => 'В папке слишком много объектов';

  @override
  String get tooManyRequestsPleaseTryAgainShortly =>
      'Слишком много запросов. Повторите позже.';

  @override
  String get tools => 'Инструменты';

  @override
  String get transferFailed => 'Ошибка передачи';

  @override
  String get transferTimedOut => 'Время передачи истекло';

  @override
  String get transferringClipboardFiles => 'Передача файлов из буфера';

  @override
  String get turnOffEndToEndEncryption => 'Отключить сквозное шифрование?';

  @override
  String get turnOffMicrophone => 'Отключить микрофон';

  @override
  String get turnOffTwoStepVerification => 'Отключить двухэтапную проверку?';

  @override
  String get twoFactorAuthentication2Fa => 'Двухэтапная аутентификация (2FA)';

  @override
  String get unableToOpenTheDownloadLink =>
      'Не удалось открыть ссылку для загрузки';

  @override
  String get unexpectedVerificationDomain =>
      'Неожиданный домен проверки. Запрос отклонён.';

  @override
  String get unknown => 'Неизвестно';

  @override
  String get unknownLocation => 'Неизвестное местоположение';

  @override
  String get unlink => 'Отвязать';

  @override
  String unlinkAccountPrompt(Object provider) {
    return 'Отвязать $provider?';
  }

  @override
  String get unlock => 'Разблокировать';

  @override
  String get unlockAccount => 'Разблокировать аккаунт';

  @override
  String get unlockUltraBitrate => 'Разрешить сверхвысокий битрейт';

  @override
  String get unmute => 'Включить звук';

  @override
  String get unsafeDestinationVolume =>
      'Диск назначения не поддерживает безопасное сохранение. Выберите другой диск.';

  @override
  String get unsafeFileDestination =>
      'Локальный диск не поддерживает безопасное сохранение. Выберите другой диск.';

  @override
  String get unsupportedEncoderConfig =>
      'Хост не поддерживает текущие настройки кодирования';

  @override
  String get unsupportedSignInMethod => 'Этот способ входа не поддерживается';

  @override
  String get up => 'На уровень выше';

  @override
  String get upToDate => 'Установлена последняя версия';

  @override
  String get update => 'Обновить';

  @override
  String get upload => 'Загрузить';

  @override
  String get uploadComplete => 'Отправка завершена';

  @override
  String get uploadIncomplete => 'Отправка не завершена';

  @override
  String get useAsExtendedDisplay => 'Использовать как дополнительный монитор';

  @override
  String get useEvenDimensionsSuchAs19201080 =>
      'Введите разрешение с чётными значениями, например 1920×1080.';

  @override
  String get username => 'Имя пользователя';

  @override
  String get verification => 'Проверка почты';

  @override
  String verificationCodeSentTo(Object email) {
    return 'Введите шестизначный код для $email.';
  }

  @override
  String get verificationEmailFailed =>
      'Не удалось отправить письмо с кодом. Повторите позже.';

  @override
  String get mailRejected =>
      'Сервер получателя отклонил письмо. Проверьте адрес или выберите другой способ проверки.';

  @override
  String get errorCodeReference => 'Справочник кодов ошибок';

  @override
  String get errorCodeReferenceOpen => 'Открыть справочник';

  @override
  String get errorCodeReferenceUnavailable =>
      'Не удалось открыть локальный справочник кодов ошибок.';

  @override
  String get verificationExpired => 'Срок проверки истёк';

  @override
  String get verificationExpiredPleaseTryAgain =>
      'Срок проверки истёк. Повторите попытку.';

  @override
  String get verificationFailed => 'Проверка не пройдена';

  @override
  String get verificationLabel => 'Способ проверки:';

  @override
  String get verificationRateLimit =>
      'Коды отправлялись слишком часто. Повторите позже.';

  @override
  String get verifySignIn => 'Подтвердить и войти';

  @override
  String get verifyingTheSecurityKey => 'Проверка ключа безопасности';

  @override
  String get version => 'Версия приложения';

  @override
  String get video => 'Изображение';

  @override
  String get videoBitrate => 'Битрейт видео';

  @override
  String get videoChangesHint =>
      'Можно менять качество видео, частоту кадров и кодирование. Изменения применятся при следующем подключении. Права доступа и настройки безопасности можно менять только после отключения.';

  @override
  String get videoCodec => 'Видеокодек';

  @override
  String get viewBack => 'Кнопка View';

  @override
  String get viewOnly => 'Только просмотр';

  @override
  String get viewOnlyLabel => 'Только просмотр';

  @override
  String get viewOnlyMode => 'Режим просмотра';

  @override
  String get viewOnlyReconnectForInput =>
      'Только просмотр (для запроса ввода подключитесь заново)';

  @override
  String get viewRequest => 'Запрос на просмотр';

  @override
  String get viewThisScreen => 'Просмотр экрана этого устройства';

  @override
  String get virtualAudioAttachFailed =>
      'Не удалось подключить виртуальное аудиоустройство на хосте. Повторите попытку.';

  @override
  String get virtualDisplayCreationFailed =>
      'Не удалось создать виртуальный монитор на хосте. Повторите попытку.';

  @override
  String virtualDisplayDetails(
    Object width,
    Object height,
    Object refreshRate,
    Object index,
    Object suffix,
  ) {
    return '$width × $height - $refreshRate Гц - виртуальный экран №$index$suffix';
  }

  @override
  String get virtualDisplayRequirements =>
      'На хосте не установлен драйвер виртуального монитора или нет разрешения на запись экрана.';

  @override
  String get virtualDisplaysRequireMacos123OrLater =>
      'Эта версия macOS не поддерживает виртуальный монитор. Нужна macOS 12.3 или новее.';

  @override
  String get visualControllerMapperLiveTester =>
      'Визуальная настройка и проверка кнопок в реальном времени';

  @override
  String waitSeconds(Object seconds) {
    return 'Подождите $seconds с';
  }

  @override
  String get waitingForBrowserAuthorization =>
      'Ожидание авторизации в браузере';

  @override
  String get waitingForRelayPeer => 'Ожидание другой стороны на ретрансляторе';

  @override
  String get waitingForSystemPermission => 'Ожидание системного разрешения…';

  @override
  String get waitingForTheOtherDeviceToPaste =>
      'Ожидание вставки файлов на другой стороне';

  @override
  String wakeAlreadyOnline(Object device) {
    return '«$device» уже в сети. Пробуждение не требуется.';
  }

  @override
  String get wakeOnLanRequirements =>
      'Для пробуждения по сети подключите кабель и включите «Выводить из сна для доступа к сети» в системных настройках macOS.';

  @override
  String get wakeUpWol => 'Включить удалённо';

  @override
  String wakeViaLan(Object device) {
    return 'Сигнал пробуждения для «$device» отправлен по локальной сети. Если устройство в другой сети Wi-Fi или локальной сети, там нужен компьютер этого аккаунта в сети.';
  }

  @override
  String wakeViaPeers(Object device, Object count) {
    return 'Сигнал пробуждения для «$device» отправлен по локальной сети и через устройства в сети ($count). Подождите 15–60 секунд.';
  }

  @override
  String get waylandPortalHint =>
      'Не удалось включить показ экрана Wayland. Проверьте портал удалённого управления рабочего стола и повторите попытку.';

  @override
  String get dismissForSession => 'Не напоминать в этом сеансе';

  @override
  String get showNetworkQualityWarnings => 'Предупреждать о качестве сети';

  @override
  String get weakNetworkNotice =>
      'Нестабильная сеть. Возможны задержки видео и управления.';

  @override
  String get wechat => ' - WeChat';

  @override
  String get wechatLabel => 'WeChat';

  @override
  String get window => 'Окно';

  @override
  String windowsFrameRateLimit(Object requested, Object limit) {
    return 'Частота потока $requested кадр/с превышает предел хоста Windows в $limit кадр/с.';
  }

  @override
  String get wirelessDisplayEligibility =>
      'Беспроводным дополнительным монитором может быть только телефон, планшет или устройство macOS этого аккаунта.';

  @override
  String get wirelessDisplayInvitation =>
      'Приглашение подключить беспроводной экран';

  @override
  String wirelessDisplayInvite(Object device, Object deviceId) {
    return 'Устройство «$device» ($deviceId) из вашего аккаунта предлагает использовать этот Mac как беспроводной дополнительный монитор.\n\nПосле подключения расширенный рабочий стол будет виден на весь экран или в окне. Разрешить?';
  }

  @override
  String wirelessDisplayLimit(Object limit) {
    return 'Достигнут лимит беспроводных экранов: $limit';
  }

  @override
  String get wirelessDisplayLimitHint =>
      'Используйте телефоны или планшеты этого аккаунта как дополнительные беспроводные экраны компьютера (до 8).';

  @override
  String get wirelessExtendedDisplayConnected =>
      'Дополнительный беспроводной монитор подключён';

  @override
  String get wirelessExtendedDisplays => 'Беспроводной дополнительный монитор';

  @override
  String get working => 'Обработка…';

  @override
  String get youAcceptedThisLayout => 'Вы уже приняли эту раскладку.';

  @override
  String get youCanTStartARemoteSessionOnThisDevice =>
      'Нельзя начать удалённое управление этим устройством';

  @override
  String get yourSignInCredentialsExpired => 'Данные входа недействительны';

  @override
  String get hostDisplaySettings => 'Параметры экрана Windows на хосте';

  @override
  String get hostDisplayScale => 'Системный масштаб';

  @override
  String get hostDisplayRefreshRate => 'Частота обновления монитора';

  @override
  String get hostDisplayOrientation => 'Ориентация экрана хоста';

  @override
  String get hostDisplayHdr => 'Системный HDR';

  @override
  String get hostDisplayUpdated => 'Параметры экрана хоста обновлены';

  @override
  String get hostDisplayFailed => 'Не удалось изменить параметры экрана хоста';

  @override
  String get rotateDefault => 'Исходная ориентация';

  @override
  String get rotateClockwise => '90° по часовой стрелке';

  @override
  String get rotateHalfTurn => 'Поворот на 180°';

  @override
  String get rotateCounterclockwise => '90° против часовой стрелки';

  @override
  String get sessionVirtualDisplay => 'Виртуальный экран';

  @override
  String get createVirtualDisplay => 'Создать виртуальный экран';

  @override
  String get configureVirtualDisplay => 'Настроить виртуальный экран';

  @override
  String get removeVirtualDisplay => 'Отключить виртуальный экран';

  @override
  String get virtualDisplayWidth => 'Ширина (пиксели)';

  @override
  String get virtualDisplayHeight => 'Высота (пиксели)';

  @override
  String get virtualDisplayRefresh => 'Частота обновления (Гц)';

  @override
  String get virtualDisplayLimits =>
      'До 3840×2160 и 240 Гц. Реальные параметры потока зависят от производительности хоста и качества соединения.';

  @override
  String get virtualDisplayAdjustHint =>
      'При изменении параметров виртуальный экран переподключится. Windows может переместить открытые приложения на другой экран.';

  @override
  String get virtualDisplayInvalidMode =>
      'Ширина и высота должны быть чётными и не меньше 320 пикселей. Длинная сторона - до 3840, короткая - до 2160. Частота - целое число от 30 до 240 Гц.';

  @override
  String get virtualDisplayDriverRequired =>
      'Установите драйвер виртуального монитора в настройках хоста Windows и повторите попытку.';

  @override
  String get virtualDisplayApplying => 'Настройка виртуального экрана…';

  @override
  String get virtualDisplayRemoving => 'Отключение виртуального экрана…';

  @override
  String virtualDisplayReady(Object width, Object height, Object refreshRate) {
    return 'Виртуальный экран готов: $width×$height, $refreshRate Гц';
  }

  @override
  String get virtualDisplayRemoved => 'Виртуальный экран отключён';

  @override
  String get virtualDisplayFailed =>
      'Хост не применил изменения виртуального экрана';

  @override
  String get virtualDisplayStreamFailed =>
      'Не удалось начать трансляцию виртуального экрана. Выбран другой монитор.';

  @override
  String get virtualDisplayRestricted =>
      'Виртуальным экраном можно управлять, только если на обоих устройствах выполнен вход в один аккаунт и хост Windows разблокирован.';

  @override
  String get virtualDisplayTimedOut =>
      'Хост ещё не подтвердил изменения виртуального экрана. Проверьте список мониторов и повторите попытку.';

  @override
  String get mainBackground => 'Фон главного окна';

  @override
  String get chooseBackground => 'Выбрать изображение';

  @override
  String get changeBackground => 'Сменить изображение';

  @override
  String get backgroundFile => 'Выбрать на устройстве';

  @override
  String get backgroundUrl => 'По ссылке';

  @override
  String get backgroundUrlHint =>
      'Введите прямую ссылку на изображение, начинающуюся с https:// или http://';

  @override
  String get backgroundRemove => 'Удалить';

  @override
  String get backgroundError =>
      'Не удалось загрузить фон. Проверьте изображение или ссылку. Размер файла - до 64 МБ.';

  @override
  String get backgroundDeleteError =>
      'Не удалось удалить копию фона. Проверьте права на файл и повторите попытку.';

  @override
  String get backgroundAccent => 'Подбирать цвет по фону';

  @override
  String get backgroundAccentNeutral =>
      'Основной цвет не определён. Сохранён прежний цвет темы.';

  @override
  String get accentColor => 'Цвет темы';

  @override
  String get accentReset => 'Восстановить по умолчанию';

  @override
  String get accentPresets => 'Готовые цвета';

  @override
  String get accentHex => 'Цвет в формате HEX';

  @override
  String get shellAssistance => 'Помощь через оболочку';

  @override
  String shellWindowTitle(Object device) {
    return 'Удалённая оболочка - $device';
  }

  @override
  String get shellWaitingForApproval =>
      'Ожидание подтверждения запроса на удалённую оболочку хостом…';

  @override
  String shellConnected(Object device) {
    return 'Удалённый доступ - $device';
  }

  @override
  String get shellDisconnected => 'Удалённая оболочка отключена';

  @override
  String get shellConnectionFailed => 'Не удалось открыть удалённую оболочку';

  @override
  String get shellTerminalLabel => 'Удалённый терминал';

  @override
  String get shellErrorSessionEnded => 'Удалённый сеанс завершён';

  @override
  String get shellErrorUnavailable =>
      'Другая сторона не поддерживает помощь через оболочку или канал передачи недоступен';

  @override
  String get shellErrorDenied => 'Хост отклонил запрос помощи через оболочку';

  @override
  String get shellErrorBusy =>
      'Хост временно не может принять помощь через оболочку';

  @override
  String get shellErrorApprovalTimeout =>
      'Время ожидания подтверждения хоста истекло';

  @override
  String get shellCredentials => 'Данные для входа в оболочку';

  @override
  String get shellManageCredentials => 'Управление';

  @override
  String get shellDeleteSelectedCredential => 'Удалить выбранные записи';

  @override
  String get shellSelectedCredentialDeleted => 'Выбранные записи удалены';

  @override
  String get shellCredentialDeleteFailed => 'Не удалось удалить';

  @override
  String get shellCloudCredential => 'Облако';

  @override
  String get shellLocalCredential => 'Это устройство';

  @override
  String get shellCloudLoadFailed => 'Не удалось загрузить записи из облака';

  @override
  String get shellNoCredentials => 'Нет сохранённых записей';

  @override
  String get actionClose => 'Закрыть';

  @override
  String get layoutsTitle => 'Шаблоны раскладки';

  @override
  String get layoutsManage => 'Управление шаблонами';

  @override
  String get layoutsMy => 'Мои шаблоны';

  @override
  String get layoutsInbox => 'Входящие';

  @override
  String get layoutsMarket => 'Магазин шаблонов';

  @override
  String get layoutsMine => 'История публикаций';

  @override
  String get layoutsGame => 'Поиск игр';

  @override
  String get layoutsAllGames => 'Все игры';

  @override
  String get layoutsSearch => 'Поиск по названию или ID';

  @override
  String get layoutsSearchButton => 'Найти';

  @override
  String get layoutsName => 'Название шаблона';

  @override
  String get layoutsSelectButton => 'Выбрать клавишу';

  @override
  String layoutsButtonChoice(Object index, Object label) {
    return '$index - $label';
  }

  @override
  String get layoutsButtonName => 'Название клавиши';

  @override
  String get layoutsButtonNameInvalid =>
      'Название клавиши должно содержать от 1 до 32 символов.';

  @override
  String get layoutsButtonTextRejected =>
      'Надпись на клавише не прошла проверку. Измените её и повторите попытку.';

  @override
  String get layoutsBack => 'Вернуться к списку';

  @override
  String get layoutsDelete => 'Удалить шаблон';

  @override
  String get layoutsDeletePrompt => 'Удалить этот шаблон из аккаунта?';

  @override
  String get layoutsPublished => 'Опубликовано';

  @override
  String get layoutsRejected => 'Отклонено при проверке';

  @override
  String get layoutsIconPending =>
      'Значок на проверке. После одобрения публикация появится автоматически.';

  @override
  String get layoutsIconUnavailable =>
      'Проверка значков временно недоступна. Отправьте значок позже.';

  @override
  String get layoutsIconUpdateRejected =>
      'Новый значок не одобрен. Прежняя раскладка сохранена.';

  @override
  String get layoutsDeleteListing => 'Удалить публикацию';

  @override
  String get layoutsDeleteListingPrompt =>
      'Удалить раскладку, отправленную для общего доступа?';

  @override
  String get layoutsListingDeleted => 'Общедоступная раскладка удалена.';

  @override
  String get layoutsAccept => 'Подтвердить получение';

  @override
  String get layoutsAcceptPrompt =>
      'Принять эту раскладку и добавить в «Мои шаблоны»?';

  @override
  String get layoutsAdd => 'Добавить в мои шаблоны';

  @override
  String get layoutsImported => 'Добавлено в «Мои шаблоны».';

  @override
  String get layoutsEmpty => 'Подходящих шаблонов нет';

  @override
  String get layoutsConflict =>
      'Шаблон изменился. Обновите список и повторите попытку.';

  @override
  String layoutsIdentifier(Object id) {
    return 'ID шаблона - $id';
  }

  @override
  String layoutsEngagement(Object game, Object uses, Object shares) {
    return '$game - используют: $uses - получили по ссылке: $shares';
  }

  @override
  String zeroOrRange(Object min, Object max) {
    return 'Введите 0 или число от $min до $max.';
  }

  @override
  String get lockPinMenu => 'ПИН-код экрана блокировки…';

  @override
  String get lockPinTitle => 'ПИН-код экрана блокировки Windows';

  @override
  String get lockPinPausedHint =>
      'Предыдущая авторазблокировка не завершена. Автозаполнение приостановлено до повторного сохранения ПИН-кода.';

  @override
  String get lockPinSavedHint =>
      'ПИН-код Windows этого устройства сохранён в зашифрованном виде. На экране блокировки он заполнится автоматически.';

  @override
  String get lockPinEmptyHint =>
      'ПИН-код хранится в зашифрованном виде только в локальной связке ключей. Он нужен для автоматической разблокировки при подключении к заблокированному устройству Windows того же аккаунта.';

  @override
  String get lockPinPlaceholder => 'Введите ПИН-код из 4–127 цифр';

  @override
  String get lockPinInvalid =>
      'Введите ПИН-код только из цифр, длиной от 4 до 127 знаков.';

  @override
  String get lockPinRemoved => 'ПИН-код блокировки этого устройства удалён';

  @override
  String get lockPinSaved => 'ПИН-код блокировки этого устройства сохранён';

  @override
  String get lockPinKeychainError =>
      'Нет доступа к локальной связке ключей. Сохранить ПИН-код не удалось.';

  @override
  String get lockPinOpenInputFailed =>
      'Не удалось открыть поле ПИН-кода Windows. Разблокируйте вручную.';

  @override
  String get lockPinAutofillFailed =>
      'Не удалось заполнить ПИН-код автоматически. Введите его вручную.';

  @override
  String get lockPinAutofillPausedNotice =>
      'Последняя авторазблокировка не завершена. Чтобы возобновить автозаполнение, сохраните ПИН-код заново.';

  @override
  String get lockPinStateUpdateFailed =>
      'Не удалось обновить локальное состояние ПИН-кода';

  @override
  String get yuv444FallbackSuffix => ' (переход на 4:2:0)';

  @override
  String get yuv444FallbackToast =>
      'Декодер не поддерживает YUV 4:4:4. Автоматически выбран YUV 4:2:0.';

  @override
  String get yuv444Hint =>
      'Сохраняет все цветовые детали для более чёткого текста и кода. Требует более высокого битрейта. Если декодер не поддерживает формат, используется 4:2:0.';

  @override
  String get outputVolume => 'Громкость вывода';

  @override
  String nativeResolutionOption(Object width, Object height) {
    return '$width × $height (исходное)';
  }

  @override
  String nativeFpsOption(Object fps) {
    return '$fps кадр/с (исходная)';
  }

  @override
  String confirmTargetAction(Object action, Object target) {
    return '$action “$target”?';
  }

  @override
  String get listSeparator => '、';

  @override
  String get loginLinkConfirm => 'Войти по ссылке из браузера?';

  @override
  String get uiQrExternal => 'Вход по внешнему QR-коду';

  @override
  String uiQrLocation(String location) {
    return 'Местоположение: $location';
  }

  @override
  String uiQrDevice(String id) {
    return 'Устройство: $id';
  }

  @override
  String get uiTrayShow => 'Показать Osmium';

  @override
  String get uiTrayQuit => 'Выйти из Osmium';

  @override
  String get uiShareFolder =>
      'Разрешить устройствам аккаунта доступ к этой папке';

  @override
  String get uiFolderAllow => 'Разрешить';

  @override
  String get uiRemoteJoined => 'Входящее подключение для управления';

  @override
  String uiRemoteFrom(String peer) {
    return 'К этому Mac подключено устройство $peer.';
  }

  @override
  String get uiPasteChoose => 'Выберите место для вставки';

  @override
  String get uiPasteHere => 'Вставить сюда';

  @override
  String get uiPasteCancel => 'Отмена';

  @override
  String get uiTextureFailure => 'Не удалось создать видеотекстуру';
}
