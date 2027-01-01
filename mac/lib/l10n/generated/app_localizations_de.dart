import 'app_localizations.dart';

class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get serverPlanCert => 'Nicht vertrauenswürdiges Zertifikat';

  @override
  String get serverPlanHostMismatch => 'Zertifikat passt nicht zur Domain';

  @override
  String get serverPlanCertHelp =>
      'Serverzertifikat konnte nicht bestätigt werden (Fehlercode -5). In Hochschul-, Firmen- oder öffentlichen WLAN-Netzen wird möglicherweise ein anderes Zertifikat verwendet. Melden Sie sich im Netzwerk an, prüfen Sie Systemzeit und Proxy-Einstellungen oder wechseln Sie zu einem vertrauenswürdigen Netzwerk.';

  @override
  String get serverPlanMismatchHelp =>
      'Das Serverzertifikat passt nicht zur Domain (Fehlercode -5). Eine Anmeldeseite, etwa im Hochschulnetz, fängt möglicherweise die Verbindung ab. Melden Sie sich im Netzwerk an, prüfen Sie DNS- und Proxy-Einstellungen oder wechseln Sie zu einem vertrauenswürdigen Netzwerk.';

  @override
  String get serverPlanPortalHelp =>
      'Melden Sie sich in den Netzwerkeinstellungen des Systems beim aktuellen Netzwerk an und versuchen Sie es erneut.';

  @override
  String get serverPlanNetworkHelp =>
      'Keine Verbindung zum Server. Versuchen Sie es erneut oder wechseln Sie die Route.';

  @override
  String get serverPlanTryAgain => 'Erneut versuchen';

  @override
  String get serverPlanRestricted => 'Netzwerk möglicherweise eingeschränkt';

  @override
  String get serverPlanRestrictedBody =>
      'Die internationale Beschleunigung ist in diesem Netzwerk möglicherweise nicht verfügbar. Melden Sie sich beim Netzwerk an oder wenden Sie sich an die Netzwerkadministration.';

  @override
  String get serverPlanUnsafe =>
      'Die Sicherheit der Verbindung lässt sich nicht bestätigen. Prüfen Sie Systemzeit und Zertifikatseinstellungen oder verwenden Sie ein vertrauenswürdiges Netzwerk.';

  @override
  String get serverPlanVerify => 'Serverantwort konnte nicht bestätigt werden';

  @override
  String get serverPlanRegionMismatch =>
      'Die IPv4- und IPv6-Netzausgänge befinden sich in unterschiedlichen Regionen.';

  @override
  String get serverPlanLimited => 'Modus für eingeschränkte Netzwerke';

  @override
  String get serverPlanRules => 'Domain für Direktverbindungen kopieren';

  @override
  String get serverPlanClosed => 'Schließen';

  @override
  String get serverPlanUnknownDelay => 'Keine Daten verfügbar';

  @override
  String get networkTestOpen => 'Diagnose starten';

  @override
  String get networkTestTesting => 'Netzwerk wird geprüft';

  @override
  String get networkTestComplete => 'Diagnose abgeschlossen';

  @override
  String get networkTestRelaysRunning => 'Relay-Knoten werden geprüft';

  @override
  String get networkTestChecks => 'Diagnosepunkte';

  @override
  String get networkTestRetry => 'Diagnose wiederholen';

  @override
  String get networkTestCopy => 'Protokoll kopieren';

  @override
  String get networkTestCopied => 'Kopiert';

  @override
  String get networkTestCopyFailed =>
      'Kopieren fehlgeschlagen. Markieren und kopieren Sie das Protokoll manuell.';

  @override
  String get networkTestExpandAll => 'Alle ausklappen';

  @override
  String get networkTestCollapseAll => 'Alle einklappen';

  @override
  String get networkTestExpand => 'Protokoll aufklappen';

  @override
  String get networkTestCollapse => 'Protokoll einklappen';

  @override
  String get networkTestProblems =>
      'Bei einigen Prüfungen wurden Probleme erkannt.';

  @override
  String get networkTestHelp =>
      'Klappen Sie fehlgeschlagene Prüfungen auf, um Details anzuzeigen. Prüfen Sie die Netzwerk- oder Proxy-Einstellungen und versuchen Sie es erneut.';

  @override
  String get networkTestRelayHelp =>
      'Einige Relay-Verbindungen sind instabil. Klappen Sie die Knoten auf, um Details zu sehen.';

  @override
  String get networkTestAccess => 'Netzwerkzugriff und Berechtigungen';

  @override
  String get networkTestSignal => 'Signalstärke';

  @override
  String get networkTestDns => 'DNS-Auflösung';

  @override
  String get networkTestSecurity => 'Sichere Verbindung';

  @override
  String get networkTestMainlandLatency =>
      'Beschleunigung für Festlandchina - Latenz';

  @override
  String get networkTestInternationalLatency =>
      'Internationale Beschleunigung - Latenz';

  @override
  String get networkTestMainlandHealth =>
      'Beschleunigung für Festlandchina - Dienststatus';

  @override
  String get networkTestInternationalHealth =>
      'Internationale Beschleunigung - Dienststatus';

  @override
  String get networkTestRelays => 'Mögliche Relay-Knoten';

  @override
  String get networkTestAllRelays => 'Relay-Knoten weltweit';

  @override
  String get networkTestRunGlobal => 'Knoten weltweit testen';

  @override
  String get networkTestRunCandidates => 'Nur mögliche Knoten testen';

  @override
  String get networkTestCandidate => 'Kandidat';

  @override
  String get networkTestStop => 'Test beenden';

  @override
  String get networkTestStopped => 'Gestoppt';

  @override
  String get networkTestConnected => 'Verbunden';

  @override
  String get networkTestOffline => 'Keine Internetverbindung';

  @override
  String get networkTestPortal => 'Netzwerkanmeldung erforderlich';

  @override
  String get networkTestDenied => 'Kein Netzwerkzugriff erlaubt';

  @override
  String get networkTestUnknown => 'Keine Angabe vom System';

  @override
  String get networkTestUnknownRegion => 'Region unbekannt';

  @override
  String get networkTestWired => 'Nicht zutreffend';

  @override
  String get networkTestPassed => 'Normal';

  @override
  String get networkTestPartial => 'Teilweise bestanden';

  @override
  String get networkTestFailed => 'Fehlgeschlagen';

  @override
  String get networkTestCertificate => 'Zertifikatsfehler (-5)';

  @override
  String get networkTestAvailable => 'Verfügbar';

  @override
  String get networkTestUnavailable => 'Nicht verfügbar';

  @override
  String get networkTestNoReport => 'Kein Status empfangen';

  @override
  String get networkTestRunning => 'Test läuft';

  @override
  String get networkTestDisconnected => 'Nicht mit dem Server verbunden';

  @override
  String get networkTestLogin => 'Zuerst anmelden';

  @override
  String get networkTestBusy => 'Versuchen Sie es später erneut.';

  @override
  String get networkTestTimeout => 'Zeitüberschreitung';

  @override
  String get networkTestNoNodes => 'Keine Knoten zum Testen verfügbar';

  @override
  String get networkTestNodeOffline => 'Offline';

  @override
  String get networkTestIneligible => 'Test derzeit nicht möglich';

  @override
  String get networkTestPaused => 'Pausiert';

  @override
  String get networkTestLatency => 'ms';

  @override
  String get networkTestDbm => 'dBm';

  @override
  String get networkTestBars => 'Balken';

  @override
  String get networkTestReachable => 'Erreichbar';

  @override
  String get networkTestLoginHelp =>
      'Melden Sie sich an, um die Knoten weltweit zu testen.';

  @override
  String get networkTestDisconnectedHelp =>
      'Relay-Knoten konnten nicht abgerufen werden. Stellen Sie eine Serververbindung her und versuchen Sie es erneut.';

  @override
  String get networkTestTestingLog => 'Waiting for results...';

  @override
  String get serverPlanTitle => 'Verbindungsroute auswählen';

  @override
  String get serverPlanSubtitle =>
      'Beide Routen verwenden dasselbe Konto und dieselbe Geräteliste. Sie können in den Einstellungen wechseln.';

  @override
  String get serverPlanOptimized => 'Beschleunigung für Festlandchina';

  @override
  String get serverPlanInternational => 'Internationale Beschleunigung';

  @override
  String get serverPlanOptimizedDetail =>
      'Weltweit verfügbar, optimiert für Festlandchina, Hongkong und Macau.';

  @override
  String get serverPlanInternationalDetail =>
      'Optimiert für den asiatisch-pazifischen Raum einschließlich Taiwan, den Westen der USA und Europa.';

  @override
  String get serverPlanSelect => 'Diese Route verwenden';

  @override
  String get serverPlanCurrent => 'In Verwendung';

  @override
  String get serverPlanChange => 'Route wechseln';

  @override
  String get serverPlanCustom => 'Benutzerdefinierte Adresse';

  @override
  String get serverPlanCustomTitle => 'Eigener Server';

  @override
  String get serverPlanPrivateWarning =>
      'Dieser Server wird von Dritten betrieben. Melden Sie sich mit einem separaten Konto an. Verwenden Sie keinesfalls das Passwort Ihres offiziellen Kontos.';

  @override
  String get serverPlanIdentityError =>
      'Serveridentität nicht bestätigt. Prüfen Sie Adresse und Systemzeit oder lassen Sie Serverversion und Schlüssel von der Administration bestätigen.';

  @override
  String get serverPlanUseHttps => 'HTTPS verwenden';

  @override
  String get serverPlanHttpWarning =>
      'HTTP überträgt Anmeldedaten unverschlüsselt. Andere im Netzwerk könnten Passwörter, Bestätigungscodes und Gerätedaten lesen oder ändern. Verwenden Sie HTTP nur in vertrauenswürdigen Netzwerken und niemals mit dem Passwort Ihres offiziellen Kontos.';

  @override
  String get serverPlanCustomHint =>
      'Geben Sie die Domain oder Adresse Ihres Servers ein. Optional können Sie einen Port angeben.';

  @override
  String get serverPlanInvalidAddress =>
      'Prüfen Sie Serveradresse und Port. Offizielle Server unterstützen nur HTTPS.';

  @override
  String get serverPlanTcpPing => 'TCPing';

  @override
  String get serverPlanPing => 'Ping';

  @override
  String get serverPlanEdgeRegion => 'CDN-Zugangsregion';

  @override
  String get serverPlanEdgeCandidate => 'Mögliche CDN-Knoten';

  @override
  String get serverPlanEdgeIndirect =>
      'Für diese Route liegen keine öffentlichen Knotenadressen vor.';

  @override
  String get serverPlanEdgeUnverified =>
      'CDN-Knoten konnten nicht überprüft werden. Versuchen Sie es erneut.';

  @override
  String get serverPlanPingNoReply => 'Keine Antwort';

  @override
  String get serverPlanMetricUnavailable => 'Kein Messwert';

  @override
  String get serverPlanResponse => 'API-Antwort';

  @override
  String get serverPlanChecking => 'Routen werden verglichen';

  @override
  String get serverPlanCheckingShort => 'Verbindungsaufbau';

  @override
  String get serverPlanRetry => 'Erneut vergleichen';

  @override
  String get serverPlanDetails => 'Netzwerkdiagnose';

  @override
  String get serverPlanHide => 'Diagnose einklappen';

  @override
  String get serverPlanCopy => 'Ergebnisse kopieren';

  @override
  String get serverPlanCopied => 'Kopiert';

  @override
  String get serverPlanSamples => 'Erfolgreiche Anfragen';

  @override
  String get serverPlanFirst => 'Erste Antwort';

  @override
  String get serverPlanLocal => 'Aktuelle Netzwerkregion';

  @override
  String get serverPlanGateway => 'Austrittsregion der Route';

  @override
  String get serverPlanMainland => 'Festlandchina';

  @override
  String get serverPlanHongKongMacau => 'Hongkong oder Macau';

  @override
  String get serverPlanTaiwan => 'Taiwan';

  @override
  String get serverPlanOther => 'Andere Regionen';

  @override
  String get serverPlanUnknown => 'Unbekannt';

  @override
  String get serverPlanDns => 'Namensauflösung fehlgeschlagen';

  @override
  String get serverPlanTimeout => 'Zeitüberschreitung beim Verbinden';

  @override
  String get serverPlanTls =>
      'Fehler beim Zertifikat oder bei der sicheren Verbindung';

  @override
  String get serverPlanRedirect => 'Netzwerkanmeldung eventuell erforderlich';

  @override
  String get serverPlanDenied => 'Anfrage eingeschränkt';

  @override
  String get serverPlanService => 'Dienst vorübergehend nicht verfügbar';

  @override
  String get serverPlanNetwork => 'Verbindung fehlgeschlagen';

  @override
  String get serverPlanInvalid => 'Unerwartete Antwort';

  @override
  String get serverPlanOffline =>
      'Keine der beiden Routen ist erreichbar. Sie können es erneut versuchen oder Ihre Auswahl jetzt speichern.';

  @override
  String get serverPlanSplit =>
      'Die beiden Routen führen über unterschiedliche Austrittsregionen. Das kann an den Routingregeln des Proxys liegen.';

  @override
  String get serverPlanWarnIntl =>
      'Internationale Beschleunigung trotzdem verwenden?';

  @override
  String get serverPlanWarnIntlBody =>
      'In Festlandchina kann die internationale Beschleunigung die Anmeldung verlangsamen und zu instabilen Verbindungen führen.';

  @override
  String get serverPlanWarnProxy => 'Möglicher Umweg bei der Verbindung';

  @override
  String get serverPlanWarnProxyBody =>
      'Diese Route führt möglicherweise über das Ausland. Falls Ihr Proxy den Datenverkehr aufteilt, stellen Sie für api.osmium.org.cn eine Direktverbindung ein und versuchen Sie es erneut.';

  @override
  String get serverPlanWarnSlow => 'Diese Route reagiert langsam';

  @override
  String get serverPlanWarnSlowBody =>
      'Die Anmeldung oder das Laden der Geräteliste kann länger dauern.';

  @override
  String get serverPlanWarnUnavailable => 'Verbindung derzeit nicht möglich';

  @override
  String get serverPlanWarnUnavailableBody =>
      'Wechseln Sie die Route oder speichern Sie Ihre Auswahl und versuchen Sie es später erneut.';

  @override
  String get serverPlanProceed => 'Weiter verwenden';

  @override
  String get serverPlanBack => 'Zurück zur Auswahl';

  @override
  String get serverPlanCancel => 'Abbrechen';

  @override
  String get serverPlanSaveError =>
      'Routeneinstellungen konnten nicht gespeichert werden. Versuchen Sie es erneut.';

  @override
  String get serverPlanBusy =>
      'Beenden Sie die Fernsteuerung, bevor Sie die Route wechseln.';

  @override
  String get serverPlanSummary => 'Verbindungsroute';

  @override
  String get serverPlanMs => 'ms';

  @override
  String get sessionSignOut => 'Bei Sitzungsende vom System abmelden';

  @override
  String get sessionSignOutConfirm =>
      'Ab dieser Sitzung versucht Osmium nach jeder Fernsteuerung, das Systemkonto auf diesem Computer abzumelden. Offene Programme werden geschlossen. Nicht gespeicherte Änderungen können verloren gehen. Aktivieren?';

  @override
  String get sessionSignOutUnavailable =>
      'Abmeldung bei Sitzungsende für diese Verbindung nicht verfügbar';

  @override
  String get sessionSignOutPending =>
      'Warten auf Bestätigung des Remotecomputers. Trennen Sie die Verbindung erst danach.';

  @override
  String get sessionSignOutFailed =>
      'Systemabmeldung fehlgeschlagen. Prüfen Sie die lokalen Systemberechtigungen.';

  @override
  String get allowSessionClipboard =>
      'Gemeinsame Zwischenablage bei Fernsteuerung erlauben';

  @override
  String get sessionClipboardScope =>
      'Gilt für dieses Gerät als Client und als Host. Beim Deaktivieren werden Text und Bilder nicht mehr synchronisiert und Dateien nicht mehr über die Zwischenablage eingefügt. Geräteeinstellungen bleiben erhalten. Die separate Dateiübertragung bleibt verfügbar.';

  @override
  String get sessionClipboardLocked =>
      'Während der Fernsteuerung können Sie die Freigabe nur deaktivieren. Danach können Sie sie wieder aktivieren.';

  @override
  String get cloudProviderLabel => 'Cloud-Dienste von';

  @override
  String get cloudProviderLambda => 'Λ Lambda';

  @override
  String get cloudProviderAnd => 'und';

  @override
  String get cloudProviderAliyun => 'Aliyun';

  @override
  String get hardwareKeyTitle => 'Sicherheitsschlüssel';

  @override
  String get hardwareKeyCreate => 'Sicherheitsschlüssel hinzufügen';

  @override
  String get hardwareKeySignIn => 'Mit Sicherheitsschlüssel anmelden';

  @override
  String get hardwareKeyPick => 'Sicherheitsschlüssel auswählen';

  @override
  String get hardwareKeyLabel => 'Schlüsselname';

  @override
  String get hardwareKeyCreateHelp =>
      'Geben Sie Ihr Anmeldepasswort ein und folgen Sie den Systemhinweisen, um auf diesem Gerät einen Schlüssel zu erstellen.';

  @override
  String get hardwareKeyNoLocal =>
      'Kein passender Schlüssel auf diesem Gerät. Melden Sie sich anders an und fügen Sie unter „Konto und Sicherheit“ einen Sicherheitsschlüssel hinzu.';

  @override
  String get hardwareKeyFailed =>
      'Bestätigung mit Sicherheitsschlüssel unvollständig. Prüfen Sie, ob Ihr Gerät eine Bildschirmsperre unterstützt und diese eingerichtet ist, oder wählen Sie eine andere Anmeldemethode.';

  @override
  String get hardwareKeyAdded =>
      'Sicherheitsschlüssel hinzugefügt. Sie können ihn zur Schnellanmeldung verwenden.';

  @override
  String get hardwareKeyNameLimit =>
      'Geben Sie einen Schlüsselnamen mit höchstens 40 Zeichen ein.';

  @override
  String get termAdmin => 'Administratorrechte anfordern';

  @override
  String get termAdminHost =>
      'Administratorrechte im aktuellen Terminal anfordern';

  @override
  String get termAdminPrompt =>
      'Die Gegenstelle fordert Administratorrechte im aktuellen Terminal an. Stimmen Sie nur zu, wenn Sie ihr vertrauen. Die Systemfreigabe ist weiterhin erforderlich. Mit exit kehren Sie zum normalen Terminal zurück.';

  @override
  String get termAdminInfo =>
      'Nach der Freigabe verwenden Sie das aktuelle Terminal weiter. Unter Windows bestätigen Sie die Systemabfrage auf dem Host. Unter macOS und Linux folgen Sie den Hinweisen im Terminal. Mit exit kehren Sie zum normalen Terminal zurück.';

  @override
  String get termAdminDenied =>
      'Systemfreigabe nicht erteilt oder Vorgang auf der Gegenstelle nicht unterstützt.';

  @override
  String get termAdminRequested =>
      'Autorisierung angefordert. Folgen Sie den Systemhinweisen.';

  @override
  String get termLeftKey => '←';

  @override
  String get termRightKey => '→';

  @override
  String get termUpKey => '↑';

  @override
  String get termDownKey => '↓';

  @override
  String get termTitle => 'Terminal';

  @override
  String get termList => 'Terminals';

  @override
  String get termLocal => 'Lokales Terminal';

  @override
  String get termNew => 'Neues Terminal';

  @override
  String get termRefresh => 'Aktualisieren';

  @override
  String get termOpen => 'Öffnen';

  @override
  String get termDetach => 'Beibehalten und zurück';

  @override
  String get termTerminate => 'Beenden';

  @override
  String get termEndConfirm =>
      'Das Terminal und alle darin laufenden Aufgaben werden sofort beendet und können nicht wiederhergestellt werden.';

  @override
  String get termCancel => 'Abbrechen';

  @override
  String get termOK => 'OK';

  @override
  String get termEmpty => 'Keine Terminals';

  @override
  String get termLoading => 'Terminalliste wird geladen';

  @override
  String get termDefault => 'Standardterminal';

  @override
  String get termPowerShell => 'PowerShell';

  @override
  String get termCmd => 'Eingabeaufforderung';

  @override
  String get termShell => 'Systemshell';

  @override
  String get termGit => 'Git-Terminal';

  @override
  String get termGitBash => 'Git Bash';

  @override
  String get termAttached => 'In Verwendung';

  @override
  String get termIdle => 'Beibehalten';

  @override
  String get termUnavailable =>
      'Terminal derzeit nicht verfügbar. Prüfen Sie, ob Verschlüsselung und Eingabesteuerung aktiv sind.';

  @override
  String get termDenied =>
      'Der Host hat diesen Terminalvorgang nicht zugelassen.';

  @override
  String get termBusy =>
      'Terminal belegt oder maximale Anzahl von Terminals erreicht.';

  @override
  String get termWait => 'Warten auf Bestätigung durch den Host';

  @override
  String get termEnded => 'Verbindung zum aktuellen Terminal getrennt.';

  @override
  String get termTimeout =>
      'Zeit für die Bestätigung abgelaufen. Versuchen Sie es erneut.';

  @override
  String get termOld =>
      'Die Version der Gegenstelle unterstützt nur eine einmalige Terminalverbindung. Beim Schließen des Fensters wird das Terminal beendet.';

  @override
  String get termIdleTime => 'Inaktivitätsdauer des Terminals';

  @override
  String get termIdleInfo =>
      'Nach wie viel Inaktivität soll das Terminal nach dem Trennen automatisch schließen? 1 bis 10.080 Minuten, Standard 1.440 Minuten.';

  @override
  String get termMinutes => 'Minuten';

  @override
  String get termHours => 'Stunden';

  @override
  String get termSeconds => 'Sekunden';

  @override
  String get termRetained =>
      'Inaktivitätslimit bis zum Beenden nach dem Trennen';

  @override
  String get termElapsed => 'Laufzeit';

  @override
  String get termLeft => 'Verbleibend';

  @override
  String get termManage => 'Terminals verwalten';

  @override
  String get termBack => 'Zurück zur Liste';

  @override
  String get termKeys => 'Schnellaktionen';

  @override
  String get termCopy => 'Auswahl kopieren';

  @override
  String get termPaste => 'Einfügen';

  @override
  String get termPasteConfirm =>
      'Die Zwischenablage enthält Zeilenumbrüche oder Steuerzeichen. Beim Einfügen können sofort Befehle ausgeführt werden. Fortfahren?';

  @override
  String get termClear => 'Bildschirm leeren';

  @override
  String get termInterrupt => 'Unterbrechen';

  @override
  String get termUp => 'Vorheriger Befehl';

  @override
  String get termDown => 'Nächster Befehl';

  @override
  String get termFind => 'Suchen';

  @override
  String get termZoomIn => 'Schrift vergrößern';

  @override
  String get termZoomOut => 'Schrift verkleinern';

  @override
  String get termResetFont => 'Schriftgröße zurücksetzen';

  @override
  String get termKeyboard => 'Tastatur';

  @override
  String get termExpired =>
      'Dieses Terminal wurde beendet. Aktualisieren Sie die Liste.';

  @override
  String get termDefaultInfo =>
      'Bevorzugt PowerShell verwenden. Falls nicht verfügbar, cmd verwenden.';

  @override
  String get termQuick => 'Häufige Tasten';

  @override
  String get termAuth =>
      'Darf die Gegenstelle Terminals auf diesem Computer verwalten? Nach dem Trennen laufen sie bis zum Inaktivitätslimit weiter. Nur authentifizierte Geräte desselben Kontos können sich erneut ohne Bestätigung verbinden.';

  @override
  String get termLocalInfo =>
      'Auf diesem Computer beibehaltene Terminals verwalten. Beim Beenden eines Terminals werden auch seine laufenden Aufgaben beendet.';

  @override
  String get termMore => 'Weitere Aktionen';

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
  String get termEnter => 'Eingabe';

  @override
  String get termSwitch => 'Terminal wechseln';

  @override
  String get termTooLong =>
      'Inhalt größer als 128 KiB. Fügen Sie ihn in mehreren Teilen ein.';

  @override
  String get termSession => 'Terminalsitzung';

  @override
  String get termLocalOnly => 'Verwalten Sie Terminals auf diesem Computer.';

  @override
  String get inkMode => 'Anmerkungen';

  @override
  String get inkPencil => 'Bleistift';

  @override
  String get inkWatercolor => 'Aquarellpinsel';

  @override
  String get inkCrayon => 'Wachsmalstift';

  @override
  String get inkArrow => 'Pfeil';

  @override
  String get inkRectangle => 'Rechteck';

  @override
  String get inkOval => 'Ellipse';

  @override
  String get inkErase => 'Radiergummi';

  @override
  String get inkUndo => 'Rückgängig';

  @override
  String get inkRedo => 'Wiederholen';

  @override
  String get inkColor => 'Farbe';

  @override
  String get inkWidth => 'Strichstärke';

  @override
  String get inkClear => 'Anmerkungen löschen';

  @override
  String get inkClose => 'Anmerkungsmodus beenden';

  @override
  String get inkShared => 'Auf dem Host sichtbar';

  @override
  String get inkPrivate => 'Nur für mich sichtbar';

  @override
  String get inkThrough => 'Klicks durchlassen';

  @override
  String get inkDraw => 'Weiterzeichnen';

  @override
  String get inkMove => 'Symbolleiste verschieben';

  @override
  String get inkTools => 'Stifte und Formen';

  @override
  String get inkLocalOnly => 'Anmerkungen sind derzeit nur lokal sichtbar.';

  @override
  String get steamAccount => 'Bei Steam anmelden oder Konto wechseln';

  @override
  String get steamSwitch => 'Konto auswählen und starten';

  @override
  String get steamGuest =>
      'Auf dem Zielcomputer wird die Steam-Kontoauswahl geöffnet. Falls nötig, startet Steam neu, wenn es nicht verwendet wird. Melden Sie sich vorübergehend nur auf vertrauenswürdigen Computern an. Wählen Sie „Account hinzufügen“, deaktivieren Sie „Angemeldet bleiben“ und scannen Sie den QR-Code mit der Steam-App. Beim Trennen der Fernsteuerung bleiben Sie bei Steam angemeldet. Melden Sie sich vorher manuell ab.';

  @override
  String get steamLibrary => 'Steam-Bibliothek';

  @override
  String get steamLibraryHint =>
      'Installierte Steam-Spiele und -Software auf Windows-Geräten anzeigen';

  @override
  String get steamSearch => 'Nach Name oder Steam-App-ID suchen';

  @override
  String get steamRefresh => 'Erneut scannen';

  @override
  String get steamInstalled => 'Installiert';

  @override
  String get steamAdded => 'Hinzugefügt';

  @override
  String get steamSelect => 'App auswählen';

  @override
  String get steamAdd => 'Zum Schnellstart hinzufügen';

  @override
  String get steamEmpty => 'Keine passenden installierten Apps gefunden.';

  @override
  String get steamPartial =>
      'Einige Bibliotheken sind nicht erreichbar. Die übrigen Apps werden angezeigt.';

  @override
  String get steamMissing =>
      'Steam nicht gefunden. Installieren Sie Steam zuerst auf dem Zielcomputer.';

  @override
  String get steamGameMissing =>
      'App auf dem Zielcomputer nicht gefunden. Scannen Sie die Steam-Bibliothek erneut.';

  @override
  String get steamOfflineHost =>
      'Gerät offline. Die Steam-Bibliothek kann derzeit nicht gelesen werden.';

  @override
  String get steamNotSupported =>
      'Installieren Sie auf dem Windows-Zielcomputer eine Osmium-Version mit Unterstützung für die Steam-Bibliothek.';

  @override
  String get steamUnavailable =>
      'Steam-Daten derzeit nicht lesbar. Versuchen Sie es später erneut.';

  @override
  String get steamDisabled =>
      'Aktivieren Sie Schnellstart auf dem Windows-Zielcomputer und prüfen Sie, ob Sie mit demselben Konto angemeldet sind.';

  @override
  String get steamBusy =>
      'In Steam läuft ein Programm oder Update. Beenden Sie das Programm oder warten Sie das Update auf dem Zielcomputer ab, bevor Sie den Modus wechseln.';

  @override
  String get steamRestart =>
      'Kein sicherer Wechsel des Steam-Modus möglich. Beenden Sie Steam auf dem Zielcomputer regulär und versuchen Sie es erneut.';

  @override
  String get accountPickerTitle => 'Konto wechseln';

  @override
  String get accountPickerAdd => 'Konto hinzufügen';

  @override
  String get accountPickerCurrent => 'Aktuelles Konto';

  @override
  String get accountPickerSwitch => 'Wechseln';

  @override
  String get accountPickerRemove => 'Von diesem Gerät entfernen';

  @override
  String get accountPickerForget =>
      'Nach dem Entfernen müssen Sie sich erneut anmelden. Das Konto und die Cloud-Daten bleiben erhalten.';

  @override
  String get accountPickerFailed =>
      'Konto konnte nicht überprüft oder Anmeldung nicht gespeichert werden. Versuchen Sie es später erneut.';

  @override
  String get accountPickerBusy =>
      'Beenden Sie zuerst die Fernsteuerung oder den laufenden Kontovorgang.';

  @override
  String get accountPickerExpired =>
      'Anmeldung abgelaufen. Melden Sie sich erneut an.';

  @override
  String get accountPickerNoEmail => 'Keine E-Mail-Adresse verknüpft';

  @override
  String get accountPickerEmpty =>
      'Auf diesem Gerät sind keine anderen Konten gespeichert.';

  @override
  String get steamOfflineUnavailable =>
      'Steam-Offlinemodus nicht bestätigt. Melden Sie sich am Zielcomputer an und schließen Sie die Spielupdates ab.';

  @override
  String get steamInvalidClient =>
      'Die Valve-Signatur des Steam-Clients konnte nicht überprüft werden. Start abgebrochen.';

  @override
  String get steamTitle => 'Steam-Startmodus';

  @override
  String get steamGlobal => 'Globaler Startmodus';

  @override
  String get steamSpecific => 'Startmodus dieser App';

  @override
  String get steamInherit => 'Globale Einstellung übernehmen';

  @override
  String get steamAsk => 'Jedes Mal fragen';

  @override
  String get steamOnline => 'Online starten';

  @override
  String get steamOffline => 'Offline starten';

  @override
  String get steamRemember => 'Auswahl für diese App merken';

  @override
  String get steamNote =>
      'Ein Moduswechsel kann einen Steam-Neustart erfordern. Für den Offlinestart müssen Sie sich vorher anmelden und alle Updates abschließen. Einige Apps benötigen weiterhin eine Onlineprüfung.';

  @override
  String get steamPolicyHint =>
      'Gilt für alle Geräte desselben Kontos. App-spezifische Einstellungen haben Vorrang.';

  @override
  String get steamSettings => 'Steam-Startoptionen';

  @override
  String get steamOverrides => 'Apps mit eigenen Einstellungen';

  @override
  String get steamSaveFailed =>
      'Steam-Startoptionen konnten nicht synchronisiert werden. Versuchen Sie es später erneut.';

  @override
  String get steamChoose => 'Startmodus auswählen';

  @override
  String get steamConfirm => 'Bestätigen';

  @override
  String get steamCancel => 'Abbrechen';

  @override
  String get steamBack => 'Zurück';

  @override
  String get steamNext => 'Nächste Seite';

  @override
  String get steamPrevious => 'Vorherige Seite';

  @override
  String get steamManage => 'Verwalten';

  @override
  String get steamLaunch => 'Starten';

  @override
  String get steamPublisher => 'Publisher';

  @override
  String get steamVersion => 'Dateiversion';

  @override
  String get steamBuild => 'Steam-Buildnummer';

  @override
  String get steamSize => 'Installationsgröße';

  @override
  String get steamId => 'App-ID';

  @override
  String get steamAbout => 'Beschreibung';

  @override
  String get steamCommunity => 'Communityhub';

  @override
  String get steamWorkshop => 'Workshop';

  @override
  String get steamOpenWorkshop => 'Workshop in Steam öffnen';

  @override
  String get steamNoWorkshop =>
      'Diese App unterstützt den Steam Workshop nicht.';

  @override
  String get steamNoDescription =>
      'Shopbeschreibung derzeit nicht verfügbar. Sie können die App trotzdem starten.';

  @override
  String get steamUnknown => 'Keine Daten verfügbar';

  @override
  String get steamAuthHint =>
      'Melden Sie sich bei Bedarf im Steam-Fenster auf dem Zielcomputer an oder wählen Sie dort die Startoption aus.';

  @override
  String get steamTarget => 'Zielcomputer';

  @override
  String get steamNoHost =>
      'Kein Windows-Computer mit aktiviertem Schnellstart ist online.';

  @override
  String get steamLoading => 'Steam-Bibliothek wird gelesen';

  @override
  String get steamOpenError =>
      'Link konnte nicht geöffnet werden. Versuchen Sie es später erneut.';

  @override
  String get steamDetails => 'Details anzeigen';

  @override
  String get steamAlreadyAdded =>
      'Diese App ist bereits im Schnellstart dieses Computers.';

  @override
  String get steamSaved => 'Gespeichert';

  @override
  String get crashReporting => 'Fehler- und Absturzberichte senden';

  @override
  String get crashReportingHint =>
      'Nach der Anmeldung werden Konto-UID, Anmeldemethode, Originalfehlermeldung, Aufrufliste und Laufzeitumgebung an die Administratoren gesendet. Beim Deaktivieren werden ausstehende Berichte gelöscht.';

  @override
  String get crashReportingFailed =>
      'Berichtseinstellungen konnten nicht gespeichert werden. Prüfen Sie die lokalen Speicherberechtigungen.';

  @override
  String get factorPassword => 'Anmeldepasswort';

  @override
  String get factorOtp => 'Sechsstelliger Code aus der Authenticator-App';

  @override
  String get factorFailed =>
      'Bestätigung unvollständig. Versuchen Sie es später erneut.';

  @override
  String get factorPhoneTitle => 'Anmeldung per Smartphone bestätigen';

  @override
  String get factorPhoneDenied => 'Diese Anmeldung wurde abgelehnt.';

  @override
  String get factorPhoneExpired =>
      'Bestätigungsanfrage abgelaufen. Starten Sie die Anmeldung erneut.';

  @override
  String get factorPhoneDisable => 'Bestätigung per Smartphone deaktivieren';

  @override
  String get factorPhoneDisabled => 'Bestätigung per Smartphone deaktiviert.';

  @override
  String get factorPhoneConfirm => 'Bestätigen';

  @override
  String get factorPhoneSeconds => 'Restzeit';

  @override
  String get factorPhoneUseCode => 'Authenticator-App verwenden';

  @override
  String get hardwareKeyCancel => 'Abbrechen';

  @override
  String get hardwareKeyLinuxHint =>
      'Schließen Sie einen FIDO2-Sicherheitsschlüssel an. Geben Sie bei Bedarf die PIN ein und berühren Sie den Schlüssel. Bei integrierter Fingerabdruckprüfung können Sie das Feld leer lassen.';

  @override
  String get hardwareKeyLinuxPin => 'PIN des Sicherheitsschlüssels (optional)';

  @override
  String get hardwareKeyLinuxFailed =>
      'Sicherheitsschlüssel nicht verfügbar. Prüfen Sie, ob libfido2 installiert ist. Schließen Sie nur einen FIDO2-Schlüssel mit Benutzerverifizierung an und versuchen Sie es erneut.';

  @override
  String get factorPhoneSend => 'Zur Bestätigung an Smartphone senden';

  @override
  String get factorPhoneInstructions =>
      'Öffnen Sie Osmium auf dem verknüpften Smartphone, prüfen Sie das Anmeldegerät und geben Sie zur Bestätigung die folgende Zahl ein.';

  @override
  String get factorPhoneWaiting => 'Warten auf Bestätigung per Smartphone';

  @override
  String get factorEmailSend => 'Code per E-Mail anfordern';

  @override
  String get factorEmailCode => 'E-Mail-Code';

  @override
  String get factorEmailSent =>
      'Geben Sie den sechsstelligen Code für die folgende E-Mail-Adresse ein.';

  @override
  String get factorEmailRetry => 'Neuen Code per E-Mail anfordern';

  @override
  String get factorEmailWrong => 'E-Mail-Code ungültig oder abgelaufen.';

  @override
  String get factorEmailExisting => 'Bereits erhaltenen E-Mail-Code verwenden';

  @override
  String get factorPhoneSetupOnMobile =>
      'Verknüpfen Sie in der Mobil-App unter „Konto und Sicherheit“ ein Smartphone.';

  @override
  String get factorPhoneManage => 'Bestätigung per Smartphone verwalten';

  @override
  String get feedbackTitle => 'Problem melden';

  @override
  String get feedbackSuggest => 'Funktion vorschlagen';

  @override
  String get feedbackNew => 'Feedback geben';

  @override
  String get feedbackMine => 'Mein Feedback';

  @override
  String get feedbackUpdate => 'Ursprungsbeitrag ergänzen';

  @override
  String get feedbackUpload => 'Hochladen und fortfahren';

  @override
  String get feedbackLatest => 'Letztes Protokoll hochladen';

  @override
  String get feedbackLocal =>
      'Lokale Sitzungsprotokolle (max. 6, insgesamt 10 MB)';

  @override
  String get feedbackHint =>
      'Beim Fortfahren werden die vollständigen Protokolle der ausgewählten Sitzungen hochgeladen. Nur Sie und die Administratoren können sie sehen. Öffentliche IP-Adressen werden ausgeblendet, lokale IP-Adressen und andere Inhalte bleiben erhalten. Auf der Feedbackseite können Sie die Protokolle vor dem Anhängen an einen neuen oder vorhandenen Beitrag prüfen.';

  @override
  String get feedbackSizeExceeded =>
      'Die ausgewählten Protokolle überschreiten 10 MB. Wählen Sie weniger aus und versuchen Sie es erneut.';

  @override
  String get feedbackLegacy => 'Älteres Protokoll, Konto nicht überprüft';

  @override
  String get feedbackHost => 'Host';

  @override
  String get feedbackController => 'Steuerndes Gerät';

  @override
  String get feedbackEmpty =>
      'Keine lokalen Sitzungsprotokolle verfügbar. Sie können direkt Feedback geben.';

  @override
  String get feedbackManual =>
      'Sie können sich auf der Feedbackseite bei Osmium anmelden. Zum Anhängen lokaler Protokolle melden Sie sich zuerst in der App am offiziellen Server an.';

  @override
  String get feedbackOpenFailed =>
      'Feedbackseite konnte nicht geöffnet werden. Versuchen Sie es erneut oder melden Sie sich manuell an, um Feedback ohne Protokolle zu senden.';

  @override
  String get feedbackWeb => 'Manuell anmelden';

  @override
  String get feedbackReadFailed =>
      'Lokale Protokolle konnten nicht gelesen werden. Sie können trotzdem Feedback geben.';

  @override
  String get superScreen => 'Superbildschirm';

  @override
  String get superScreenStart => 'Superbildschirm aktivieren';

  @override
  String get superScreenAdjust => 'Superbildschirm anpassen';

  @override
  String get superScreenExit => 'Superbildschirm beenden';

  @override
  String get superScreenHint =>
      'Nur der virtuelle Bildschirm bleibt aktiv. Physische Bildschirme des Hosts werden schwarz und können beim Anpassen kurz aufleuchten. Beim Beenden oder Trennen wird die bisherige Anordnung wiederhergestellt. Nur für Geräte desselben Kontos. 30-240 Hz, bei 4K bis zu 144 Hz.';

  @override
  String get superScreenLocal => 'Lokaler Bildschirm';

  @override
  String get superScreenPreset => 'Voreinstellung wählen oder unten anpassen';

  @override
  String get superScreenInvalid =>
      'Geben Sie gerade Pixelzahlen von 320 bis 3840 ein. Die kurze Seite darf höchstens 2160 Pixel haben. Wählen Sie 30 bis 240 Hz. Die Pixelrate darf 4K bei 144 Hz nicht überschreiten.';

  @override
  String get aBXYFaceSwapActive => 'Tasten A/B und X/Y vertauscht';

  @override
  String get about => 'Info';

  @override
  String get absoluteMouseMode => 'Absoluter Mausmodus';

  @override
  String get accessCode => 'Fernsteuerungscode eingeben';

  @override
  String get accessCodeLabel => 'Fernsteuerungscode';

  @override
  String get accessDeniedWhileReadingTheTargetFolder =>
      'Kein Zugriff auf diesen Ordner des Zielcomputers.';

  @override
  String get accessSecurity => 'Zugriff und Sicherheit';

  @override
  String get accessibility => 'Bedienungshilfen';

  @override
  String get accessibilityPermissionHint =>
      'Erlauben Sie Osmium in „Systemeinstellungen“ unter „Bedienungshilfen“ die Steuerung von Tastatur und Maus.';

  @override
  String accessibleFoldersHint(Object folders) {
    return 'Zugriff auf $folders und alle Unterordner.';
  }

  @override
  String get accessibleRootHint =>
      'Zugriff auf das Stammverzeichnis und eingebundene externe Laufwerke, ausgenommen bestimmte virtuelle Systemverzeichnisse.';

  @override
  String get account => 'Kontoverwaltung';

  @override
  String accountActionPrompt(Object action) {
    return 'Konto $action?';
  }

  @override
  String get accountEmail => 'E-Mail-Adresse des Kontos';

  @override
  String get accountLinkedElsewhere =>
      'Dieses Konto ist bereits mit einem anderen Osmium-Konto verknüpft.';

  @override
  String get accountLockedHint =>
      'Dieses Konto ist aus Sicherheitsgründen gesperrt. Entsperren Sie es zuerst.';

  @override
  String get accountRequiredForSession =>
      'Nur angemeldete, aktive Konten können die Fernsteuerung starten. Auf dem Host ist keine Anmeldung nötig.';

  @override
  String get accountSecurity => 'Konto und Sicherheit';

  @override
  String get accountSecurityLock => 'Kontosperre';

  @override
  String get accountServiceUnavailable => 'Kontodienst nicht erreichbar';

  @override
  String get actionCancel => 'Abbrechen';

  @override
  String get actionConfirm => 'OK';

  @override
  String get actionContinue => 'Fortfahren';

  @override
  String get actionDelete => 'Löschen';

  @override
  String get actionFailedTryAgain =>
      'Vorgang fehlgeschlagen. Versuchen Sie es erneut.';

  @override
  String get actionOk => 'OK';

  @override
  String get actionRemove => 'Entfernen';

  @override
  String get actionRetry => 'Erneut versuchen';

  @override
  String get actionSave => 'Speichern';

  @override
  String get active => ' (aktiv)';

  @override
  String get activeLabel => 'Alles in Ordnung';

  @override
  String get activityMonitor => 'Aktivitätsanzeige';

  @override
  String get add => 'Hinzufügen';

  @override
  String get addAndManage => 'Hinzufügen und verwalten';

  @override
  String get addApp => 'Programm hinzufügen';

  @override
  String get addDisplay => 'Zusatzmonitor hinzufügen';

  @override
  String get addFolder => 'Ordner hinzufügen';

  @override
  String get addMapping => 'Portweiterleitung hinzufügen';

  @override
  String get addPermissionHint =>
      'Klicken Sie unter der Berechtigungsliste auf +, um die App hinzuzufügen. Starten Sie Osmium nach der Freigabe der Bildschirmaufnahme neu, damit die Änderung wirksam wird.';

  @override
  String get addQuickLaunchApp => 'Programm zum Schnellstart hinzufügen';

  @override
  String get addRule => 'Regel hinzufügen';

  @override
  String get advancedOptions => 'Erweiterte Optionen';

  @override
  String get afterEachSession => 'Nach jeder Sitzung erneuern';

  @override
  String get allComputers => 'Alle Computer';

  @override
  String get allow => 'Erlauben';

  @override
  String get allowCaptureSettingsDuringSession =>
      'Ändern der Aufnahmeeinstellungen bei Fernsteuerung zulassen';

  @override
  String get allowControllerFileTransfers =>
      'Dateiübertragung durch den Client erlauben';

  @override
  String get allowFileTransfersBetweenMyDevices =>
      'Dateiübertragung für Geräte desselben Kontos erlauben';

  @override
  String get allowKeyboardAndMouseControl =>
      'Steuerung von Tastatur und Maus erlauben';

  @override
  String get allowScreenRecording => 'Bildschirmaufnahme erlauben';

  @override
  String get macPermissionHelp => 'Aktiviert, aber ohne Wirkung?';

  @override
  String get macPermissionRepairHint =>
      'Öffnen Sie in den „Systemeinstellungen“ den Bereich „Datenschutz & Sicherheit“. Wählen Sie für die Aufnahme „Bildschirm- & Systemaudioaufnahme“ und für Tastatur und Maus „Bedienungshilfen“.\n\nDie Berechtigung gilt möglicherweise für eine andere Kopie. Wenn Sie die App geändert oder neu signiert haben, installieren Sie zuerst die original signierte App unter „Programme“. Entfernen Sie alte Osmium-Einträge mit „-“, fügen Sie die aktuelle App mit „+“ hinzu und aktivieren Sie die Berechtigungen. Beenden Sie alle Kopien vollständig und öffnen Sie die gerade autorisierte App erneut.';

  @override
  String get macPermissionInstallHint =>
      'Kopieren Sie Osmium zuerst nach „Programme“ und beenden Sie diese Kopie. Öffnen Sie Osmium dann aus „Programme“ und erteilen Sie die Berechtigungen.';

  @override
  String get revealCurrentApp => 'Aktuelle App im Finder anzeigen';

  @override
  String get allowLabel => 'Zugriff erlauben';

  @override
  String get allowMapping => 'Weiterleitung erlauben';

  @override
  String get allowMyDevicesToAccessThisFolder =>
      'Geräten desselben Kontos den Zugriff auf diesen Ordner erlauben';

  @override
  String get allowOpenAtLoginInSystemSettings =>
      'In den Systemeinstellungen das Öffnen bei Anmeldung erlauben';

  @override
  String get allowPortMapping => 'Portweiterleitung erlauben?';

  @override
  String get allowPrivacyScreen => 'Sichtschutz erlauben';

  @override
  String get allowQuickLaunch => 'Schnellstart von Programmen zulassen';

  @override
  String get allowRemoteAssist => 'Fernunterstützung durch andere zulassen';

  @override
  String get allowRemoteInputControl =>
      'Fernsteuerung per Tastatur, Maus und Gamepad zulassen';

  @override
  String get allowRemotePowerControlFromSameAccount =>
      'Ein-, Ausschalten und Neustarten über Geräte desselben Kontos zulassen';

  @override
  String get allowRemoteShellAssistance =>
      'Fernunterstützung über die Shell erlauben?';

  @override
  String get allowViewingOnly => 'Reine Bildschirmansicht erlauben';

  @override
  String get alternateSignInHint =>
      'Sie können weiterhin E-Mail, QR-Code oder Anmeldeschlüssel verwenden.';

  @override
  String get appReadyForRemoteControl =>
      'Programmfenster im Vordergrund. Fernsteuerung wird gestartet…';

  @override
  String get appUpgradeRequired =>
      'Diese Clientversion wurde deaktiviert. Installieren Sie die neueste Version.';

  @override
  String get appearance => 'Design';

  @override
  String get audio => 'Ton';

  @override
  String get audioInput => 'Audio und Eingabe';

  @override
  String get audioOn => 'Ton an';

  @override
  String get audioPermissions => 'Ton und Berechtigungen';

  @override
  String get authenticatingFileChannel => 'Dateikanal wird authentifiziert';

  @override
  String get authorizationExpired => 'Autorisierung abgelaufen';

  @override
  String get authorizationTimedOutPleaseTryAgain =>
      'Zeit für die Anmeldeautorisierung abgelaufen. Versuchen Sie es erneut.';

  @override
  String get authorizationWasnTCompletedPleaseTryAgain =>
      'Autorisierung unvollständig. Versuchen Sie es erneut.';

  @override
  String get authorizeRemoteAccess => 'Remoteverbindung erlauben';

  @override
  String get authorizeRemoteAccess1PermissionNeeded =>
      'Remoteverbindung erlauben (1 Berechtigung fehlt)';

  @override
  String get authorizeRemoteAccess2PermissionsNeeded =>
      'Remoteverbindung erlauben (2 Berechtigungen fehlen)';

  @override
  String get auto => 'Automatisch';

  @override
  String get autoAdjustBitrate => 'Empfohlene Bitrate automatisch übernehmen';

  @override
  String get autoGeneratedOrCustomUsername =>
      'Namen generieren lassen oder eingeben';

  @override
  String get autoLabel => 'Automatisch auswählen';

  @override
  String automaticOrByteRange(Object min, Object max) {
    return '0 für automatisch oder $min-$max Byte eingeben';
  }

  @override
  String get automationPermissionHint =>
      'Erlauben Sie Osmium in den Systemeinstellungen unter „Automation“, System Events zu steuern.';

  @override
  String get av1HardwareUnsupported =>
      'Dieser Mac unterstützt keine AV1-Hardwaredecodierung. Wechseln Sie den Codec in den Einstellungen.';

  @override
  String get av1Unavailable => 'AV1 (nicht verfügbar)';

  @override
  String get avatar => 'Profilbild';

  @override
  String get avatarChangeCooldown =>
      'Profilbild gerade geändert. Versuchen Sie es später erneut.';

  @override
  String avatarRetry(Object remaining) {
    return 'Sie können das Profilbild in $remaining wieder ändern.';
  }

  @override
  String get avatarReviewApproved => 'Profilbild genehmigt und aktualisiert.';

  @override
  String get avatarReviewRejected =>
      'Profilbild abgelehnt. Öffnen Sie das Nachrichtencenter.';

  @override
  String get avatarReviewRejectedBody =>
      'Ihr neues Profilbild wurde abgelehnt. Das bisherige Bild bleibt erhalten. Laden Sie in den Kontoeinstellungen ein deutlich erkennbares, nicht animiertes Bild hoch, das den Community-Richtlinien entspricht.';

  @override
  String get avatarReviewRejectedTitle => 'Profilbild abgelehnt';

  @override
  String get avatarReviewUnavailable =>
      'Profilbildprüfung vorübergehend nicht verfügbar. Laden Sie das Bild später erneut hoch.';

  @override
  String get avatarSizeOrFormatError => 'Profilbild ungültig oder zu groß';

  @override
  String get avatarZoom => 'Profilbildzoom';

  @override
  String get back => 'Zurück';

  @override
  String get beingControlled => 'Lokales Gerät wird ferngesteuert';

  @override
  String get blacklistedByHost =>
      'Das Konto auf dem Host hat Sie blockiert. Sie können keine Fernsteuerung starten.';

  @override
  String blankUsesDefault(Object defaultValue) {
    return 'Leer lassen für Standardwert ($defaultValue)';
  }

  @override
  String get block => 'Blockieren';

  @override
  String get blockController => 'Steuerndes Konto blockieren…';

  @override
  String get blockTheCurrentController =>
      'Aktuell steuerndes Konto blockieren?';

  @override
  String get blocklist => 'Sperrliste';

  @override
  String get blocklistIsEmpty => 'Sperrliste leer';

  @override
  String get bossKey => 'Taste zum schnellen Ausblenden';

  @override
  String get bossKeyCaptureHint => 'Drücken Sie die Tastenkombination…';

  @override
  String get bossKeyConflict => 'Konflikt mit integriertem Sitzungskürzel';

  @override
  String get bossKeyInvalid =>
      'Kombinieren Sie eine Zusatztaste mit A-Z, 0-9 oder F1-F24.';

  @override
  String get bossKeyRegisterFailed =>
      'Tastenkürzel nicht verfügbar. Wählen Sie eine andere Kombination.';

  @override
  String get bossKeyResetDefault => 'Standard wiederherstellen';

  @override
  String get bossKeyShortcutTitle => 'Taste zum schnellen Ausblenden festlegen';

  @override
  String get bounceDockIconOnConnection =>
      'Bei Verbindung im Dock benachrichtigen';

  @override
  String get browserVerificationHint =>
      'Osmium setzt die Anmeldung nach der Bestätigung im Browser fort.';

  @override
  String get buttonA => 'Taste A';

  @override
  String get buttonB => 'Taste B';

  @override
  String get buttonX => 'Taste X';

  @override
  String get buttonY => 'Taste Y';

  @override
  String get bypassLocalProxy => 'Lokalen Proxy umgehen';

  @override
  String byteCount(Object count) {
    return '$count Byte';
  }

  @override
  String get canTFindOsmiumInTheList => 'Osmium fehlt in der Liste?';

  @override
  String get canTStartTheMicrophone => 'Mikrofon konnte nicht gestartet werden';

  @override
  String get cancel => 'Erkennung abbrechen';

  @override
  String get cancelLabel => 'Verbindungsaufbau abbrechen';

  @override
  String get cannotAccessThisFolderChooseAnotherFolder =>
      'Kein Zugriff auf diesen Ordner. Wählen Sie einen anderen.';

  @override
  String get cannotConnectToThisDeviceItself =>
      'Eine Verbindung mit sich selbst ist nicht möglich.';

  @override
  String get cannotEstablishAnEncryptedFileChannel =>
      'Verschlüsselter Dateikanal konnte nicht aufgebaut werden';

  @override
  String get cannotReadFolder => 'Ordner konnte nicht gelesen werden';

  @override
  String get captureEncoding => 'Aufnahme und Codierung';

  @override
  String get captureGamepadInBackground =>
      'Gamepad-Eingaben bei inaktivem Fenster beibehalten';

  @override
  String get captureLocalCursor => 'Lokalen Mauszeiger aufnehmen';

  @override
  String get capturePolicy => 'Aufnahmeeinstellungen';

  @override
  String get captureSecurity => 'Aufnahme und Sicherheit';

  @override
  String get captureSystemKeys => 'Systemtastenkürzel abfangen';

  @override
  String get change => 'Ändern';

  @override
  String get changeAvatar => 'Profilbild ändern';

  @override
  String get changeEmail => 'E-Mail-Adresse ändern';

  @override
  String get changeImage => 'Bild ändern';

  @override
  String characterLimit(Object max) {
    return 'Höchstens $max Zeichen';
  }

  @override
  String get checkForUpdates => 'Nach Updates suchen';

  @override
  String get checkRemoteAccessAgain => 'Remoteverbindung erneut prüfen';

  @override
  String get checkTheSignInDetailsBeforeConfirming =>
      'Prüfen Sie vor dem Bestätigen die Anmeldedaten.';

  @override
  String get checking => 'Wird geprüft…';

  @override
  String get chooseADeviceToUseAsADisplay =>
      'Gerät als Zusatzmonitor auswählen';

  @override
  String get chooseAJpgPngOrBmpImageUp =>
      'Bildimport fehlgeschlagen. Wählen Sie ein JPG-, PNG- oder BMP-Bild mit höchstens 64 MB.';

  @override
  String get chooseAppOrFolder =>
      'Wählen Sie zuerst Zielordner und Programmpfad aus oder geben Sie sie ein.';

  @override
  String get chooseFolder => 'Ordner auswählen';

  @override
  String get chooseImage => 'Bild auswählen';

  @override
  String get chooseSaveLocation => 'Speicherort auswählen';

  @override
  String get clear => 'Einträge löschen';

  @override
  String get clearBinding => 'Belegung löschen';

  @override
  String get clearRecentConnections => 'Letzte Verbindungen löschen?';

  @override
  String get clientUpdateRequired => 'Clientupdate erforderlich';

  @override
  String get clipboard => 'Zwischenablage';

  @override
  String get clipboardFileDirection =>
      'Übertragungsrichtung für Dateien in der Zwischenablage';

  @override
  String get clipboardLimitMib => 'Größenlimit der Zwischenablage (MiB)';

  @override
  String clipboardReadyToPaste(Object name) {
    return 'Datei $name ist bereit zum Einfügen';
  }

  @override
  String get clipboardSizeLimit => 'Größenlimit der Zwischenablage';

  @override
  String get clipboardSync => 'Synchronisierungsstatus der Zwischenablage';

  @override
  String get clipboardSyncCanceled =>
      'Synchronisierung der Zwischenablage abgebrochen';

  @override
  String get clipboardSyncDenied =>
      'Der Host erlaubt die Synchronisierung der Zwischenablage nicht.';

  @override
  String get clipboardSyncDisabled => 'Zwischenablage deaktiviert';

  @override
  String get clipboardSyncEnabled => 'Zwischenablagesynchronisierung aktiviert';

  @override
  String get clipboardSyncFailed =>
      'Synchronisierung der Zwischenablage fehlgeschlagen';

  @override
  String get clipboardSyncHint =>
      'Texte, Bilder und andere Inhalte außer Dateien können oberhalb dieses Limits nicht eingefügt werden.';

  @override
  String get clipboardSyncPaused =>
      'Synchronisierung der Zwischenablage pausiert';

  @override
  String get clipboardSyncPending =>
      'Lokal aktiviert, Bestätigung der Gegenstelle steht aus';

  @override
  String clipboardSyncStatusLabel(Object prefix) {
    return '$prefix Synchronisierungsstatus der Zwischenablage anzeigen';
  }

  @override
  String get clipboardSyncedFromHost => 'Zwischenablage vom Host übernommen';

  @override
  String get clipboardSyncedToHost => 'Zwischenablage an den Host übertragen';

  @override
  String get clipboardTooLargeToPaste =>
      'Inhalt der Zwischenablage zu groß zum Einfügen';

  @override
  String get clipboardTransferFailed => 'Zwischenablage nicht synchronisiert';

  @override
  String get closeAndDisconnect => 'Schließen und trennen';

  @override
  String get closeRemoteWindowPrompt =>
      'Beim Schließen des Fensters wird diese Remoteverbindung getrennt.';

  @override
  String get closeTheFileTransferWindowAndTryAgain =>
      'Dateiübertragungsfenster konnte nicht geöffnet werden. Schließen Sie es und versuchen Sie es erneut.';

  @override
  String get closeTheRemoteWindow => 'Fernsteuerungsfenster schließen?';

  @override
  String get cloudRelayConnectionTimedOut =>
      'Zeitüberschreitung beim Verbinden mit dem Cloud-Relay';

  @override
  String get cloudRelayOnly => 'Nur Cloud-Relay verwenden';

  @override
  String get code => 'Bestätigungscode:';

  @override
  String get codeConfirmation => 'Code und lokale Bestätigung';

  @override
  String get commandKeyMapping => 'Zuordnung der Befehlstaste';

  @override
  String get compact => 'Kompakt';

  @override
  String get completeYourAccountSecuritySetup =>
      'Sicherheitsangaben zum Konto vervollständigen';

  @override
  String get confirm => 'Hinzufügen bestätigen';

  @override
  String get confirmBeforeClosingARemoteWindow =>
      'Vor dem Schließen des Fernsteuerungsfensters nachfragen';

  @override
  String get confirmPassword => 'Passwort bestätigen';

  @override
  String get confirmPasswordLabel => 'Kontopasswort bestätigen';

  @override
  String get confirmRecoveryEmail => 'Wiederherstellungsadresse bestätigen';

  @override
  String get confirmSignInOnYourPhone =>
      'Bestätigen Sie die Anmeldung auf Ihrem Smartphone.';

  @override
  String get confirmUpload => 'Bestätigen und hochladen';

  @override
  String get confirmationTimedOut => 'Zeit für die Bestätigung abgelaufen.';

  @override
  String get connect => 'Verbinden';

  @override
  String get connectADeviceToAddAMapping =>
      'Nach dem Verbinden können Sie Regeln für die Portweiterleitung hinzufügen.';

  @override
  String get connectAsDisplay => 'Als Zusatzmonitor verbinden';

  @override
  String get connectDevice => 'Unterstützung starten';

  @override
  String get connectToADeviceToEnableMappings =>
      'Verbinden Sie das Gerät, bevor Sie die Weiterleitung aktivieren.';

  @override
  String get connected => 'Verbunden';

  @override
  String connectedCount(Object count) {
    return 'Verbundene Bildschirme: $count';
  }

  @override
  String get connecting => ' - Verbindungsaufbau…';

  @override
  String get connectingLabel => 'Verbindung wird hergestellt…';

  @override
  String connectingTo(Object device) {
    return 'Verbindungsaufbau - $device';
  }

  @override
  String get connectingToTheCloudRelay =>
      'Verbindung zum Cloud-Relay wird hergestellt';

  @override
  String connectionException(Object error) {
    return 'Verbindungsfehler: $error';
  }

  @override
  String get connectionFailed => 'Verbindung fehlgeschlagen';

  @override
  String get connectionLost => 'Verbindung getrennt';

  @override
  String get connectionPromptsOff =>
      'Bestätigungsdialog für eingehende Verbindungen deaktiviert';

  @override
  String get connectionPromptsOn =>
      'Bestätigungsdialog für eingehende Verbindungen aktiviert';

  @override
  String connectionRejectedReason(Object reason) {
    return 'Verbindung abgelehnt - $reason';
  }

  @override
  String get ipv6Direct => 'IPv6-Direktverbindung';

  @override
  String get ipv6DirectHint =>
      'Neue Direktverbindungen über IPv6 sind nur möglich, wenn beide Seiten diese Option aktivieren. Standard ist IPv4-P2P. Im LAN wird immer IPv4 verwendet.';

  @override
  String get conservativeNatPunch => 'Zurückhaltendes Hole-Punching';

  @override
  String get constantFrameRateHint =>
      'Auch bei stehendem Bild mit der Zielbildrate senden.';

  @override
  String get contactingTheHost => 'Zielhost wird kontaktiert';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get controlling => 'Steuerung aktiv';

  @override
  String get controlCenter => 'Kontrollzentrum';

  @override
  String get controlPartnerDevice => 'Anderes Gerät fernsteuern';

  @override
  String get controlThisDevice => 'Diesen Computer fernsteuern';

  @override
  String get controller => 'Controller auswählen';

  @override
  String controllerAndHost(Object controller, Object host) {
    return '$controller steuert $host aus der Ferne';
  }

  @override
  String get controllerBehavior => 'Gamepad-Verhalten';

  @override
  String get controllerHostOnly => 'Nur Client → Host';

  @override
  String get copied => 'Kopiert ✓';

  @override
  String get copyAndPasteBothWays =>
      'Kopieren und Einfügen in beide Richtungen';

  @override
  String get copyClose => 'Kopieren und schließen';

  @override
  String get copyDeviceId => 'Kennung kopieren';

  @override
  String get copySetupKey => 'Einrichtungsschlüssel kopieren';

  @override
  String get copyShare => 'Kopieren und teilen';

  @override
  String get couldNotChangeThisMacosSetting =>
      'Diese macOS-Einstellung konnte nicht geändert werden.';

  @override
  String get couldNotCheckForUpdates => 'Updatesuche nicht möglich';

  @override
  String get couldNotConnectToCloudRelay =>
      'Verbindung zum Cloud-Relay fehlgeschlagen';

  @override
  String get couldNotConnectToTheRemoteDevice =>
      'Fernsteuerungsverbindung konnte nicht hergestellt werden.';

  @override
  String get couldNotGenerateQrCode => 'QR-Code konnte nicht erstellt werden';

  @override
  String get couldNotGetTheTwoStepVerificationKey =>
      'Schlüssel für die Bestätigung in zwei Schritten konnte nicht abgerufen werden';

  @override
  String get couldNotLoadHistory => 'Einträge konnten nicht abgerufen werden';

  @override
  String get couldNotLoadTheNativeEngine =>
      'Fernsteuerungskomponente konnte nicht geladen werden. Öffnen Sie Osmium erneut und versuchen Sie es noch einmal.';

  @override
  String get couldNotOpenBrowser => 'Browser konnte nicht geöffnet werden';

  @override
  String get couldNotOpenFileTransfer =>
      'Dateiübertragungsfenster konnte nicht geöffnet werden';

  @override
  String get couldNotOpenSessionWindow =>
      'Fernsteuerungsfenster konnte nicht geöffnet werden';

  @override
  String get couldNotOpenSystemSettings =>
      'Systemeinstellungen konnten nicht geöffnet werden';

  @override
  String get couldNotOpenTheFolderPicker =>
      'Ordnerauswahl konnte nicht geöffnet werden.';

  @override
  String get couldNotOpenTheLink => 'Link konnte nicht geöffnet werden';

  @override
  String get couldNotReadAppVersion =>
      'Softwareversion konnte nicht gelesen werden';

  @override
  String get couldNotReadHostPermissionsTryAgain =>
      'Fernsteuerungsberechtigungen derzeit nicht lesbar. Versuchen Sie es erneut.';

  @override
  String get couldNotReadImage => 'Bild konnte nicht gelesen werden';

  @override
  String get couldNotReadImageChooseADifferentImage =>
      'Ausgewähltes Bild nicht lesbar. Wählen Sie ein anderes Bild.';

  @override
  String get couldNotSignOutThisDevice =>
      'Gerät konnte nicht abgemeldet werden';

  @override
  String get couldNotStartLinking =>
      'Verknüpfung konnte nicht gestartet werden';

  @override
  String get couldNotStartTheExtendedDisplayStream =>
      'Host konnte den Stream des Zusatzmonitors nicht starten';

  @override
  String get couldnTCreateTheLoginKey =>
      'Anmeldeschlüssel konnte nicht erstellt werden';

  @override
  String get couldnTFindTheAccount => 'Kontosuche fehlgeschlagen';

  @override
  String get couldnTGetTheLoginKey =>
      'Anmeldeschlüssel konnten nicht abgerufen werden';

  @override
  String get couldnTLoadLinkedPlatformAccounts =>
      'Verknüpfte Drittanbieterkonten konnten nicht abgerufen werden';

  @override
  String get couldnTLoadQuickLaunchApps =>
      'Schnellstartliste konnte nicht abgerufen werden';

  @override
  String get couldnTLoadTheAccount =>
      'Kontodaten konnten nicht abgerufen werden';

  @override
  String get couldnTLoadTheDeviceList =>
      'Geräteliste konnte nicht abgerufen werden';

  @override
  String get couldnTRemoveTheLoginKey =>
      'Anmeldeschlüssel konnte nicht entfernt werden';

  @override
  String get couldnTRemoveTheRecoveryEmail =>
      'Wiederherstellungsadresse konnte nicht entfernt werden';

  @override
  String get couldnTSend => 'Senden fehlgeschlagen';

  @override
  String get couldnTSendTheCode =>
      'Bestätigungscode konnte nicht gesendet werden';

  @override
  String get couldnTSetThePassword => 'Passwort konnte nicht festgelegt werden';

  @override
  String get couldnTStartLinkingPleaseTryAgain =>
      'Verknüpfung konnte nicht gestartet werden. Versuchen Sie es erneut.';

  @override
  String get couldnTStartTheSignInPleaseTryAgain =>
      'Anmeldung konnte nicht gestartet werden. Versuchen Sie es erneut.';

  @override
  String get couldnTUnlinkPleaseTryAgain =>
      'Verknüpfung konnte nicht aufgehoben werden. Versuchen Sie es erneut.';

  @override
  String get couldnTUpdateTheEmail =>
      'E-Mail-Adresse konnte nicht aktualisiert werden';

  @override
  String get couldnTUpdateTheProfile =>
      'Profil konnte nicht aktualisiert werden';

  @override
  String get couldnTUpdateTheRecoveryEmail =>
      'Wiederherstellungsadresse konnte nicht aktualisiert werden';

  @override
  String get create => 'Erstellen';

  @override
  String get createAccount => 'Neues Konto erstellen';

  @override
  String get cropAvatar => 'Profilbild zuschneiden';

  @override
  String get cropAvatarReset => 'Zurücksetzen';

  @override
  String get cropAvatarRotate => 'Drehen';

  @override
  String get currentEmail => 'Aktuelle E-Mail-Adresse';

  @override
  String get custom => 'Benutzerdefiniert';

  @override
  String get customFrameRate => 'Benutzerdefinierte Bildrate';

  @override
  String get customResolution => 'Benutzerdefinierte Auflösung';

  @override
  String customResolutionLabel(Object width, Object height) {
    return 'Benutzerdefiniert - $width×$height';
  }

  @override
  String get dPadDown => 'Steuerkreuz ↓';

  @override
  String get dPadLeft => 'Steuerkreuz ←';

  @override
  String get dPadRight => 'Steuerkreuz →';

  @override
  String get dPadUp => 'Steuerkreuz ↑';

  @override
  String get dailySessionLimit =>
      'Die Anzahl heutiger Fernsteuerungen erfordert eine Sicherheitsprüfung. Bestätigen Sie, dass Sie ein Mensch sind.';

  @override
  String get dark => 'Dunkel';

  @override
  String defaultServerName(Object server) {
    return 'Offizieller Standardserver ($server)';
  }

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String deleteItemPrompt(Object name) {
    return '„$name“ löschen?';
  }

  @override
  String get deny => 'Ablehnen';

  @override
  String get destinationExistsOrFolderChanged =>
      'Zieldatei bereits vorhanden oder Ordner geändert';

  @override
  String get destinationFolderChanged => 'Zielordner geändert';

  @override
  String get detailsMode => 'Detailliert';

  @override
  String get detectedNetworkAdapter => 'Erkannte physische Netzwerkkarten';

  @override
  String get device => 'Geräte';

  @override
  String get deviceAnnotationsSaveFailed =>
      'Speichern fehlgeschlagen. Versuchen Sie es später erneut.';

  @override
  String get deviceConfirmationTimedOut =>
      'Zeit für die Bestätigung am Zielgerät abgelaufen';

  @override
  String get deviceDisplayName => 'Anzeigename dieses Computers';

  @override
  String deviceFingerprint(Object fingerprint) {
    return 'Gerätefingerabdruck  $fingerprint';
  }

  @override
  String get deviceId => 'ID dieses Geräts';

  @override
  String get deviceIdConflictPleaseTryAgain =>
      'Konflikt bei der Geräte-ID. Versuchen Sie es erneut.';

  @override
  String get deviceNameUpdated => 'Gerätename aktualisiert';

  @override
  String get deviceNote => 'Gerätenotiz';

  @override
  String get deviceOperationFailed =>
      'Vorgang fehlgeschlagen. Prüfen Sie das Netzwerk und den Zielcomputer und versuchen Sie es erneut.';

  @override
  String get deviceRemoved => 'Gerät entfernt';

  @override
  String get deviceSignedOut => 'Gerät vom Konto abgemeldet';

  @override
  String get deviceStatusChangedRefreshAndTryAgain =>
      'Gerätestatus geändert. Aktualisieren Sie die Ansicht und versuchen Sie es erneut.';

  @override
  String get deviceTagBlue => 'Blau';

  @override
  String get deviceTagColor => 'Farbe der Markierung';

  @override
  String get deviceTagGreen => 'Grün';

  @override
  String get deviceTagNone => 'Standardfarbe';

  @override
  String get deviceTagOrange => 'Orange';

  @override
  String get deviceTagPurple => 'Violett';

  @override
  String get deviceTagRed => 'Rot';

  @override
  String get deviceUnavailable => 'Gerät derzeit nicht verfügbar';

  @override
  String get devices => 'Geräteverwaltung';

  @override
  String directAndRelayFailed(Object directError, Object relayError) {
    return 'Verbindung fehlgeschlagen ($directError, $relayError)';
  }

  @override
  String directConnectionRetry(Object attempt, Object total) {
    return 'Neuer Versuch einer Direktverbindung ($attempt/$total)…';
  }

  @override
  String get directP2PConnectionFailed => 'Direktverbindung/P2P fehlgeschlagen';

  @override
  String get directVideoUdpPacketSize =>
      'UDP-Videopaketgröße bei Direktverbindung';

  @override
  String get directoryListingExpired =>
      'Remoteordner geändert oder Liste veraltet. Aktualisieren Sie die Ansicht.';

  @override
  String get disablePrivacyScreen => 'Sichtschutz ausschalten';

  @override
  String get disabled => 'Deaktiviert';

  @override
  String get disconnect => 'Trennen';

  @override
  String get disconnectAndBlockHint =>
      'Dadurch wird die laufende Fernsteuerung beendet. Das andere Konto kann dann keine Geräte Ihres Kontos mehr steuern.';

  @override
  String get disconnectDisplay => 'Zusatzmonitor trennen';

  @override
  String get disconnectLabel => 'Remoteverbindung trennen';

  @override
  String get disconnectRemoteControl => 'Fernsteuerung trennen';

  @override
  String get displayAlreadyConnected =>
      'Dieses Gerät ist bereits als Zusatzmonitor verbunden.';

  @override
  String displayAlreadyConnectedLabel(Object device) {
    return '„$device“ ist als Zusatzmonitor verbunden.';
  }

  @override
  String get displayDeviceBusy =>
      'Zielgerät beschäftigt. Verwendung als Zusatzmonitor nicht möglich.';

  @override
  String get displayInvitationDeclined =>
      'Die Gegenstelle hat die Verbindung als Zusatzmonitor abgelehnt.';

  @override
  String displayInviteAccepted(Object device) {
    return '„$device“ hat angenommen. Zusatzmonitor wird eingerichtet…';
  }

  @override
  String displayInviteFailed(Object error) {
    return 'Einladung fehlgeschlagen: $error';
  }

  @override
  String displayInviteSent(Object device) {
    return 'Einladung als Zusatzmonitor an „$device“ gesendet. Bestätigen Sie auf dem Zielgerät…';
  }

  @override
  String get displayMenu => 'Monitor';

  @override
  String get displayName => 'Anzeigename';

  @override
  String get displayNameChangeCooldown =>
      'Name gerade geändert. Versuchen Sie es später erneut.';

  @override
  String displayNameRetry(Object remaining) {
    return 'Sie können den Namen in $remaining wieder ändern.';
  }

  @override
  String get displaySettings => 'Anzeigeeinstellungen des Systems';

  @override
  String get download => 'Herunterladen';

  @override
  String get downloadComplete => 'Download abgeschlossen';

  @override
  String get downloadIncompleteOrFileAlreadyExists =>
      'Download unvollständig oder Zieldatei bereits vorhanden';

  @override
  String get dragToRepositionScrollOrSlideToZoom =>
      'Zum Verschieben ziehen, mit Mausrad oder Schieberegler zoomen';

  @override
  String get drives => 'Laufwerke';

  @override
  String get duplicateFilename => 'Dateiname bereits vergeben';

  @override
  String durationHours(Object hours) {
    return '$hours Std.';
  }

  @override
  String durationHoursMinutes(Object hours, Object minutes) {
    return '$hours Std. $minutes Min.';
  }

  @override
  String durationMinutes(Object minutes) {
    return '$minutes Min.';
  }

  @override
  String durationMinutesSeconds(Object minutes, Object seconds) {
    return '$minutes Min. $seconds s';
  }

  @override
  String durationSeconds(Object seconds) {
    return '$seconds s';
  }

  @override
  String get edit => 'Bearbeiten';

  @override
  String get editDeviceAnnotations => 'Notizen und Farbmarkierungen';

  @override
  String get editMapping => 'Portweiterleitung bearbeiten';

  @override
  String get editMappingText => 'Zuordnungstext bearbeiten';

  @override
  String get editText => 'Text bearbeiten';

  @override
  String get email => 'E-Mail';

  @override
  String get emailAddress => 'E-Mail';

  @override
  String get emailAddressDoesNotMatch =>
      'E-Mail-Adressen stimmen nicht überein';

  @override
  String emailChangeCooldown(Object remaining) {
    return 'Die E-Mail-Adresse kann nur einmal in 24 Stunden geändert werden. Versuchen Sie es in $remaining erneut.';
  }

  @override
  String get emailChangeLimit =>
      'Die E-Mail-Adresse kann nur einmal in 24 Stunden geändert werden. Versuchen Sie es später erneut.';

  @override
  String get emailNotLinked => 'Keine E-Mail-Adresse verknüpft';

  @override
  String get emailVerificationCode => 'E-Mail-Code';

  @override
  String get emailCodeSpamHint =>
      'Wenn Sie einen Code angefordert und keine E-Mail erhalten haben, prüfen Sie Ihren Spamordner.';

  @override
  String get enable2Fa => '2FA aktivieren';

  @override
  String get enableClipboardFilePastingByDefault =>
      'Einfügen von Dateien aus der Zwischenablage standardmäßig aktivieren';

  @override
  String get enableFixedSecurityCode => 'Festen Sicherheitscode aktivieren';

  @override
  String enableGamepadMapping(Object mapping) {
    return 'Weiterleitung $mapping aktivieren';
  }

  @override
  String get enableInput => 'Eingabe aktivieren';

  @override
  String get enableMicrophoneMayPlayOnHost =>
      'Mikrofon einschalten (Ton kann auf dem Host wiedergegeben werden)';

  @override
  String get enablePrivacyScreen => 'Sichtschutz einschalten';

  @override
  String get enableSharedClipboardByDefault =>
      'Gemeinsame Zwischenablage standardmäßig aktivieren';

  @override
  String get enableTargetFileTransfer =>
      'Aktivieren Sie die separate Dateiübertragung auf dem Zielgerät. Ist sie bereits aktiv, prüfen Sie, ob Zielgerät und Server Dateiübertragungen bei deaktivierter Fernsteuerung unterstützen.';

  @override
  String get enableWindowsFileTransfer =>
      'Separate Dateiübertragung deaktiviert. Aktivieren Sie sie auf dem Windows-Zielgerät unter „Einstellungen → Separate Dateiübertragung“.';

  @override
  String get encoderMode => 'Encodermodus';

  @override
  String get encodingScaleHint =>
      'Begrenzt die Auflösung des codierten Streams. Größere Bilder werden proportional verkleinert. Die physische Bildschirmauflösung bleibt unverändert.';

  @override
  String get encodingSizeHint =>
      'Begrenzt die Auflösung des codierten Streams. Größere Bilder werden proportional verkleinert. Die Auflösung des entfernten Monitors bleibt unverändert.';

  @override
  String get encryptedTransport => 'Verschlüsselte Übertragung';

  @override
  String get encryptionScopeHint =>
      'Wenn der Server Verschlüsselung verlangt, bleibt die Verbindung auch bei deaktivierter Option verschlüsselt.';

  @override
  String get engineIsnTReady => 'Engine nicht bereit';

  @override
  String get enter065535 => '0 bis 65535 eingeben';

  @override
  String get enter6DigitCode =>
      'Geben Sie den sechsstelligen Bestätigungscode ein.';

  @override
  String get enterAFolderOrApplicationPathExeApp =>
      'Pfad zu Ordner oder App eingeben (.exe, .app)';

  @override
  String get enterANameAValidHostAndPorts =>
      'Geben Sie einen Namen, eine gültige Zieladresse und Ports von 1 bis 65535 ein.';

  @override
  String get enterAValidEmailAddress =>
      'Geben Sie eine gültige E-Mail-Adresse ein.';

  @override
  String get enterAnAbsoluteLocalFolderPath =>
      'Absoluten Pfad eines lokalen Ordners eingeben';

  @override
  String get enterAnotherDeviceS9DigitId =>
      'Neunstellige ID des anderen Geräts eingeben';

  @override
  String get enterAtLeast8Characters =>
      'Passwort mit mindestens 8 Zeichen eingeben';

  @override
  String get enterDeviceId => 'Geräte-ID eingeben';

  @override
  String get enterEmailAddress => 'E-Mail-Adresse eingeben';

  @override
  String enterFpsRange(Object min, Object max) {
    return '$min bis $max FPS eingeben';
  }

  @override
  String get enterLoginKeyStartingWithOsmk =>
      'Anmeldeschlüssel mit dem Präfix osmk_ eingeben';

  @override
  String get enterPassword => 'Passwort eingeben';

  @override
  String enterRangeFromOne(Object max) {
    return '1 bis $max eingeben';
  }

  @override
  String get enterRecoveryEmail => 'Wiederherstellungsadresse eingeben';

  @override
  String get enterText => 'Text eingeben';

  @override
  String get enterTextLabel => 'Text eingeben…';

  @override
  String get enterThe6DigitEmailCode =>
      'Geben Sie den sechsstelligen E-Mail-Code ein.';

  @override
  String get enterTheCodeFromYourAuthenticator =>
      'Code aus der Authenticator-App eingeben';

  @override
  String get enterYourLoginKey => 'Geben Sie Ihren Anmeldeschlüssel ein.';

  @override
  String get escReleasesTheMouse => 'Esc gibt die Maus frei';

  @override
  String get establishingADirectConnection =>
      'Direktverbindung wird hergestellt';

  @override
  String get exitFullscreen => 'Vollbild beenden';

  @override
  String get exitPrivacyModeShortcut =>
      'Drücken Sie hier ⌃⌥⇧P, um den Sichtschutz zu beenden und die Verbindung zu trennen.';

  @override
  String get extendThisScreen => 'Als Zusatzmonitor dieses Computers verwenden';

  @override
  String get extendedDisplay => 'Zusatzmonitor';

  @override
  String get extendedDisplayChange => 'Ändern';

  @override
  String get extendedDisplaySameAccount =>
      'Drahtlose Zusatzmonitore sind nur für Geräte desselben Kontos verfügbar.';

  @override
  String get externalQr => ' - Extern scannen';

  @override
  String get failedToInitializeTheTransport =>
      'Netzwerkübertragung konnte nicht initialisiert werden';

  @override
  String get failedToInitializeTheVideoCanvas =>
      'Remotebild nicht verfügbar. Verbinden Sie sich erneut.';

  @override
  String get failedToStartTheDecoder =>
      'Decodiersitzung konnte nicht gestartet werden';

  @override
  String get fileAccess => 'Dateizugriff';

  @override
  String get fileAccessRevoked => 'Berechtigung zur Dateiübertragung entzogen';

  @override
  String get fileAlreadyExistsChooseAnotherLocalFolder =>
      'Eine lokale Datei mit diesem Namen ist bereits vorhanden. Wählen Sie einen anderen Ordner.';

  @override
  String get fileChangedBeforeTransfer =>
      'Datei wurde vor der Übertragung geändert';

  @override
  String get fileChannelConnected => 'Dateikanal verbunden';

  @override
  String get fileChannelDisconnected => 'Dateikanal getrennt';

  @override
  String get fileDirectConnectionFailed =>
      'P2P-Direktverbindung fehlgeschlagen. Dateiübertragung ist nur über P2P möglich.';

  @override
  String get fileOperationTimedOut => 'Zeitüberschreitung beim Dateivorgang';

  @override
  String get fileProviderSettingsHint =>
      'Aktivieren Sie unter „Anmeldeobjekte & Erweiterungen“ den Osmium-Dateianbieter, um den Fortschritt im Finder zu sehen.';

  @override
  String get fileReadyToPaste => 'Datei bereit zum Einfügen';

  @override
  String get fileSaveConflict =>
      'Speichern nicht möglich. Zieldatei vorhanden oder Laufwerk nicht verfügbar.';

  @override
  String get fileTooLarge => 'Datei zu groß';

  @override
  String get fileTransfer => 'Dateiübertragung';

  @override
  String get fileTransferComplete => 'Dateiübertragung abgeschlossen';

  @override
  String get fileTransferDisconnected => 'Dateiübertragungsverbindung getrennt';

  @override
  String get fileTransferFailed => 'Dateiübertragung fehlgeschlagen';

  @override
  String fileTransferTitle(Object device) {
    return 'Dateiübertragung - $device';
  }

  @override
  String get fixedCodeLengthHint =>
      'Der feste Sicherheitscode muss mindestens 4 Zeichen lang sein.';

  @override
  String get fixedFrameRate => 'Mit fester Bildrate übertragen';

  @override
  String get fixedSecurityCode => 'Festen Sicherheitscode verwenden';

  @override
  String get fixedSecurityCodeLabel => 'Fester Sicherheitscode';

  @override
  String get folderPath => 'Ordnerpfad';

  @override
  String get folderUnavailable => 'Ordner nicht verfügbar';

  @override
  String get frameRateLimit => 'Bildratenlimit';

  @override
  String get fullControl => 'Tastatur und Maus freigegeben';

  @override
  String get fullscreen => 'Vollbild';

  @override
  String get fullscreenLabel => 'Vollbildansicht';

  @override
  String gamepadBindingAssigned(Object button, Object target) {
    return '[$button] wurde $target zugewiesen';
  }

  @override
  String gamepadBindingCleared(Object button) {
    return 'Belegung von [$button] gelöscht';
  }

  @override
  String gamepadListening(Object button) {
    return 'Eingabe für [$button] erwartet - Drücken Sie eine Taste am Gamepad oder bewegen Sie einen Stick…';
  }

  @override
  String get gamepadMapper => 'Gamepad-Zuordnung';

  @override
  String get gamepadTestHint =>
      'Klicken Sie in der Abbildung auf eine Taste oder einen Stick, um die Zuordnung zu ändern.';

  @override
  String get general => 'Allgemein';

  @override
  String get generate => 'Zufällig generieren';

  @override
  String get generatedMapping => 'Vorschau der Zuordnung';

  @override
  String get grantAccess => 'Berechtigung erteilen';

  @override
  String get grantFileAccess => 'Dateizugriff erlauben';

  @override
  String get grantMicrophoneAccess => 'Erlauben Sie den Mikrofonzugriff.';

  @override
  String get granted => 'Autorisiert';

  @override
  String get guide => 'Guide - Startseitentaste';

  @override
  String get hardwareEncoderUnavailable =>
      'Hardwarecodierung auf dem Host nicht verfügbar. Wählen Sie die automatische Codierung oder prüfen Sie den Grafiktreiber.';

  @override
  String get hardwareEncoding => 'Hardwarecodierung';

  @override
  String get hdrStreaming => 'HDR-Streaming';

  @override
  String get hdrStreamingHint =>
      'Bei aktivem HDR auf dem Host mit 10-Bit-PQ und automatischem Tonemapping streamen';

  @override
  String get hideCode => 'Bestätigungscode ausblenden';

  @override
  String get hidePerformanceStats => 'Leistungsstatistik ausblenden';

  @override
  String get holdStartForGamepadMouse =>
      'Start gedrückt halten, um das Gamepad als Maus zu verwenden';

  @override
  String hostCodecUnsupported(Object codec) {
    return 'Der Host unterstützt den aktuellen $codec-Codiermodus nicht.';
  }

  @override
  String get hostControllerOnly => 'Nur Host → Client';

  @override
  String get hostDirectVideoUdpPacketSize =>
      'UDP-Videopaketgröße des Hosts bei Direktverbindung';

  @override
  String hostEncoderInitFailed(Object codec) {
    return '$codec-Videoencoder auf dem Host konnte nicht initialisiert werden';
  }

  @override
  String get hostEncoderStopped =>
      'Videocodierung auf dem Host reagiert nicht mehr. Verbindung beendet. Verbinden Sie sich erneut.';

  @override
  String hostEncoderUnavailable(Object codec) {
    return 'Der Host unterstützt die Hardwarecodierung für $codec nicht oder kann sie nicht starten. Wechseln Sie den Codec oder wählen Sie die automatische Codierung.';
  }

  @override
  String get hostEncryptionMismatch =>
      'Unterschiedliche Verschlüsselungseinstellungen. Aktivieren oder deaktivieren Sie die Verschlüsselung auf beiden Geräten.';

  @override
  String get hostEndedTheSession => 'Der Host hat die Verbindung getrennt.';

  @override
  String get hostEngineUnavailable => 'Hostkomponente nicht verfügbar.';

  @override
  String get hostPermissionsExpired =>
      'Fernsteuerungsberechtigung abgelaufen. Klicken Sie auf „Remoteverbindung erlauben“.';

  @override
  String get hostScreenCaptureInitializationFailed =>
      'Bildschirmaufnahme auf dem Host konnte nicht gestartet werden';

  @override
  String get hostTimedOut => 'Zeitüberschreitung bei der Hostantwort';

  @override
  String get hostTransferPermissionHint =>
      'Separate Dateiübertragung auf dem Zielgerät deaktiviert. Prüfen Sie dort die Berechtigungen.';

  @override
  String get hostVideoEncoderInitializationFailed =>
      'Videoencoder auf dem Host konnte nicht initialisiert werden';

  @override
  String get hostVirtualAudioDriverIsUnavailable =>
      'Aktivierung nicht möglich. Der virtuelle Audiotreiber auf dem Host ist nicht bereit.';

  @override
  String get hostingRequiresMacos123OrLater =>
      'Für die eingehende Fernsteuerung ist macOS 12.3 oder neuer erforderlich.';

  @override
  String get imagesMustBe20MbOrSmaller => 'Bildgröße höchstens 20 MB';

  @override
  String get inProgress => 'Läuft';

  @override
  String get inReview => 'Wird geprüft';

  @override
  String get inUse => 'Unter Fernsteuerung';

  @override
  String get incoming => 'Gesteuertes Gerät';

  @override
  String get incomingConnectionAlerts =>
      'Hinweise bei eingehender Fernsteuerung';

  @override
  String incomingConnectionPrompt(
    Object device,
    Object deviceId,
    Object action,
    Object ip,
  ) {
    return 'Anfrage von Gerät „$device“ - $deviceId: $action.\nQuell-IP: $ip\n\nVerbindung zulassen?';
  }

  @override
  String get incomingRemoteControlRequest => 'Anfrage zur Fernsteuerung';

  @override
  String get incompatibleRemoteVersions =>
      'Die Osmium-Versionen beider Geräte sind inkompatibel. Aktualisieren Sie Osmium auf beiden Geräten und versuchen Sie es erneut.';

  @override
  String get incorrect2FaCodePleaseTryAgain =>
      'Einmalcode falsch. Versuchen Sie es erneut.';

  @override
  String get incorrectAccessCode =>
      'Fernsteuerungscode falsch. Die Gegenstelle hat den Zugriff abgelehnt.';

  @override
  String get incorrectCode => 'Falscher Bestätigungscode';

  @override
  String get incorrectEmailOrPassword => 'E-Mail-Adresse oder Passwort falsch';

  @override
  String get inputControlNotAllowed =>
      'Das Zielgerät hat die Steuerung per Tastatur und Maus noch nicht freigegeben.';

  @override
  String get interfaceLanguage => 'Anzeigesprache';

  @override
  String get invalidAccessCode => 'Ungültiger Zugriffscode';

  @override
  String get invalidAuthorizationSession => 'Ungültige Autorisierungssitzung';

  @override
  String get invalidDeviceId => 'Ungültige Kennung des Zielgeräts';

  @override
  String get invalidOrRevokedLoginKey =>
      'Anmeldeschlüssel ungültig oder entfernt';

  @override
  String get invalidQrSession => 'Ungültige QR-Scan-Sitzung';

  @override
  String get invalidResumeRequest =>
      'Ungültige Anfrage zur Fortsetzung der Übertragung';

  @override
  String get invalidServerAddress =>
      'Geben Sie eine gültige Serveradresse ein oder lassen Sie das Feld für den offiziellen Standardserver leer.';

  @override
  String get invalidSessionOrAccessDenied =>
      'Ungültige Anmeldung oder keine Berechtigung für dieses Gerät';

  @override
  String get invalidSignInQrCode => 'Anmelde-QR-Code fehlt oder ist abgelaufen';

  @override
  String invertedAxis(Object axis) {
    return '$axis (umgekehrt)';
  }

  @override
  String get inviting => 'Einladung wird gesendet…';

  @override
  String itemCount(Object count) {
    return '$count Elemente';
  }

  @override
  String get keyGenerationFailed => 'Schlüsselerstellung fehlgeschlagen';

  @override
  String get keyNegotiationFailed => 'Schlüsselaushandlung fehlgeschlagen';

  @override
  String get keyboardAndMouse => 'Tastatur- und Maussteuerung';

  @override
  String get keyboardMousePermissionHint =>
      'Erlauben Sie im Systemdialog die Steuerung von Tastatur und Maus.';

  @override
  String get lanAddress => 'Lokale IPv4-Adresse des Computers';

  @override
  String get lanAllow => 'Codes stimmen überein, koppeln';

  @override
  String get lanAllowControl =>
      'Steuerung dieses Computers durch LAN-Geräte zulassen';

  @override
  String get lanAuthorized => 'Autorisierte Steuergeräte';

  @override
  String get lanBusy => 'Gerät beschäftigt. Versuchen Sie es später erneut.';

  @override
  String get lanPairingRateLimited =>
      'Zu viele Kopplungsanfragen. Versuchen Sie es später erneut.';

  @override
  String get lanInvalidPairingCode =>
      'Kopplungs-QR-Code abgelaufen. Scannen Sie den am Computer angezeigten Code erneut.';

  @override
  String get lanConnected => 'LAN-Verbindung hergestellt';

  @override
  String get lanConnecting => 'LAN-Direktverbindung wird hergestellt';

  @override
  String get lanControlHint =>
      'Geräte in der Nähe können eine Kopplung anfordern. Die Verbindung ist erst möglich, nachdem Sie den Code geprüft und die Kopplung erlaubt haben.';

  @override
  String get lanDenied => 'Kopplung oder Verbindung abgebrochen.';

  @override
  String get lanDirectHint => 'Nicht gefunden. Direktverbindung versuchen.';

  @override
  String get lanDisconnected => 'LAN-Verbindung getrennt';

  @override
  String get lanEnableHostFirst =>
      'Aktivieren Sie zuerst auf diesem Computer die Fernsteuerung und erteilen Sie die Systemberechtigungen.';

  @override
  String get lanForgetHint =>
      'Für die nächste Verbindung ist eine erneute Kopplung erforderlich.';

  @override
  String get lanFull =>
      'Kopplungsliste voll. Entfernen Sie nicht mehr verwendete Geräte.';

  @override
  String get lanHostOnly => 'Nur Steuerung dieses Computers erlauben';

  @override
  String get lanShowPairingQr => 'Smartphone per QR-Code koppeln';

  @override
  String get lanHidePairingQr => 'QR-Code einklappen';

  @override
  String get lanPairingQrHint =>
      'Öffnen Sie „Scannen“ in Osmium auf einem Smartphone im selben LAN. Der Scan autorisiert die Kopplung sofort. Zeigen Sie den Code nur vertrauenswürdigen Geräten. Er wird jede Minute erneuert und verfällt nach einmaliger Nutzung oder beim Einklappen.';

  @override
  String get lanPairingQrNoNetwork =>
      'Keine lokale IPv4-Adresse verfügbar. Verbinden Sie sich mit einem LAN.';

  @override
  String get lanIdentityMismatch =>
      'Gerätezertifikat stimmt nicht überein. Prüfen Sie die Identität des anderen Geräts.';

  @override
  String get lanIncoming => 'LAN-Kopplungsanfrage';

  @override
  String get lanIncomingHint =>
      'Nach der Kopplung kann dieses Gerät über das LAN auf Ihren Computer zugreifen. Stimmen Sie nur zu, wenn auf dem steuernden Gerät derselbe Code erscheint.';

  @override
  String get lanInvalidAddress =>
      'Verwenden Sie eine IPv4-Adresse im selben LAN und einen Port von 1024 bis 65535.';

  @override
  String get lanMedia =>
      'Verschlüsselter LAN-Stream konnte nicht aufgebaut werden.';

  @override
  String get lanNearbyAndPaired =>
      'Computer in der Nähe und gekoppelte Computer';

  @override
  String get lanNoPeers =>
      'Kein Computer gefunden. Aktivieren Sie auf dem anderen Computer die LAN-Steuerung oder geben Sie die lokale Adresse ein.';

  @override
  String get lanNotPaired => 'Nicht gekoppelt';

  @override
  String get lanPair => 'Koppeln';

  @override
  String get lanPairClosed =>
      'Erlauben Sie auf dem Host mit der älteren Version die Kopplung neuer Geräte oder aktualisieren Sie den Client.';

  @override
  String get lanPort => 'Port';

  @override
  String get lanProbe => 'Erkennen';

  @override
  String get lanReject => 'Kopplung aufheben';

  @override
  String get lanRevoke => 'Zugriff entziehen';

  @override
  String get lanRevoked =>
      'Gerät nicht autorisiert. Entfernen Sie die alte Kopplung und koppeln Sie erneut.';

  @override
  String get lanSaved => 'Gekoppelt';

  @override
  String get lanScanning => 'Erkennung läuft';

  @override
  String get lanSearch => 'Erneut erkennen';

  @override
  String get lanSearchFailed =>
      'Suche fehlgeschlagen. Prüfen Sie die Berechtigung für das lokale Netzwerk und die Netzwerkverbindung.';

  @override
  String get lanStorage =>
      'Kopplungsdaten konnten nicht gelesen oder gespeichert werden. Prüfen Sie den Schlüsselspeicher des Systems.';

  @override
  String get lanSuccess => 'Kopplung erfolgreich';

  @override
  String get lanTimeout => 'Zeitüberschreitung bei der LAN-Anfrage.';

  @override
  String get lanUnavailable =>
      'Verbindung fehlgeschlagen. Prüfen Sie die lokale Netzwerkberechtigung und die LAN-Einstellungen der Gegenstelle.';

  @override
  String get lanVerify => 'Warten auf Kopplungsbestätigung am Computer';

  @override
  String get lanVerifyHint =>
      'Prüfen und bestätigen Sie den Code auf dem Host. Brechen Sie ab, wenn die Codes nicht übereinstimmen.';

  @override
  String get lanVerifying => 'LAN-Gerät wird überprüft';

  @override
  String get lanWaiting =>
      'Warten, bis das gekoppelte Gerät wieder im LAN ist…';

  @override
  String get languageName => 'Deutsch';

  @override
  String get languageSystem => 'Wie im System';

  @override
  String largeFolderLimit(Object count) {
    return 'Großer Ordner. Maximal $count Einträge sichtbar';
  }

  @override
  String get lastActiveTime => 'Zuletzt aktiv';

  @override
  String get lastLoginIp => 'IP der letzten Anmeldung';

  @override
  String get launchAtStartup => 'Automatisch beim Systemstart ausführen';

  @override
  String get launchAtStartupDescription =>
      'Osmium nach der Systemanmeldung automatisch starten.';

  @override
  String get launchExitedEarly =>
      'Programm vor dem Öffnen des Fensters beendet.';

  @override
  String get launchLocally => 'Direkt auf diesem Computer starten';

  @override
  String get launchRemoteControl => 'Starten und fernsteuern';

  @override
  String get launchTargetNotFound =>
      'Keine gültige ausführbare Datei im Zielordner gefunden.';

  @override
  String get launchVerifying =>
      'Verfügbarkeit des Zielgeräts, Berechtigungen und Programmordner werden geprüft…';

  @override
  String get launchWaitingForWindow =>
      'Prüfung erfolgreich. Programm wird gestartet. Warten auf das Fenster im Vordergrund…';

  @override
  String get launchWindowTimeout =>
      'Das Programmfenster kam nicht rechtzeitig in den Vordergrund. Prüfen Sie den Zielcomputer.';

  @override
  String launchingApp(Object app) {
    return '$app wird gestartet';
  }

  @override
  String get layoutExchangeMore => 'Nächste Seite';

  @override
  String get layoutExchangePrevious => 'Vorherige Seite';

  @override
  String get layoutIconRejectedBody =>
      'Das eingereichte Symbol für Ihr Tastenlayout wurde abgelehnt. Ihre Änderung wurde nicht veröffentlicht. Ersetzen Sie das Symbol im Veröffentlichungsverlauf durch eines, das den Community-Richtlinien entspricht, und reichen Sie das Layout erneut ein.';

  @override
  String get layoutIconRejectedTitle => 'Symbol des Tastenlayouts abgelehnt';

  @override
  String get layoutShareMessageTitle => 'Neues Tastenlayout erhalten';

  @override
  String get layoutShareSender => 'Geteilt von';

  @override
  String get leftBumperLb => 'LB - Linke Schultertaste';

  @override
  String get leftStickClickL3 => 'L3 - Linken Stick drücken';

  @override
  String get leftStickXAxis => 'Linker Stick, X-Achse';

  @override
  String get leftStickYAxis => 'Linker Stick, Y-Achse';

  @override
  String get leftTriggerLt => 'LT - Linker Trigger';

  @override
  String get light => 'Hell';

  @override
  String get limitFrameRateAndBitrate => 'Bildrate und Bitrate begrenzen';

  @override
  String get link => 'Verknüpfen';

  @override
  String get linkEmail => 'E-Mail-Adresse verknüpfen';

  @override
  String get linkEmailAndPasswordHint =>
      'Verknüpfen Sie zuerst eine E-Mail-Adresse und legen Sie ein Anmeldepasswort fest.';

  @override
  String get linked => 'Verknüpft';

  @override
  String get linkedAccountsLoadFailed =>
      'Kontoverknüpfungen konnten nicht abgerufen werden. Versuchen Sie es später erneut.';

  @override
  String get linkingIncomplete => 'Verknüpfung unvollständig';

  @override
  String linuxDecoderResolutionLimit(Object width, Object height) {
    return 'Native Auflösung übersteigt das Decodierlimit unter Linux. Stream mit $width×$height angefordert.';
  }

  @override
  String get linuxDisplayRequirements =>
      'Dieser Desktop unterstützt keine Fernsteuerung. Verwenden Sie X11 oder einen Wayland-Desktop mit einem Portal für Fernsteuerung.';

  @override
  String loadMoreCount(Object count) {
    return 'Mehr laden ($count angezeigt)';
  }

  @override
  String get loadingApps => 'Programmliste wird geladen…';

  @override
  String get loadingLinkedAccounts => 'Kontoverknüpfungen werden abgerufen…';

  @override
  String get local => 'Lokal';

  @override
  String localDeviceLabel(Object device) {
    return '$device (lokal)';
  }

  @override
  String get localListenerClosed => 'Lokaler Empfang beendet.';

  @override
  String get localListenerFailed => 'Lokaler Empfang fehlgeschlagen.';

  @override
  String get localNetworkDevices => 'LAN-Geräte';

  @override
  String get localPort => 'Lokaler Port';

  @override
  String get localPortListenFailed =>
      'Lokaler Port nicht verfügbar. Prüfen Sie, ob er bereits belegt ist.';

  @override
  String get lock => 'Sperren';

  @override
  String get lockAccount => 'Konto sperren';

  @override
  String get lockAppWindowWhileControlled =>
      'App-Fenster während der Fernsteuerung sperren';

  @override
  String get lockLabel => 'Bildschirm sperren';

  @override
  String get lockMouse => 'Maus sperren';

  @override
  String get lockOnDisconnectHint =>
      'Lokalen Bildschirm nach dem Streaming sperren. Osmium benötigt dafür Zugriff auf die Bedienungshilfen.';

  @override
  String get lockScreenAfterAnIncomingStreamEnds =>
      'Bildschirm nach dem Streaming automatisch sperren';

  @override
  String get locked => 'Gesperrt';

  @override
  String get loggedInDevices => 'Angemeldete Geräte';

  @override
  String get loginHistoryPastYear => 'Anmeldungen der letzten 12 Monate';

  @override
  String get loginKey => 'Anmeldeschlüssel';

  @override
  String get loginPassword => 'Anmeldepasswort';

  @override
  String get loginPasswordAlreadySet =>
      'Für dieses Konto ist bereits ein Anmeldepasswort eingerichtet.';

  @override
  String get manageBlacklist => 'Sperrliste verwalten';

  @override
  String get manageKeys => 'Schlüssel verwalten';

  @override
  String get manualOnly => 'Nur manuell';

  @override
  String get mappingPairHint =>
      'Trennen Sie „Ausgabe:Eingabe“-Paare durch Kommas. Jede Ausgabe darf nur einmal vorkommen.';

  @override
  String get maximumCaptureFrameRate => 'Maximale Aufnahmebildrate';

  @override
  String get maximumCaptureResolution => 'Maximale Aufnahmeauflösung';

  @override
  String get maximumLimitOf10LoginKeysReached =>
      'Limit für Anmeldeschlüssel erreicht (max. 10)';

  @override
  String get maximumQuickLaunchAppLimitReached100Apps =>
      'Schnellstartlimit erreicht (max. 100 Programme)';

  @override
  String get maximumVideoBitrate => 'Maximale Video-Bitrate';

  @override
  String get menuStart => 'Menu - Menütaste';

  @override
  String get messageCenter => 'Nachrichtencenter';

  @override
  String get messageCenterDelete => 'Nachricht löschen';

  @override
  String get messageCenterDeleteBody =>
      'Die Nachricht wird aus Ihrem Nachrichtencenter in der Cloud und von allen angemeldeten Geräten entfernt. Sie kann nicht wiederhergestellt werden.';

  @override
  String get messageCenterDeleteFailed =>
      'Nachricht konnte nicht gelöscht werden. Aktualisieren Sie die Ansicht und versuchen Sie es erneut.';

  @override
  String get messageCenterDeleteSignIn =>
      'Melden Sie sich an, um Nachrichten zu löschen.';

  @override
  String get messageCenterDeleteTitle => 'Diese Nachricht endgültig löschen?';

  @override
  String get messageCenterEmpty => 'Keine Nachrichten';

  @override
  String get messageCenterLoadFailed =>
      'Nachrichten konnten nicht geladen werden. Versuchen Sie es erneut.';

  @override
  String get messageCenterMarkAllRead => 'Alle als gelesen markieren';

  @override
  String get messageCenterMore => 'Mehr laden';

  @override
  String get messageNoEmail => 'Keine E-Mail-Adresse verknüpft';

  @override
  String get microphone => 'Mikrofon';

  @override
  String get microphonePassthrough => 'Mikrofonweiterleitung';

  @override
  String get min4Characters => 'Mindestens 4 Zeichen';

  @override
  String get missingLoginCredentials => 'Anmeldedaten fehlen';

  @override
  String get missingSignInCredentialsPleaseTryAgain =>
      'Anmeldedaten fehlen. Versuchen Sie es erneut.';

  @override
  String get more => 'Mehr';

  @override
  String get mouseInput => 'Maus und Steuerung';

  @override
  String get multiControllerSupport => 'Mehrere Gamepads zulassen';

  @override
  String get muteHostFailed =>
      'Stummschaltung auf dem Host konnte nicht geändert werden. Versuchen Sie es erneut.';

  @override
  String get muteHostSpeakers => 'Lautsprecher des Hosts stummschalten';

  @override
  String get muteHostSpeakersOnConnection =>
      'Beim Verbinden Lautsprecher des Hosts stummschalten';

  @override
  String get muteWhenUnfocused => 'Bei inaktivem Fenster stummschalten';

  @override
  String get muted => 'Ton aus';

  @override
  String get mutedLabel => 'Stummschalten';

  @override
  String get myDevice => 'Lokales Gerät';

  @override
  String get myDevices => 'Meine Geräte';

  @override
  String get name => 'Name';

  @override
  String get navigationBack => 'Zurück';

  @override
  String get network => 'Netzwerk';

  @override
  String get networkOsd => 'Netzwerk-Overlay';

  @override
  String get networkOsdLarge => 'Groß';

  @override
  String get networkOsdMedium => 'Mittel';

  @override
  String get networkOsdSize => 'Größe des Netzwerk-Overlays';

  @override
  String get networkOsdSmall => 'Klein';

  @override
  String osdSignalProtocol(String protocol) {
    return 'Signalisierung $protocol';
  }

  @override
  String osdRelayProtocol(String protocol) {
    return 'Relay $protocol';
  }

  @override
  String get networkOsdTitle => 'Netzwerk';

  @override
  String osdLossPercent(Object percent) {
    return 'Paketverlust $percent %';
  }

  @override
  String get osdPositionLocked => 'Overlayposition sperren';

  @override
  String get osdPositionReset => 'Overlayposition zurücksetzen';

  @override
  String get performanceOverlay => 'Leistungs-Overlay';

  @override
  String get networkAdapterWakeEnvironment => 'Netzwerkkarten und Wake-on-LAN';

  @override
  String networkException(Object error) {
    return 'Netzwerkverbindung fehlgeschlagen: $error';
  }

  @override
  String get networkInterrupted => 'Netzwerkverbindung unterbrochen';

  @override
  String get networkReconnecting =>
      'Netzwerkverbindung unterbrochen. Verbindung wird wiederhergestellt…';

  @override
  String get newLoginKey => 'Neuer Anmeldeschlüssel';

  @override
  String get newPassword => 'Neues Passwort';

  @override
  String get newPasswordLabel => 'Neues Passwort festlegen';

  @override
  String newVersionAvailable(Object version) {
    return 'Neue Version $version verfügbar';
  }

  @override
  String get noAccountFoundForThisEmailAddress =>
      'Kein Konto für diese E-Mail-Adresse gefunden.';

  @override
  String get noAppsAddedYet => 'Noch keine Programme hinzugefügt';

  @override
  String get noControllerDetected => 'Kein Gamepad verbunden';

  @override
  String get noDisplaysAvailable => 'Keine Geräte als Zusatzmonitor verfügbar';

  @override
  String get noDownloadLinkAvailable => 'Derzeit kein Downloadlink verfügbar.';

  @override
  String get noFoldersAvailable => 'Derzeit kein Ordner verfügbar.';

  @override
  String get noLoginKeys => 'Keine Anmeldeschlüssel';

  @override
  String get noLoginRecordsInThePastYear =>
      'Keine Anmeldungen in den letzten 12 Monaten';

  @override
  String get noRecentConnections => 'Keine bisherigen Verbindungen';

  @override
  String get noRecoveryEmailSet =>
      'Keine Wiederherstellungsadresse eingerichtet';

  @override
  String get noRemoteControlRecordsInThePastYear =>
      'Keine Fernsteuerung in den letzten 12 Monaten';

  @override
  String get noVideoReceived =>
      'Kein Bild empfangen. Prüfen Sie die Verbindung oder wechseln Sie den Videocodec und versuchen Sie es erneut.';

  @override
  String get notConnectedToSignalingYetTryAgainShortly =>
      'Server vorübergehend nicht erreichbar. Versuchen Sie es später erneut.';

  @override
  String get notGranted => 'Nicht autorisiert';

  @override
  String get notLinked => 'Nicht verknüpft';

  @override
  String get notSet => 'Nicht eingerichtet';

  @override
  String get notSignedIn => 'Nicht angemeldet';

  @override
  String get notSignedInLabel => 'Nicht angemeldet';

  @override
  String noteCharacterLimit(Object max) {
    return 'Maximal $max Zeichen pro Notiz';
  }

  @override
  String get off => 'Schließen';

  @override
  String get offLabel => 'Aus';

  @override
  String get offline => 'Offline';

  @override
  String get onStartupAndAfterSessions =>
      'Bei jedem Start und nach jeder Sitzung erneuern';

  @override
  String get onTheMacHostChooseAFolderUnder =>
      'Separate Dateiübertragung nicht freigegeben. Wählen Sie auf dem Ziel-Mac unter „Aufnahme und Sicherheit → Dateizugriff“ einen Ordner und aktivieren Sie die separate Dateiübertragung.';

  @override
  String get online => 'Online';

  @override
  String get onlyRegularFilesCanBeUploaded =>
      'Nur reguläre Dateien können hochgeladen werden.';

  @override
  String get open => 'Öffnen';

  @override
  String get openLabel => 'Öffnen';

  @override
  String get openRemoteAssist => 'Fernunterstützung öffnen';

  @override
  String get openSystemSettings => 'Systemeinstellungen öffnen';

  @override
  String get openVerificationPage => 'Bestätigungsseite öffnen';

  @override
  String get operatingSystem => 'Betriebssystem';

  @override
  String get operationFailed => 'Vorgang fehlgeschlagen';

  @override
  String get option0ForAuto => '0: Automatisch';

  @override
  String get option2FaSessionExpiredPleaseSignInAgain =>
      'Zeit für die Bestätigung in zwei Schritten abgelaufen. Melden Sie sich erneut an.';

  @override
  String get option6DigitCode => 'Einmalcode';

  @override
  String get option6DigitVerificationCode => 'Sechsstelliger Bestätigungscode';

  @override
  String get orContinueWith => 'Weitere Anmeldeoptionen';

  @override
  String get outgoing => 'Steuerndes Gerät';

  @override
  String get p2PDirect => 'P2P-Direktverbindung';

  @override
  String get parentFolder => 'Übergeordneter Ordner';

  @override
  String get partialFileExpired => 'Temporäre Datei abgelaufen';

  @override
  String get partnerDeviceId => 'Geräte-ID der anderen Person';

  @override
  String get password => 'Kontopasswort';

  @override
  String get passwordLabel => 'Passwort prüfen';

  @override
  String get passwordMatchesAccount =>
      'Das Passwort darf weder dem Benutzernamen noch der E-Mail-Adresse entsprechen.';

  @override
  String get passwordMustBeBetween8And128Characters =>
      'Das Passwort muss 8 bis 128 Zeichen lang sein.';

  @override
  String passwordResetCooldown(Object remaining) {
    return 'Das Passwort kann nur einmal in 24 Stunden zurückgesetzt werden. Versuchen Sie es in $remaining erneut.';
  }

  @override
  String get passwordResetFailed =>
      'Passwort konnte nicht zurückgesetzt werden';

  @override
  String get passwordResetLimit =>
      'Sie können Ihr Passwort nur einmal in 24 Stunden zurücksetzen. Versuchen Sie es später erneut.';

  @override
  String get passwordResetSuccess =>
      'Passwort zurückgesetzt. Melden Sie sich mit Ihrem neuen Passwort an.';

  @override
  String get passwordsDoNotMatch => 'Passwörter stimmen nicht überein';

  @override
  String get passwordsDoNotMatchLabel =>
      'Die Passwörter stimmen nicht überein.';

  @override
  String get pasteFilesInFinder => 'Dateien im Finder einfügen';

  @override
  String get peerResponseTimeout =>
      'Zeit für die Bestätigung durch den Host abgelaufen';

  @override
  String get permanentlyDeleteAccount => 'Konto endgültig löschen?';

  @override
  String get physicalKeyboardShortcutsEnabled => 'Aktiviert';

  @override
  String get pickExecutable =>
      'Dieser Ordner enthält mehrere Programme. Wählen Sie das Programm aus, das Sie starten möchten.';

  @override
  String get playHostAudio => 'Ton des Hosts wiedergeben';

  @override
  String get playMicrophoneAudioOnHost =>
      'Mikrofonton auf dem Host wiedergeben';

  @override
  String get pleaseEnterAValidEmailAddress =>
      'Geben Sie eine gültige E-Mail-Adresse ein.';

  @override
  String get pleaseEnterAValidUsername =>
      'Geben Sie einen gültigen Benutzernamen ein.';

  @override
  String get pleaseEnterThe6DigitAuthenticatorCode =>
      'Geben Sie den sechsstelligen Einmalcode ein.';

  @override
  String get pleaseLinkAnEmailAddressFirst =>
      'Verknüpfen Sie zuerst eine E-Mail-Adresse';

  @override
  String portAccessPrompt(Object device, Object target) {
    return 'Gerät „$device“ möchte über diesen Computer auf $target zugreifen.';
  }

  @override
  String get portEnabled => 'Aktiviert';

  @override
  String get portMapping => 'Portweiterleitung';

  @override
  String get portMappingRequirements =>
      'Die Weiterleitung erfordert eine verschlüsselte Remotesitzung mit Steuerzugriff.';

  @override
  String get portMappingUnavailable =>
      'Der Host kann diese Weiterleitung derzeit nicht aktivieren.';

  @override
  String get portMappingUnsupported =>
      'Die Gegenstelle unterstützt keine Portweiterleitung oder der Übertragungskanal ist nicht verfügbar.';

  @override
  String get portPending => 'Bestätigung ausstehend';

  @override
  String get portRuleAlreadyExists =>
      'Eine Regel auf diesem Gerät verwendet bereits diesen lokalen Port.';

  @override
  String get powerCommandRateLimit =>
      'Zu viele Energiebefehle. Versuchen Sie es in einigen Sekunden erneut.';

  @override
  String get powerRestart => 'Aus der Ferne neu starten';

  @override
  String get powerTargetOffline =>
      'Zielcomputer offline. Herunterfahren oder Neustarten nicht möglich.';

  @override
  String get preferredDisplay => 'Bevorzugter Monitor';

  @override
  String get preparingFileTransfer => 'Dateiübertragung wird vorbereitet…';

  @override
  String get preparingRemoteConnection => 'Remoteverbindung wird vorbereitet…';

  @override
  String get preventSleepWhileStreaming =>
      'Ruhezustand beim Streaming verhindern';

  @override
  String nativeDisplayResolution(
    Object width,
    Object height,
    Object refreshRate,
  ) {
    return 'Nativ $width×$height bei $refreshRate Hz';
  }

  @override
  String get primary => ' (primär)';

  @override
  String get primaryDisplay => 'Hauptmonitor';

  @override
  String get privacyScreen => 'Sichtschutz';

  @override
  String get privacyScreenWallpaper => 'Hintergrundbild für den Sichtschutz';

  @override
  String get probingForADirectConnection => 'Direktverbindung wird geprüft';

  @override
  String get profileSecurity => 'Profil und Sicherheit';

  @override
  String get profileUpdated => 'Profil aktualisiert';

  @override
  String get qr => ' - Scannen';

  @override
  String get qrCodeExpired => 'QR-Code nicht mehr gültig';

  @override
  String get qrCodeExpiredLabel =>
      'QR-Code abgelaufen. Aktualisieren Sie ihn am Computer und scannen Sie erneut.';

  @override
  String get qrCodeSignIn => 'Mit QR-Code anmelden';

  @override
  String get qrCodeSignatureCheckFailed =>
      'Signaturprüfung des QR-Codes fehlgeschlagen';

  @override
  String get qrSignInFailedRefreshTheCode =>
      'Anmeldung per QR-Code fehlgeschlagen. Aktualisieren Sie den Code.';

  @override
  String get qrSignInHint =>
      'Stellen Sie sicher, dass Osmium auf dem Smartphone oder Tablet desselben Kontos geöffnet ist und das Gerät online ist.';

  @override
  String get qrSignInLocked =>
      'Konto gesperrt. Die Anmeldung per QR-Code kann nicht genehmigt werden.';

  @override
  String get quality => 'Bildqualität';

  @override
  String get quickLaunch => 'Schnellstart';

  @override
  String get quickLaunchFailed =>
      'Start fehlgeschlagen. Prüfen Sie Netzwerk und Zielcomputer und versuchen Sie es erneut.';

  @override
  String get quickLaunchIsDisabledOnTheTargetComputer =>
      'Schnellstart ist auf dem Zielcomputer deaktiviert.';

  @override
  String get quickLaunchNoDevices =>
      'Kein Computer dieses Kontos mit aktiviertem Schnellstart ist online. Aktivieren Sie oben „Schnellstart von Programmen zulassen“ oder aktivieren Sie die Option auf einem anderen Computer.';

  @override
  String get quickLaunchSignIn =>
      'Melden Sie sich für Schnellstart zuerst mit demselben Konto an.';

  @override
  String get reEnterPassword => 'Passwort erneut eingeben';

  @override
  String get received => 'Empfangen';

  @override
  String receivedFilesCount(Object count) {
    return 'Empfangene Dateien: $count';
  }

  @override
  String get receiverFailedToSaveFile =>
      'Empfänger konnte die Datei nicht speichern';

  @override
  String get recentConnections => 'Letzte Verbindungen';

  @override
  String recommendedBitrate(Object mbps) {
    return 'Empfohlen: $mbps Mbit/s';
  }

  @override
  String reconnectCooldown(Object seconds) {
    return 'Zu viele Versuche. Versuchen Sie es in $seconds s erneut.';
  }

  @override
  String get reconnectDevice => 'Gerät erneut verbinden';

  @override
  String get recoveryEmail => 'Wiederherstellungsadresse';

  @override
  String get recoveryEmailChangeLimit =>
      'Sie können die Wiederherstellungsadresse nur einmal in 24 Stunden ändern.';

  @override
  String get recoveryEmailCode => 'Code der Wiederherstellungsadresse';

  @override
  String get recoveryEmailMustDifferFromPrimaryEmail =>
      'Die Wiederherstellungsadresse muss sich von der primären E-Mail-Adresse unterscheiden.';

  @override
  String recoveryEmailRetry(Object remaining) {
    return 'Sie können die Wiederherstellungsadresse in $remaining wieder ändern.';
  }

  @override
  String get reduceProbeTrafficHint =>
      'Bei häufigen Aussetzern oder Rucklern am Router aktivieren, um weniger P2P-Prüfungen gleichzeitig auszuführen';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get refreshCode => 'Code erneuern';

  @override
  String get refreshDevicesAfterFailure =>
      'Vorgang fehlgeschlagen. Aktualisieren Sie die Geräteliste und versuchen Sie es erneut.';

  @override
  String get refreshFolder => 'Ordner aktualisieren';

  @override
  String get refreshLabel => 'QR-Code aktualisieren';

  @override
  String get refreshRemoteFolderHint =>
      'Remoteordner geändert oder Liste ungültig. Aktualisieren Sie die Ansicht.';

  @override
  String get refreshingSignInState => 'Anmeldestatus wird aktualisiert';

  @override
  String get registerSignIn => 'Registrierung abschließen und anmelden';

  @override
  String get relay => 'Relay';

  @override
  String relayQueuePosition(Object position, Object total) {
    return 'Relay ausgelastet. Platz $position von $total in der Warteschlange.';
  }

  @override
  String get releaseMouse => 'Maus freigeben';

  @override
  String get rememberRemoteAccessPermission =>
      'Fernsteuerungsberechtigung merken';

  @override
  String get remoteAccessUnavailableCheckAgain =>
      'Fernsteuerung derzeit nicht verfügbar. Prüfen Sie erneut.';

  @override
  String get remoteAssist => 'Fernunterstützung';

  @override
  String get remoteClipboardUnchanged =>
      'Nicht an die Remotezwischenablage gesendet';

  @override
  String remoteCommandSent(Object command) {
    return 'Befehl „$command“ gesendet';
  }

  @override
  String get remoteControl => 'Fernsteuerung';

  @override
  String get remoteControlBlacklist => 'Für Fernsteuerung gesperrte Konten';

  @override
  String get remoteControlDisabled =>
      'Der Zielcomputer erlaubt keine Fernsteuerung.';

  @override
  String get remoteDevice => 'Remotegerät';

  @override
  String get remoteDirectoryMissing =>
      'Ordner auf dem Zielcomputer nicht gefunden. Prüfen Sie den Pfad.';

  @override
  String get remoteFileLimitReached =>
      'Anzeigelimit für Remotedateien erreicht';

  @override
  String get remoteHistoryPastYear => 'Fernsteuerungen der letzten 12 Monate';

  @override
  String remotePermissionsRequired(Object count, Object permissions) {
    return 'Remoteverbindung erlauben (fehlende Berechtigungen: $count - $permissions)';
  }

  @override
  String get remotePower => 'Ein- und Ausschalten aus der Ferne';

  @override
  String get remotePowerActionFailed => 'Remote-Energiebefehl fehlgeschlagen';

  @override
  String get remotePowerCanTBeAppliedToThisDevice =>
      'Auf diesem Gerät sind keine Energiebefehle aus der Ferne möglich.';

  @override
  String get remotePowerDisabled =>
      'Ein- und Ausschalten aus der Ferne ist auf dem Zielcomputer deaktiviert.';

  @override
  String remotePowerFailure(Object reason) {
    return 'Remote-Energiebefehl fehlgeschlagen ($reason)';
  }

  @override
  String get remotePowerLocked =>
      'Konto gesperrt. Energiebefehle aus der Ferne sind nicht verfügbar.';

  @override
  String get remotePowerSameAccount =>
      'Energiebefehle aus der Ferne sind nur für Computer desselben Kontos möglich.';

  @override
  String get remotePowerSignIn =>
      'Melden Sie sich für Energiebefehle aus der Ferne zuerst mit demselben Konto an.';

  @override
  String get remotePowerUnsupported =>
      'Das Zielgerät unterstützt noch kein Ein- und Ausschalten aus der Ferne oder es liegt noch keine MAC-Adresse vor.';

  @override
  String get remoteUpdate => 'Aus der Ferne aktualisieren';

  @override
  String get remoteUpdateBusy =>
      'Das Zielgerät wird gerade verwendet. Versuchen Sie es erneut, sobald es frei ist.';

  @override
  String get remoteUpdateCurrent =>
      'Auf dem Zielgerät ist bereits die neueste Version installiert.';

  @override
  String get remoteUpdateFailed =>
      'Das Remoteupdate konnte nicht gestartet werden. Versuchen Sie es später erneut.';

  @override
  String remoteUpdatePrompt(Object device) {
    return 'Auf $device nach der neuesten Version suchen und sie installieren? Das Gerät ist während des Updates kurzzeitig offline.';
  }

  @override
  String get remoteUpdateStarted =>
      'Das Update auf dem Zielgerät wurde gestartet.';

  @override
  String get remoteUpdateUnavailable =>
      'Das Zielgerät ist offline oder unterstützt noch keine Remoteupdates.';

  @override
  String get remoteUpdateUnconfirmed =>
      'Das Zielgerät hat den Vorgang nicht bestätigt. Prüfen Sie später den Gerätestatus.';

  @override
  String get remoteUser => 'Fernsteuerungsbenutzer';

  @override
  String get remoteWakeNotes => 'Hinweise zum Einschalten aus der Ferne';

  @override
  String get removalFailed => 'Entfernen fehlgeschlagen';

  @override
  String get remove2Fa => '2FA entfernen';

  @override
  String get removeDevice => 'Gerät entfernen';

  @override
  String get removeFromBlocklist => 'Aus Sperrliste entfernen?';

  @override
  String removeItemPrompt(Object name) {
    return '„$name“ entfernen?';
  }

  @override
  String get removeQuickLaunchApp => 'Schnellstarteintrag löschen';

  @override
  String removeQuickLaunchPrompt(Object app) {
    return '$app entfernen? Die Programmdateien auf dem Zielcomputer bleiben erhalten.';
  }

  @override
  String get removeRecoveryEmail => 'Wiederherstellungsadresse entfernen?';

  @override
  String get rename => 'Umbenennen';

  @override
  String get renameDevice => 'Gerät umbenennen';

  @override
  String get renameFailed => 'Umbenennen fehlgeschlagen';

  @override
  String requestFailure(Object reason) {
    return 'Anfrage fehlgeschlagen ($reason)';
  }

  @override
  String get requestingCloudRelay => 'Cloud-Relay wird angefordert';

  @override
  String get resend => 'Erneut anfordern';

  @override
  String get resetPassword => 'Passwort wiederherstellen oder zurücksetzen';

  @override
  String get resetPasswordLabel => 'Passwort zurücksetzen bestätigen';

  @override
  String get resetToBlack => 'Schwarzen Bildschirm wiederherstellen';

  @override
  String get resetToStandardControllerLayout =>
      'Standardbelegung des Gamepads wiederhergestellt';

  @override
  String get resolution => 'Auflösung';

  @override
  String get resolutionLimitHint =>
      'Decodierlimit unter Linux überschritten. Reduzieren Sie die Gesamtpixelzahl auf höchstens 16.777.216.';

  @override
  String get restart => 'Neu starten';

  @override
  String restartCommandSent(Object device, Object seconds) {
    return 'Neustartbefehl an „$device“ gesendet. Der Computer startet in etwa $seconds s neu.';
  }

  @override
  String get restore => 'Wiederherstellen';

  @override
  String get restoreAccessibilityHint =>
      'Automatische Bildschirmsperre derzeit nicht verfügbar. Erlauben Sie Osmium wieder den Zugriff auf die Bedienungshilfen.';

  @override
  String get restoreDefaults => 'Standardlayout wiederherstellen';

  @override
  String get restoreHostSpeakers => 'Lautsprecher des Hosts wieder einschalten';

  @override
  String get restoreTheDefaultLayout => 'Standardlayout wiederherstellen?';

  @override
  String resumeConnectionTo(Object target) {
    return 'Letzte unterbrochene Verbindung wiederherstellen - $target';
  }

  @override
  String get resumeEnterCode => 'Geben Sie den Fernsteuerungscode erneut ein.';

  @override
  String get resumeTransferFailed =>
      'Letzte Übertragung kann nicht fortgesetzt werden';

  @override
  String get reuseHostPermissions =>
      'Bei erneuter Aktivierung möglichst vorhandene Berechtigungen verwenden';

  @override
  String get reverseControlPrompt =>
      'Das Zielgerät steuert gerade diesen Computer. Trennen Sie zuerst die laufende Sitzung.';

  @override
  String get reverseScrollDirection => 'Mausrad umkehren';

  @override
  String get revoke => 'Rückgängig';

  @override
  String get revokeLoginKey => 'Anmeldeschlüssel widerrufen?';

  @override
  String get rightBumperRb => 'RB - Rechte Schultertaste';

  @override
  String get rightStickClickR3 => 'R3 - Rechten Stick drücken';

  @override
  String get rightStickXAxis => 'Rechter Stick, X-Achse';

  @override
  String get rightStickYAxis => 'Rechter Stick, Y-Achse';

  @override
  String get rightTriggerRt => 'RT - Rechter Trigger';

  @override
  String get sameAccount => 'Gleiches Konto';

  @override
  String get sameAccountControlOnly =>
      'Nur Geräte desselben Kontos dürfen den Zielcomputer steuern.';

  @override
  String get saveLoginKey => 'Anmeldeschlüssel speichern';

  @override
  String get scanWithOsmiumMobileApp => 'Mit Osmium auf dem Smartphone scannen';

  @override
  String get scannedCompleteVerificationOnPhone =>
      'QR-Code gescannt. Schließen Sie die Sicherheitsprüfung auf dem Smartphone ab.';

  @override
  String get screenCaptureTimedOut =>
      'Zeitüberschreitung bei der Bildschirmaufnahme.';

  @override
  String get screenLockFailed =>
      'Automatische Bildschirmsperre fehlgeschlagen. Prüfen Sie die Bedienungshilfen für Osmium.';

  @override
  String get screenLocked => 'Bildschirm gesperrt';

  @override
  String get screenRecording => 'Bildschirmaufnahme';

  @override
  String get screenRecordingPermissionHint =>
      'Erlauben Sie Osmium in den Systemeinstellungen zuerst die Bildschirmaufnahme.';

  @override
  String get screenRecordingSettingsHint =>
      'Diese Kopie von Osmium darf den Bildschirm noch nicht aufnehmen. Ist „Bildschirm- & Systemaudioaufnahme“ bereits aktiviert, beenden Sie die App vollständig und starten Sie sie neu oder öffnen Sie die Hilfe zu Berechtigungen.';

  @override
  String get screenSharing => 'Bildschirmfreigabe';

  @override
  String get screenSharingCancelled =>
      'Freigabe abgebrochen. Klicken Sie auf „Remoteverbindung erlauben“, um sie erneut anzufordern.';

  @override
  String get screenSharingFailed =>
      'Bildschirmfreigabe nicht möglich. Prüfen Sie Monitoranschluss und Berechtigungen für Bildschirmaufnahme und Bedienungshilfen.';

  @override
  String get screenSharingStopped =>
      'Bildschirmfreigabe unterbrochen. Prüfen Sie die Berechtigungen oder aktivieren Sie „Fernsteuerung zulassen“ erneut.';

  @override
  String screenSharingWith(Object controller) {
    return 'Bildschirmfreigabe aktiv - $controller';
  }

  @override
  String get secureAccountHint =>
      'Verknüpfen Sie unter „Mein Bereich“ eine E-Mail-Adresse und legen Sie ein Passwort fest, um Geräte aus der Ferne ein- und auszuschalten.';

  @override
  String get securityCheckCancelled => 'Bot-Prüfung abgebrochen';

  @override
  String get securityVerification => 'Sicherheitsprüfung';

  @override
  String get selectPc => 'Computer auswählen';

  @override
  String get sendClipboard => 'Zwischenablage senden';

  @override
  String get sendCodeAndContinue => 'Code anfordern und fortfahren';

  @override
  String get sendFile => 'Dateien senden';

  @override
  String get sendInvite => 'Einladung senden';

  @override
  String get sent => 'Gesendet';

  @override
  String get sentToRemoteClipboard => 'An Remotezwischenablage gesendet';

  @override
  String get serverUnreachableTitle => 'Server nicht erreichbar';

  @override
  String get serviceTemporarilyUnavailable =>
      'Dienst derzeit nicht verfügbar. Versuchen Sie es später erneut.';

  @override
  String get sessionAccount => 'Anmeldung und Konto';

  @override
  String get sessionActionsPaused =>
      'Dieser Computer wird ferngesteuert. Ausgehende Fernsteuerung pausiert.';

  @override
  String sessionConnected(Object device) {
    return 'Verbunden - $device';
  }

  @override
  String get sessionEncryptionMismatch =>
      'Unterschiedliche Verschlüsselungseinstellungen. Aktivieren oder deaktivieren Sie die Verschlüsselung auf Host und Client.';

  @override
  String get sessionEnded => 'Sitzung beendet';

  @override
  String get sessionExpiredPleaseSignInAgain =>
      'Anmeldung nicht mehr gültig. Melden Sie sich erneut an.';

  @override
  String get sessionExpiredPleaseTryAgain =>
      'Bestätigung abgelaufen. Versuchen Sie es erneut.';

  @override
  String get sessionLoadFailed =>
      'Verbindungsdaten im Fernsteuerungsfenster nicht verfügbar. Schließen Sie es und verbinden Sie sich erneut.';

  @override
  String get sessionNoLongerActive =>
      'Die Fernsteuerung ist beendet oder das steuernde Konto hat gewechselt. Prüfen Sie die aktuelle Sitzung.';

  @override
  String get sessionResponseTimeout =>
      'Kein Ergebnis erhalten. Prüfen Sie den aktuellen Sitzungsstatus.';

  @override
  String get sessionStartUnavailable =>
      'Von diesem Computer aus ist derzeit keine Fernsteuerung möglich.';

  @override
  String get sessionWindowAlreadyOpen =>
      'Fernsteuerungsfenster für dieses Gerät bereits geöffnet';

  @override
  String get setEmail => 'E-Mail-Adresse einrichten';

  @override
  String get setPassword => 'Passwort festlegen';

  @override
  String get setRecoveryEmail => 'Wiederherstellungsadresse einrichten';

  @override
  String get setUpTwoStepVerification =>
      'Bestätigung in zwei Schritten einrichten';

  @override
  String get settings => 'Einstellungen';

  @override
  String shareDeviceCredentials(Object deviceId, Object accessCode) {
    return 'Osmium-Geräte-ID: $deviceId | Fernsteuerungscode: $accessCode';
  }

  @override
  String get sharedFoldersHint =>
      'Geräte desselben Kontos können im Rahmen der Systemberechtigungen Dateien durchsuchen, hoch- und herunterladen. Bei manueller Aktivierung ist die Übertragung auch ohne Fernsteuerung möglich. Das Ausschalten trennt bestehende separate Dateiverbindungen und blockiert neue.';

  @override
  String sharedLayoutDescription(Object layout) {
    return 'Das Tastenlayout „$layout“ wurde mit Ihnen geteilt.';
  }

  @override
  String get sharingThisPc => 'Dieser Computer wird ferngesteuert';

  @override
  String get showCode => 'Bestätigungscode anzeigen';

  @override
  String get showMenuBarIcon => 'Symbol in der Menüleiste anzeigen';

  @override
  String get showNotificationOnConnection =>
      'Bei Verbindung Systembenachrichtigung anzeigen';

  @override
  String get showPerformanceHudByDefault =>
      'Leistungsanzeige standardmäßig einblenden';

  @override
  String get showPerformanceStats => 'Leistungsstatistik anzeigen';

  @override
  String get showSameAccountDevicesInSidebar =>
      'Geräte desselben Kontos in der Seitenleiste anzeigen';

  @override
  String showSidebarItem(Object item) {
    return '$item in der Seitenleiste anzeigen';
  }

  @override
  String get showThisDeviceInSidebar =>
      'Dieses Gerät in der Seitenleiste anzeigen';

  @override
  String get shutDown => 'Herunterfahren';

  @override
  String get shutDownLabel => 'Aus der Ferne herunterfahren';

  @override
  String shutdownCommandSent(Object device, Object seconds) {
    return 'Befehl zum Herunterfahren an „$device“ gesendet. Der Computer fährt in etwa $seconds s herunter.';
  }

  @override
  String get sidebar => 'In Seitenleiste anzeigen';

  @override
  String get signIn => 'Zur Anmeldung';

  @override
  String get signInCancelled => 'Diese QR-Code-Anmeldung wurde abgebrochen.';

  @override
  String get signInFailed => 'Anmeldung fehlgeschlagen';

  @override
  String get signInLabel => 'Mit bestehendem Konto anmelden';

  @override
  String get signInMethodAlreadyLinked =>
      'Dieses Konto ist bereits mit der Plattform verknüpft.';

  @override
  String get signInMethodUnavailable =>
      'Anmeldemethode derzeit nicht verfügbar. Versuchen Sie es später erneut oder melden Sie sich per E-Mail an.';

  @override
  String get signInNow => 'Jetzt anmelden';

  @override
  String get signInRequired => 'Melden Sie sich zuerst bei Ihrem Konto an.';

  @override
  String get signInToInitiateRemoteControl =>
      'Melden Sie sich an, bevor Sie die Fernsteuerung starten.';

  @override
  String get signInToTheSameAccountToEnable =>
      'Melden Sie sich vor der Dateiübertragung mit demselben Konto an.';

  @override
  String get signInToTheSameAccountToUse =>
      'Melden Sie sich mit demselben Konto an, um drahtlose Zusatzmonitore zu verwenden.';

  @override
  String get signInToUseWirelessDisplays =>
      'Melden Sie sich an, um drahtlose Zusatzmonitore zu verwenden.';

  @override
  String get signInToYourOsmiumAccountFirst =>
      'Melden Sie sich zuerst bei Osmium an.';

  @override
  String get signInWasNotCompletedPleaseTryAgain =>
      'Anmeldeautorisierung nicht abgeschlossen. Versuchen Sie es erneut.';

  @override
  String get signInWithLoginKey => 'Mit Anmeldeschlüssel anmelden';

  @override
  String get signInWithTheSameAccountOnMobile =>
      'Öffnen Sie innerhalb von 30 Tagen mit demselben Konto in der Mobil-App „Mein Bereich - Tastenwerkstatt - Posteingang“ oder unter Windows „Tastenlayouts - Layouts verwalten - Posteingang“. Prüfen Sie die Tasten und wählen Sie „Annahme bestätigen“.';

  @override
  String get signOut => 'Abmelden';

  @override
  String get signOutLabel => 'Gerät abmelden';

  @override
  String get signOutOfThisAccount => 'Vom aktuellen Konto abmelden?';

  @override
  String signOutPrompt(Object account) {
    return 'Von „$account“ abmelden?';
  }

  @override
  String get signalingDisconnectedPleaseTryAgain =>
      'Serververbindung getrennt. Versuchen Sie es erneut.';

  @override
  String get signalingIsnTAvailableTryAgainShortly =>
      'Server vorübergehend nicht erreichbar. Versuchen Sie es später erneut.';

  @override
  String get signalingServer => 'Signalisierungsserver';

  @override
  String get signalingServerDisconnected => 'Nicht mit dem Server verbunden';

  @override
  String get signalingUnavailable =>
      'Server nicht erreichbar. Prüfen Sie Ihr Netzwerk und versuchen Sie es erneut.';

  @override
  String get signalingUnavailableTryAgain =>
      'Server nicht erreichbar. Versuchen Sie es erneut.';

  @override
  String get signedInAccountDevices => 'Mit demselben Konto angemeldete Geräte';

  @override
  String get signingIn => 'Anmeldung läuft…';

  @override
  String get softwareEncoding => 'Softwarecodierung';

  @override
  String get softwareUpdate => 'Softwareupdate';

  @override
  String get sourceFileChanged => 'Quelldatei geändert';

  @override
  String get sourceFileChangedRefreshAndTryAgain =>
      'Quelldatei geändert. Aktualisieren Sie die Ansicht und versuchen Sie es erneut.';

  @override
  String get standaloneFileTransfer => 'Separate Dateiübertragung';

  @override
  String get standaloneTransfersRequireTheSameAccount =>
      'Separate Dateiübertragung nur für Geräte desselben Kontos';

  @override
  String get standardMode => 'Standard';

  @override
  String startFolder(Object path) {
    return 'Startordner: $path';
  }

  @override
  String get startRemoteAssist => 'Fernunterstützung starten';

  @override
  String get startRemoteControl => 'Fernsteuerung starten';

  @override
  String get startViewing => 'Ansicht starten';

  @override
  String get startingHardwareLowLatencyDecoding =>
      'Hardwaredecodierung mit geringer Latenz wird gestartet';

  @override
  String get startingVideoDecoder => 'Videodecodierung wird gestartet';

  @override
  String stepProgress(Object current, Object total) {
    return 'Schritt $current von $total';
  }

  @override
  String get streamAuthenticationFailed =>
      'Streamauthentifizierung fehlgeschlagen';

  @override
  String streamStats(Object lossPercent, Object decodeMillis) {
    return 'Paketverlust $lossPercent %  -  Decodierung $decodeMillis ms';
  }

  @override
  String get streamSystemAudio => 'Systemton übertragen';

  @override
  String get streamWindowMode => 'Fenstermodus beim Streaming';

  @override
  String get stunPort => 'STUN-Port';

  @override
  String get swapABAndXYFaceButtons => 'Gamepad-Tasten A/B und X/Y vertauschen';

  @override
  String get smartMouseMode => 'Intelligente Maussteuerung';

  @override
  String get swapMouseButtons => 'Linke und rechte Maustaste vertauschen';

  @override
  String switchingDisplay(Object display) {
    return 'Wechsel zu Monitor $display';
  }

  @override
  String get syncThisClipboard =>
      'Synchronisierung der lokalen Zwischenablage zulassen';

  @override
  String get syncingClipboard => 'Zwischenablage wird synchronisiert';

  @override
  String get systemScreenPickerHint =>
      'Wählen Sie im Systemdialog den freizugebenden Bildschirm aus.';

  @override
  String get systemService => 'Systemdienst für unbeaufsichtigten Zugriff';

  @override
  String get systemServiceActionFailed =>
      'Systemdienst konnte nicht aktualisiert werden';

  @override
  String get systemServiceActive => 'Installiert';

  @override
  String get systemServiceCredentialHint =>
      'Melden Sie sich an oder aktivieren Sie einen festen Sicherheitscode für Verbindungen vor der Systemanmeldung.';

  @override
  String get systemServiceDescription =>
      'Nach dem Start oder Abmelden läuft Osmium im Hintergrund und ermöglicht den Fernzugriff auf das macOS-Anmeldefenster. Bei aktiviertem FileVault muss das Laufwerk zuerst entsperrt werden.';

  @override
  String get systemServiceInactive => 'Nicht installiert';

  @override
  String get systemServiceInstall => 'Installieren';

  @override
  String get systemServiceInstalledToast => 'Systemdienst installiert';

  @override
  String get systemServiceMoveToApplications =>
      'Verschieben Sie Osmium zuerst in den Ordner „Programme“.';

  @override
  String get systemServiceNeedsRepair => 'Reparatur erforderlich';

  @override
  String get systemServiceNeedsRepairHint =>
      'Dienstpfad stimmt nicht mit der aktuellen App überein. Reparatur erforderlich.';

  @override
  String get systemServiceReinstall => 'Neu installieren';

  @override
  String get systemServiceRepair => 'Reparieren';

  @override
  String get systemServiceUninstall => 'Deinstallieren';

  @override
  String get systemServiceUninstallMessage =>
      'Nach der Deinstallation ist vor der macOS-Anmeldung kein Fernzugriff auf diesen Mac mehr möglich.';

  @override
  String get systemServiceUninstallTitle => 'Systemdienst deinstallieren?';

  @override
  String get systemServiceUninstalledToast => 'Systemdienst deinstalliert';

  @override
  String get systemSettings => 'Systemeinstellungen';

  @override
  String get targetAddress => 'Zieladresse';

  @override
  String get targetAlreadyControlled =>
      'Das Zielgerät wird von einem anderen Gerät ferngesteuert.';

  @override
  String get targetComputerDoesNotBelongToYourAccount =>
      'Kein Zugriff. Das Zielgerät gehört nicht zu diesem Konto.';

  @override
  String get targetComputerIsCurrentlyOffline =>
      'Zielcomputer offline. Das Programm kann nicht geprüft oder gestartet werden.';

  @override
  String get targetConnectionTimeout =>
      'Zeitüberschreitung beim Verbinden. Prüfen Sie, ob das Zielgerät online ist.';

  @override
  String get targetDeviceHasDisabledRemoteControl =>
      'Die Fernsteuerung ist auf dem Zielgerät deaktiviert.';

  @override
  String get targetOffline => 'Zielgerät offline';

  @override
  String get targetPort => 'Zielport';

  @override
  String get targetSessionBusy =>
      'Auf dem Zielcomputer läuft eine andere Remotesitzung. Versuchen Sie es später erneut.';

  @override
  String get taskManager => 'Task-Manager';

  @override
  String get temporaryCode => 'Direktzugriff mit temporärem Code';

  @override
  String get temporaryCodeRefreshPolicy => 'Temporären Code erneuern';

  @override
  String terminalAccessPrompt(Object device) {
    return 'Gerät $device möchte auf diesem Computer ein Terminal öffnen. Wenn Sie zustimmen, kann die Gegenstelle Befehle mit den Rechten des lokalen Benutzers ausführen.';
  }

  @override
  String get theAccountIsLockedUnlockItFirst =>
      'Konto gesperrt. Entsperren Sie es zuerst.';

  @override
  String get theCodeExpiredRequestANewOne =>
      'Code abgelaufen. Fordern Sie einen neuen an.';

  @override
  String get theDeviceDidNotAcceptTheFileChannel =>
      'Zielgerät hat den Dateikanal nicht angenommen';

  @override
  String get theDeviceIsBusyWithAnotherFile =>
      'Zielgerät verarbeitet andere Dateien';

  @override
  String get theHostDeclinedTheConnection =>
      'Zielhost hat die Verbindung abgelehnt';

  @override
  String get theHostRefusedTheTransfer => 'Host hat den Empfang abgelehnt';

  @override
  String get theMailServerTimedOutTryAgainLater =>
      'Mailserver hat nicht rechtzeitig geantwortet. Versuchen Sie es später erneut.';

  @override
  String get theOtherSideDeclinedThisConnection =>
      'Die Gegenstelle hat die Verbindung abgelehnt.';

  @override
  String get theQrCodeChangedPleaseScanAgain =>
      'Status des QR-Codes geändert. Scannen Sie erneut.';

  @override
  String get theRemoteDeviceDeclinedThisMapping =>
      'Der Host hat diese Weiterleitung abgelehnt.';

  @override
  String get theTargetDeviceDidNotAuthorizeThisAction =>
      'Zielgerät hat diesen Vorgang nicht genehmigt';

  @override
  String get theTargetDeviceIsCurrentlyOffline =>
      'Das Zielgerät ist derzeit offline.';

  @override
  String get themeColorReset => 'Standard wiederherstellen';

  @override
  String get thirdPartySignInAccounts => 'Verknüpfte Drittanbieterkonten';

  @override
  String get thirdPartySignInIsTemporarilyUnavailable =>
      'Anmeldeoptionen von Drittanbietern derzeit nicht verfügbar';

  @override
  String get thisActionCannotBeUndone =>
      'Diese Aktion lässt sich nicht rückgängig machen.';

  @override
  String get thisAppIsLocatedOnTheCurrentComputer =>
      'Dieses Programm liegt auf diesem Computer. Eine Fernsteuerung des eigenen Computers ist nicht möglich. Starten Sie es lokal oder klicken Sie auf dieses Symbol auf einem Smartphone oder anderen Computer desselben Kontos.';

  @override
  String get thisDevice => 'Dieses Gerät';

  @override
  String get thisDeviceCannotHandleTheFilePath =>
      'Das Zielgerät kann diesen Dateipfad nicht verarbeiten.';

  @override
  String thisDeviceDetails(Object name, Object deviceId) {
    return '$name - $deviceId - Lokal';
  }

  @override
  String get thisDeviceDoesNotSupportWirelessDisplays =>
      'Zielgerät unterstützt keine drahtlosen Zusatzmonitore';

  @override
  String get thisDeviceHasNoMappings =>
      'Für dieses Gerät sind noch keine Portweiterleitungen eingerichtet.';

  @override
  String thisDeviceLabel(Object device) {
    return '$device (lokal)';
  }

  @override
  String get thisEmailAddressIsAlreadyRegistered =>
      'Diese E-Mail-Adresse ist bereits registriert.';

  @override
  String get thisEmailIsAlreadyInUse =>
      'Diese E-Mail-Adresse wird bereits verwendet.';

  @override
  String get thisPcRemotePower =>
      'Diesen Computer aus der Ferne ein- und ausschalten';

  @override
  String get thisServerDoesnTAcceptSignUpsYet =>
      'Registrierung auf diesem Server derzeit geschlossen';

  @override
  String get thisServerHasnTConfiguredEmailDeliveryYet =>
      'E-Mail-Versand für Bestätigungscodes auf dem Server nicht eingerichtet';

  @override
  String get thisSignInRequestWasCancelled => 'Anmeldeanfrage abgebrochen';

  @override
  String timeoutCountdown(Object seconds) {
    return 'Noch $seconds s bis zur Zeitüberschreitung';
  }

  @override
  String get todaysRegistrationLimitHasBeenReached =>
      'Das tägliche Registrierungslimit ist erreicht.';

  @override
  String get toggleConfirmationPrompt =>
      'Bestätigungsdialog für Verbindungen ein- oder ausschalten';

  @override
  String get tooManyAttemptsTryAgainLater =>
      'Zu viele Versuche. Versuchen Sie es später erneut.';

  @override
  String get tooManyIncorrectAttemptsTryAgainLater =>
      'E-Mail-Adresse zu oft falsch eingegeben. Versuchen Sie es später erneut.';

  @override
  String get tooManyIncorrectCodesRequestANewOne =>
      'Zu viele falsche Eingaben. Fordern Sie einen neuen Code an.';

  @override
  String get tooManyItemsInFolder => 'Ordner enthält zu viele Elemente';

  @override
  String get tooManyRequestsPleaseTryAgainShortly =>
      'Zu viele Anfragen. Versuchen Sie es später erneut.';

  @override
  String get tools => 'Tools';

  @override
  String get transferFailed => 'Übertragung fehlgeschlagen';

  @override
  String get transferTimedOut => 'Zeitüberschreitung bei der Übertragung';

  @override
  String get transferringClipboardFiles =>
      'Dateien aus der Zwischenablage werden übertragen';

  @override
  String get turnOffEndToEndEncryption =>
      'Ende-zu-Ende-Verschlüsselung ausschalten?';

  @override
  String get turnOffMicrophone => 'Mikrofon ausschalten';

  @override
  String get turnOffTwoStepVerification =>
      'Bestätigung in zwei Schritten deaktivieren?';

  @override
  String get twoFactorAuthentication2Fa =>
      'Bestätigung in zwei Schritten (2FA)';

  @override
  String get unableToOpenTheDownloadLink =>
      'Downloadlink konnte nicht geöffnet werden';

  @override
  String get unexpectedVerificationDomain =>
      'Ungültige Domain der Prüfadresse. Anfrage abgelehnt.';

  @override
  String get unknown => 'Unbekannt';

  @override
  String get unknownLocation => 'Unbekannter Standort';

  @override
  String get unlink => 'Verknüpfung aufheben';

  @override
  String unlinkAccountPrompt(Object provider) {
    return 'Verknüpfung mit $provider aufheben?';
  }

  @override
  String get unlock => 'Entsperren';

  @override
  String get unlockAccount => 'Konto entsperren';

  @override
  String get unlockUltraBitrate => 'Sehr hohe Bitraten freigeben';

  @override
  String get unmute => 'Ton einschalten';

  @override
  String get unsafeDestinationVolume =>
      'Ziellaufwerk unterstützt kein sicheres Speichern. Wählen Sie ein anderes Laufwerk.';

  @override
  String get unsafeFileDestination =>
      'Lokales Laufwerk unterstützt kein sicheres Speichern. Wählen Sie ein anderes Laufwerk.';

  @override
  String get unsupportedEncoderConfig =>
      'Der Host unterstützt die aktuellen Codierungseinstellungen nicht.';

  @override
  String get unsupportedSignInMethod => 'Anmeldemethode nicht unterstützt';

  @override
  String get up => 'Eine Ebene nach oben';

  @override
  String get upToDate => 'Bereits auf dem neuesten Stand';

  @override
  String get update => 'Aktualisieren';

  @override
  String get upload => 'Hochladen';

  @override
  String get uploadComplete => 'Upload abgeschlossen';

  @override
  String get uploadIncomplete => 'Upload unvollständig';

  @override
  String get useAsExtendedDisplay => 'Als Zusatzmonitor verwenden';

  @override
  String get useEvenDimensionsSuchAs19201080 =>
      'Geben Sie eine gültige Auflösung mit geraden Werten ein, z. B. 1920×1080.';

  @override
  String get username => 'Benutzername';

  @override
  String get verification => 'E-Mail-Bestätigung';

  @override
  String verificationCodeSentTo(Object email) {
    return 'Geben Sie den sechsstelligen Code für $email ein.';
  }

  @override
  String get verificationEmailFailed =>
      'E-Mail mit dem Code konnte nicht gesendet werden. Versuchen Sie es später erneut.';

  @override
  String get mailRejected =>
      'Der Posteingangsserver hat die E-Mail abgewiesen. Prüfen Sie die Adresse oder wählen Sie eine andere Bestätigungsmethode.';

  @override
  String get errorCodeReference => 'Fehlercodeverzeichnis';

  @override
  String get errorCodeReferenceOpen => 'Verzeichnis anzeigen';

  @override
  String get errorCodeReferenceUnavailable =>
      'Lokales Fehlercodeverzeichnis konnte nicht gelesen werden.';

  @override
  String get verificationExpired => 'Bestätigung abgelaufen';

  @override
  String get verificationExpiredPleaseTryAgain =>
      'Bestätigung nicht mehr gültig. Versuchen Sie es erneut.';

  @override
  String get verificationFailed => 'Bestätigung fehlgeschlagen';

  @override
  String get verificationLabel => 'Bestätigungsmethode:';

  @override
  String get verificationRateLimit =>
      'Zu viele Codes angefordert. Versuchen Sie es später erneut.';

  @override
  String get verifySignIn => 'Bestätigen und anmelden';

  @override
  String get verifyingTheSecurityKey => 'Sicherheitsschlüssel wird geprüft';

  @override
  String get version => 'Softwareversion';

  @override
  String get video => 'Bild';

  @override
  String get videoBitrate => 'Video-Bitrate';

  @override
  String get videoChangesHint =>
      'Bildqualität, Bildrate und Codierung lassen sich für die nächste Verbindung anpassen. Zugriffsrechte und Sicherheitseinstellungen können erst nach dem Trennen geändert werden.';

  @override
  String get videoCodec => 'Videocodec';

  @override
  String get viewBack => 'View - Ansichtstaste';

  @override
  String get viewOnly => 'Nur ansehen';

  @override
  String get viewOnlyLabel => 'Nur ansehen';

  @override
  String get viewOnlyMode => 'Zuschauermodus';

  @override
  String get viewOnlyReconnectForInput =>
      'Nur ansehen (für Eingaben neu verbinden)';

  @override
  String get viewRequest => 'Anfrage zur Bildschirmansicht erhalten';

  @override
  String get viewThisScreen => 'Bildschirm dieses Computers ansehen';

  @override
  String get virtualAudioAttachFailed =>
      'Virtuelles Audiogerät konnte auf dem Host nicht eingebunden werden. Versuchen Sie es erneut.';

  @override
  String get virtualDisplayCreationFailed =>
      'Host konnte den virtuellen Zusatzmonitor nicht erstellen. Versuchen Sie es erneut.';

  @override
  String virtualDisplayDetails(
    Object width,
    Object height,
    Object refreshRate,
    Object index,
    Object suffix,
  ) {
    return '$width × $height - $refreshRate Hz - Virtueller Bildschirm #$index$suffix';
  }

  @override
  String get virtualDisplayRequirements =>
      'Auf dem Host fehlt der Treiber für virtuelle Zusatzmonitore oder die Berechtigung zur Bildschirmaufnahme.';

  @override
  String get virtualDisplaysRequireMacos123OrLater =>
      'Diese macOS-Version unterstützt keine virtuellen Zusatzmonitore (macOS 12.3 oder neuer erforderlich).';

  @override
  String get visualControllerMapperLiveTester =>
      'Grafische Tastenbelegung und Live-Test';

  @override
  String waitSeconds(Object seconds) {
    return '$seconds s warten';
  }

  @override
  String get waitingForBrowserAuthorization =>
      'Warten auf Autorisierung im Browser';

  @override
  String get waitingForRelayPeer => 'Warten auf die Gegenstelle am Relay';

  @override
  String get waitingForSystemPermission => 'Warten auf Systemfreigabe…';

  @override
  String get waitingForTheOtherDeviceToPaste =>
      'Warten, bis die Gegenstelle die Dateien einfügt';

  @override
  String wakeAlreadyOnline(Object device) {
    return '„$device“ ist bereits online und muss nicht aufgeweckt werden.';
  }

  @override
  String get wakeOnLanRequirements =>
      'Zum Aufwecken über das Netzwerk benötigen Sie Ethernet. Aktivieren Sie in den macOS-Systemeinstellungen „Ruhezustand bei Netzwerkzugriff beenden“.';

  @override
  String get wakeUpWol => 'Aus der Ferne einschalten';

  @override
  String wakeViaLan(Object device) {
    return 'Wecksignal über das lokale Netzwerk an „$device“ gesendet. In einem anderen WLAN oder LAN muss dort ein Computer desselben Kontos online sein, um das Signal weiterzuleiten.';
  }

  @override
  String wakeViaPeers(Object device, Object count) {
    return 'Wecksignal über das lokale Netzwerk und $count verbundene Geräte an „$device“ gesendet. Warten Sie 15 bis 60 Sekunden.';
  }

  @override
  String get waylandPortalHint =>
      'Wayland-Bildschirmfreigabe konnte nicht gestartet werden. Prüfen Sie das Fernsteuerungsportal Ihres Desktops und versuchen Sie es erneut.';

  @override
  String get dismissForSession => 'Für diese Sitzung nicht mehr anzeigen';

  @override
  String get showNetworkQualityWarnings =>
      'Warnungen zur Netzwerkqualität anzeigen';

  @override
  String get weakNetworkNotice =>
      'Netzwerk instabil. Bild und Eingaben können verzögert sein.';

  @override
  String get wechat => ' - WeChat';

  @override
  String get wechatLabel => 'WeChat';

  @override
  String get window => 'Fenster';

  @override
  String windowsFrameRateLimit(Object requested, Object limit) {
    return 'Die eingestellte Streaming-Bildrate von $requested FPS überschreitet die Obergrenze des Windows-Hosts von $limit FPS.';
  }

  @override
  String get wirelessDisplayEligibility =>
      'Nur Smartphones, Tablets und macOS-Geräte desselben Kontos können als drahtlose Zusatzmonitore dienen.';

  @override
  String get wirelessDisplayInvitation =>
      'Einladung als drahtloser Zusatzmonitor erhalten';

  @override
  String wirelessDisplayInvite(Object device, Object deviceId) {
    return 'Das Gerät „$device“ ($deviceId) desselben Kontos möchte diesen Mac als drahtlosen Zusatzmonitor verwenden.\n\nDer erweiterte Schreibtisch des Geräts wird im Vollbildmodus oder in einem Fenster angezeigt. Zulassen?';
  }

  @override
  String wirelessDisplayLimit(Object limit) {
    return 'Limit von $limit drahtlosen Zusatzmonitoren erreicht';
  }

  @override
  String get wirelessDisplayLimitHint =>
      'Smartphones oder Tablets desselben Kontos als drahtlose Zusatzmonitore verwenden (max. 8)';

  @override
  String get wirelessExtendedDisplayConnected =>
      'Drahtloser Zusatzmonitor verbunden';

  @override
  String get wirelessExtendedDisplays => 'Drahtloser Zusatzmonitor';

  @override
  String get working => 'Wird verarbeitet…';

  @override
  String get youAcceptedThisLayout => 'Sie haben dieses Layout angenommen.';

  @override
  String get youCanTStartARemoteSessionOnThisDevice =>
      'Dieses Gerät kann nicht von sich selbst aus ferngesteuert werden.';

  @override
  String get yourSignInCredentialsExpired => 'Anmeldedaten nicht mehr gültig';

  @override
  String get hostDisplaySettings => 'Windows-Anzeigeeinstellungen des Hosts';

  @override
  String get hostDisplayScale => 'Systemskalierung';

  @override
  String get hostDisplayRefreshRate => 'Bildwiederholrate des Monitors';

  @override
  String get hostDisplayOrientation => 'Bildschirmausrichtung des Hosts';

  @override
  String get hostDisplayHdr => 'System-HDR';

  @override
  String get hostDisplayUpdated =>
      'Anzeigeeinstellungen des Hosts aktualisiert';

  @override
  String get hostDisplayFailed =>
      'Anzeigeeinstellungen des Hosts konnten nicht geändert werden';

  @override
  String get rotateDefault => 'Standardausrichtung';

  @override
  String get rotateClockwise => '90° im Uhrzeigersinn';

  @override
  String get rotateHalfTurn => 'Um 180° drehen';

  @override
  String get rotateCounterclockwise => '90° gegen den Uhrzeigersinn';

  @override
  String get sessionVirtualDisplay => 'Virtueller Bildschirm';

  @override
  String get createVirtualDisplay => 'Virtuellen Bildschirm erstellen';

  @override
  String get configureVirtualDisplay => 'Virtuellen Bildschirm anpassen';

  @override
  String get removeVirtualDisplay => 'Virtuellen Bildschirm ausschalten';

  @override
  String get virtualDisplayWidth => 'Breite (Pixel)';

  @override
  String get virtualDisplayHeight => 'Höhe (Pixel)';

  @override
  String get virtualDisplayRefresh => 'Bildwiederholrate (Hz)';

  @override
  String get virtualDisplayLimits =>
      'Bis zu 3840×2160 und 240 Hz. Die tatsächliche Streamingqualität hängt von Hostleistung und Verbindung ab.';

  @override
  String get virtualDisplayAdjustHint =>
      'Beim Anpassen wird der virtuelle Bildschirm neu verbunden. Windows kann geöffnete Apps auf andere Bildschirme verschieben.';

  @override
  String get virtualDisplayInvalidMode =>
      'Breite und Höhe müssen gerade Zahlen ab 320 Pixeln sein. Die lange Seite darf höchstens 3840, die kurze höchstens 2160 Pixel haben. Geben Sie für die Bildwiederholrate eine ganze Zahl von 30 bis 240 Hz ein.';

  @override
  String get virtualDisplayDriverRequired =>
      'Installieren Sie in den Einstellungen des Windows-Hosts den Treiber für virtuelle Zusatzmonitore und versuchen Sie es erneut.';

  @override
  String get virtualDisplayApplying =>
      'Virtueller Bildschirm wird eingerichtet…';

  @override
  String get virtualDisplayRemoving =>
      'Virtueller Bildschirm wird ausgeschaltet…';

  @override
  String virtualDisplayReady(Object width, Object height, Object refreshRate) {
    return 'Virtueller Bildschirm bereit, $width×$height, $refreshRate Hz';
  }

  @override
  String get virtualDisplayRemoved => 'Virtueller Bildschirm ausgeschaltet';

  @override
  String get virtualDisplayFailed =>
      'Der Host konnte die Änderungen am virtuellen Bildschirm nicht übernehmen.';

  @override
  String get virtualDisplayStreamFailed =>
      'Stream des virtuellen Bildschirms konnte nicht gestartet werden. Es wurde zu einem anderen Monitor gewechselt.';

  @override
  String get virtualDisplayRestricted =>
      'Der virtuelle Bildschirm lässt sich nur bedienen, wenn beide Geräte mit demselben Konto angemeldet sind und der Windows-Host entsperrt ist.';

  @override
  String get virtualDisplayTimedOut =>
      'Der Host hat die Änderungen am virtuellen Bildschirm noch nicht bestätigt. Prüfen Sie die Monitorliste und versuchen Sie es erneut.';

  @override
  String get mainBackground => 'Hintergrundbild des Hauptfensters';

  @override
  String get chooseBackground => 'Bild auswählen';

  @override
  String get changeBackground => 'Bild ändern';

  @override
  String get backgroundFile => 'Lokales Bild auswählen';

  @override
  String get backgroundUrl => 'Bildlink verwenden';

  @override
  String get backgroundUrlHint =>
      'Direkten Bildlink mit https:// oder http:// eingeben';

  @override
  String get backgroundRemove => 'Entfernen';

  @override
  String get backgroundError =>
      'Hintergrundbild konnte nicht geladen werden. Prüfen Sie das Bild oder den Link. Die Datei darf höchstens 64 MB groß sein.';

  @override
  String get backgroundDeleteError =>
      'Kopie des Hintergrundbilds konnte nicht gelöscht werden. Prüfen Sie die Dateiberechtigungen und versuchen Sie es erneut.';

  @override
  String get backgroundAccent =>
      'Farbe automatisch aus dem Hintergrundbild übernehmen';

  @override
  String get backgroundAccentNeutral =>
      'Keine dominante Farbe gefunden. Die bisherige Akzentfarbe bleibt erhalten.';

  @override
  String get accentColor => 'Akzentfarbe';

  @override
  String get accentReset => 'Standard wiederherstellen';

  @override
  String get accentPresets => 'Vordefinierte Farben';

  @override
  String get accentHex => 'Hexadezimaler Farbwert';

  @override
  String get shellAssistance => 'Shell-Unterstützung';

  @override
  String shellWindowTitle(Object device) {
    return 'Remoteshell - $device';
  }

  @override
  String get shellWaitingForApproval =>
      'Warten auf Bestätigung der Shell-Anfrage durch den Host…';

  @override
  String shellConnected(Object device) {
    return 'Remote - $device';
  }

  @override
  String get shellDisconnected => 'Verbindung zur Remoteshell getrennt';

  @override
  String get shellConnectionFailed =>
      'Remoteshell konnte nicht geöffnet werden';

  @override
  String get shellTerminalLabel => 'Remoteterminal';

  @override
  String get shellErrorSessionEnded => 'Remotesitzung beendet';

  @override
  String get shellErrorUnavailable =>
      'Shell-Unterstützung auf der Gegenstelle oder Übertragungskanal nicht verfügbar';

  @override
  String get shellErrorDenied => 'Host hat die Shell-Unterstützung abgelehnt';

  @override
  String get shellErrorBusy =>
      'Host kann derzeit keine Shell-Unterstützung annehmen';

  @override
  String get shellErrorApprovalTimeout =>
      'Zeit für die Bestätigung durch den Host abgelaufen';

  @override
  String get shellCredentials => 'Shell-Zugangsdaten';

  @override
  String get shellManageCredentials => 'Verwalten';

  @override
  String get shellDeleteSelectedCredential => 'Ausgewählten Eintrag löschen';

  @override
  String get shellSelectedCredentialDeleted => 'Ausgewählter Eintrag gelöscht';

  @override
  String get shellCredentialDeleteFailed => 'Löschen fehlgeschlagen';

  @override
  String get shellCloudCredential => 'Cloud';

  @override
  String get shellLocalCredential => 'Lokal';

  @override
  String get shellCloudLoadFailed =>
      'Cloud-Einträge konnten nicht geladen werden';

  @override
  String get shellNoCredentials => 'Keine Einträge vorhanden';

  @override
  String get actionClose => 'Schließen';

  @override
  String get layoutsTitle => 'Tastenlayouts';

  @override
  String get layoutsManage => 'Layouts verwalten';

  @override
  String get layoutsMy => 'Meine Layouts';

  @override
  String get layoutsInbox => 'Posteingang';

  @override
  String get layoutsMarket => 'Layout-Store';

  @override
  String get layoutsMine => 'Veröffentlichungsverlauf';

  @override
  String get layoutsGame => 'Spiel suchen';

  @override
  String get layoutsAllGames => 'Alle Spiele';

  @override
  String get layoutsSearch => 'Nach Name oder ID suchen';

  @override
  String get layoutsSearchButton => 'Suchen';

  @override
  String get layoutsName => 'Layoutname';

  @override
  String get layoutsSelectButton => 'Taste auswählen';

  @override
  String layoutsButtonChoice(Object index, Object label) {
    return '$index - $label';
  }

  @override
  String get layoutsButtonName => 'Tastenname';

  @override
  String get layoutsButtonNameInvalid =>
      'Der Tastenname muss 1 bis 32 Zeichen lang sein.';

  @override
  String get layoutsButtonTextRejected =>
      'Tastenbeschriftung abgelehnt. Ändern Sie den Text und versuchen Sie es erneut.';

  @override
  String get layoutsBack => 'Zurück zur Liste';

  @override
  String get layoutsDelete => 'Layout löschen';

  @override
  String get layoutsDeletePrompt => 'Dieses Layout aus Ihrem Konto löschen?';

  @override
  String get layoutsPublished => 'Veröffentlicht';

  @override
  String get layoutsRejected => 'Abgelehnt';

  @override
  String get layoutsIconPending =>
      'Das Symbol wird geprüft. Nach der Freigabe erfolgt die Veröffentlichung automatisch.';

  @override
  String get layoutsIconUnavailable =>
      'Symbolprüfung vorübergehend nicht verfügbar. Reichen Sie das Symbol später erneut ein.';

  @override
  String get layoutsIconUpdateRejected =>
      'Neues Symbol abgelehnt. Das ursprüngliche Layout bleibt erhalten.';

  @override
  String get layoutsDeleteListing => 'Veröffentlichung löschen';

  @override
  String get layoutsDeleteListingPrompt =>
      'Das zur Veröffentlichung eingereichte Layout löschen?';

  @override
  String get layoutsListingDeleted => 'Öffentliches Layout gelöscht.';

  @override
  String get layoutsAccept => 'Annahme bestätigen';

  @override
  String get layoutsAcceptPrompt =>
      'Dieses Tastenlayout annehmen und zu „Meine Layouts“ hinzufügen?';

  @override
  String get layoutsAdd => 'Zu „Meine Layouts“ hinzufügen';

  @override
  String get layoutsImported => 'Zu „Meine Layouts“ hinzugefügt.';

  @override
  String get layoutsEmpty => 'Keine passenden Layouts';

  @override
  String get layoutsConflict =>
      'Das Layout wurde geändert. Aktualisieren Sie die Liste und versuchen Sie es erneut.';

  @override
  String layoutsIdentifier(Object id) {
    return 'Layout-ID - $id';
  }

  @override
  String layoutsEngagement(Object game, Object uses, Object shares) {
    return '$game - Nutzer: $uses - Empfänger: $shares';
  }

  @override
  String zeroOrRange(Object min, Object max) {
    return 'Geben Sie 0 oder einen Wert von $min bis $max ein.';
  }

  @override
  String get lockPinMenu => 'PIN für den Sperrbildschirm…';

  @override
  String get lockPinTitle => 'Windows-PIN zum Entsperren';

  @override
  String get lockPinPausedHint =>
      'Letzte automatische Entsperrung unvollständig. Zum Fortsetzen der automatischen Eingabe speichern Sie die PIN erneut.';

  @override
  String get lockPinSavedHint =>
      'Die Windows-PIN dieses Geräts wurde verschlüsselt gespeichert und wird bei gesperrtem Bildschirm automatisch eingegeben.';

  @override
  String get lockPinEmptyHint =>
      'Nur verschlüsselt im lokalen Schlüsselbund gespeichert. Entsperrt gesperrte Windows-Geräte bei Verbindungen über dasselbe Konto automatisch.';

  @override
  String get lockPinPlaceholder => 'PIN mit 4 bis 127 Ziffern eingeben';

  @override
  String get lockPinInvalid => 'Geben Sie eine PIN aus 4 bis 127 Ziffern ein.';

  @override
  String get lockPinRemoved => 'PIN zum Entsperren dieses Geräts gelöscht';

  @override
  String get lockPinSaved => 'PIN zum Entsperren dieses Geräts gespeichert';

  @override
  String get lockPinKeychainError =>
      'Kein Zugriff auf den lokalen Schlüsselbund zum Speichern der PIN';

  @override
  String get lockPinOpenInputFailed =>
      'Windows-PIN-Feld konnte nicht geöffnet werden. Entsperren Sie das Gerät manuell.';

  @override
  String get lockPinAutofillFailed =>
      'Automatische PIN-Eingabe fehlgeschlagen. Geben Sie die PIN manuell ein.';

  @override
  String get lockPinAutofillPausedNotice =>
      'Letzte automatische Entsperrung unvollständig. Automatische PIN-Eingabe pausiert, bis Sie die PIN erneut speichern.';

  @override
  String get lockPinStateUpdateFailed =>
      'Lokaler PIN-Status konnte nicht aktualisiert werden';

  @override
  String get yuv444FallbackSuffix => ' (auf 4:2:0 zurückgefallen)';

  @override
  String get yuv444FallbackToast =>
      'Der Decoder unterstützt kein YUV 4:4:4. Automatisch zu YUV 4:2:0 gewechselt.';

  @override
  String get yuv444Hint =>
      'Erhält alle Farbdetails für schärfere Schrift und Code. Erfordert eine höhere Bitrate. Bei inkompatiblem Decoder wird automatisch 4:2:0 verwendet.';

  @override
  String get outputVolume => 'Ausgabelautstärke';

  @override
  String nativeResolutionOption(Object width, Object height) {
    return '$width × $height (nativ)';
  }

  @override
  String nativeFpsOption(Object fps) {
    return '$fps FPS (nativ)';
  }

  @override
  String confirmTargetAction(Object action, Object target) {
    return '$action “$target”?';
  }

  @override
  String get listSeparator => '、';

  @override
  String get loginLinkConfirm => 'Über den Anmeldelink im Browser anmelden?';

  @override
  String get uiQrExternal => 'Anmeldung mit externem QR-Code';

  @override
  String uiQrLocation(String location) {
    return 'Standort: $location';
  }

  @override
  String uiQrDevice(String id) {
    return 'Gerät: $id';
  }

  @override
  String get uiTrayShow => 'Osmium anzeigen';

  @override
  String get uiTrayQuit => 'Osmium beenden';

  @override
  String get uiShareFolder =>
      'Geräten desselben Kontos den Zugriff auf diesen Ordner erlauben';

  @override
  String get uiFolderAllow => 'Erlauben';

  @override
  String get uiRemoteJoined => 'Eingehende Fernsteuerung';

  @override
  String uiRemoteFrom(String peer) {
    return '$peer hat sich mit diesem Mac verbunden.';
  }

  @override
  String get uiPasteChoose => 'Ziel zum Einfügen auswählen';

  @override
  String get uiPasteHere => 'Hier einfügen';

  @override
  String get uiPasteCancel => 'Abbrechen';

  @override
  String get uiTextureFailure => 'Videotextur konnte nicht erstellt werden';
}
