import 'app_localizations.dart';

class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get serverPlanCert => 'Certificato non attendibile';

  @override
  String get serverPlanHostMismatch =>
      'Il certificato non corrisponde al dominio';

  @override
  String get serverPlanCertHelp =>
      'Impossibile verificare il certificato del server (errore -5). Una rete universitaria, aziendale o Wi-Fi pubblica potrebbe averlo sostituito. Accedi alla rete, verifica l’ora di sistema e le impostazioni del proxy oppure usa una rete attendibile.';

  @override
  String get serverPlanMismatchHelp =>
      'Il certificato del server non corrisponde al dominio (errore -5). Un portale di accesso, ad esempio universitario, potrebbe aver intercettato la connessione. Accedi alla rete, controlla le impostazioni DNS e del proxy oppure usa una rete attendibile.';

  @override
  String get serverPlanPortalHelp =>
      'Accedi alla rete attuale nelle impostazioni di rete del sistema e riprova.';

  @override
  String get serverPlanNetworkHelp =>
      'Impossibile connettersi al server. Riprova o cambia percorso.';

  @override
  String get serverPlanTryAgain => 'Riprova';

  @override
  String get serverPlanRestricted => 'La rete potrebbe avere restrizioni';

  @override
  String get serverPlanRestrictedBody =>
      'L’accelerazione internazionale potrebbe non essere disponibile su questa rete. Accedi alla rete o contatta l’amministratore.';

  @override
  String get serverPlanUnsafe =>
      'Impossibile confermare la sicurezza della connessione. Controlla l’ora di sistema e le impostazioni dei certificati oppure usa una rete attendibile.';

  @override
  String get serverPlanVerify =>
      'Impossibile verificare la risposta del server';

  @override
  String get serverPlanRegionMismatch =>
      'I punti di uscita IPv4 e IPv6 si trovano in aree diverse.';

  @override
  String get serverPlanLimited => 'Modalità rete con restrizioni';

  @override
  String get serverPlanRules => 'Copia dominio di connessione diretta';

  @override
  String get serverPlanClosed => 'Chiudi';

  @override
  String get serverPlanUnknownDelay => 'Nessun dato disponibile';

  @override
  String get networkTestOpen => 'Avvia diagnostica';

  @override
  String get networkTestTesting => 'Diagnostica di rete in corso';

  @override
  String get networkTestComplete => 'Diagnostica completata';

  @override
  String get networkTestRelaysRunning => 'Verifica dei nodi relay';

  @override
  String get networkTestChecks => 'Voci di diagnostica';

  @override
  String get networkTestRetry => 'Ripeti diagnostica';

  @override
  String get networkTestCopy => 'Copia registro';

  @override
  String get networkTestCopied => 'Copiato';

  @override
  String get networkTestCopyFailed =>
      'Copia non riuscita. Seleziona il registro e copialo manualmente.';

  @override
  String get networkTestExpandAll => 'Espandi tutto';

  @override
  String get networkTestCollapseAll => 'Comprimi tutto';

  @override
  String get networkTestExpand => 'Espandi registro';

  @override
  String get networkTestCollapse => 'Comprimi registro';

  @override
  String get networkTestProblems => 'Alcune verifiche hanno rilevato problemi.';

  @override
  String get networkTestHelp =>
      'Espandi le verifiche non superate per i dettagli. Controlla le impostazioni di rete o del proxy e riprova.';

  @override
  String get networkTestRelayHelp =>
      'La connessione ad alcuni nodi relay è instabile. Espandi i nodi per i dettagli.';

  @override
  String get networkTestAccess => 'Accesso alla rete e autorizzazioni';

  @override
  String get networkTestSignal => 'Potenza del segnale';

  @override
  String get networkTestDns => 'Risoluzione DNS';

  @override
  String get networkTestSecurity => 'Connessione sicura';

  @override
  String get networkTestMainlandLatency =>
      'Accelerazione in Cina continentale - Latenza';

  @override
  String get networkTestInternationalLatency =>
      'Accelerazione internazionale - Latenza';

  @override
  String get networkTestMainlandHealth =>
      'Accelerazione in Cina continentale - Stato del servizio';

  @override
  String get networkTestInternationalHealth =>
      'Accelerazione internazionale - Stato del servizio';

  @override
  String get networkTestRelays => 'Nodi relay candidati';

  @override
  String get networkTestAllRelays => 'Nodi relay globali';

  @override
  String get networkTestRunGlobal => 'Verifica nodi globali';

  @override
  String get networkTestRunCandidates => 'Verifica solo i nodi candidati';

  @override
  String get networkTestCandidate => 'Candidato';

  @override
  String get networkTestStop => 'Interrompi verifica';

  @override
  String get networkTestStopped => 'Interrotto';

  @override
  String get networkTestConnected => 'Connesso';

  @override
  String get networkTestOffline => 'Nessuna connessione Internet';

  @override
  String get networkTestPortal => 'Autenticazione di rete richiesta';

  @override
  String get networkTestDenied => 'Accesso alla rete non autorizzato';

  @override
  String get networkTestUnknown => 'Non fornito dal sistema';

  @override
  String get networkTestUnknownRegion => 'Area sconosciuta';

  @override
  String get networkTestWired => 'Non applicabile';

  @override
  String get networkTestPassed => 'Normale';

  @override
  String get networkTestPartial => 'Superato in parte';

  @override
  String get networkTestFailed => 'Non riuscito';

  @override
  String get networkTestCertificate => 'Errore di certificato (-5)';

  @override
  String get networkTestAvailable => 'Disponibile';

  @override
  String get networkTestUnavailable => 'Non disponibile';

  @override
  String get networkTestNoReport => 'Stato non ricevuto';

  @override
  String get networkTestRunning => 'Verifica in corso';

  @override
  String get networkTestDisconnected => 'Nessuna connessione al server';

  @override
  String get networkTestLogin => 'Prima effettua l’accesso';

  @override
  String get networkTestBusy => 'Riprova più tardi.';

  @override
  String get networkTestTimeout => 'Tempo scaduto';

  @override
  String get networkTestNoNodes => 'Nessun nodo da verificare';

  @override
  String get networkTestNodeOffline => 'Offline';

  @override
  String get networkTestIneligible => 'Verifica al momento non disponibile';

  @override
  String get networkTestPaused => 'In pausa';

  @override
  String get networkTestLatency => 'ms';

  @override
  String get networkTestDbm => 'dBm';

  @override
  String get networkTestBars => 'tacche';

  @override
  String get networkTestReachable => 'Raggiungibile';

  @override
  String get networkTestLoginHelp =>
      'Accedi prima di verificare i nodi globali.';

  @override
  String get networkTestDisconnectedHelp =>
      'Impossibile recuperare i nodi relay. Connettiti al server e riprova.';

  @override
  String get networkTestTestingLog => 'Waiting for results...';

  @override
  String get serverPlanTitle => 'Scegli percorso di connessione';

  @override
  String get serverPlanSubtitle =>
      'Entrambi i percorsi usano lo stesso account e lo stesso elenco di dispositivi. Puoi cambiare percorso nelle impostazioni.';

  @override
  String get serverPlanOptimized => 'Accelerazione in Cina continentale';

  @override
  String get serverPlanInternational => 'Accelerazione internazionale';

  @override
  String get serverPlanOptimizedDetail =>
      'Disponibile in tutto il mondo, ottimizzata per Cina continentale, Hong Kong e Macao.';

  @override
  String get serverPlanInternationalDetail =>
      'Ottimizzata per l’area Asia-Pacifico, inclusa Taiwan, gli Stati Uniti occidentali e l’Europa.';

  @override
  String get serverPlanSelect => 'Usa questo percorso';

  @override
  String get serverPlanCurrent => 'In uso';

  @override
  String get serverPlanChange => 'Cambia percorso';

  @override
  String get serverPlanCustom => 'Indirizzo personalizzato';

  @override
  String get serverPlanCustomTitle => 'Server personalizzato';

  @override
  String get serverPlanPrivateWarning =>
      'Questo server è gestito da terzi. Accedi con un account separato e non usare la password dell’account ufficiale.';

  @override
  String get serverPlanIdentityError =>
      'Impossibile confermare l’identità del server. Controlla l’indirizzo e l’ora di sistema o chiedi all’amministratore di confermare la versione e la chiave del server.';

  @override
  String get serverPlanUseHttps => 'Usa HTTPS';

  @override
  String get serverPlanHttpWarning =>
      'HTTP non cifra i dati di accesso. Altre persone sulla rete potrebbero leggere o modificare password, codici di verifica e dati dei dispositivi. Usa HTTP solo su reti fidate e mai con la password dell’account ufficiale.';

  @override
  String get serverPlanCustomHint =>
      'Inserisci il dominio o l’indirizzo del tuo server. Puoi specificare una porta.';

  @override
  String get serverPlanInvalidAddress =>
      'Controlla indirizzo e porta del server. I server ufficiali supportano solo HTTPS.';

  @override
  String get serverPlanTcpPing => 'TCPing';

  @override
  String get serverPlanPing => 'Ping';

  @override
  String get serverPlanEdgeRegion => 'Area di accesso alla CDN';

  @override
  String get serverPlanEdgeCandidate => 'Nodi CDN candidati';

  @override
  String get serverPlanEdgeIndirect =>
      'Il percorso attuale non fornisce indirizzi pubblici dei nodi.';

  @override
  String get serverPlanEdgeUnverified =>
      'Impossibile verificare i nodi CDN. Riprova.';

  @override
  String get serverPlanPingNoReply => 'Nessuna risposta';

  @override
  String get serverPlanMetricUnavailable => 'Non rilevato';

  @override
  String get serverPlanResponse => 'Risposta API';

  @override
  String get serverPlanChecking => 'Confronto dei percorsi';

  @override
  String get serverPlanCheckingShort => 'Connessione…';

  @override
  String get serverPlanRetry => 'Confronta di nuovo';

  @override
  String get serverPlanDetails => 'Diagnostica di rete';

  @override
  String get serverPlanHide => 'Comprimi diagnostica';

  @override
  String get serverPlanCopy => 'Copia risultati';

  @override
  String get serverPlanCopied => 'Copiato';

  @override
  String get serverPlanSamples => 'Richieste riuscite';

  @override
  String get serverPlanFirst => 'Prima risposta';

  @override
  String get serverPlanLocal => 'Area della rete attuale';

  @override
  String get serverPlanGateway => 'Area di uscita del percorso';

  @override
  String get serverPlanMainland => 'Cina continentale';

  @override
  String get serverPlanHongKongMacau => 'Hong Kong o Macao';

  @override
  String get serverPlanTaiwan => 'Taiwan';

  @override
  String get serverPlanOther => 'Altre aree';

  @override
  String get serverPlanUnknown => 'Sconosciuto';

  @override
  String get serverPlanDns => 'Risoluzione del dominio non riuscita';

  @override
  String get serverPlanTimeout => 'Tempo di connessione scaduto';

  @override
  String get serverPlanTls =>
      'Problema con il certificato o la connessione sicura';

  @override
  String get serverPlanRedirect => 'La rete potrebbe richiedere l’accesso';

  @override
  String get serverPlanDenied => 'Richiesta soggetta a restrizioni';

  @override
  String get serverPlanService => 'Servizio temporaneamente non disponibile';

  @override
  String get serverPlanNetwork => 'Connessione non riuscita';

  @override
  String get serverPlanInvalid => 'Risposta imprevista';

  @override
  String get serverPlanOffline =>
      'Nessuno dei due percorsi è raggiungibile. Puoi riprovare o salvare subito la scelta.';

  @override
  String get serverPlanSplit =>
      'I due percorsi hanno aree di uscita diverse, forse per le regole di instradamento del proxy.';

  @override
  String get serverPlanWarnIntl =>
      'Usare comunque l’accelerazione internazionale?';

  @override
  String get serverPlanWarnIntlBody =>
      'In Cina continentale, l’accelerazione internazionale può rallentare l’accesso e rendere instabile la connessione.';

  @override
  String get serverPlanWarnProxy => 'Possibile deviazione della connessione';

  @override
  String get serverPlanWarnProxyBody =>
      'Questo percorso potrebbe passare per l’estero. Se il proxy smista il traffico, imposta la connessione diretta per api.osmium.org.cn e riprova.';

  @override
  String get serverPlanWarnSlow => 'Questo percorso risponde lentamente';

  @override
  String get serverPlanWarnSlowBody =>
      'L’accesso o il caricamento dell’elenco dei dispositivi potrebbe richiedere più tempo.';

  @override
  String get serverPlanWarnUnavailable =>
      'Connessione al momento non disponibile';

  @override
  String get serverPlanWarnUnavailableBody =>
      'Cambia percorso oppure salva la scelta e riprova più tardi.';

  @override
  String get serverPlanProceed => 'Continua a usare';

  @override
  String get serverPlanBack => 'Torna alla selezione';

  @override
  String get serverPlanCancel => 'Annulla';

  @override
  String get serverPlanSaveError =>
      'Impossibile salvare le impostazioni del percorso. Riprova.';

  @override
  String get serverPlanBusy =>
      'Termina il controllo remoto prima di cambiare percorso.';

  @override
  String get serverPlanSummary => 'Percorso di connessione';

  @override
  String get serverPlanMs => 'ms';

  @override
  String get sessionSignOut => 'Disconnetti l’account di sistema al termine';

  @override
  String get sessionSignOutConfirm =>
      'A partire da questa sessione, Osmium tenterà di disconnettere l’account di sistema da questo computer al termine di ogni controllo remoto. I programmi aperti verranno chiusi e potresti perdere le modifiche non salvate. Attivare?';

  @override
  String get sessionSignOutUnavailable =>
      'Questa connessione non supporta la disconnessione dell’account al termine';

  @override
  String get sessionSignOutPending =>
      'In attesa della conferma del computer remoto. Attendi prima di disconnetterti.';

  @override
  String get sessionSignOutFailed =>
      'Disconnessione dell’account di sistema non riuscita. Verifica le autorizzazioni di sistema locali.';

  @override
  String get allowSessionClipboard =>
      'Consenti appunti condivisi nel controllo remoto';

  @override
  String get sessionClipboardScope =>
      'Vale per questo dispositivo sia come client sia come host. Disattivando l’opzione interrompi la sincronizzazione di testo e immagini e la possibilità di incollare file. Le preferenze dei dispositivi restano salvate. Il trasferimento file autonomo non cambia.';

  @override
  String get sessionClipboardLocked =>
      'Durante il controllo remoto puoi solo disattivare la condivisione. Potrai riattivarla al termine della sessione.';

  @override
  String get cloudProviderLabel => 'Servizi cloud forniti da';

  @override
  String get cloudProviderLambda => 'Λ Lambda';

  @override
  String get cloudProviderAnd => 'e';

  @override
  String get cloudProviderAliyun => 'Aliyun';

  @override
  String get hardwareKeyTitle => 'Chiave di sicurezza';

  @override
  String get hardwareKeyCreate => 'Aggiungi chiave di sicurezza';

  @override
  String get hardwareKeySignIn => 'Accedi con una chiave di sicurezza';

  @override
  String get hardwareKeyPick => 'Scegli chiave di sicurezza';

  @override
  String get hardwareKeyLabel => 'Nome della chiave';

  @override
  String get hardwareKeyCreateHelp =>
      'Inserisci la password di accesso e segui le istruzioni del sistema per creare una chiave su questo dispositivo.';

  @override
  String get hardwareKeyNoLocal =>
      'Nessuna chiave disponibile su questo dispositivo. Accedi con un altro metodo e aggiungi una chiave di sicurezza in «Account e sicurezza».';

  @override
  String get hardwareKeyFailed =>
      'Verifica con chiave di sicurezza incompleta. Verifica che il dispositivo supporti il blocco schermo e che sia configurato o usa un altro metodo di accesso.';

  @override
  String get hardwareKeyAdded =>
      'Chiave di sicurezza aggiunta. Puoi usarla per l’accesso rapido.';

  @override
  String get hardwareKeyNameLimit =>
      'Inserisci un nome di massimo 40 caratteri per la chiave.';

  @override
  String get termAdmin => 'Richiedi privilegi di amministratore';

  @override
  String get termAdminHost =>
      'Richiedi privilegi di amministratore nel terminale attuale';

  @override
  String get termAdminPrompt =>
      'Il dispositivo di controllo chiede privilegi di amministratore nel terminale attuale. Acconsenti solo se ti fidi dell’altra parte. Serve comunque l’autorizzazione del sistema. Digita exit per tornare al terminale normale.';

  @override
  String get termAdminInfo =>
      'Dopo l’autorizzazione continuerai a usare il terminale attuale. Su Windows conferma la richiesta di sistema sul computer remoto. Su macOS e Linux segui le indicazioni nel terminale. Digita exit per tornare al terminale normale.';

  @override
  String get termAdminDenied =>
      'Autorizzazione di sistema non concessa o operazione non supportata dall’altro dispositivo.';

  @override
  String get termAdminRequested =>
      'Autorizzazione richiesta. Segui le istruzioni del sistema.';

  @override
  String get termLeftKey => '←';

  @override
  String get termRightKey => '→';

  @override
  String get termUpKey => '↑';

  @override
  String get termDownKey => '↓';

  @override
  String get termTitle => 'Terminale';

  @override
  String get termList => 'Elenco terminali';

  @override
  String get termLocal => 'Terminale locale';

  @override
  String get termNew => 'Nuovo terminale';

  @override
  String get termRefresh => 'Aggiorna';

  @override
  String get termOpen => 'Apri';

  @override
  String get termDetach => 'Mantieni e torna indietro';

  @override
  String get termTerminate => 'Termina';

  @override
  String get termEndConfirm =>
      'Il terminale e le attività in corso verranno terminati immediatamente e non potranno essere ripristinati.';

  @override
  String get termCancel => 'Annulla';

  @override
  String get termOK => 'OK';

  @override
  String get termEmpty => 'Nessun terminale';

  @override
  String get termLoading => 'Caricamento elenco terminali';

  @override
  String get termDefault => 'Terminale predefinito';

  @override
  String get termPowerShell => 'PowerShell';

  @override
  String get termCmd => 'Prompt dei comandi';

  @override
  String get termShell => 'Shell di sistema';

  @override
  String get termGit => 'Terminale Git';

  @override
  String get termGitBash => 'Git Bash';

  @override
  String get termAttached => 'In uso';

  @override
  String get termIdle => 'Mantenuto';

  @override
  String get termUnavailable =>
      'Terminale non disponibile al momento. Verifica che cifratura e controllo degli input siano attivi.';

  @override
  String get termDenied =>
      'L’host non ha autorizzato questa operazione sul terminale.';

  @override
  String get termBusy =>
      'Terminale in uso o numero massimo di terminali raggiunto.';

  @override
  String get termWait => 'In attesa della conferma dell’host';

  @override
  String get termEnded => 'Il terminale attuale è disconnesso.';

  @override
  String get termTimeout => 'Tempo di conferma scaduto. Riprova.';

  @override
  String get termOld =>
      'La versione remota consente una sola connessione al terminale. Chiudendo la finestra terminerai il terminale.';

  @override
  String get termIdleTime => 'Tempo di inattività del terminale';

  @override
  String get termIdleInfo =>
      'Dopo quanto tempo di inattività dalla disconnessione chiudere automaticamente il terminale? Da 1 a 10.080 minuti, valore predefinito 1.440 minuti.';

  @override
  String get termMinutes => 'minuti';

  @override
  String get termHours => 'ore';

  @override
  String get termSeconds => 'secondi';

  @override
  String get termRetained =>
      'Inattività prima della chiusura dopo la disconnessione';

  @override
  String get termElapsed => 'Tempo di esecuzione';

  @override
  String get termLeft => 'Tempo rimasto';

  @override
  String get termManage => 'Gestisci terminali';

  @override
  String get termBack => 'Torna all’elenco';

  @override
  String get termKeys => 'Azioni rapide';

  @override
  String get termCopy => 'Copia selezione';

  @override
  String get termPaste => 'Incolla';

  @override
  String get termPasteConfirm =>
      'Gli appunti contengono interruzioni di riga o caratteri di controllo. Incollando potresti eseguire subito dei comandi. Continuare?';

  @override
  String get termClear => 'Cancella schermata';

  @override
  String get termInterrupt => 'Interrompi';

  @override
  String get termUp => 'Comando precedente';

  @override
  String get termDown => 'Comando successivo';

  @override
  String get termFind => 'Cerca';

  @override
  String get termZoomIn => 'Aumenta carattere';

  @override
  String get termZoomOut => 'Riduci carattere';

  @override
  String get termResetFont => 'Ripristina dimensioni carattere';

  @override
  String get termKeyboard => 'Tastiera';

  @override
  String get termExpired => 'Il terminale è terminato. Aggiorna l’elenco.';

  @override
  String get termDefaultInfo =>
      'Usa preferibilmente PowerShell o cmd se non disponibile.';

  @override
  String get termQuick => 'Tasti frequenti';

  @override
  String get termAuth =>
      'Consentire all’altra parte di gestire i terminali di questo computer? Dopo la disconnessione rimarranno attivi fino al timeout di inattività. Solo i dispositivi autenticati dello stesso account potranno riconnettersi senza conferma.';

  @override
  String get termLocalInfo =>
      'Gestisci i terminali mantenuti su questo computer. Terminando un terminale interrompi anche le attività in corso.';

  @override
  String get termMore => 'Altre azioni';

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
  String get termEnter => 'Invio';

  @override
  String get termSwitch => 'Cambia terminale';

  @override
  String get termTooLong =>
      'Il contenuto supera 128 KiB. Incollalo in più parti.';

  @override
  String get termSession => 'Sessione terminale';

  @override
  String get termLocalOnly => 'Gestisci i terminali su questo computer.';

  @override
  String get inkMode => 'Annotazioni';

  @override
  String get inkPencil => 'Matita';

  @override
  String get inkWatercolor => 'Pennello ad acquerello';

  @override
  String get inkCrayon => 'Pastello a cera';

  @override
  String get inkArrow => 'Freccia';

  @override
  String get inkRectangle => 'Rettangolo';

  @override
  String get inkOval => 'Ellisse';

  @override
  String get inkErase => 'Gomma';

  @override
  String get inkUndo => 'Annulla';

  @override
  String get inkRedo => 'Ripristina';

  @override
  String get inkColor => 'Colore';

  @override
  String get inkWidth => 'Spessore';

  @override
  String get inkClear => 'Cancella annotazioni';

  @override
  String get inkClose => 'Termina annotazioni';

  @override
  String get inkShared => 'Visibile sull’host';

  @override
  String get inkPrivate => 'Visibile solo a me';

  @override
  String get inkThrough => 'Consenti clic sugli elementi sottostanti';

  @override
  String get inkDraw => 'Riprendi disegno';

  @override
  String get inkMove => 'Sposta barra degli strumenti';

  @override
  String get inkTools => 'Penne e forme';

  @override
  String get inkLocalOnly =>
      'Al momento le annotazioni sono visibili solo in locale.';

  @override
  String get steamAccount => 'Accedi a Steam o cambia account';

  @override
  String get steamSwitch => 'Scegli account e avvia';

  @override
  String get steamGuest =>
      'Sul computer di destinazione si aprirà la selezione dell’account Steam. Se necessario, Steam verrà riavviato quando è inattivo. Accedi temporaneamente solo su computer fidati. Scegli «Aggiungi account», deseleziona «Ricordami» e scansiona il codice con l’app mobile di Steam. La disconnessione dal controllo remoto non chiude la sessione Steam. Esci manualmente prima di terminare.';

  @override
  String get steamLibrary => 'Libreria di Steam';

  @override
  String get steamLibraryHint =>
      'Vedi giochi e software Steam installati sui dispositivi Windows';

  @override
  String get steamSearch => 'Cerca per nome o ID app di Steam';

  @override
  String get steamRefresh => 'Ripeti scansione';

  @override
  String get steamInstalled => 'Installato';

  @override
  String get steamAdded => 'Aggiunto';

  @override
  String get steamSelect => 'Scegli app';

  @override
  String get steamAdd => 'Aggiungi all’avvio rapido';

  @override
  String get steamEmpty => 'Nessuna app installata corrisponde ai criteri.';

  @override
  String get steamPartial =>
      'Alcune librerie non sono accessibili. Sono mostrate le altre app.';

  @override
  String get steamMissing =>
      'Steam non trovato. Installalo prima sul computer di destinazione.';

  @override
  String get steamGameMissing =>
      'App non trovata sul computer di destinazione. Ripeti la scansione della libreria di Steam.';

  @override
  String get steamOfflineHost =>
      'Dispositivo offline. Al momento non è possibile leggere la libreria di Steam.';

  @override
  String get steamNotSupported =>
      'Sul computer Windows di destinazione aggiorna Osmium a una versione che supporti la libreria di Steam.';

  @override
  String get steamUnavailable =>
      'Impossibile leggere i dati di Steam al momento. Riprova più tardi.';

  @override
  String get steamDisabled =>
      'Attiva l’avvio rapido sul computer Windows di destinazione e verifica di aver effettuato l’accesso con lo stesso account.';

  @override
  String get steamBusy =>
      'Un programma o un aggiornamento è in corso su Steam. Chiudi il programma o attendi il termine dell’aggiornamento sul computer di destinazione prima di cambiare modalità.';

  @override
  String get steamRestart =>
      'Impossibile cambiare modalità di Steam in sicurezza. Chiudi normalmente Steam sul computer di destinazione e riprova.';

  @override
  String get accountPickerTitle => 'Cambia account';

  @override
  String get accountPickerAdd => 'Aggiungi account';

  @override
  String get accountPickerCurrent => 'Account attuale';

  @override
  String get accountPickerSwitch => 'Cambia';

  @override
  String get accountPickerRemove => 'Rimuovi da questo dispositivo';

  @override
  String get accountPickerForget =>
      'Dopo la rimozione dovrai accedere di nuovo. L’account e i dati nel cloud verranno conservati.';

  @override
  String get accountPickerFailed =>
      'Impossibile verificare l’account o salvare le informazioni di accesso. Riprova più tardi.';

  @override
  String get accountPickerBusy =>
      'Prima termina il controllo remoto o l’operazione in corso sull’account.';

  @override
  String get accountPickerExpired => 'Sessione scaduta. Accedi di nuovo.';

  @override
  String get accountPickerNoEmail => 'Nessuna email associata';

  @override
  String get accountPickerEmpty =>
      'Nessun altro account salvato su questo dispositivo.';

  @override
  String get steamOfflineUnavailable =>
      'Modalità offline di Steam non confermata. Accedi sul computer di destinazione e completa gli aggiornamenti dei giochi.';

  @override
  String get steamInvalidClient =>
      'Impossibile verificare la firma di Valve del client Steam. Avvio annullato.';

  @override
  String get steamTitle => 'Modalità di avvio di Steam';

  @override
  String get steamGlobal => 'Modalità di avvio globale';

  @override
  String get steamSpecific => 'Modalità di avvio di questa app';

  @override
  String get steamInherit => 'Usa impostazione globale';

  @override
  String get steamAsk => 'Chiedi ogni volta';

  @override
  String get steamOnline => 'Avvia online';

  @override
  String get steamOffline => 'Avvia offline';

  @override
  String get steamRemember => 'Ricorda la scelta per questa app';

  @override
  String get steamNote =>
      'Cambiare modalità può richiedere il riavvio di Steam. Per l’avvio offline devi prima accedere e completare gli aggiornamenti. Alcune app richiedono comunque una verifica online.';

  @override
  String get steamPolicyHint =>
      'L’impostazione è condivisa da tutti i dispositivi dello stesso account. Le impostazioni delle singole app hanno la precedenza.';

  @override
  String get steamSettings => 'Impostazioni di avvio di Steam';

  @override
  String get steamOverrides => 'App con impostazioni personalizzate';

  @override
  String get steamSaveFailed =>
      'Impossibile sincronizzare le impostazioni di avvio di Steam. Riprova più tardi.';

  @override
  String get steamChoose => 'Scegli modalità di avvio';

  @override
  String get steamConfirm => 'Conferma';

  @override
  String get steamCancel => 'Annulla';

  @override
  String get steamBack => 'Indietro';

  @override
  String get steamNext => 'Pagina successiva';

  @override
  String get steamPrevious => 'Pagina precedente';

  @override
  String get steamManage => 'Gestisci';

  @override
  String get steamLaunch => 'Avvia';

  @override
  String get steamPublisher => 'Editore';

  @override
  String get steamVersion => 'Versione file';

  @override
  String get steamBuild => 'Numero build di Steam';

  @override
  String get steamSize => 'Dimensioni installazione';

  @override
  String get steamId => 'ID app';

  @override
  String get steamAbout => 'Descrizione';

  @override
  String get steamCommunity => 'Hub della Comunità';

  @override
  String get steamWorkshop => 'Workshop';

  @override
  String get steamOpenWorkshop => 'Apri il Workshop in Steam';

  @override
  String get steamNoWorkshop => 'Questa app non supporta il Workshop di Steam.';

  @override
  String get steamNoDescription =>
      'Descrizione del negozio non disponibile. Puoi comunque provare ad avviare l’app.';

  @override
  String get steamUnknown => 'Nessun dato disponibile';

  @override
  String get steamAuthHint =>
      'Se necessario, accedi o scegli un’opzione di avvio nella finestra di Steam sul computer di destinazione.';

  @override
  String get steamTarget => 'Computer di destinazione';

  @override
  String get steamNoHost =>
      'Nessun computer Windows online con avvio rapido attivo.';

  @override
  String get steamLoading => 'Lettura della libreria di Steam';

  @override
  String get steamOpenError => 'Impossibile aprire il link. Riprova più tardi.';

  @override
  String get steamDetails => 'Vedi dettagli';

  @override
  String get steamAlreadyAdded =>
      'L’app è già nell’avvio rapido di questo computer.';

  @override
  String get steamSaved => 'Salvato';

  @override
  String get crashReporting => 'Invia segnalazioni di errori e arresti anomali';

  @override
  String get crashReportingHint =>
      'Dopo l’accesso vengono inviati agli amministratori l’UID dell’account, il metodo di accesso, il testo originale dell’errore, lo stack di chiamate e l’ambiente di esecuzione. Se disattivi l’opzione, i rapporti in attesa verranno eliminati.';

  @override
  String get crashReportingFailed =>
      'Impossibile salvare le impostazioni di invio. Controlla i permessi di archiviazione locale.';

  @override
  String get factorPassword => 'Password di accesso';

  @override
  String get factorOtp => 'Codice a 6 cifre dell’app di autenticazione';

  @override
  String get factorFailed => 'Verifica incompleta. Riprova più tardi.';

  @override
  String get factorPhoneTitle => 'Conferma accesso sul telefono';

  @override
  String get factorPhoneDenied => 'Questo accesso è stato rifiutato.';

  @override
  String get factorPhoneExpired =>
      'Richiesta di conferma scaduta. Ripeti l’accesso.';

  @override
  String get factorPhoneDisable => 'Disattiva conferma sul telefono';

  @override
  String get factorPhoneDisabled => 'Conferma sul telefono disattivata.';

  @override
  String get factorPhoneConfirm => 'Conferma';

  @override
  String get factorPhoneSeconds => 'Tempo rimanente';

  @override
  String get factorPhoneUseCode => 'Usa l’app di autenticazione';

  @override
  String get hardwareKeyCancel => 'Annulla';

  @override
  String get hardwareKeyLinuxHint =>
      'Collega una chiave di sicurezza FIDO2. Se necessario, inserisci il PIN e tocca la chiave. Se ha un lettore di impronte integrato, puoi lasciare il campo vuoto.';

  @override
  String get hardwareKeyLinuxPin =>
      'PIN della chiave di sicurezza (facoltativo)';

  @override
  String get hardwareKeyLinuxFailed =>
      'Impossibile usare la chiave di sicurezza. Verifica che libfido2 sia installato, collega una sola chiave FIDO2 con verifica dell’utente e riprova.';

  @override
  String get factorPhoneSend => 'Invia al telefono per conferma';

  @override
  String get factorPhoneInstructions =>
      'Apri Osmium sul telefono collegato, verifica il dispositivo da cui accedi, poi inserisci il numero seguente e conferma.';

  @override
  String get factorPhoneWaiting => 'In attesa di conferma sul telefono';

  @override
  String get factorEmailSend => 'Ricevi il codice via email';

  @override
  String get factorEmailCode => 'Codice ricevuto via email';

  @override
  String get factorEmailSent =>
      'Inserisci il codice a 6 cifre per l’indirizzo email seguente.';

  @override
  String get factorEmailRetry => 'Ricevi un nuovo codice via email';

  @override
  String get factorEmailWrong => 'Codice email non valido o scaduto.';

  @override
  String get factorEmailExisting => 'Usa il codice già ricevuto via email';

  @override
  String get factorPhoneSetupOnMobile =>
      'Collega un telefono in «Account e sicurezza» nell’app mobile.';

  @override
  String get factorPhoneManage => 'Gestisci conferma sul telefono';

  @override
  String get feedbackTitle => 'Segnala un problema';

  @override
  String get feedbackSuggest => 'Suggerisci una funzionalità';

  @override
  String get feedbackNew => 'Scrivi un feedback';

  @override
  String get feedbackMine => 'I miei feedback';

  @override
  String get feedbackUpdate => 'Integra il post originale';

  @override
  String get feedbackUpload => 'Carica e continua';

  @override
  String get feedbackLatest => 'Carica l’ultimo registro';

  @override
  String get feedbackLocal =>
      'Registri locali di controllo remoto (massimo 6, 10 MB totali)';

  @override
  String get feedbackHint =>
      'Continuando caricherai i registri completi delle sessioni selezionate. Solo tu e gli amministratori potrete consultarli. Gli indirizzi IP pubblici saranno oscurati, mentre gli IP locali e gli altri contenuti resteranno invariati. Nella pagina di feedback potrai vedere un’anteprima dei registri prima di allegarli a un post nuovo o esistente.';

  @override
  String get feedbackSizeExceeded =>
      'I registri selezionati superano 10 MB in totale. Selezionane meno e riprova.';

  @override
  String get feedbackLegacy => 'Registro precedente, account non verificato';

  @override
  String get feedbackHost => 'Host';

  @override
  String get feedbackController => 'Dispositivo di controllo';

  @override
  String get feedbackEmpty =>
      'Nessun registro locale disponibile. Puoi compilare direttamente il modulo di feedback.';

  @override
  String get feedbackManual =>
      'Puoi accedere a Osmium nella pagina di feedback. Per allegare registri locali, accedi prima al server ufficiale nell’app.';

  @override
  String get feedbackOpenFailed =>
      'Impossibile aprire la pagina di feedback. Riprova o accedi manualmente per inviare un feedback senza registri.';

  @override
  String get feedbackWeb => 'Accedi manualmente';

  @override
  String get feedbackReadFailed =>
      'Impossibile leggere i registri locali. Puoi comunque compilare il modulo di feedback.';

  @override
  String get superScreen => 'Super schermo';

  @override
  String get superScreenStart => 'Attiva super schermo';

  @override
  String get superScreenAdjust => 'Regola super schermo';

  @override
  String get superScreenExit => 'Esci dal super schermo';

  @override
  String get superScreenHint =>
      'Rimane attivo solo lo schermo virtuale. Gli schermi fisici dell’host diventano neri e possono riaccendersi brevemente durante le regolazioni. Alla chiusura o alla disconnessione viene ripristinata la disposizione originale. Solo per dispositivi dello stesso account. Da 30 a 240 Hz, fino a 144 Hz in 4K.';

  @override
  String get superScreenLocal => 'Schermo locale';

  @override
  String get superScreenPreset =>
      'Scegli un profilo o personalizza i valori qui sotto';

  @override
  String get superScreenInvalid =>
      'Inserisci valori pari da 320 a 3840 pixel, con un massimo di 2160 sul lato corto. Scegli una frequenza da 30 a 240 Hz. Il flusso di pixel non può superare quello del 4K a 144 Hz.';

  @override
  String get aBXYFaceSwapActive => 'Scambio dei pulsanti A/B e X/Y attivato';

  @override
  String get about => 'Informazioni';

  @override
  String get absoluteMouseMode => 'Modalità mouse assoluta';

  @override
  String get accessCode => 'Inserisci il codice di controllo remoto';

  @override
  String get accessCodeLabel => 'Codice di controllo remoto';

  @override
  String get accessDeniedWhileReadingTheTargetFolder =>
      'Accesso negato alla cartella del computer di destinazione.';

  @override
  String get accessSecurity => 'Accesso e sicurezza';

  @override
  String get accessibility => 'Accessibilità';

  @override
  String get accessibilityPermissionHint =>
      'In «Impostazioni di Sistema», sotto «Accessibilità», consenti a Osmium di controllare tastiera e mouse.';

  @override
  String accessibleFoldersHint(Object folders) {
    return 'Accesso a $folders e alle relative sottocartelle.';
  }

  @override
  String get accessibleRootHint =>
      'L’accesso comprende la cartella radice e i dischi esterni montati, tranne alcune cartelle virtuali di sistema.';

  @override
  String get account => 'Gestione account';

  @override
  String accountActionPrompt(Object action) {
    return '$action l’account?';
  }

  @override
  String get accountEmail => 'Email dell’account';

  @override
  String get accountLinkedElsewhere =>
      'Questo account è già collegato a un altro account Osmium.';

  @override
  String get accountLockedHint =>
      'È attivo il blocco di sicurezza. Sblocca prima l’account.';

  @override
  String get accountRequiredForSession =>
      'Solo un account attivo con accesso effettuato può avviare il controllo remoto. Sull’host non occorre accedere.';

  @override
  String get accountSecurity => 'Account e sicurezza';

  @override
  String get accountSecurityLock => 'Blocco di sicurezza dell’account';

  @override
  String get accountServiceUnavailable => 'Servizio account irraggiungibile';

  @override
  String get actionCancel => 'Annulla';

  @override
  String get actionConfirm => 'OK';

  @override
  String get actionContinue => 'Continua';

  @override
  String get actionDelete => 'Elimina';

  @override
  String get actionFailedTryAgain => 'Operazione non riuscita. Riprova.';

  @override
  String get actionOk => 'OK';

  @override
  String get actionRemove => 'Rimuovi';

  @override
  String get actionRetry => 'Riprova';

  @override
  String get actionSave => 'Salva';

  @override
  String get active => ' (attivo)';

  @override
  String get activeLabel => 'Stato regolare';

  @override
  String get activityMonitor => 'Monitoraggio Attività';

  @override
  String get add => 'Aggiungi';

  @override
  String get addAndManage => 'Aggiungi e gestisci';

  @override
  String get addApp => 'Aggiungi programma';

  @override
  String get addDisplay => 'Aggiungi schermo aggiuntivo';

  @override
  String get addFolder => 'Aggiungi cartella';

  @override
  String get addMapping => 'Aggiungi inoltro porta';

  @override
  String get addPermissionHint =>
      'Fai clic su + sotto l’elenco delle autorizzazioni per aggiungere l’app. Dopo aver consentito la registrazione dello schermo, riavvia Osmium per applicare la modifica.';

  @override
  String get addQuickLaunchApp => 'Aggiungi programma all’avvio rapido';

  @override
  String get addRule => 'Aggiungi regola';

  @override
  String get advancedOptions => 'Opzioni avanzate';

  @override
  String get afterEachSession => 'Rinnova al termine di ogni sessione';

  @override
  String get allComputers => 'Tutti i computer';

  @override
  String get allow => 'Consenti';

  @override
  String get allowCaptureSettingsDuringSession =>
      'Consenti modifiche alle impostazioni di acquisizione durante il controllo remoto';

  @override
  String get allowControllerFileTransfers =>
      'Consenti al client di trasferire file';

  @override
  String get allowFileTransfersBetweenMyDevices =>
      'Consenti trasferimenti file ai dispositivi dello stesso account';

  @override
  String get allowKeyboardAndMouseControl =>
      'Autorizza controllo di tastiera e mouse';

  @override
  String get allowScreenRecording => 'Autorizza registrazione schermo';

  @override
  String get macPermissionHelp => 'Permesso attivo ma senza effetto?';

  @override
  String get macPermissionRepairHint =>
      'In «Impostazioni di Sistema» apri «Privacy e sicurezza». Scegli «Registrazione schermo e audio di sistema» per la registrazione e «Accessibilità» per il controllo di tastiera e mouse.\n\nI permessi potrebbero riferirsi a un’altra copia. Se hai modificato o firmato di nuovo l’app, installa prima la versione con firma originale in «Applicazioni». Rimuovi le vecchie voci di Osmium con «-», aggiungi l’app attuale con «+» e abilita i permessi. Chiudi completamente tutte le copie e riapri l’app appena autorizzata.';

  @override
  String get macPermissionInstallHint =>
      'Copia Osmium in «Applicazioni», chiudi la copia attuale, poi apri Osmium da «Applicazioni» e concedi le autorizzazioni.';

  @override
  String get revealCurrentApp => 'Mostra l’app attuale nel Finder';

  @override
  String get allowLabel => 'Consenti accesso';

  @override
  String get allowMapping => 'Consenti inoltro';

  @override
  String get allowMyDevicesToAccessThisFolder =>
      'Consenti ai dispositivi dello stesso account di accedere a questa cartella';

  @override
  String get allowOpenAtLoginInSystemSettings =>
      'Consenti l’apertura al login nelle Impostazioni di Sistema';

  @override
  String get allowPortMapping => 'Consentire l’inoltro porta?';

  @override
  String get allowPrivacyScreen => 'Consenti schermo privacy';

  @override
  String get allowQuickLaunch => 'Consenti avvio rapido dei programmi';

  @override
  String get allowRemoteAssist =>
      'Consenti ad altri di fornire assistenza remota';

  @override
  String get allowRemoteInputControl =>
      'Consenti il controllo remoto con tastiera, mouse e controller';

  @override
  String get allowRemotePowerControlFromSameAccount =>
      'Consenti accensione, spegnimento e riavvio da remoto ai dispositivi dello stesso account';

  @override
  String get allowRemoteShellAssistance =>
      'Consentire l’assistenza remota tramite shell?';

  @override
  String get allowViewingOnly => 'Consenti sola visualizzazione';

  @override
  String get alternateSignInHint =>
      'Puoi continuare a usare email, codice QR o chiave di accesso.';

  @override
  String get appReadyForRemoteControl =>
      'Finestra del programma in primo piano. Avvio del controllo remoto…';

  @override
  String get appUpgradeRequired =>
      'Questa versione del client è stata disattivata. Installa l’ultima versione.';

  @override
  String get appearance => 'Tema';

  @override
  String get audio => 'Audio';

  @override
  String get audioInput => 'Audio e input';

  @override
  String get audioOn => 'Audio attivo';

  @override
  String get audioPermissions => 'Audio e autorizzazioni';

  @override
  String get authenticatingFileChannel =>
      'Autenticazione del canale di trasferimento';

  @override
  String get authorizationExpired => 'Autorizzazione scaduta';

  @override
  String get authorizationTimedOutPleaseTryAgain =>
      'Tempo di autorizzazione dell’accesso scaduto. Riprova.';

  @override
  String get authorizationWasnTCompletedPleaseTryAgain =>
      'Autorizzazione incompleta. Riprova.';

  @override
  String get authorizeRemoteAccess => 'Autorizza connessione remota';

  @override
  String get authorizeRemoteAccess1PermissionNeeded =>
      'Autorizza connessione remota (manca 1 permesso)';

  @override
  String get authorizeRemoteAccess2PermissionsNeeded =>
      'Autorizza connessione remota (mancano 2 permessi)';

  @override
  String get auto => 'Automatico';

  @override
  String get autoAdjustBitrate => 'Usa automaticamente il bitrate consigliato';

  @override
  String get autoGeneratedOrCustomUsername =>
      'Genera un nome o inseriscilo manualmente';

  @override
  String get autoLabel => 'Selezione automatica';

  @override
  String automaticOrByteRange(Object min, Object max) {
    return '0 per automatico oppure da $min a $max byte';
  }

  @override
  String get automationPermissionHint =>
      'Nelle autorizzazioni di automazione delle Impostazioni di Sistema, consenti a Osmium di controllare System Events.';

  @override
  String get av1HardwareUnsupported =>
      'Questo Mac non supporta la decodifica hardware AV1. Cambia codec nelle impostazioni.';

  @override
  String get av1Unavailable => 'AV1 (non disponibile)';

  @override
  String get avatar => 'Immagine del profilo';

  @override
  String get avatarChangeCooldown =>
      'Immagine del profilo modificata da poco. Riprova più tardi.';

  @override
  String avatarRetry(Object remaining) {
    return 'Potrai cambiare l’immagine del profilo tra $remaining.';
  }

  @override
  String get avatarReviewApproved =>
      'Immagine del profilo approvata e aggiornata.';

  @override
  String get avatarReviewRejected =>
      'Immagine del profilo non approvata. Controlla il centro messaggi.';

  @override
  String get avatarReviewRejectedBody =>
      'La nuova immagine del profilo non è stata approvata. È stata mantenuta la precedente. Carica nelle impostazioni dell’account un’immagine statica e nitida conforme alle regole della community.';

  @override
  String get avatarReviewRejectedTitle => 'Immagine del profilo non approvata';

  @override
  String get avatarReviewUnavailable =>
      'Verifica dell’immagine del profilo temporaneamente non disponibile. Caricala di nuovo più tardi.';

  @override
  String get avatarSizeOrFormatError =>
      'Immagine del profilo non valida o troppo grande';

  @override
  String get avatarZoom => 'Zoom immagine del profilo';

  @override
  String get back => 'Indietro';

  @override
  String get beingControlled => 'Dispositivo locale controllato da remoto';

  @override
  String get blacklistedByHost =>
      'L’account dell’host ti ha bloccato. Non puoi avviare il controllo remoto.';

  @override
  String blankUsesDefault(Object defaultValue) {
    return 'Lascia vuoto per il valore predefinito ($defaultValue)';
  }

  @override
  String get block => 'Blocca';

  @override
  String get blockController => 'Blocca chi controlla…';

  @override
  String get blockTheCurrentController =>
      'Bloccare chi controlla questo dispositivo?';

  @override
  String get blocklist => 'Elenco di blocco';

  @override
  String get blocklistIsEmpty => 'Elenco di blocco vuoto';

  @override
  String get bossKey => 'Scorciatoia per nascondere la finestra';

  @override
  String get bossKeyCaptureHint => 'Premi la combinazione di tasti…';

  @override
  String get bossKeyConflict =>
      'Conflitto con una scorciatoia di sessione integrata';

  @override
  String get bossKeyInvalid =>
      'Usa un tasto modificatore con A-Z, 0-9 o F1-F24.';

  @override
  String get bossKeyRegisterFailed =>
      'Impossibile registrare la scorciatoia. Scegli un’altra combinazione.';

  @override
  String get bossKeyResetDefault => 'Ripristina predefiniti';

  @override
  String get bossKeyShortcutTitle =>
      'Imposta scorciatoia per nascondere la finestra';

  @override
  String get bounceDockIconOnConnection => 'Avvisa nel Dock alla connessione';

  @override
  String get browserVerificationHint =>
      'Osmium proseguirà l’accesso dopo la verifica nel browser.';

  @override
  String get buttonA => 'Pulsante A';

  @override
  String get buttonB => 'Pulsante B';

  @override
  String get buttonX => 'Pulsante X';

  @override
  String get buttonY => 'Pulsante Y';

  @override
  String get bypassLocalProxy => 'Ignora il proxy locale';

  @override
  String byteCount(Object count) {
    return '$count byte';
  }

  @override
  String get canTFindOsmiumInTheList => 'Non trovi Osmium nell’elenco?';

  @override
  String get canTStartTheMicrophone => 'Impossibile attivare il microfono';

  @override
  String get cancel => 'Annulla rilevamento';

  @override
  String get cancelLabel => 'Annulla connessione';

  @override
  String get cannotAccessThisFolderChooseAnotherFolder =>
      'Impossibile accedere alla cartella. Scegline un’altra.';

  @override
  String get cannotConnectToThisDeviceItself =>
      'Il dispositivo non può connettersi a sé stesso.';

  @override
  String get cannotEstablishAnEncryptedFileChannel =>
      'Impossibile aprire il canale di trasferimento cifrato';

  @override
  String get cannotReadFolder => 'Impossibile leggere la cartella';

  @override
  String get captureEncoding => 'Acquisizione e codifica';

  @override
  String get captureGamepadInBackground =>
      'Mantieni attivi i comandi del controller quando la finestra non è attiva';

  @override
  String get captureLocalCursor => 'Acquisisci puntatore del mouse locale';

  @override
  String get capturePolicy => 'Impostazioni di acquisizione';

  @override
  String get captureSecurity => 'Acquisizione e sicurezza';

  @override
  String get captureSystemKeys => 'Cattura scorciatoie di sistema';

  @override
  String get change => 'Modifica';

  @override
  String get changeAvatar => 'Cambia immagine del profilo';

  @override
  String get changeEmail => 'Cambia email';

  @override
  String get changeImage => 'Cambia immagine';

  @override
  String characterLimit(Object max) {
    return 'Massimo $max caratteri';
  }

  @override
  String get checkForUpdates => 'Verifica aggiornamenti';

  @override
  String get checkRemoteAccessAgain =>
      'Verifica di nuovo la connessione remota';

  @override
  String get checkTheSignInDetailsBeforeConfirming =>
      'Controlla i dati di accesso prima di confermare.';

  @override
  String get checking => 'Verifica in corso…';

  @override
  String get chooseADeviceToUseAsADisplay =>
      'Scegli dispositivo come schermo aggiuntivo';

  @override
  String get chooseAJpgPngOrBmpImageUp =>
      'Impossibile importare l’immagine. Scegli un file JPG, PNG o BMP di massimo 64 MB.';

  @override
  String get chooseAppOrFolder =>
      'Prima scegli o inserisci la cartella di destinazione e il percorso del programma.';

  @override
  String get chooseFolder => 'Scegli cartella';

  @override
  String get chooseImage => 'Scegli immagine';

  @override
  String get chooseSaveLocation => 'Scegli destinazione di salvataggio';

  @override
  String get clear => 'Cancella voci';

  @override
  String get clearBinding => 'Cancella assegnazione';

  @override
  String get clearRecentConnections =>
      'Cancellare la cronologia delle connessioni recenti?';

  @override
  String get clientUpdateRequired => 'Aggiornamento del client richiesto';

  @override
  String get clipboard => 'Appunti';

  @override
  String get clipboardFileDirection =>
      'Direzione di trasferimento dei file negli appunti';

  @override
  String get clipboardLimitMib => 'Dimensione massima appunti (MiB)';

  @override
  String clipboardReadyToPaste(Object name) {
    return 'File $name pronto per essere incollato';
  }

  @override
  String get clipboardSizeLimit => 'Dimensione massima appunti';

  @override
  String get clipboardSync => 'Stato sincronizzazione appunti';

  @override
  String get clipboardSyncCanceled => 'Sincronizzazione appunti annullata';

  @override
  String get clipboardSyncDenied =>
      'L’host non consente la sincronizzazione degli appunti.';

  @override
  String get clipboardSyncDisabled => 'Appunti disattivati';

  @override
  String get clipboardSyncEnabled => 'Sincronizzazione appunti attiva';

  @override
  String get clipboardSyncFailed => 'Sincronizzazione appunti non riuscita';

  @override
  String get clipboardSyncHint =>
      'Testi, immagini e altri contenuti diversi dai file non possono essere incollati se superano il limite.';

  @override
  String get clipboardSyncPaused => 'Sincronizzazione appunti sospesa';

  @override
  String get clipboardSyncPending =>
      'Attivato in locale, in attesa di conferma remota';

  @override
  String clipboardSyncStatusLabel(Object prefix) {
    return '$prefix Mostra stato sincronizzazione appunti';
  }

  @override
  String get clipboardSyncedFromHost => 'Appunti sincronizzati dall’host';

  @override
  String get clipboardSyncedToHost => 'Appunti sincronizzati sull’host';

  @override
  String get clipboardTooLargeToPaste =>
      'Contenuto degli appunti troppo grande per essere incollato';

  @override
  String get clipboardTransferFailed => 'Appunti non sincronizzati';

  @override
  String get closeAndDisconnect => 'Chiudi e disconnetti';

  @override
  String get closeRemoteWindowPrompt =>
      'La chiusura della finestra interromperà questa connessione remota.';

  @override
  String get closeTheFileTransferWindowAndTryAgain =>
      'Impossibile aprire la finestra di trasferimento file. Chiudila e riprova.';

  @override
  String get closeTheRemoteWindow =>
      'Chiudere la finestra di controllo remoto?';

  @override
  String get cloudRelayConnectionTimedOut =>
      'Tempo scaduto per la connessione al relay cloud';

  @override
  String get cloudRelayOnly => 'Usa solo relay cloud';

  @override
  String get code => 'Codice di verifica:';

  @override
  String get codeConfirmation => 'Codice e conferma locale';

  @override
  String get commandKeyMapping => 'Mappatura tasto Comando';

  @override
  String get compact => 'Compatto';

  @override
  String get completeYourAccountSecuritySetup =>
      'Completa le informazioni di sicurezza dell’account';

  @override
  String get confirm => 'Conferma aggiunta';

  @override
  String get confirmBeforeClosingARemoteWindow =>
      'Chiedi conferma prima di chiudere la finestra di controllo remoto';

  @override
  String get confirmPassword => 'Conferma password';

  @override
  String get confirmPasswordLabel => 'Conferma password dell’account';

  @override
  String get confirmRecoveryEmail => 'Conferma email di recupero';

  @override
  String get confirmSignInOnYourPhone => 'Conferma l’accesso sul telefono.';

  @override
  String get confirmUpload => 'Conferma e carica';

  @override
  String get confirmationTimedOut => 'Tempo di conferma scaduto.';

  @override
  String get connect => 'Connetti';

  @override
  String get connectADeviceToAddAMapping =>
      'Connetti il dispositivo per aggiungere regole di inoltro porte.';

  @override
  String get connectAsDisplay => 'Connetti come schermo aggiuntivo';

  @override
  String get connectDevice => 'Avvia assistenza';

  @override
  String get connectToADeviceToEnableMappings =>
      'Prima connetti il dispositivo, poi attiva l’inoltro.';

  @override
  String get connected => 'Connesso';

  @override
  String connectedCount(Object count) {
    return 'Schermi connessi: $count';
  }

  @override
  String get connecting => ' - Connessione in corso…';

  @override
  String get connectingLabel => 'Connessione in corso…';

  @override
  String connectingTo(Object device) {
    return 'Connessione in corso - $device';
  }

  @override
  String get connectingToTheCloudRelay => 'Connessione al relay cloud';

  @override
  String connectionException(Object error) {
    return 'Errore di connessione: $error';
  }

  @override
  String get connectionFailed => 'Connessione non riuscita';

  @override
  String get connectionLost => 'Connessione interrotta';

  @override
  String get connectionPromptsOff =>
      'Richiesta di conferma delle connessioni in ingresso disattivata';

  @override
  String get connectionPromptsOn =>
      'Richiesta di conferma delle connessioni in ingresso attivata';

  @override
  String connectionRejectedReason(Object reason) {
    return 'Connessione rifiutata - $reason';
  }

  @override
  String get ipv6Direct => 'Connessione diretta IPv6';

  @override
  String get ipv6DirectHint =>
      'Per le nuove connessioni dirette IPv6, attiva l’opzione su entrambi i dispositivi. Per impostazione predefinita si usa il P2P IPv4. La LAN usa sempre IPv4.';

  @override
  String get conservativeNatPunch => 'Hole punching conservativo';

  @override
  String get constantFrameRateHint =>
      'Mantieni la frequenza impostata anche quando l’immagine è ferma.';

  @override
  String get contactingTheHost => 'Contatto con l’host di destinazione';

  @override
  String get continueLabel => 'Avanti';

  @override
  String get controlling => 'Controllo in corso';

  @override
  String get controlCenter => 'Centro di controllo';

  @override
  String get controlPartnerDevice =>
      'Controlla da remoto il dispositivo di un’altra persona';

  @override
  String get controlThisDevice => 'Controlla questo computer da remoto';

  @override
  String get controller => 'Scegli controller';

  @override
  String controllerAndHost(Object controller, Object host) {
    return '$controller controlla $host da remoto';
  }

  @override
  String get controllerBehavior => 'Comportamento del controller';

  @override
  String get controllerHostOnly => 'Solo client → host';

  @override
  String get copied => 'Copiato ✓';

  @override
  String get copyAndPasteBothWays => 'Copia e incolla in entrambe le direzioni';

  @override
  String get copyClose => 'Copia e chiudi';

  @override
  String get copyDeviceId => 'Copia identificativo';

  @override
  String get copySetupKey => 'Copia chiave di configurazione';

  @override
  String get copyShare => 'Copia e condividi';

  @override
  String get couldNotChangeThisMacosSetting =>
      'Impossibile modificare questa impostazione di macOS.';

  @override
  String get couldNotCheckForUpdates =>
      'Impossibile verificare gli aggiornamenti';

  @override
  String get couldNotConnectToCloudRelay =>
      'Connessione al relay cloud non riuscita';

  @override
  String get couldNotConnectToTheRemoteDevice =>
      'Impossibile stabilire la connessione di controllo remoto.';

  @override
  String get couldNotGenerateQrCode => 'Impossibile generare il codice QR';

  @override
  String get couldNotGetTheTwoStepVerificationKey =>
      'Impossibile recuperare la chiave di verifica in due passaggi';

  @override
  String get couldNotLoadHistory => 'Impossibile recuperare la cronologia';

  @override
  String get couldNotLoadTheNativeEngine =>
      'Impossibile caricare il componente di controllo remoto. Riapri Osmium e riprova.';

  @override
  String get couldNotOpenBrowser => 'Impossibile aprire il browser';

  @override
  String get couldNotOpenFileTransfer =>
      'Impossibile aprire la finestra di trasferimento file';

  @override
  String get couldNotOpenSessionWindow =>
      'Impossibile aprire la finestra di controllo remoto';

  @override
  String get couldNotOpenSystemSettings =>
      'Impossibile aprire Impostazioni di Sistema';

  @override
  String get couldNotOpenTheFolderPicker =>
      'Impossibile aprire la finestra di selezione della cartella.';

  @override
  String get couldNotOpenTheLink => 'Impossibile aprire il link';

  @override
  String get couldNotReadAppVersion =>
      'Impossibile leggere la versione del software';

  @override
  String get couldNotReadHostPermissionsTryAgain =>
      'Impossibile leggere le autorizzazioni di controllo remoto al momento. Riprova.';

  @override
  String get couldNotReadImage => 'Impossibile leggere l’immagine';

  @override
  String get couldNotReadImageChooseADifferentImage =>
      'Impossibile leggere l’immagine selezionata. Scegline un’altra e riprova.';

  @override
  String get couldNotSignOutThisDevice =>
      'Disconnessione del dispositivo non riuscita';

  @override
  String get couldNotStartLinking => 'Impossibile avviare il collegamento';

  @override
  String get couldNotStartTheExtendedDisplayStream =>
      'L’host non ha potuto avviare lo streaming dello schermo aggiuntivo';

  @override
  String get couldnTCreateTheLoginKey =>
      'Impossibile creare la chiave di accesso';

  @override
  String get couldnTFindTheAccount => 'Ricerca account non riuscita';

  @override
  String get couldnTGetTheLoginKey =>
      'Impossibile recuperare le chiavi di accesso';

  @override
  String get couldnTLoadLinkedPlatformAccounts =>
      'Impossibile recuperare gli account di terze parti collegati';

  @override
  String get couldnTLoadQuickLaunchApps =>
      'Impossibile recuperare l’elenco di avvio rapido';

  @override
  String get couldnTLoadTheAccount =>
      'Impossibile recuperare i dati dell’account';

  @override
  String get couldnTLoadTheDeviceList =>
      'Impossibile recuperare l’elenco dei dispositivi';

  @override
  String get couldnTRemoveTheLoginKey =>
      'Impossibile rimuovere la chiave di accesso';

  @override
  String get couldnTRemoveTheRecoveryEmail =>
      'Impossibile rimuovere l’email di recupero';

  @override
  String get couldnTSend => 'Invio non riuscito';

  @override
  String get couldnTSendTheCode => 'Invio codice di verifica non riuscito';

  @override
  String get couldnTSetThePassword => 'Impossibile impostare la password';

  @override
  String get couldnTStartLinkingPleaseTryAgain =>
      'Impossibile avviare il collegamento. Riprova.';

  @override
  String get couldnTStartTheSignInPleaseTryAgain =>
      'Impossibile avviare l’accesso. Riprova.';

  @override
  String get couldnTUnlinkPleaseTryAgain =>
      'Impossibile scollegare l’account. Riprova.';

  @override
  String get couldnTUpdateTheEmail => 'Impossibile aggiornare l’email';

  @override
  String get couldnTUpdateTheProfile =>
      'Aggiornamento del profilo non riuscito';

  @override
  String get couldnTUpdateTheRecoveryEmail =>
      'Impossibile aggiornare l’email di recupero';

  @override
  String get create => 'Crea';

  @override
  String get createAccount => 'Crea un nuovo account';

  @override
  String get cropAvatar => 'Ritaglia immagine del profilo';

  @override
  String get cropAvatarReset => 'Reimposta';

  @override
  String get cropAvatarRotate => 'Ruota';

  @override
  String get currentEmail => 'Email attuale';

  @override
  String get custom => 'Personalizzato';

  @override
  String get customFrameRate => 'Frequenza fotogrammi personalizzata';

  @override
  String get customResolution => 'Risoluzione personalizzata';

  @override
  String customResolutionLabel(Object width, Object height) {
    return 'Personalizzata - $width×$height';
  }

  @override
  String get dPadDown => 'Croce direzionale ↓';

  @override
  String get dPadLeft => 'Croce direzionale ←';

  @override
  String get dPadRight => 'Croce direzionale →';

  @override
  String get dPadUp => 'Croce direzionale ↑';

  @override
  String get dailySessionLimit =>
      'Il numero di sessioni di oggi richiede una verifica di sicurezza. Completa la verifica anti-bot.';

  @override
  String get dark => 'Scuro';

  @override
  String defaultServerName(Object server) {
    return 'Server ufficiale predefinito ($server)';
  }

  @override
  String get deleteAccount => 'Elimina account';

  @override
  String deleteItemPrompt(Object name) {
    return 'Eliminare «$name»?';
  }

  @override
  String get deny => 'Rifiuta';

  @override
  String get destinationExistsOrFolderChanged =>
      'Il file di destinazione esiste già o la cartella è cambiata';

  @override
  String get destinationFolderChanged => 'Cartella di destinazione modificata';

  @override
  String get detailsMode => 'Dettagliato';

  @override
  String get detectedNetworkAdapter => 'Schede di rete fisiche rilevate';

  @override
  String get device => 'Dispositivi';

  @override
  String get deviceAnnotationsSaveFailed =>
      'Salvataggio non riuscito. Riprova più tardi.';

  @override
  String get deviceConfirmationTimedOut =>
      'Tempo di conferma del dispositivo remoto scaduto';

  @override
  String get deviceDisplayName => 'Nome visualizzato di questo computer';

  @override
  String deviceFingerprint(Object fingerprint) {
    return 'Impronta del dispositivo  $fingerprint';
  }

  @override
  String get deviceId => 'ID di questo dispositivo';

  @override
  String get deviceIdConflictPleaseTryAgain =>
      'Conflitto di ID dispositivo. Riprova.';

  @override
  String get deviceNameUpdated => 'Nome dispositivo aggiornato';

  @override
  String get deviceNote => 'Nota del dispositivo';

  @override
  String get deviceOperationFailed =>
      'Operazione non riuscita. Controlla la rete e lo stato del computer di destinazione e riprova.';

  @override
  String get deviceRemoved => 'Dispositivo rimosso';

  @override
  String get deviceSignedOut => 'Dispositivo disconnesso dall’account';

  @override
  String get deviceStatusChangedRefreshAndTryAgain =>
      'Lo stato del dispositivo è cambiato. Aggiorna e riprova.';

  @override
  String get deviceTagBlue => 'Blu';

  @override
  String get deviceTagColor => 'Colore etichetta';

  @override
  String get deviceTagGreen => 'Verde';

  @override
  String get deviceTagNone => 'Colore predefinito';

  @override
  String get deviceTagOrange => 'Arancione';

  @override
  String get deviceTagPurple => 'Viola';

  @override
  String get deviceTagRed => 'Rosso';

  @override
  String get deviceUnavailable => 'Dispositivo al momento non disponibile';

  @override
  String get devices => 'Gestione dispositivi';

  @override
  String directAndRelayFailed(Object directError, Object relayError) {
    return 'Connessione non riuscita ($directError, $relayError)';
  }

  @override
  String directConnectionRetry(Object attempt, Object total) {
    return 'Nuovo tentativo di connessione diretta ($attempt/$total)…';
  }

  @override
  String get directP2PConnectionFailed =>
      'Tentativo di connessione diretta/P2P non riuscito';

  @override
  String get directVideoUdpPacketSize =>
      'Dimensione pacchetti video UDP in connessione diretta';

  @override
  String get directoryListingExpired =>
      'La cartella remota è cambiata o l’elenco è scaduto. Aggiornalo.';

  @override
  String get disablePrivacyScreen => 'Disattiva schermo privacy';

  @override
  String get disabled => 'Disattivato';

  @override
  String get disconnect => 'Disconnetti';

  @override
  String get disconnectAndBlockHint =>
      'La sessione in corso verrà interrotta e l’altro account non potrà più controllare i dispositivi del tuo account.';

  @override
  String get disconnectDisplay => 'Disconnetti schermo aggiuntivo';

  @override
  String get disconnectLabel => 'Interrompi connessione remota';

  @override
  String get disconnectRemoteControl => 'Interrompi controllo remoto';

  @override
  String get displayAlreadyConnected =>
      'Il dispositivo è già connesso come schermo aggiuntivo.';

  @override
  String displayAlreadyConnectedLabel(Object device) {
    return '«$device» è connesso come schermo aggiuntivo.';
  }

  @override
  String get displayDeviceBusy =>
      'Dispositivo remoto occupato. Impossibile usarlo come schermo aggiuntivo.';

  @override
  String get displayInvitationDeclined =>
      'L’altro dispositivo ha rifiutato la connessione come schermo aggiuntivo.';

  @override
  String displayInviteAccepted(Object device) {
    return '«$device» ha accettato. Configurazione dello schermo aggiuntivo…';
  }

  @override
  String displayInviteFailed(Object error) {
    return 'Invito non riuscito: $error';
  }

  @override
  String displayInviteSent(Object device) {
    return 'Invito come schermo aggiuntivo inviato a «$device». Conferma sul dispositivo di destinazione…';
  }

  @override
  String get displayMenu => 'Monitor';

  @override
  String get displayName => 'Nome visualizzato';

  @override
  String get displayNameChangeCooldown =>
      'Nome modificato da poco. Riprova più tardi.';

  @override
  String displayNameRetry(Object remaining) {
    return 'Potrai modificare il nome tra $remaining.';
  }

  @override
  String get displaySettings => 'Impostazioni schermo di sistema';

  @override
  String get download => 'Scarica';

  @override
  String get downloadComplete => 'Download completato';

  @override
  String get downloadIncompleteOrFileAlreadyExists =>
      'Download incompleto o file di destinazione già esistente';

  @override
  String get dragToRepositionScrollOrSlideToZoom =>
      'Trascina per spostare, usa la rotellina o il cursore per lo zoom';

  @override
  String get drives => 'Elenco unità';

  @override
  String get duplicateFilename => 'Nome file già in uso';

  @override
  String durationHours(Object hours) {
    return '$hours h';
  }

  @override
  String durationHoursMinutes(Object hours, Object minutes) {
    return '$hours h $minutes min';
  }

  @override
  String durationMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String durationMinutesSeconds(Object minutes, Object seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String durationSeconds(Object seconds) {
    return '$seconds s';
  }

  @override
  String get edit => 'Modifica';

  @override
  String get editDeviceAnnotations => 'Note ed etichette colorate';

  @override
  String get editMapping => 'Modifica inoltro porta';

  @override
  String get editMappingText => 'Modifica testo della mappatura';

  @override
  String get editText => 'Modifica testo';

  @override
  String get email => 'Email';

  @override
  String get emailAddress => 'Email';

  @override
  String get emailAddressDoesNotMatch => 'Gli indirizzi email non coincidono';

  @override
  String emailChangeCooldown(Object remaining) {
    return 'Puoi cambiare email una sola volta ogni 24 ore. Riprova tra $remaining.';
  }

  @override
  String get emailChangeLimit =>
      'Puoi cambiare email una sola volta ogni 24 ore. Riprova più tardi.';

  @override
  String get emailNotLinked => 'Nessuna email associata';

  @override
  String get emailVerificationCode => 'Codice ricevuto via email';

  @override
  String get emailCodeSpamHint =>
      'Se hai richiesto il codice ma non hai ricevuto l’email, controlla la posta indesiderata.';

  @override
  String get enable2Fa => 'Attiva 2FA';

  @override
  String get enableClipboardFilePastingByDefault =>
      'Consenti di incollare file dagli appunti per impostazione predefinita';

  @override
  String get enableFixedSecurityCode => 'Attiva codice di sicurezza fisso';

  @override
  String enableGamepadMapping(Object mapping) {
    return 'Attiva inoltro $mapping';
  }

  @override
  String get enableInput => 'Attiva input';

  @override
  String get enableMicrophoneMayPlayOnHost =>
      'Attiva microfono (l’audio potrebbe essere riprodotto sull’host)';

  @override
  String get enablePrivacyScreen => 'Attiva schermo privacy';

  @override
  String get enableSharedClipboardByDefault =>
      'Attiva gli appunti condivisi per impostazione predefinita';

  @override
  String get enableTargetFileTransfer =>
      'Attiva il trasferimento file autonomo sul dispositivo remoto. Se è già attivo, verifica che il dispositivo e il server supportino i trasferimenti con il controllo remoto disattivato.';

  @override
  String get enableWindowsFileTransfer =>
      'Trasferimento file autonomo disattivato. Attivalo sul dispositivo Windows di destinazione in «Impostazioni → Trasferimento file autonomo».';

  @override
  String get encoderMode => 'Modalità di codifica';

  @override
  String get encodingScaleHint =>
      'Limita la risoluzione del flusso codificato. Le immagini più grandi vengono ridotte in proporzione senza modificare la risoluzione fisica del monitor.';

  @override
  String get encodingSizeHint =>
      'Limita la risoluzione del flusso codificato. Le immagini più grandi vengono ridotte in proporzione senza modificare la risoluzione del monitor remoto.';

  @override
  String get encryptedTransport => 'Trasmissione cifrata';

  @override
  String get encryptionScopeHint =>
      'Se il server richiede la cifratura, la connessione resta cifrata anche con l’opzione disattivata.';

  @override
  String get engineIsnTReady => 'Motore non pronto';

  @override
  String get enter065535 => 'Inserisci un valore da 0 a 65535';

  @override
  String get enter6DigitCode => 'Inserisci il codice di verifica a 6 cifre.';

  @override
  String get enterAFolderOrApplicationPathExeApp =>
      'Inserisci il percorso della cartella o dell’app (.exe, .app)';

  @override
  String get enterANameAValidHostAndPorts =>
      'Inserisci un nome, un indirizzo di destinazione valido e porte da 1 a 65535.';

  @override
  String get enterAValidEmailAddress => 'Inserisci un indirizzo email valido.';

  @override
  String get enterAnAbsoluteLocalFolderPath =>
      'Inserisci il percorso assoluto di una cartella locale';

  @override
  String get enterAnotherDeviceS9DigitId =>
      'Inserisci l’ID a 9 cifre dell’altro dispositivo';

  @override
  String get enterAtLeast8Characters =>
      'Inserisci una password di almeno 8 caratteri';

  @override
  String get enterDeviceId => 'Inserisci l’ID dispositivo';

  @override
  String get enterEmailAddress => 'Inserisci l’indirizzo email';

  @override
  String enterFpsRange(Object min, Object max) {
    return 'Inserisci da $min a $max fps';
  }

  @override
  String get enterLoginKeyStartingWithOsmk =>
      'Inserisci una chiave di accesso che inizi con osmk_';

  @override
  String get enterPassword => 'Inserisci la password';

  @override
  String enterRangeFromOne(Object max) {
    return 'Inserisci un valore da 1 a $max';
  }

  @override
  String get enterRecoveryEmail => 'Inserisci l’email di recupero';

  @override
  String get enterText => 'Inserisci testo';

  @override
  String get enterTextLabel => 'Inserisci testo…';

  @override
  String get enterThe6DigitEmailCode => 'Inserisci il codice email a 6 cifre.';

  @override
  String get enterTheCodeFromYourAuthenticator =>
      'Inserisci il codice mostrato nell’app di autenticazione';

  @override
  String get enterYourLoginKey => 'Inserisci la chiave di accesso.';

  @override
  String get escReleasesTheMouse => 'Esc per sbloccare il mouse';

  @override
  String get establishingADirectConnection =>
      'Apertura della connessione diretta';

  @override
  String get exitFullscreen => 'Esci da schermo intero';

  @override
  String get exitPrivacyModeShortcut =>
      'Premi ⌃⌥⇧P su questo dispositivo per uscire dallo schermo privacy e disconnetterti.';

  @override
  String get extendThisScreen =>
      'Usa come schermo aggiuntivo di questo computer';

  @override
  String get extendedDisplay => 'Schermo aggiuntivo';

  @override
  String get extendedDisplayChange => 'Cambia';

  @override
  String get extendedDisplaySameAccount =>
      'Lo schermo aggiuntivo wireless è disponibile solo per i dispositivi dello stesso account.';

  @override
  String get externalQr => ' - Scansione esterna';

  @override
  String get failedToInitializeTheTransport =>
      'Inizializzazione del trasporto di rete non riuscita';

  @override
  String get failedToInitializeTheVideoCanvas =>
      'Impossibile mostrare lo schermo remoto. Riconnettiti.';

  @override
  String get failedToStartTheDecoder =>
      'Avvio della sessione di decodifica non riuscito';

  @override
  String get fileAccess => 'Accesso ai file';

  @override
  String get fileAccessRevoked =>
      'Autorizzazione al trasferimento file revocata';

  @override
  String get fileAlreadyExistsChooseAnotherLocalFolder =>
      'Esiste già un file locale con lo stesso nome. Scegli un’altra cartella.';

  @override
  String get fileChangedBeforeTransfer =>
      'File modificato prima del trasferimento';

  @override
  String get fileChannelConnected => 'Canale di trasferimento connesso';

  @override
  String get fileChannelDisconnected => 'Canale di trasferimento disconnesso';

  @override
  String get fileDirectConnectionFailed =>
      'Connessione diretta P2P non riuscita. Il trasferimento file supporta solo il P2P.';

  @override
  String get fileOperationTimedOut => 'Tempo scaduto per l’operazione sul file';

  @override
  String get fileProviderSettingsHint =>
      'Attiva il provider di file Osmium in «Elementi login ed estensioni» per seguire il trasferimento nel Finder.';

  @override
  String get fileReadyToPaste => 'File pronto per essere incollato';

  @override
  String get fileSaveConflict =>
      'Impossibile salvare il file. La destinazione esiste già o il disco non è disponibile.';

  @override
  String get fileTooLarge => 'File troppo grande';

  @override
  String get fileTransfer => 'Trasferimento file';

  @override
  String get fileTransferComplete => 'Trasferimento file completato';

  @override
  String get fileTransferDisconnected =>
      'Connessione per il trasferimento file interrotta';

  @override
  String get fileTransferFailed => 'Trasferimento file non riuscito';

  @override
  String fileTransferTitle(Object device) {
    return 'Trasferimento file - $device';
  }

  @override
  String get fixedCodeLengthHint =>
      'Il codice di sicurezza fisso deve contenere almeno 4 caratteri.';

  @override
  String get fixedFrameRate => 'Trasmetti a frequenza fotogrammi fissa';

  @override
  String get fixedSecurityCode => 'Usa codice di sicurezza fisso';

  @override
  String get fixedSecurityCodeLabel => 'Codice di sicurezza fisso';

  @override
  String get folderPath => 'Percorso cartella';

  @override
  String get folderUnavailable => 'Cartella non disponibile';

  @override
  String get frameRateLimit => 'Limite fotogrammi al secondo';

  @override
  String get fullControl => 'Mouse e tastiera abilitati';

  @override
  String get fullscreen => 'Schermo intero';

  @override
  String get fullscreenLabel => 'Vista a schermo intero';

  @override
  String gamepadBindingAssigned(Object button, Object target) {
    return '[$button] assegnato a $target';
  }

  @override
  String gamepadBindingCleared(Object button) {
    return 'Assegnazione di [$button] cancellata';
  }

  @override
  String gamepadListening(Object button) {
    return 'In attesa di un comando per [$button] - Premi un pulsante del controller o muovi una levetta…';
  }

  @override
  String get gamepadMapper => 'Mappatura del controller';

  @override
  String get gamepadTestHint =>
      'Fai clic su un pulsante o una levetta nell’immagine del controller per personalizzarne la mappatura.';

  @override
  String get general => 'Generali';

  @override
  String get generate => 'Genera casualmente';

  @override
  String get generatedMapping => 'Anteprima mappatura';

  @override
  String get grantAccess => 'Autorizza';

  @override
  String get grantFileAccess => 'Autorizza accesso ai file';

  @override
  String get grantMicrophoneAccess => 'Consenti l’accesso al microfono.';

  @override
  String get granted => 'Autorizzato';

  @override
  String get guide => 'Guide - Pulsante Home';

  @override
  String get hardwareEncoderUnavailable =>
      'Codifica hardware non disponibile sull’host. Usa la codifica automatica o controlla il driver grafico.';

  @override
  String get hardwareEncoding => 'Codifica hardware';

  @override
  String get hdrStreaming => 'Streaming HDR';

  @override
  String get hdrStreamingHint =>
      'Con HDR attivo sull’host, usa lo streaming PQ a 10 bit e il tone mapping automatico';

  @override
  String get hideCode => 'Nascondi codice di verifica';

  @override
  String get hidePerformanceStats => 'Nascondi statistiche prestazioni';

  @override
  String get holdStartForGamepadMouse =>
      'Tieni premuto Start per usare il controller come mouse';

  @override
  String hostCodecUnsupported(Object codec) {
    return 'L’host non supporta la modalità di codifica $codec attuale.';
  }

  @override
  String get hostControllerOnly => 'Solo host → client';

  @override
  String get hostDirectVideoUdpPacketSize =>
      'Dimensione pacchetti video UDP dell’host in connessione diretta';

  @override
  String hostEncoderInitFailed(Object codec) {
    return 'Impossibile inizializzare il codificatore video $codec dell’host';
  }

  @override
  String get hostEncoderStopped =>
      'Il codificatore video dell’host non risponde più. Connessione terminata. Riconnettiti.';

  @override
  String hostEncoderUnavailable(Object codec) {
    return 'L’host non supporta la codifica hardware $codec o non riesce ad avviarla. Cambia codec o usa la codifica automatica.';
  }

  @override
  String get hostEncryptionMismatch =>
      'Impostazioni di cifratura diverse. Attiva o disattiva la cifratura su entrambi i dispositivi.';

  @override
  String get hostEndedTheSession => 'L’host ha interrotto la connessione.';

  @override
  String get hostEngineUnavailable =>
      'Motore di controllo dell’host non disponibile.';

  @override
  String get hostPermissionsExpired =>
      'Autorizzazione al controllo remoto scaduta. Fai clic su «Autorizza connessione remota».';

  @override
  String get hostScreenCaptureInitializationFailed =>
      'Impossibile avviare l’acquisizione dello schermo sull’host';

  @override
  String get hostTimedOut => 'Tempo di risposta dell’host scaduto';

  @override
  String get hostTransferPermissionHint =>
      'Trasferimento file autonomo disattivato sul dispositivo remoto. Controlla le autorizzazioni nelle sue impostazioni.';

  @override
  String get hostVideoEncoderInitializationFailed =>
      'Impossibile inizializzare il codificatore video dell’host';

  @override
  String get hostVirtualAudioDriverIsUnavailable =>
      'Attivazione impossibile. Il driver audio virtuale dell’host non è pronto.';

  @override
  String get hostingRequiresMacos123OrLater =>
      'Per controllare questo Mac serve macOS 12.3 o successivo.';

  @override
  String get imagesMustBe20MbOrSmaller => 'L’immagine non può superare 20 MB';

  @override
  String get inProgress => 'In corso';

  @override
  String get inReview => 'In revisione';

  @override
  String get inUse => 'Controllato da remoto';

  @override
  String get incoming => 'Dispositivo controllato';

  @override
  String get incomingConnectionAlerts =>
      'Avvisi di controllo remoto in ingresso';

  @override
  String incomingConnectionPrompt(
    Object device,
    Object deviceId,
    Object action,
    Object ip,
  ) {
    return 'Richiesta del dispositivo «$device» - $deviceId: $action.\nIP di origine: $ip\n\nConsentire la connessione?';
  }

  @override
  String get incomingRemoteControlRequest => 'Richiesta di controllo remoto';

  @override
  String get incompatibleRemoteVersions =>
      'Le versioni di Osmium sono incompatibili. Aggiorna Osmium su entrambi i dispositivi e riprova.';

  @override
  String get incorrect2FaCodePleaseTryAgain =>
      'Codice monouso errato. Riprova.';

  @override
  String get incorrectAccessCode =>
      'Codice di controllo remoto errato. Il dispositivo remoto ha rifiutato l’accesso.';

  @override
  String get incorrectCode => 'Codice di verifica errato';

  @override
  String get incorrectEmailOrPassword => 'Email o password errata';

  @override
  String get inputControlNotAllowed =>
      'Il dispositivo remoto non ha ancora autorizzato il controllo con tastiera e mouse.';

  @override
  String get interfaceLanguage => 'Lingua dell’interfaccia';

  @override
  String get invalidAccessCode => 'Codice di accesso non valido';

  @override
  String get invalidAuthorizationSession =>
      'Sessione di autorizzazione non valida';

  @override
  String get invalidDeviceId =>
      'Identificativo del dispositivo remoto non valido';

  @override
  String get invalidOrRevokedLoginKey =>
      'Chiave di accesso non valida o rimossa';

  @override
  String get invalidQrSession => 'Sessione di scansione non valida';

  @override
  String get invalidResumeRequest =>
      'Richiesta di ripresa del trasferimento non valida';

  @override
  String get invalidServerAddress =>
      'Inserisci un indirizzo server valido o lascia vuoto per usare il server ufficiale predefinito.';

  @override
  String get invalidSessionOrAccessDenied =>
      'Sessione non valida o nessuna autorizzazione per questo dispositivo';

  @override
  String get invalidSignInQrCode =>
      'Codice QR di accesso inesistente o scaduto';

  @override
  String invertedAxis(Object axis) {
    return '$axis (inverso)';
  }

  @override
  String get inviting => 'Invio invito…';

  @override
  String itemCount(Object count) {
    return '$count elementi';
  }

  @override
  String get keyGenerationFailed => 'Generazione della chiave non riuscita';

  @override
  String get keyNegotiationFailed => 'Negoziazione della chiave non riuscita';

  @override
  String get keyboardAndMouse => 'Controllo di tastiera e mouse';

  @override
  String get keyboardMousePermissionHint =>
      'Nella finestra di sistema consenti il controllo sia della tastiera sia del mouse.';

  @override
  String get lanAddress => 'Indirizzo IPv4 locale del computer';

  @override
  String get lanAllow => 'I codici coincidono, abbina';

  @override
  String get lanAllowControl =>
      'Consenti ai dispositivi LAN di controllare questo computer';

  @override
  String get lanAuthorized => 'Dispositivi di controllo autorizzati';

  @override
  String get lanBusy => 'Dispositivo occupato. Riprova più tardi.';

  @override
  String get lanPairingRateLimited =>
      'Troppe richieste di abbinamento. Riprova più tardi.';

  @override
  String get lanInvalidPairingCode =>
      'Codice QR di abbinamento scaduto. Scansiona di nuovo il codice mostrato sul computer.';

  @override
  String get lanConnected => 'Connessione LAN stabilita';

  @override
  String get lanConnecting => 'Apertura della connessione diretta LAN';

  @override
  String get lanControlHint =>
      'I dispositivi vicini potranno richiedere l’abbinamento. Potranno connettersi solo dopo la verifica del codice e la tua autorizzazione.';

  @override
  String get lanDenied => 'Abbinamento o connessione annullati.';

  @override
  String get lanDirectHint => 'Non rilevato. Prova una connessione diretta.';

  @override
  String get lanDisconnected => 'Connessione LAN interrotta';

  @override
  String get lanEnableHostFirst =>
      'Attiva prima il controllo remoto su questo computer e concedi le autorizzazioni di sistema.';

  @override
  String get lanForgetHint =>
      'Alla prossima connessione dovrai ripetere l’abbinamento.';

  @override
  String get lanFull =>
      'Elenco abbinamenti pieno. Rimuovi i dispositivi che non usi più.';

  @override
  String get lanHostOnly => 'Consenti solo il controllo di questo computer';

  @override
  String get lanShowPairingQr => 'Abbina telefono tramite codice QR';

  @override
  String get lanHidePairingQr => 'Nascondi codice QR';

  @override
  String get lanPairingQrHint =>
      'Apri «Scansiona» in Osmium su un telefono della stessa LAN. La scansione autorizza subito l’abbinamento. Mostra il codice solo a dispositivi fidati. Si rinnova ogni minuto e scade quando lo usi una volta o lo nascondi.';

  @override
  String get lanPairingQrNoNetwork =>
      'Nessun indirizzo IPv4 locale disponibile. Connettiti alla LAN.';

  @override
  String get lanIdentityMismatch =>
      'Certificato non corrispondente. Verifica l’identità dell’altro dispositivo.';

  @override
  String get lanIncoming => 'Richiesta di abbinamento LAN';

  @override
  String get lanIncomingHint =>
      'Dopo l’abbinamento il dispositivo potrà accedere al computer tramite LAN. Accetta solo se sul dispositivo di controllo compare lo stesso codice.';

  @override
  String get lanInvalidAddress =>
      'Usa un indirizzo IPv4 della stessa LAN e una porta da 1024 a 65535.';

  @override
  String get lanMedia =>
      'Impossibile stabilire uno streaming cifrato sulla LAN.';

  @override
  String get lanNearbyAndPaired => 'Computer vicini e abbinati';

  @override
  String get lanNoPeers =>
      'Nessun computer trovato. Attiva il controllo LAN sull’altro computer o inserisci manualmente il suo indirizzo locale.';

  @override
  String get lanNotPaired => 'Non abbinato';

  @override
  String get lanPair => 'Abbina';

  @override
  String get lanPairClosed =>
      'Consenti l’abbinamento di nuovi dispositivi sul computer remoto con la versione precedente o aggiorna il client.';

  @override
  String get lanPort => 'Porta';

  @override
  String get lanProbe => 'Rileva';

  @override
  String get lanReject => 'Annulla abbinamento';

  @override
  String get lanRevoke => 'Revoca autorizzazione';

  @override
  String get lanRevoked =>
      'Dispositivo non autorizzato. Rimuovi l’abbinamento precedente e ripetilo.';

  @override
  String get lanSaved => 'Abbinato';

  @override
  String get lanScanning => 'Rilevamento in corso';

  @override
  String get lanSearch => 'Ripeti rilevamento';

  @override
  String get lanSearchFailed =>
      'Ricerca non riuscita. Controlla le autorizzazioni per la rete locale e la connessione.';

  @override
  String get lanStorage =>
      'Impossibile leggere o salvare i dati di abbinamento. Controlla l’archivio chiavi di sistema.';

  @override
  String get lanSuccess => 'Abbinamento riuscito';

  @override
  String get lanTimeout => 'Tempo scaduto per la richiesta LAN.';

  @override
  String get lanUnavailable =>
      'Connessione non riuscita. Verifica i permessi per la rete locale e le impostazioni LAN dell’altro dispositivo.';

  @override
  String get lanVerify => 'In attesa di conferma dell’abbinamento sul computer';

  @override
  String get lanVerifyHint =>
      'Controlla il codice sul computer remoto e autorizza l’abbinamento. Annulla se i codici non coincidono.';

  @override
  String get lanVerifying => 'Verifica del dispositivo LAN';

  @override
  String get lanWaiting =>
      'In attesa che il dispositivo abbinato torni sulla rete locale…';

  @override
  String get languageName => 'Italiano';

  @override
  String get languageSystem => 'Come nel sistema';

  @override
  String largeFolderLimit(Object count) {
    return 'Cartella molto grande. Massimo $count elementi visibili';
  }

  @override
  String get lastActiveTime => 'Ultima attività';

  @override
  String get lastLoginIp => 'IP dell’ultimo accesso';

  @override
  String get launchAtStartup => 'Avvia automaticamente all’accensione';

  @override
  String get launchAtStartupDescription =>
      'Avvia automaticamente Osmium al login.';

  @override
  String get launchExitedEarly =>
      'Il programma si è chiuso prima dell’apertura della finestra.';

  @override
  String get launchLocally => 'Avvia direttamente su questo computer';

  @override
  String get launchRemoteControl => 'Avvia e controlla da remoto';

  @override
  String get launchTargetNotFound =>
      'Nessun eseguibile valido nella cartella di destinazione.';

  @override
  String get launchVerifying =>
      'Verifica dello stato online del dispositivo, delle autorizzazioni e della cartella del programma…';

  @override
  String get launchWaitingForWindow =>
      'Verifica superata. Avvio del programma e attesa della finestra in primo piano…';

  @override
  String get launchWindowTimeout =>
      'La finestra non è passata in primo piano in tempo. Controlla lo stato del computer di destinazione.';

  @override
  String launchingApp(Object app) {
    return 'Avvio di $app';
  }

  @override
  String get layoutExchangeMore => 'Pagina successiva';

  @override
  String get layoutExchangePrevious => 'Pagina precedente';

  @override
  String get layoutIconRejectedBody =>
      'L’icona inviata per il layout dei tasti non è stata approvata. La modifica non è stata pubblicata. Nella cronologia pubblicazioni scegli un’icona conforme alle regole della community e invia di nuovo il layout.';

  @override
  String get layoutIconRejectedTitle =>
      'Icona del layout dei tasti non approvata';

  @override
  String get layoutShareMessageTitle => 'Nuovo layout dei tasti ricevuto';

  @override
  String get layoutShareSender => 'Condiviso da';

  @override
  String get leftBumperLb => 'LB - Pulsante dorsale sinistro';

  @override
  String get leftStickClickL3 => 'L3 - Pressione levetta sinistra';

  @override
  String get leftStickXAxis => 'Levetta sinistra, asse X';

  @override
  String get leftStickYAxis => 'Levetta sinistra, asse Y';

  @override
  String get leftTriggerLt => 'LT - Grilletto sinistro';

  @override
  String get light => 'Chiaro';

  @override
  String get limitFrameRateAndBitrate =>
      'Limita frequenza fotogrammi e bitrate';

  @override
  String get link => 'Collega';

  @override
  String get linkEmail => 'Associa email';

  @override
  String get linkEmailAndPasswordHint =>
      'Prima di procedere, associa un’email e imposta una password di accesso.';

  @override
  String get linked => 'Collegato';

  @override
  String get linkedAccountsLoadFailed =>
      'Impossibile verificare i collegamenti agli account di terze parti. Riprova più tardi.';

  @override
  String get linkingIncomplete => 'Collegamento incompleto';

  @override
  String linuxDecoderResolutionLimit(Object width, Object height) {
    return 'La risoluzione originale supera il limite di decodifica di Linux. Streaming richiesto a $width×$height.';
  }

  @override
  String get linuxDisplayRequirements =>
      'Il desktop attuale non supporta il controllo remoto. Usa X11 o un desktop Wayland con un portale per il controllo remoto.';

  @override
  String loadMoreCount(Object count) {
    return 'Carica altro ($count elementi visibili)';
  }

  @override
  String get loadingApps => 'Caricamento elenco programmi…';

  @override
  String get loadingLinkedAccounts =>
      'Verifica dei collegamenti agli account di terze parti…';

  @override
  String get local => 'Locale';

  @override
  String localDeviceLabel(Object device) {
    return '$device (locale)';
  }

  @override
  String get localListenerClosed => 'Ascolto locale interrotto.';

  @override
  String get localListenerFailed => 'Ascolto locale non riuscito.';

  @override
  String get localNetworkDevices => 'Dispositivi LAN';

  @override
  String get localPort => 'Porta locale';

  @override
  String get localPortListenFailed =>
      'Impossibile mettersi in ascolto sulla porta locale. Controlla se è già in uso.';

  @override
  String get lock => 'Blocca';

  @override
  String get lockAccount => 'Blocca account';

  @override
  String get lockAppWindowWhileControlled =>
      'Blocca finestra dell’app durante il controllo remoto';

  @override
  String get lockLabel => 'Blocca schermo';

  @override
  String get lockMouse => 'Blocca mouse';

  @override
  String get lockOnDisconnectHint =>
      'Blocca lo schermo locale al termine dello streaming. Osmium richiede il permesso di accessibilità.';

  @override
  String get lockScreenAfterAnIncomingStreamEnds =>
      'Blocca automaticamente lo schermo al termine dello streaming';

  @override
  String get locked => 'Bloccato';

  @override
  String get loggedInDevices => 'Dispositivi con accesso effettuato';

  @override
  String get loginHistoryPastYear => 'Accessi degli ultimi 12 mesi';

  @override
  String get loginKey => 'Chiave di accesso';

  @override
  String get loginPassword => 'Password di accesso';

  @override
  String get loginPasswordAlreadySet =>
      'Per questo account è già impostata una password di accesso.';

  @override
  String get manageBlacklist => 'Gestisci elenco di blocco';

  @override
  String get manageKeys => 'Gestisci chiavi';

  @override
  String get manualOnly => 'Solo manualmente';

  @override
  String get mappingPairHint =>
      'Separa con virgole le coppie «uscita:ingresso». Ogni uscita deve essere unica.';

  @override
  String get maximumCaptureFrameRate => 'Frequenza di acquisizione massima';

  @override
  String get maximumCaptureResolution => 'Risoluzione massima di acquisizione';

  @override
  String get maximumLimitOf10LoginKeysReached =>
      'Limite di chiavi di accesso raggiunto (massimo 10)';

  @override
  String get maximumQuickLaunchAppLimitReached100Apps =>
      'Limite di programmi di avvio rapido raggiunto (massimo 100)';

  @override
  String get maximumVideoBitrate => 'Bitrate video massimo';

  @override
  String get menuStart => 'Menu - Pulsante Menu';

  @override
  String get messageCenter => 'Centro messaggi';

  @override
  String get messageCenterDelete => 'Elimina messaggio';

  @override
  String get messageCenterDeleteBody =>
      'Il messaggio verrà eliminato dal centro messaggi nel cloud e da tutti i dispositivi connessi. Non potrai recuperarlo.';

  @override
  String get messageCenterDeleteFailed =>
      'Impossibile eliminare il messaggio. Aggiorna e riprova.';

  @override
  String get messageCenterDeleteSignIn => 'Accedi per eliminare i messaggi.';

  @override
  String get messageCenterDeleteTitle =>
      'Eliminare definitivamente questo messaggio?';

  @override
  String get messageCenterEmpty => 'Nessun messaggio';

  @override
  String get messageCenterLoadFailed =>
      'Impossibile caricare i messaggi. Riprova.';

  @override
  String get messageCenterMarkAllRead => 'Segna tutto come letto';

  @override
  String get messageCenterMore => 'Carica altro';

  @override
  String get messageNoEmail => 'Nessuna email associata';

  @override
  String get microphone => 'Microfono';

  @override
  String get microphonePassthrough => 'Inoltro del microfono';

  @override
  String get min4Characters => 'Almeno 4 caratteri';

  @override
  String get missingLoginCredentials => 'Credenziali mancanti';

  @override
  String get missingSignInCredentialsPleaseTryAgain =>
      'Credenziali mancanti. Riprova.';

  @override
  String get more => 'Altro';

  @override
  String get mouseInput => 'Mouse e comandi';

  @override
  String get multiControllerSupport => 'Consenti più controller';

  @override
  String get muteHostFailed =>
      'Impossibile cambiare lo stato dell’audio sull’host. Riprova.';

  @override
  String get muteHostSpeakers => 'Disattiva altoparlanti dell’host';

  @override
  String get muteHostSpeakersOnConnection =>
      'Disattiva altoparlanti dell’host alla connessione';

  @override
  String get muteWhenUnfocused =>
      'Disattiva audio quando la finestra non è attiva';

  @override
  String get muted => 'Audio disattivato';

  @override
  String get mutedLabel => 'Disattiva audio';

  @override
  String get myDevice => 'Dispositivo locale';

  @override
  String get myDevices => 'I miei dispositivi';

  @override
  String get name => 'Nome';

  @override
  String get navigationBack => 'Indietro';

  @override
  String get network => 'Rete';

  @override
  String get networkOsd => 'Monitoraggio rete in sovrimpressione';

  @override
  String get networkOsdLarge => 'Grande';

  @override
  String get networkOsdMedium => 'Medio';

  @override
  String get networkOsdSize => 'Dimensioni indicatore di rete';

  @override
  String get networkOsdSmall => 'Piccolo';

  @override
  String osdSignalProtocol(String protocol) {
    return 'Segnalazione $protocol';
  }

  @override
  String osdRelayProtocol(String protocol) {
    return 'Relay $protocol';
  }

  @override
  String get networkOsdTitle => 'Rete';

  @override
  String osdLossPercent(Object percent) {
    return 'Perdita pacchetti $percent%';
  }

  @override
  String get osdPositionLocked => 'Blocca posizione sovrimpressione';

  @override
  String get osdPositionReset => 'Ripristina posizione sovrimpressione';

  @override
  String get performanceOverlay => 'Prestazioni in sovrimpressione';

  @override
  String get networkAdapterWakeEnvironment =>
      'Schede di rete e condizioni di riattivazione';

  @override
  String networkException(Object error) {
    return 'Connessione di rete non riuscita: $error';
  }

  @override
  String get networkInterrupted => 'Connessione di rete interrotta';

  @override
  String get networkReconnecting => 'Rete interrotta. Riconnessione in corso…';

  @override
  String get newLoginKey => 'Nuova chiave di accesso';

  @override
  String get newPassword => 'Nuova password';

  @override
  String get newPasswordLabel => 'Imposta nuova password';

  @override
  String newVersionAvailable(Object version) {
    return 'Nuova versione $version disponibile';
  }

  @override
  String get noAccountFoundForThisEmailAddress =>
      'Nessun account associato a questo indirizzo email.';

  @override
  String get noAppsAddedYet => 'Nessun programma aggiunto';

  @override
  String get noControllerDetected => 'Nessun controller connesso';

  @override
  String get noDisplaysAvailable =>
      'Nessun dispositivo disponibile come schermo aggiuntivo';

  @override
  String get noDownloadLinkAvailable =>
      'Al momento non sono disponibili link di download.';

  @override
  String get noFoldersAvailable => 'Nessuna cartella disponibile al momento.';

  @override
  String get noLoginKeys => 'Nessuna chiave di accesso';

  @override
  String get noLoginRecordsInThePastYear =>
      'Nessun accesso negli ultimi 12 mesi';

  @override
  String get noRecentConnections => 'Nessuna connessione precedente';

  @override
  String get noRecoveryEmailSet => 'Nessuna email di recupero configurata';

  @override
  String get noRemoteControlRecordsInThePastYear =>
      'Nessuna sessione remota negli ultimi 12 mesi';

  @override
  String get noVideoReceived =>
      'Nessuna immagine ricevuta. Controlla la rete o cambia codec video e riprova.';

  @override
  String get notConnectedToSignalingYetTryAgainShortly =>
      'Server temporaneamente irraggiungibile. Riprova più tardi.';

  @override
  String get notGranted => 'Non autorizzato';

  @override
  String get notLinked => 'Non collegato';

  @override
  String get notSet => 'Non impostato';

  @override
  String get notSignedIn => 'Accesso non effettuato';

  @override
  String get notSignedInLabel => 'Accesso non effettuato';

  @override
  String noteCharacterLimit(Object max) {
    return 'Massimo $max caratteri per nota';
  }

  @override
  String get off => 'Chiudi';

  @override
  String get offLabel => 'Disattivato';

  @override
  String get offline => 'Offline';

  @override
  String get onStartupAndAfterSessions =>
      'Rinnova a ogni avvio e al termine di ogni sessione';

  @override
  String get onTheMacHostChooseAFolderUnder =>
      'Trasferimento file autonomo non autorizzato. Sul Mac di destinazione scegli una cartella in «Acquisizione e sicurezza → Accesso ai file» e attiva il trasferimento file autonomo.';

  @override
  String get online => 'Online';

  @override
  String get onlyRegularFilesCanBeUploaded =>
      'Puoi caricare solo file normali.';

  @override
  String get open => 'Apri';

  @override
  String get openLabel => 'Entra';

  @override
  String get openRemoteAssist => 'Apri assistenza remota';

  @override
  String get openSystemSettings => 'Apri Impostazioni di Sistema';

  @override
  String get openVerificationPage => 'Apri pagina di verifica';

  @override
  String get operatingSystem => 'Sistema operativo';

  @override
  String get operationFailed => 'Operazione non riuscita';

  @override
  String get option0ForAuto => '0: automatico';

  @override
  String get option2FaSessionExpiredPleaseSignInAgain =>
      'Tempo per la verifica in due passaggi scaduto. Accedi di nuovo.';

  @override
  String get option6DigitCode => 'Codice monouso';

  @override
  String get option6DigitVerificationCode => 'Codice di verifica a 6 cifre';

  @override
  String get orContinueWith => 'Altri metodi di accesso';

  @override
  String get outgoing => 'Dispositivo di controllo';

  @override
  String get p2PDirect => 'Connessione diretta P2P';

  @override
  String get parentFolder => 'Cartella superiore';

  @override
  String get partialFileExpired => 'File temporaneo scaduto';

  @override
  String get partnerDeviceId => 'ID dispositivo dell’altra persona';

  @override
  String get password => 'Password dell’account';

  @override
  String get passwordLabel => 'Verifica password';

  @override
  String get passwordMatchesAccount =>
      'La password non può coincidere con il nome utente o l’indirizzo email.';

  @override
  String get passwordMustBeBetween8And128Characters =>
      'La password deve contenere da 8 a 128 caratteri.';

  @override
  String passwordResetCooldown(Object remaining) {
    return 'Puoi reimpostare la password una sola volta ogni 24 ore. Riprova tra $remaining.';
  }

  @override
  String get passwordResetFailed => 'Reimpostazione password non riuscita';

  @override
  String get passwordResetLimit =>
      'Puoi reimpostare la password una sola volta ogni 24 ore. Riprova più tardi.';

  @override
  String get passwordResetSuccess =>
      'Password reimpostata. Accedi con la nuova password.';

  @override
  String get passwordsDoNotMatch => 'Le password non coincidono';

  @override
  String get passwordsDoNotMatchLabel => 'Le password non coincidono.';

  @override
  String get pasteFilesInFinder => 'Incolla file nel Finder';

  @override
  String get peerResponseTimeout => 'Tempo di conferma dell’host scaduto';

  @override
  String get permanentlyDeleteAccount => 'Eliminare definitivamente l’account?';

  @override
  String get physicalKeyboardShortcutsEnabled => 'Attivo';

  @override
  String get pickExecutable =>
      'La cartella contiene più eseguibili. Scegli il programma da avviare.';

  @override
  String get playHostAudio => 'Riproduci audio dell’host';

  @override
  String get playMicrophoneAudioOnHost =>
      'Riproduci audio del microfono sull’host';

  @override
  String get pleaseEnterAValidEmailAddress =>
      'Inserisci un indirizzo email valido.';

  @override
  String get pleaseEnterAValidUsername => 'Inserisci un nome utente valido.';

  @override
  String get pleaseEnterThe6DigitAuthenticatorCode =>
      'Inserisci il codice monouso a 6 cifre.';

  @override
  String get pleaseLinkAnEmailAddressFirst => 'Associa prima un’email';

  @override
  String portAccessPrompt(Object device, Object target) {
    return 'Il dispositivo «$device» chiede di accedere a $target tramite questo computer.';
  }

  @override
  String get portEnabled => 'Attivato';

  @override
  String get portMapping => 'Inoltro porte';

  @override
  String get portMappingRequirements =>
      'L’inoltro richiede una sessione remota cifrata con autorizzazione al controllo.';

  @override
  String get portMappingUnavailable =>
      'L’host non può attivare questo inoltro al momento.';

  @override
  String get portMappingUnsupported =>
      'L’altro dispositivo non supporta l’inoltro porte o il canale di trasmissione non è disponibile.';

  @override
  String get portPending => 'In attesa di conferma';

  @override
  String get portRuleAlreadyExists =>
      'Una regola su questo dispositivo usa già questa porta locale.';

  @override
  String get powerCommandRateLimit =>
      'Troppi comandi di alimentazione. Riprova tra qualche secondo.';

  @override
  String get powerRestart => 'Riavvia da remoto';

  @override
  String get powerTargetOffline =>
      'Computer di destinazione offline. Impossibile spegnerlo o riavviarlo.';

  @override
  String get preferredDisplay => 'Monitor preferito';

  @override
  String get preparingFileTransfer => 'Preparazione trasferimento file…';

  @override
  String get preparingRemoteConnection => 'Preparazione connessione remota…';

  @override
  String get preventSleepWhileStreaming =>
      'Impedisci sospensione durante lo streaming';

  @override
  String nativeDisplayResolution(
    Object width,
    Object height,
    Object refreshRate,
  ) {
    return 'Nativa $width×$height a $refreshRate Hz';
  }

  @override
  String get primary => ' (principale)';

  @override
  String get primaryDisplay => 'Monitor principale';

  @override
  String get privacyScreen => 'Schermo privacy';

  @override
  String get privacyScreenWallpaper => 'Sfondo dello schermo privacy';

  @override
  String get probingForADirectConnection =>
      'Ricerca di una connessione diretta';

  @override
  String get profileSecurity => 'Profilo e sicurezza';

  @override
  String get profileUpdated => 'Profilo aggiornato';

  @override
  String get qr => ' - Scansione';

  @override
  String get qrCodeExpired => 'Codice QR non più valido';

  @override
  String get qrCodeExpiredLabel =>
      'Codice QR scaduto. Aggiornalo sul computer e ripeti la scansione.';

  @override
  String get qrCodeSignIn => 'Accedi con codice QR';

  @override
  String get qrCodeSignatureCheckFailed =>
      'Verifica della firma del codice QR non riuscita';

  @override
  String get qrSignInFailedRefreshTheCode =>
      'Accesso tramite codice QR non riuscito. Aggiorna il codice.';

  @override
  String get qrSignInHint =>
      'Verifica che Osmium sia aperto sul telefono o tablet dello stesso account e che il dispositivo sia online.';

  @override
  String get qrSignInLocked =>
      'Account bloccato. Impossibile autorizzare l’accesso tramite codice QR.';

  @override
  String get quality => 'Qualità video';

  @override
  String get quickLaunch => 'Avvio rapido';

  @override
  String get quickLaunchFailed =>
      'Avvio non riuscito. Controlla la rete e lo stato del computer di destinazione e riprova.';

  @override
  String get quickLaunchIsDisabledOnTheTargetComputer =>
      'L’avvio rapido è disattivato sul computer di destinazione.';

  @override
  String get quickLaunchNoDevices =>
      'Nessun computer online dello stesso account ha l’avvio rapido attivo. Attiva «Consenti avvio rapido dei programmi» qui sopra o nelle impostazioni di un altro computer.';

  @override
  String get quickLaunchSignIn =>
      'Accedi allo stesso account prima di usare l’avvio rapido.';

  @override
  String get reEnterPassword => 'Inserisci di nuovo la password';

  @override
  String get received => 'Ricevuto';

  @override
  String receivedFilesCount(Object count) {
    return 'File ricevuti: $count';
  }

  @override
  String get receiverFailedToSaveFile =>
      'Il destinatario non ha potuto salvare il file';

  @override
  String get recentConnections => 'Connessioni recenti';

  @override
  String recommendedBitrate(Object mbps) {
    return 'Consigliato: $mbps Mbps';
  }

  @override
  String reconnectCooldown(Object seconds) {
    return 'Troppi tentativi. Riprova tra $seconds s.';
  }

  @override
  String get reconnectDevice => 'Riconnetti dispositivo';

  @override
  String get recoveryEmail => 'Email di recupero';

  @override
  String get recoveryEmailChangeLimit =>
      'Puoi modificare l’email di recupero una sola volta ogni 24 ore.';

  @override
  String get recoveryEmailCode => 'Codice dell’email di recupero';

  @override
  String get recoveryEmailMustDifferFromPrimaryEmail =>
      'L’email di recupero deve essere diversa da quella principale.';

  @override
  String recoveryEmailRetry(Object remaining) {
    return 'Potrai cambiare l’email di recupero tra $remaining.';
  }

  @override
  String get reduceProbeTrafficHint =>
      'Se il router causa interruzioni o scatti, attiva per ridurre le verifiche P2P simultanee';

  @override
  String get refresh => 'Aggiorna';

  @override
  String get refreshCode => 'Aggiorna codice';

  @override
  String get refreshDevicesAfterFailure =>
      'Operazione non riuscita. Aggiorna l’elenco dei dispositivi e riprova.';

  @override
  String get refreshFolder => 'Aggiorna cartella';

  @override
  String get refreshLabel => 'Aggiorna codice QR';

  @override
  String get refreshRemoteFolderHint =>
      'Cartella remota cambiata o elenco non valido. Aggiorna.';

  @override
  String get refreshingSignInState => 'Aggiornamento dello stato di accesso';

  @override
  String get registerSignIn => 'Completa la registrazione e accedi';

  @override
  String get relay => 'Relay';

  @override
  String relayQueuePosition(Object position, Object total) {
    return 'Relay saturo. Posizione $position di $total in coda.';
  }

  @override
  String get releaseMouse => 'Sblocca mouse';

  @override
  String get rememberRemoteAccessPermission =>
      'Ricorda autorizzazione al controllo remoto';

  @override
  String get remoteAccessUnavailableCheckAgain =>
      'Controllo remoto al momento non disponibile. Ripeti la verifica.';

  @override
  String get remoteAssist => 'Assistenza remota';

  @override
  String get remoteClipboardUnchanged => 'Non inviato agli appunti remoti';

  @override
  String remoteCommandSent(Object command) {
    return 'Comando «$command» inviato';
  }

  @override
  String get remoteControl => 'Controllo remoto';

  @override
  String get remoteControlBlacklist =>
      'Account bloccati per il controllo remoto';

  @override
  String get remoteControlDisabled =>
      'Il computer di destinazione non consente il controllo remoto.';

  @override
  String get remoteDevice => 'Dispositivo remoto';

  @override
  String get remoteDirectoryMissing =>
      'Cartella non trovata sul computer di destinazione. Controlla il percorso.';

  @override
  String get remoteFileLimitReached =>
      'Limite di visualizzazione dei file remoti raggiunto';

  @override
  String get remoteHistoryPastYear => 'Sessioni remote degli ultimi 12 mesi';

  @override
  String remotePermissionsRequired(Object count, Object permissions) {
    return 'Autorizza connessione remota (permessi mancanti: $count - $permissions)';
  }

  @override
  String get remotePower => 'Accensione e spegnimento da remoto';

  @override
  String get remotePowerActionFailed =>
      'Comando di alimentazione remota non riuscito';

  @override
  String get remotePowerCanTBeAppliedToThisDevice =>
      'Comandi di alimentazione da remoto non disponibili su questo dispositivo.';

  @override
  String get remotePowerDisabled =>
      'L’accensione e lo spegnimento da remoto sono disattivati sul computer di destinazione.';

  @override
  String remotePowerFailure(Object reason) {
    return 'Comando di alimentazione remota non riuscito ($reason)';
  }

  @override
  String get remotePowerLocked =>
      'Account bloccato. Comandi di alimentazione remota non disponibili.';

  @override
  String get remotePowerSameAccount =>
      'I comandi di alimentazione remota sono disponibili solo per i computer dello stesso account.';

  @override
  String get remotePowerSignIn =>
      'Accedi allo stesso account prima di usare i comandi di alimentazione da remoto.';

  @override
  String get remotePowerUnsupported =>
      'Il dispositivo remoto non supporta ancora l’accensione e lo spegnimento da remoto oppure l’indirizzo MAC non è ancora disponibile.';

  @override
  String get remoteUpdate => 'Aggiorna da remoto';

  @override
  String get remoteUpdateBusy =>
      'Il dispositivo remoto è in uso. Riprova quando sarà libero.';

  @override
  String get remoteUpdateCurrent =>
      'Sul dispositivo remoto è già installata l’ultima versione disponibile.';

  @override
  String get remoteUpdateFailed =>
      'Impossibile avviare l’aggiornamento da remoto. Riprova più tardi.';

  @override
  String remoteUpdatePrompt(Object device) {
    return 'Vuoi che $device cerchi e installi l’ultima versione disponibile? Durante l’aggiornamento il dispositivo sarà temporaneamente offline.';
  }

  @override
  String get remoteUpdateStarted =>
      'L’aggiornamento è iniziato sul dispositivo remoto.';

  @override
  String get remoteUpdateUnavailable =>
      'Il dispositivo è offline o non supporta ancora gli aggiornamenti da remoto.';

  @override
  String get remoteUpdateUnconfirmed =>
      'Nessuna conferma dal dispositivo remoto. Controllane lo stato più tardi.';

  @override
  String get remoteUser => 'Utente remoto';

  @override
  String get remoteWakeNotes => 'Istruzioni per l’accensione da remoto';

  @override
  String get removalFailed => 'Rimozione non riuscita';

  @override
  String get remove2Fa => 'Rimuovi 2FA';

  @override
  String get removeDevice => 'Rimuovi dispositivo';

  @override
  String get removeFromBlocklist => 'Rimuovere dall’elenco di blocco?';

  @override
  String removeItemPrompt(Object name) {
    return 'Rimuovere «$name»?';
  }

  @override
  String get removeQuickLaunchApp => 'Elimina voce di avvio rapido';

  @override
  String removeQuickLaunchPrompt(Object app) {
    return 'Rimuovere $app? I file del programma sul computer di destinazione verranno conservati.';
  }

  @override
  String get removeRecoveryEmail => 'Rimuovere l’email di recupero?';

  @override
  String get rename => 'Rinomina';

  @override
  String get renameDevice => 'Rinomina dispositivo';

  @override
  String get renameFailed => 'Impossibile rinominare';

  @override
  String requestFailure(Object reason) {
    return 'Richiesta non riuscita ($reason)';
  }

  @override
  String get requestingCloudRelay => 'Richiesta del relay cloud';

  @override
  String get resend => 'Richiedi di nuovo';

  @override
  String get resetPassword => 'Recupera o reimposta password';

  @override
  String get resetPasswordLabel => 'Conferma reimpostazione password';

  @override
  String get resetToBlack => 'Ripristina schermo nero';

  @override
  String get resetToStandardControllerLayout =>
      'Layout predefinito del controller standard ripristinato';

  @override
  String get resolution => 'Risoluzione';

  @override
  String get resolutionLimitHint =>
      'Limite di decodifica di Linux superato. Riduci il numero totale di pixel a un massimo di 16.777.216.';

  @override
  String get restart => 'Riavvia';

  @override
  String restartCommandSent(Object device, Object seconds) {
    return 'Comando di riavvio inviato a «$device». Il computer si riavvierà tra circa $seconds s.';
  }

  @override
  String get restore => 'Ripristina';

  @override
  String get restoreAccessibilityHint =>
      'Blocco automatico non disponibile. Ripristina i permessi di accessibilità di Osmium.';

  @override
  String get restoreDefaults => 'Ripristina layout predefinito';

  @override
  String get restoreHostSpeakers => 'Riattiva altoparlanti dell’host';

  @override
  String get restoreTheDefaultLayout => 'Ripristinare il layout predefinito?';

  @override
  String resumeConnectionTo(Object target) {
    return 'Ripristina l’ultima connessione interrotta - $target';
  }

  @override
  String get resumeEnterCode =>
      'Inserisci di nuovo il codice di controllo remoto.';

  @override
  String get resumeTransferFailed =>
      'Impossibile riprendere l’ultimo trasferimento';

  @override
  String get reuseHostPermissions =>
      'Riutilizza se possibile i permessi esistenti alla riattivazione';

  @override
  String get reverseControlPrompt =>
      'Il dispositivo di destinazione sta controllando questo computer. Interrompi prima la sessione.';

  @override
  String get reverseScrollDirection => 'Inverti lo scorrimento della rotellina';

  @override
  String get revoke => 'Annulla';

  @override
  String get revokeLoginKey => 'Revocare la chiave di accesso?';

  @override
  String get rightBumperRb => 'RB - Pulsante dorsale destro';

  @override
  String get rightStickClickR3 => 'R3 - Pressione levetta destra';

  @override
  String get rightStickXAxis => 'Levetta destra, asse X';

  @override
  String get rightStickYAxis => 'Levetta destra, asse Y';

  @override
  String get rightTriggerRt => 'RT - Grilletto destro';

  @override
  String get sameAccount => 'Stesso account';

  @override
  String get sameAccountControlOnly =>
      'Solo i dispositivi collegati allo stesso account possono controllare il computer di destinazione.';

  @override
  String get saveLoginKey => 'Salva chiave di accesso';

  @override
  String get scanWithOsmiumMobileApp => 'Scansiona con Osmium sul telefono';

  @override
  String get scannedCompleteVerificationOnPhone =>
      'Codice QR scansionato. Completa la verifica di sicurezza sul telefono.';

  @override
  String get screenCaptureTimedOut =>
      'Tempo di acquisizione dello schermo scaduto.';

  @override
  String get screenLockFailed =>
      'Blocco automatico non riuscito. Verifica i permessi di accessibilità di Osmium.';

  @override
  String get screenLocked => 'Schermo bloccato';

  @override
  String get screenRecording => 'Registrazione schermo';

  @override
  String get screenRecordingPermissionHint =>
      'Prima autorizza Osmium a registrare lo schermo in Impostazioni di Sistema.';

  @override
  String get screenRecordingSettingsHint =>
      'Questa copia di Osmium non ha il permesso di registrare lo schermo. Se «Registrazione schermo e audio di sistema» è già attiva, chiudi completamente l’app e riaprila oppure consulta la guida alle autorizzazioni.';

  @override
  String get screenSharing => 'Condivisione schermo';

  @override
  String get screenSharingCancelled =>
      'Autorizzazione alla condivisione annullata. Fai clic su «Autorizza connessione remota» per richiederla di nuovo.';

  @override
  String get screenSharingFailed =>
      'Impossibile condividere lo schermo. Controlla il collegamento del monitor e i permessi di registrazione schermo e accessibilità.';

  @override
  String get screenSharingStopped =>
      'Condivisione schermo interrotta. Verifica i permessi o riattiva «Consenti controllo remoto».';

  @override
  String screenSharingWith(Object controller) {
    return 'Condivisione schermo in corso - $controller';
  }

  @override
  String get secureAccountHint =>
      'In «Profilo» associa un’email e imposta una password per usare l’accensione e lo spegnimento da remoto.';

  @override
  String get securityCheckCancelled => 'Verifica anti-bot annullata';

  @override
  String get securityVerification => 'Verifica di sicurezza';

  @override
  String get selectPc => 'Scegli computer';

  @override
  String get sendClipboard => 'Invia appunti';

  @override
  String get sendCodeAndContinue => 'Richiedi codice e continua';

  @override
  String get sendFile => 'Invia file';

  @override
  String get sendInvite => 'Invia invito';

  @override
  String get sent => 'Inviato';

  @override
  String get sentToRemoteClipboard => 'Inviato agli appunti remoti';

  @override
  String get serverUnreachableTitle => 'Impossibile connettersi al server';

  @override
  String get serviceTemporarilyUnavailable =>
      'Servizio al momento non disponibile. Riprova più tardi.';

  @override
  String get sessionAccount => 'Accesso e account';

  @override
  String get sessionActionsPaused =>
      'Questo computer è controllato da remoto. Operazioni remote sospese.';

  @override
  String sessionConnected(Object device) {
    return 'Connesso - $device';
  }

  @override
  String get sessionEncryptionMismatch =>
      'Impostazioni di cifratura diverse. Attiva o disattiva la cifratura sia sull’host sia sul client.';

  @override
  String get sessionEnded => 'Sessione terminata';

  @override
  String get sessionExpiredPleaseSignInAgain =>
      'La sessione non è più valida. Accedi di nuovo.';

  @override
  String get sessionExpiredPleaseTryAgain => 'Verifica scaduta. Riprova.';

  @override
  String get sessionLoadFailed =>
      'La finestra di controllo remoto non ha ricevuto i dati di connessione. Chiudila e riconnettiti.';

  @override
  String get sessionNoLongerActive =>
      'Il controllo remoto è terminato o l’account di controllo è cambiato. Verifica la sessione in corso.';

  @override
  String get sessionResponseTimeout =>
      'Nessun esito ricevuto. Verifica lo stato della sessione in corso.';

  @override
  String get sessionStartUnavailable =>
      'Al momento non puoi avviare il controllo remoto da questo computer.';

  @override
  String get sessionWindowAlreadyOpen =>
      'Finestra di controllo remoto già aperta per questo dispositivo';

  @override
  String get setEmail => 'Imposta email';

  @override
  String get setPassword => 'Imposta password';

  @override
  String get setRecoveryEmail => 'Imposta email di recupero';

  @override
  String get setUpTwoStepVerification => 'Configura verifica in due passaggi';

  @override
  String get settings => 'Impostazioni';

  @override
  String shareDeviceCredentials(Object deviceId, Object accessCode) {
    return 'ID dispositivo Osmium: $deviceId | Codice di controllo remoto: $accessCode';
  }

  @override
  String get sharedFoldersHint =>
      'I dispositivi dello stesso account possono sfogliare, caricare e scaricare file nei limiti dei permessi di sistema. L’attivazione manuale consente i trasferimenti anche a controllo remoto disattivato. Disattivando l’opzione interrompi le connessioni file autonome e ne impedisci di nuove.';

  @override
  String sharedLayoutDescription(Object layout) {
    return 'È stato condiviso con te il layout dei tasti «$layout».';
  }

  @override
  String get sharingThisPc => 'Questo computer è controllato da remoto';

  @override
  String get showCode => 'Mostra codice di verifica';

  @override
  String get showMenuBarIcon => 'Mostra icona nella barra dei menu';

  @override
  String get showNotificationOnConnection =>
      'Mostra notifica di sistema alla connessione';

  @override
  String get showPerformanceHudByDefault =>
      'Mostra per impostazione predefinita le prestazioni in sovrimpressione';

  @override
  String get showPerformanceStats => 'Mostra statistiche prestazioni';

  @override
  String get showSameAccountDevicesInSidebar =>
      'Mostra i dispositivi dello stesso account nella barra laterale';

  @override
  String showSidebarItem(Object item) {
    return 'Mostra $item nella barra laterale';
  }

  @override
  String get showThisDeviceInSidebar =>
      'Mostra questo dispositivo nella barra laterale';

  @override
  String get shutDown => 'Spegni';

  @override
  String get shutDownLabel => 'Spegni da remoto';

  @override
  String shutdownCommandSent(Object device, Object seconds) {
    return 'Comando di spegnimento inviato a «$device». Il computer si spegnerà tra circa $seconds s.';
  }

  @override
  String get sidebar => 'Mostra nella barra laterale';

  @override
  String get signIn => 'Vai all’accesso';

  @override
  String get signInCancelled =>
      'Questo accesso con codice QR è stato annullato.';

  @override
  String get signInFailed => 'Accesso non riuscito';

  @override
  String get signInLabel => 'Accedi a un account esistente';

  @override
  String get signInMethodAlreadyLinked =>
      'Questo account è già collegato alla piattaforma.';

  @override
  String get signInMethodUnavailable =>
      'Metodo di accesso al momento non disponibile. Riprova più tardi o accedi tramite email.';

  @override
  String get signInNow => 'Accedi ora';

  @override
  String get signInRequired => 'Accedi prima al tuo account.';

  @override
  String get signInToInitiateRemoteControl =>
      'Accedi prima di avviare il controllo remoto.';

  @override
  String get signInToTheSameAccountToEnable =>
      'Accedi allo stesso account prima di attivare il trasferimento file.';

  @override
  String get signInToTheSameAccountToUse =>
      'Accedi allo stesso account per usare lo schermo aggiuntivo wireless.';

  @override
  String get signInToUseWirelessDisplays =>
      'Accedi per usare lo schermo aggiuntivo wireless.';

  @override
  String get signInToYourOsmiumAccountFirst => 'Accedi prima a Osmium.';

  @override
  String get signInWasNotCompletedPleaseTryAgain =>
      'Autorizzazione all’accesso incompleta. Riprova.';

  @override
  String get signInWithLoginKey => 'Accedi con la chiave di accesso';

  @override
  String get signInWithTheSameAccountOnMobile =>
      'Entro 30 giorni, con lo stesso account, apri «Profilo - Laboratorio dei tasti - Posta in arrivo» sul telefono o «Layout dei tasti - Gestisci layout - Posta in arrivo» su Windows. Controlla i tasti e scegli «Conferma ricezione».';

  @override
  String get signOut => 'Esci';

  @override
  String get signOutLabel => 'Disconnetti dispositivo';

  @override
  String get signOutOfThisAccount => 'Uscire dall’account attuale?';

  @override
  String signOutPrompt(Object account) {
    return 'Uscire da «$account»?';
  }

  @override
  String get signalingDisconnectedPleaseTryAgain =>
      'Connessione al server interrotta. Riprova.';

  @override
  String get signalingIsnTAvailableTryAgainShortly =>
      'Server temporaneamente irraggiungibile. Riprova più tardi.';

  @override
  String get signalingServer => 'Server di segnalazione';

  @override
  String get signalingServerDisconnected => 'Nessuna connessione al server';

  @override
  String get signalingUnavailable =>
      'Server irraggiungibile. Controlla la rete e riprova.';

  @override
  String get signalingUnavailableTryAgain =>
      'Impossibile connettersi al server. Riprova.';

  @override
  String get signedInAccountDevices =>
      'Dispositivi connessi allo stesso account';

  @override
  String get signingIn => 'Accesso in corso…';

  @override
  String get softwareEncoding => 'Codifica software';

  @override
  String get softwareUpdate => 'Aggiornamento software';

  @override
  String get sourceFileChanged => 'File di origine modificato';

  @override
  String get sourceFileChangedRefreshAndTryAgain =>
      'Il file di origine è cambiato. Aggiorna e riprova.';

  @override
  String get standaloneFileTransfer => 'Trasferimento file autonomo';

  @override
  String get standaloneTransfersRequireTheSameAccount =>
      'Trasferimento file autonomo solo tra dispositivi dello stesso account';

  @override
  String get standardMode => 'Standard';

  @override
  String startFolder(Object path) {
    return 'Cartella iniziale: $path';
  }

  @override
  String get startRemoteAssist => 'Avvia assistenza remota';

  @override
  String get startRemoteControl => 'Avvia controllo remoto';

  @override
  String get startViewing => 'Avvia visualizzazione';

  @override
  String get startingHardwareLowLatencyDecoding =>
      'Avvio della decodifica hardware a bassa latenza';

  @override
  String get startingVideoDecoder => 'Avvio decodifica video';

  @override
  String stepProgress(Object current, Object total) {
    return 'Passaggio $current di $total';
  }

  @override
  String get streamAuthenticationFailed =>
      'Autenticazione del flusso non riuscita';

  @override
  String streamStats(Object lossPercent, Object decodeMillis) {
    return 'Perdita pacchetti $lossPercent%  -  Decodifica $decodeMillis ms';
  }

  @override
  String get streamSystemAudio => 'Trasmetti audio di sistema';

  @override
  String get streamWindowMode => 'Modalità finestra dello streaming';

  @override
  String get stunPort => 'Porta STUN';

  @override
  String get swapABAndXYFaceButtons =>
      'Scambia i pulsanti A/B e X/Y del controller';

  @override
  String get smartMouseMode => 'Mouse intelligente';

  @override
  String get swapMouseButtons => 'Scambia i tasti destro e sinistro del mouse';

  @override
  String switchingDisplay(Object display) {
    return 'Passaggio al monitor $display';
  }

  @override
  String get syncThisClipboard =>
      'Consenti sincronizzazione degli appunti locali';

  @override
  String get syncingClipboard => 'Sincronizzazione appunti in corso';

  @override
  String get systemScreenPickerHint =>
      'Nella finestra di sistema scegli lo schermo da condividere.';

  @override
  String get systemService => 'Servizio di sistema per accesso non presidiato';

  @override
  String get systemServiceActionFailed =>
      'Aggiornamento del servizio di sistema non riuscito';

  @override
  String get systemServiceActive => 'Installato';

  @override
  String get systemServiceCredentialHint =>
      'Accedi all’account o attiva un codice di sicurezza fisso per connetterti prima del login di sistema.';

  @override
  String get systemServiceDescription =>
      'Dopo l’avvio o il logout, Osmium resta in background e consente la connessione remota alla schermata di login di macOS. Con FileVault attivo devi prima sbloccare il disco.';

  @override
  String get systemServiceInactive => 'Non installato';

  @override
  String get systemServiceInstall => 'Installa';

  @override
  String get systemServiceInstalledToast => 'Servizio di sistema installato';

  @override
  String get systemServiceMoveToApplications =>
      'Sposta prima Osmium nella cartella «Applicazioni».';

  @override
  String get systemServiceNeedsRepair => 'Riparazione necessaria';

  @override
  String get systemServiceNeedsRepairHint =>
      'Il percorso del servizio non corrisponde all’app attuale. Serve una riparazione.';

  @override
  String get systemServiceReinstall => 'Reinstalla';

  @override
  String get systemServiceRepair => 'Ripara';

  @override
  String get systemServiceUninstall => 'Disinstalla';

  @override
  String get systemServiceUninstallMessage =>
      'Dopo la disinstallazione non potrai connetterti da remoto a questo Mac prima del login di macOS.';

  @override
  String get systemServiceUninstallTitle =>
      'Disinstallare il servizio di sistema?';

  @override
  String get systemServiceUninstalledToast =>
      'Servizio di sistema disinstallato';

  @override
  String get systemSettings => 'Impostazioni di Sistema';

  @override
  String get targetAddress => 'Indirizzo di destinazione';

  @override
  String get targetAlreadyControlled =>
      'Il dispositivo remoto è controllato da un altro dispositivo.';

  @override
  String get targetComputerDoesNotBelongToYourAccount =>
      'Operazione non disponibile. Il dispositivo di destinazione non appartiene a questo account.';

  @override
  String get targetComputerIsCurrentlyOffline =>
      'Computer di destinazione offline. Impossibile verificare o avviare il programma.';

  @override
  String get targetConnectionTimeout =>
      'Tempo di connessione scaduto. Verifica che il dispositivo remoto sia online.';

  @override
  String get targetDeviceHasDisabledRemoteControl =>
      'Il controllo remoto è disattivato sul dispositivo di destinazione.';

  @override
  String get targetOffline => 'Dispositivo remoto offline';

  @override
  String get targetPort => 'Porta di destinazione';

  @override
  String get targetSessionBusy =>
      'Sul computer di destinazione è in corso un’altra sessione remota. Riprova più tardi.';

  @override
  String get taskManager => 'Gestione attività';

  @override
  String get temporaryCode => 'Accesso diretto con codice temporaneo';

  @override
  String get temporaryCodeRefreshPolicy => 'Rinnovo del codice temporaneo';

  @override
  String terminalAccessPrompt(Object device) {
    return 'Il dispositivo $device chiede di aprire un terminale su questo computer. Se accetti, potrà eseguire comandi con i privilegi dell’utente locale.';
  }

  @override
  String get theAccountIsLockedUnlockItFirst =>
      'Account bloccato. Sbloccalo prima.';

  @override
  String get theCodeExpiredRequestANewOne =>
      'Codice scaduto. Richiedine uno nuovo.';

  @override
  String get theDeviceDidNotAcceptTheFileChannel =>
      'Il dispositivo remoto non ha accettato il canale di trasferimento';

  @override
  String get theDeviceIsBusyWithAnotherFile =>
      'Il dispositivo remoto sta elaborando altri file';

  @override
  String get theHostDeclinedTheConnection =>
      'L’host di destinazione ha rifiutato la connessione';

  @override
  String get theHostRefusedTheTransfer => 'Ricezione rifiutata dall’host';

  @override
  String get theMailServerTimedOutTryAgainLater =>
      'Tempo di risposta del server di posta scaduto. Riprova più tardi.';

  @override
  String get theOtherSideDeclinedThisConnection =>
      'L’altra parte ha rifiutato la connessione.';

  @override
  String get theQrCodeChangedPleaseScanAgain =>
      'Lo stato del codice QR è cambiato. Ripeti la scansione.';

  @override
  String get theRemoteDeviceDeclinedThisMapping =>
      'L’host ha rifiutato questo inoltro.';

  @override
  String get theTargetDeviceDidNotAuthorizeThisAction =>
      'Il dispositivo remoto non ha autorizzato l’operazione';

  @override
  String get theTargetDeviceIsCurrentlyOffline =>
      'Il dispositivo remoto è attualmente offline.';

  @override
  String get themeColorReset => 'Ripristina predefiniti';

  @override
  String get thirdPartySignInAccounts => 'Account di terze parti collegati';

  @override
  String get thirdPartySignInIsTemporarilyUnavailable =>
      'Metodi di accesso di terze parti momentaneamente non disponibili';

  @override
  String get thisActionCannotBeUndone => 'Questa azione è irreversibile.';

  @override
  String get thisAppIsLocatedOnTheCurrentComputer =>
      'Il programma si trova su questo computer, che non può controllare sé stesso. Aprilo qui oppure usa questa icona da un telefono o un altro computer con lo stesso account per avviarlo da remoto.';

  @override
  String get thisDevice => 'Questo dispositivo';

  @override
  String get thisDeviceCannotHandleTheFilePath =>
      'Il dispositivo remoto non può elaborare questo percorso file.';

  @override
  String thisDeviceDetails(Object name, Object deviceId) {
    return '$name - $deviceId - Locale';
  }

  @override
  String get thisDeviceDoesNotSupportWirelessDisplays =>
      'Il dispositivo remoto non supporta lo schermo aggiuntivo wireless';

  @override
  String get thisDeviceHasNoMappings =>
      'Nessun inoltro porte configurato per questo dispositivo.';

  @override
  String thisDeviceLabel(Object device) {
    return '$device (locale)';
  }

  @override
  String get thisEmailAddressIsAlreadyRegistered =>
      'Questo indirizzo email è già registrato.';

  @override
  String get thisEmailIsAlreadyInUse => 'Questo indirizzo email è già in uso.';

  @override
  String get thisPcRemotePower =>
      'Accensione e spegnimento da remoto di questo computer';

  @override
  String get thisServerDoesnTAcceptSignUpsYet =>
      'Registrazioni non ancora aperte su questo server';

  @override
  String get thisServerHasnTConfiguredEmailDeliveryYet =>
      'Invio dei codici via email non configurato sul server';

  @override
  String get thisSignInRequestWasCancelled => 'Richiesta di accesso annullata';

  @override
  String timeoutCountdown(Object seconds) {
    return 'Tempo rimasto: $seconds s';
  }

  @override
  String get todaysRegistrationLimitHasBeenReached =>
      'È stato raggiunto il limite giornaliero di registrazioni.';

  @override
  String get toggleConfirmationPrompt =>
      'Attiva o disattiva la richiesta di conferma delle connessioni';

  @override
  String get tooManyAttemptsTryAgainLater =>
      'Troppi tentativi. Riprova più tardi.';

  @override
  String get tooManyIncorrectAttemptsTryAgainLater =>
      'Troppi indirizzi email errati. Riprova più tardi.';

  @override
  String get tooManyIncorrectCodesRequestANewOne =>
      'Hai inserito troppi codici errati. Richiedine uno nuovo.';

  @override
  String get tooManyItemsInFolder => 'La cartella contiene troppi elementi';

  @override
  String get tooManyRequestsPleaseTryAgainShortly =>
      'Troppe richieste. Riprova più tardi.';

  @override
  String get tools => 'Strumenti';

  @override
  String get transferFailed => 'Trasferimento non riuscito';

  @override
  String get transferTimedOut => 'Tempo di trasferimento scaduto';

  @override
  String get transferringClipboardFiles =>
      'Trasferimento dei file negli appunti';

  @override
  String get turnOffEndToEndEncryption =>
      'Disattivare la cifratura end-to-end?';

  @override
  String get turnOffMicrophone => 'Disattiva microfono';

  @override
  String get turnOffTwoStepVerification =>
      'Disattivare la verifica in due passaggi?';

  @override
  String get twoFactorAuthentication2Fa => 'Verifica in due passaggi (2FA)';

  @override
  String get unableToOpenTheDownloadLink =>
      'Impossibile aprire il link di download';

  @override
  String get unexpectedVerificationDomain =>
      'Dominio di verifica anomalo. Richiesta rifiutata.';

  @override
  String get unknown => 'Sconosciuto';

  @override
  String get unknownLocation => 'Posizione sconosciuta';

  @override
  String get unlink => 'Scollega';

  @override
  String unlinkAccountPrompt(Object provider) {
    return 'Scollegare $provider?';
  }

  @override
  String get unlock => 'Sblocca';

  @override
  String get unlockAccount => 'Sblocca account';

  @override
  String get unlockUltraBitrate => 'Sblocca bitrate molto elevati';

  @override
  String get unmute => 'Riattiva audio';

  @override
  String get unsafeDestinationVolume =>
      'Il disco di destinazione non supporta il salvataggio sicuro. Scegli un altro disco.';

  @override
  String get unsafeFileDestination =>
      'Il disco locale non supporta il salvataggio sicuro. Scegli un altro disco.';

  @override
  String get unsupportedEncoderConfig =>
      'L’host non supporta la configurazione di codifica attuale.';

  @override
  String get unsupportedSignInMethod => 'Metodo di accesso non supportato';

  @override
  String get up => 'Livello superiore';

  @override
  String get upToDate => 'Versione già aggiornata';

  @override
  String get update => 'Aggiorna';

  @override
  String get upload => 'Carica';

  @override
  String get uploadComplete => 'Caricamento completato';

  @override
  String get uploadIncomplete => 'Caricamento incompleto';

  @override
  String get useAsExtendedDisplay => 'Usa come schermo aggiuntivo';

  @override
  String get useEvenDimensionsSuchAs19201080 =>
      'Inserisci una risoluzione valida con valori pari, ad esempio 1920×1080.';

  @override
  String get username => 'Nome utente';

  @override
  String get verification => 'Verifica via email';

  @override
  String verificationCodeSentTo(Object email) {
    return 'Inserisci il codice a 6 cifre per $email.';
  }

  @override
  String get verificationEmailFailed =>
      'Impossibile inviare il codice via email. Riprova più tardi.';

  @override
  String get mailRejected =>
      'Il server del destinatario ha rifiutato l’email. Controlla l’indirizzo o scegli un altro metodo di verifica.';

  @override
  String get errorCodeReference => 'Tabella dei codici di errore';

  @override
  String get errorCodeReferenceOpen => 'Vedi tabella';

  @override
  String get errorCodeReferenceUnavailable =>
      'Impossibile leggere la tabella locale dei codici di errore.';

  @override
  String get verificationExpired => 'Verifica scaduta';

  @override
  String get verificationExpiredPleaseTryAgain => 'Verifica scaduta. Riprova.';

  @override
  String get verificationFailed => 'Verifica non riuscita';

  @override
  String get verificationLabel => 'Metodo di verifica:';

  @override
  String get verificationRateLimit =>
      'Troppi codici richiesti. Riprova più tardi.';

  @override
  String get verifySignIn => 'Verifica e accedi';

  @override
  String get verifyingTheSecurityKey => 'Verifica della chiave di sicurezza';

  @override
  String get version => 'Versione software';

  @override
  String get video => 'Video';

  @override
  String get videoBitrate => 'Bitrate video';

  @override
  String get videoChangesHint =>
      'Puoi regolare qualità video, frequenza e codifica per la prossima connessione. Per modificare le autorizzazioni di accesso e la sicurezza devi prima disconnetterti.';

  @override
  String get videoCodec => 'Codec video';

  @override
  String get viewBack => 'View - Pulsante Visualizza';

  @override
  String get viewOnly => 'Solo visualizzazione';

  @override
  String get viewOnlyLabel => 'Solo visualizzazione';

  @override
  String get viewOnlyMode => 'Modalità spettatore';

  @override
  String get viewOnlyReconnectForInput =>
      'Solo visualizzazione (riconnettiti per richiedere il controllo)';

  @override
  String get viewRequest => 'Richiesta di visualizzazione ricevuta';

  @override
  String get viewThisScreen => 'Visualizza lo schermo di questo computer';

  @override
  String get virtualAudioAttachFailed =>
      'Impossibile collegare il dispositivo audio virtuale sull’host. Riprova.';

  @override
  String get virtualDisplayCreationFailed =>
      'L’host non ha potuto creare lo schermo esteso virtuale. Riprova.';

  @override
  String virtualDisplayDetails(
    Object width,
    Object height,
    Object refreshRate,
    Object index,
    Object suffix,
  ) {
    return '$width × $height - $refreshRate Hz - Schermo virtuale n. $index$suffix';
  }

  @override
  String get virtualDisplayRequirements =>
      'Sull’host manca il driver dello schermo esteso virtuale o il permesso di registrazione dello schermo.';

  @override
  String get virtualDisplaysRequireMacos123OrLater =>
      'Questa versione di macOS non supporta gli schermi estesi virtuali (serve macOS 12.3 o successivo).';

  @override
  String get visualControllerMapperLiveTester =>
      'Mappatura grafica e prova in tempo reale';

  @override
  String waitSeconds(Object seconds) {
    return 'Attendi $seconds s';
  }

  @override
  String get waitingForBrowserAuthorization =>
      'In attesa di autorizzazione nel browser';

  @override
  String get waitingForRelayPeer =>
      'In attesa dell’altro dispositivo sul relay';

  @override
  String get waitingForSystemPermission =>
      'In attesa dell’autorizzazione di sistema…';

  @override
  String get waitingForTheOtherDeviceToPaste =>
      'In attesa che i file vengano incollati sull’altro dispositivo';

  @override
  String wakeAlreadyOnline(Object device) {
    return '«$device» è già online. Non occorre riattivarlo.';
  }

  @override
  String get wakeOnLanRequirements =>
      'La riattivazione tramite rete richiede una connessione cablata. Attiva «Riattiva per l’accesso alla rete» nelle impostazioni di macOS.';

  @override
  String get wakeUpWol => 'Accendi da remoto';

  @override
  String wakeViaLan(Object device) {
    return 'Segnale di riattivazione inviato a «$device» tramite la rete locale. Se la rete Wi-Fi o LAN è diversa, serve un computer online dello stesso account nella rete di destinazione per inoltrare il segnale.';
  }

  @override
  String wakeViaPeers(Object device, Object count) {
    return 'Segnale di riattivazione inviato a «$device» tramite la rete locale e con l’aiuto di $count dispositivi online. Attendi da 15 a 60 secondi.';
  }

  @override
  String get waylandPortalHint =>
      'Impossibile attivare la condivisione dello schermo Wayland. Controlla il portale di controllo remoto del desktop e riprova.';

  @override
  String get dismissForSession => 'Non mostrare più per questa sessione';

  @override
  String get showNetworkQualityWarnings =>
      'Mostra avvisi sulla qualità della rete';

  @override
  String get weakNetworkNotice =>
      'Rete instabile. Video e comandi potrebbero subire ritardi.';

  @override
  String get wechat => ' - WeChat';

  @override
  String get wechatLabel => 'WeChat';

  @override
  String get window => 'Finestra';

  @override
  String windowsFrameRateLimit(Object requested, Object limit) {
    return 'La frequenza dello streaming di $requested fps supera il limite di $limit fps dell’host Windows.';
  }

  @override
  String get wirelessDisplayEligibility =>
      'Solo telefoni, tablet e dispositivi macOS dello stesso account possono fungere da schermi aggiuntivi wireless.';

  @override
  String get wirelessDisplayInvitation =>
      'Invito come schermo aggiuntivo wireless';

  @override
  String wirelessDisplayInvite(Object device, Object deviceId) {
    return 'Il dispositivo «$device» ($deviceId) dello stesso account chiede di usare questo Mac come schermo aggiuntivo wireless.\n\nLa scrivania estesa verrà mostrata a schermo intero o in una finestra. Consentire?';
  }

  @override
  String wirelessDisplayLimit(Object limit) {
    return 'Limite di $limit schermi aggiuntivi wireless raggiunto';
  }

  @override
  String get wirelessDisplayLimitHint =>
      'Usa telefoni o tablet dello stesso account come schermi aggiuntivi wireless (massimo 8)';

  @override
  String get wirelessExtendedDisplayConnected =>
      'Schermo aggiuntivo wireless connesso';

  @override
  String get wirelessExtendedDisplays => 'Schermo aggiuntivo wireless';

  @override
  String get working => 'Elaborazione…';

  @override
  String get youAcceptedThisLayout => 'Hai accettato questo layout.';

  @override
  String get youCanTStartARemoteSessionOnThisDevice =>
      'Questo dispositivo non può controllare sé stesso da remoto.';

  @override
  String get yourSignInCredentialsExpired => 'Credenziali di accesso scadute';

  @override
  String get hostDisplaySettings => 'Impostazioni schermo di Windows sull’host';

  @override
  String get hostDisplayScale => 'Ridimensionamento di sistema';

  @override
  String get hostDisplayRefreshRate => 'Frequenza di aggiornamento del monitor';

  @override
  String get hostDisplayOrientation => 'Orientamento schermo dell’host';

  @override
  String get hostDisplayHdr => 'HDR di sistema';

  @override
  String get hostDisplayUpdated => 'Impostazioni schermo dell’host aggiornate';

  @override
  String get hostDisplayFailed =>
      'Impossibile modificare le impostazioni schermo dell’host';

  @override
  String get rotateDefault => 'Orientamento predefinito';

  @override
  String get rotateClockwise => '90° in senso orario';

  @override
  String get rotateHalfTurn => 'Ruota di 180°';

  @override
  String get rotateCounterclockwise => '90° in senso antiorario';

  @override
  String get sessionVirtualDisplay => 'Schermo virtuale';

  @override
  String get createVirtualDisplay => 'Crea schermo virtuale';

  @override
  String get configureVirtualDisplay => 'Regola schermo virtuale';

  @override
  String get removeVirtualDisplay => 'Disattiva schermo virtuale';

  @override
  String get virtualDisplayWidth => 'Larghezza (pixel)';

  @override
  String get virtualDisplayHeight => 'Altezza (pixel)';

  @override
  String get virtualDisplayRefresh => 'Frequenza di aggiornamento (Hz)';

  @override
  String get virtualDisplayLimits =>
      'Fino a 3840×2160 e 240 Hz. Lo streaming effettivo dipende dalle prestazioni dell’host e dalla connessione.';

  @override
  String get virtualDisplayAdjustHint =>
      'Durante la regolazione lo schermo virtuale verrà riconnesso. Windows potrebbe spostare le app aperte su altri schermi.';

  @override
  String get virtualDisplayInvalidMode =>
      'Larghezza e altezza devono essere numeri pari di almeno 320 pixel. Il lato lungo non può superare 3840 pixel e il corto 2160. La frequenza deve essere un numero intero da 30 a 240 Hz.';

  @override
  String get virtualDisplayDriverRequired =>
      'Nelle impostazioni dell’host Windows installa il driver dello schermo esteso virtuale e riprova.';

  @override
  String get virtualDisplayApplying => 'Configurazione dello schermo virtuale…';

  @override
  String get virtualDisplayRemoving => 'Disattivazione dello schermo virtuale…';

  @override
  String virtualDisplayReady(Object width, Object height, Object refreshRate) {
    return 'Schermo virtuale pronto, $width×$height, $refreshRate Hz';
  }

  @override
  String get virtualDisplayRemoved => 'Schermo virtuale disattivato';

  @override
  String get virtualDisplayFailed =>
      'L’host non ha potuto applicare le modifiche allo schermo virtuale.';

  @override
  String get virtualDisplayStreamFailed =>
      'Impossibile avviare lo streaming dello schermo virtuale. È stato ripristinato un altro monitor.';

  @override
  String get virtualDisplayRestricted =>
      'Per gestire lo schermo virtuale, entrambi i dispositivi devono usare lo stesso account e l’host Windows deve essere sbloccato.';

  @override
  String get virtualDisplayTimedOut =>
      'L’host non ha ancora confermato le modifiche allo schermo virtuale. Controlla l’elenco dei monitor e riprova.';

  @override
  String get mainBackground => 'Sfondo della finestra principale';

  @override
  String get chooseBackground => 'Scegli immagine';

  @override
  String get changeBackground => 'Cambia immagine';

  @override
  String get backgroundFile => 'Scegli immagine locale';

  @override
  String get backgroundUrl => 'Usa link all’immagine';

  @override
  String get backgroundUrlHint =>
      'Inserisci un link diretto all’immagine che inizi con https:// o http://';

  @override
  String get backgroundRemove => 'Rimuovi';

  @override
  String get backgroundError =>
      'Impossibile caricare lo sfondo. Controlla l’immagine o il link. Il file non può superare 64 MB.';

  @override
  String get backgroundDeleteError =>
      'Impossibile eliminare la copia dello sfondo. Controlla le autorizzazioni del file e riprova.';

  @override
  String get backgroundAccent =>
      'Ricava automaticamente il colore dallo sfondo';

  @override
  String get backgroundAccentNeutral =>
      'Nessun colore dominante rilevato. Il colore del tema rimane invariato.';

  @override
  String get accentColor => 'Colore del tema';

  @override
  String get accentReset => 'Ripristina predefiniti';

  @override
  String get accentPresets => 'Colori predefiniti';

  @override
  String get accentHex => 'Codice colore esadecimale';

  @override
  String get shellAssistance => 'Assistenza tramite shell';

  @override
  String shellWindowTitle(Object device) {
    return 'Shell remota - $device';
  }

  @override
  String get shellWaitingForApproval =>
      'In attesa che l’host confermi la richiesta di shell remota…';

  @override
  String shellConnected(Object device) {
    return 'Remoto - $device';
  }

  @override
  String get shellDisconnected => 'Shell remota disconnessa';

  @override
  String get shellConnectionFailed => 'Impossibile aprire la shell remota';

  @override
  String get shellTerminalLabel => 'Terminale remoto';

  @override
  String get shellErrorSessionEnded => 'Sessione remota terminata';

  @override
  String get shellErrorUnavailable =>
      'Assistenza tramite shell non supportata dall’altro dispositivo o canale non disponibile';

  @override
  String get shellErrorDenied =>
      'L’host ha rifiutato l’assistenza tramite shell';

  @override
  String get shellErrorBusy =>
      'Al momento l’host non può accettare l’assistenza tramite shell';

  @override
  String get shellErrorApprovalTimeout => 'Tempo di conferma dell’host scaduto';

  @override
  String get shellCredentials => 'Credenziali della shell';

  @override
  String get shellManageCredentials => 'Gestisci';

  @override
  String get shellDeleteSelectedCredential => 'Elimina archivio selezionato';

  @override
  String get shellSelectedCredentialDeleted => 'Archivio selezionato eliminato';

  @override
  String get shellCredentialDeleteFailed => 'Eliminazione non riuscita';

  @override
  String get shellCloudCredential => 'Cloud';

  @override
  String get shellLocalCredential => 'Locale';

  @override
  String get shellCloudLoadFailed => 'Impossibile caricare gli archivi cloud';

  @override
  String get shellNoCredentials => 'Nessun archivio';

  @override
  String get actionClose => 'Chiudi';

  @override
  String get layoutsTitle => 'Layout dei tasti';

  @override
  String get layoutsManage => 'Gestisci layout';

  @override
  String get layoutsMy => 'I miei layout';

  @override
  String get layoutsInbox => 'Posta in arrivo';

  @override
  String get layoutsMarket => 'Negozio di layout';

  @override
  String get layoutsMine => 'Cronologia pubblicazioni';

  @override
  String get layoutsGame => 'Cerca gioco';

  @override
  String get layoutsAllGames => 'Tutti i giochi';

  @override
  String get layoutsSearch => 'Cerca per nome o ID';

  @override
  String get layoutsSearchButton => 'Cerca';

  @override
  String get layoutsName => 'Nome layout';

  @override
  String get layoutsSelectButton => 'Scegli tasto';

  @override
  String layoutsButtonChoice(Object index, Object label) {
    return '$index - $label';
  }

  @override
  String get layoutsButtonName => 'Nome tasto';

  @override
  String get layoutsButtonNameInvalid =>
      'Il nome del tasto deve contenere da 1 a 32 caratteri.';

  @override
  String get layoutsButtonTextRejected =>
      'Il testo del tasto non è stato approvato. Modificalo e riprova.';

  @override
  String get layoutsBack => 'Torna all’elenco';

  @override
  String get layoutsDelete => 'Elimina layout';

  @override
  String get layoutsDeletePrompt => 'Eliminare questo layout dall’account?';

  @override
  String get layoutsPublished => 'Pubblicato';

  @override
  String get layoutsRejected => 'Non approvato';

  @override
  String get layoutsIconPending =>
      'Icona in revisione. La pubblicazione sarà automatica dopo l’approvazione.';

  @override
  String get layoutsIconUnavailable =>
      'Verifica delle icone temporaneamente non disponibile. Invia di nuovo l’icona più tardi.';

  @override
  String get layoutsIconUpdateRejected =>
      'Nuova icona non approvata. Il layout originale è stato mantenuto.';

  @override
  String get layoutsDeleteListing => 'Elimina pubblicazione';

  @override
  String get layoutsDeleteListingPrompt =>
      'Eliminare il layout inviato per la pubblicazione?';

  @override
  String get layoutsListingDeleted => 'Layout pubblico eliminato.';

  @override
  String get layoutsAccept => 'Conferma ricezione';

  @override
  String get layoutsAcceptPrompt =>
      'Accettare questo layout dei tasti e aggiungerlo a «I miei layout»?';

  @override
  String get layoutsAdd => 'Aggiungi ai miei layout';

  @override
  String get layoutsImported => 'Aggiunto a «I miei layout».';

  @override
  String get layoutsEmpty => 'Nessun layout corrispondente';

  @override
  String get layoutsConflict =>
      'Il layout è cambiato. Aggiorna l’elenco e riprova.';

  @override
  String layoutsIdentifier(Object id) {
    return 'ID layout - $id';
  }

  @override
  String layoutsEngagement(Object game, Object uses, Object shares) {
    return '$game - Utenti: $uses - Destinatari della condivisione: $shares';
  }

  @override
  String zeroOrRange(Object min, Object max) {
    return 'Inserisci 0 o un valore da $min a $max.';
  }

  @override
  String get lockPinMenu => 'PIN di sblocco…';

  @override
  String get lockPinTitle => 'PIN di sblocco di Windows';

  @override
  String get lockPinPausedHint =>
      'L’ultimo sblocco automatico non è riuscito. Inserimento automatico sospeso. Salva di nuovo il PIN per riattivarlo.';

  @override
  String get lockPinSavedHint =>
      'Il PIN di Windows del dispositivo è stato salvato in forma cifrata e verrà inserito automaticamente a schermo bloccato.';

  @override
  String get lockPinEmptyHint =>
      'Salvato in forma cifrata solo nel portachiavi locale per sbloccare automaticamente il dispositivo Windows bloccato quando ti connetti con lo stesso account.';

  @override
  String get lockPinPlaceholder => 'Inserisci PIN da 4 a 127 cifre';

  @override
  String get lockPinInvalid => 'Inserisci un PIN di sole cifre, da 4 a 127.';

  @override
  String get lockPinRemoved => 'PIN di sblocco del dispositivo eliminato';

  @override
  String get lockPinSaved => 'PIN di sblocco del dispositivo salvato';

  @override
  String get lockPinKeychainError =>
      'Impossibile accedere al portachiavi locale per salvare il PIN';

  @override
  String get lockPinOpenInputFailed =>
      'Impossibile mostrare il campo del PIN di Windows. Sblocca il dispositivo manualmente.';

  @override
  String get lockPinAutofillFailed =>
      'Inserimento automatico del PIN non riuscito. Inseriscilo manualmente.';

  @override
  String get lockPinAutofillPausedNotice =>
      'L’ultimo sblocco automatico non è riuscito. L’inserimento automatico del PIN è sospeso finché non lo salvi di nuovo.';

  @override
  String get lockPinStateUpdateFailed =>
      'Impossibile aggiornare lo stato locale del PIN di sblocco';

  @override
  String get yuv444FallbackSuffix => ' (passaggio a 4:2:0)';

  @override
  String get yuv444FallbackToast =>
      'Il decoder non supporta YUV 4:4:4. Passaggio automatico a YUV 4:2:0.';

  @override
  String get yuv444Hint =>
      'Mantiene tutti i dettagli cromatici per testo e codice più nitidi. Richiede un bitrate maggiore. Se il decoder non è compatibile, si passa automaticamente a 4:2:0.';

  @override
  String get outputVolume => 'Volume di uscita';

  @override
  String nativeResolutionOption(Object width, Object height) {
    return '$width × $height (nativa)';
  }

  @override
  String nativeFpsOption(Object fps) {
    return '$fps fps (nativa)';
  }

  @override
  String confirmTargetAction(Object action, Object target) {
    return '$action “$target”?';
  }

  @override
  String get listSeparator => '、';

  @override
  String get loginLinkConfirm =>
      'Accedere tramite il link di accesso nel browser?';

  @override
  String get uiQrExternal => 'Accesso con codice QR esterno';

  @override
  String uiQrLocation(String location) {
    return 'Posizione: $location';
  }

  @override
  String uiQrDevice(String id) {
    return 'Dispositivo: $id';
  }

  @override
  String get uiTrayShow => 'Mostra Osmium';

  @override
  String get uiTrayQuit => 'Esci da Osmium';

  @override
  String get uiShareFolder =>
      'Consenti ai dispositivi dello stesso account di accedere a questa cartella';

  @override
  String get uiFolderAllow => 'Consenti';

  @override
  String get uiRemoteJoined => 'Connessione di controllo remoto in ingresso';

  @override
  String uiRemoteFrom(String peer) {
    return '$peer si è connesso a questo Mac.';
  }

  @override
  String get uiPasteChoose => 'Scegli dove incollare';

  @override
  String get uiPasteHere => 'Incolla qui';

  @override
  String get uiPasteCancel => 'Annulla';

  @override
  String get uiTextureFailure => 'Impossibile creare la texture video';
}
