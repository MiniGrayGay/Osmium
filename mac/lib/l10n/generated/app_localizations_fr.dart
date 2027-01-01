import 'app_localizations.dart';

class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get serverPlanCert => 'Certificat non approuvé';

  @override
  String get serverPlanHostMismatch =>
      'Le certificat ne correspond pas au domaine';

  @override
  String get serverPlanCertHelp =>
      'Impossible de vérifier le certificat du serveur (erreur -5). Un réseau universitaire, professionnel ou Wi-Fi public a pu le remplacer. Connectez-vous au réseau, vérifiez l’heure du système et les paramètres du proxy ou utilisez un réseau de confiance.';

  @override
  String get serverPlanMismatchHelp =>
      'Le certificat du serveur ne correspond pas au domaine (erreur -5). Un portail de connexion, par exemple universitaire, a pu intercepter la connexion. Connectez-vous au réseau, vérifiez les paramètres DNS et du proxy ou utilisez un réseau de confiance.';

  @override
  String get serverPlanPortalHelp =>
      'Connectez-vous au réseau actuel depuis les paramètres réseau du système et réessayez.';

  @override
  String get serverPlanNetworkHelp =>
      'Impossible de joindre le serveur. Réessayez ou changez de route.';

  @override
  String get serverPlanTryAgain => 'Réessayer';

  @override
  String get serverPlanRestricted => 'Réseau potentiellement restreint';

  @override
  String get serverPlanRestrictedBody =>
      'L’accélération internationale peut être indisponible sur ce réseau. Connectez-vous au réseau ou contactez son administrateur.';

  @override
  String get serverPlanUnsafe =>
      'Impossible de confirmer la sécurité de la connexion. Vérifiez l’heure du système et les paramètres des certificats ou utilisez un réseau de confiance.';

  @override
  String get serverPlanVerify => 'Impossible de vérifier la réponse du serveur';

  @override
  String get serverPlanRegionMismatch =>
      'Les points de sortie IPv4 et IPv6 se trouvent dans des régions différentes.';

  @override
  String get serverPlanLimited => 'Mode réseau restreint';

  @override
  String get serverPlanRules => 'Copier le domaine de connexion directe';

  @override
  String get serverPlanClosed => 'Fermer';

  @override
  String get serverPlanUnknownDelay => 'Aucune donnée disponible';

  @override
  String get networkTestOpen => 'Lancer le diagnostic';

  @override
  String get networkTestTesting => 'Diagnostic réseau en cours';

  @override
  String get networkTestComplete => 'Diagnostic terminé';

  @override
  String get networkTestRelaysRunning => 'Test des nœuds relais';

  @override
  String get networkTestChecks => 'Éléments du diagnostic';

  @override
  String get networkTestRetry => 'Relancer le diagnostic';

  @override
  String get networkTestCopy => 'Copier le journal';

  @override
  String get networkTestCopied => 'Copié';

  @override
  String get networkTestCopyFailed =>
      'Échec de la copie. Sélectionnez le journal et copiez-le manuellement.';

  @override
  String get networkTestExpandAll => 'Tout développer';

  @override
  String get networkTestCollapseAll => 'Tout réduire';

  @override
  String get networkTestExpand => 'Développer le journal';

  @override
  String get networkTestCollapse => 'Réduire le journal';

  @override
  String get networkTestProblems =>
      'Certaines vérifications ont révélé des problèmes.';

  @override
  String get networkTestHelp =>
      'Développez les vérifications en échec pour en voir les détails. Vérifiez les paramètres réseau ou du proxy et réessayez.';

  @override
  String get networkTestRelayHelp =>
      'La connexion à certains relais est instable. Développez les nœuds pour plus de détails.';

  @override
  String get networkTestAccess => 'Accès au réseau et autorisations';

  @override
  String get networkTestSignal => 'Puissance du signal';

  @override
  String get networkTestDns => 'Résolution DNS';

  @override
  String get networkTestSecurity => 'Connexion sécurisée';

  @override
  String get networkTestMainlandLatency =>
      'Accélération en Chine continentale - Latence';

  @override
  String get networkTestInternationalLatency =>
      'Accélération internationale - Latence';

  @override
  String get networkTestMainlandHealth =>
      'Accélération en Chine continentale - État du service';

  @override
  String get networkTestInternationalHealth =>
      'Accélération internationale - État du service';

  @override
  String get networkTestRelays => 'Nœuds relais candidats';

  @override
  String get networkTestAllRelays => 'Nœuds relais dans le monde';

  @override
  String get networkTestRunGlobal => 'Tester les nœuds du monde entier';

  @override
  String get networkTestRunCandidates =>
      'Tester uniquement les nœuds candidats';

  @override
  String get networkTestCandidate => 'Candidat';

  @override
  String get networkTestStop => 'Arrêter le test';

  @override
  String get networkTestStopped => 'Arrêté';

  @override
  String get networkTestConnected => 'Connecté';

  @override
  String get networkTestOffline => 'Pas de connexion Internet';

  @override
  String get networkTestPortal => 'Authentification réseau requise';

  @override
  String get networkTestDenied => 'Accès au réseau non autorisé';

  @override
  String get networkTestUnknown => 'Non fourni par le système';

  @override
  String get networkTestUnknownRegion => 'Région inconnue';

  @override
  String get networkTestWired => 'Sans objet';

  @override
  String get networkTestPassed => 'Normal';

  @override
  String get networkTestPartial => 'Partiellement réussi';

  @override
  String get networkTestFailed => 'Échec';

  @override
  String get networkTestCertificate => 'Erreur de certificat (-5)';

  @override
  String get networkTestAvailable => 'Disponible';

  @override
  String get networkTestUnavailable => 'Indisponible';

  @override
  String get networkTestNoReport => 'État non reçu';

  @override
  String get networkTestRunning => 'Test en cours';

  @override
  String get networkTestDisconnected => 'Non connecté au serveur';

  @override
  String get networkTestLogin => 'Connectez-vous d’abord';

  @override
  String get networkTestBusy => 'Réessayez plus tard.';

  @override
  String get networkTestTimeout => 'Délai dépassé';

  @override
  String get networkTestNoNodes => 'Aucun nœud à tester';

  @override
  String get networkTestNodeOffline => 'Hors ligne';

  @override
  String get networkTestIneligible => 'Test momentanément impossible';

  @override
  String get networkTestPaused => 'En pause';

  @override
  String get networkTestLatency => 'ms';

  @override
  String get networkTestDbm => 'dBm';

  @override
  String get networkTestBars => 'barres';

  @override
  String get networkTestReachable => 'Accessible';

  @override
  String get networkTestLoginHelp =>
      'Connectez-vous avant de tester les nœuds du monde entier.';

  @override
  String get networkTestDisconnectedHelp =>
      'Impossible de récupérer les nœuds relais. Connectez-vous au serveur et réessayez.';

  @override
  String get networkTestTestingLog => 'Waiting for results...';

  @override
  String get serverPlanTitle => 'Choisir une route de connexion';

  @override
  String get serverPlanSubtitle =>
      'Les deux routes utilisent le même compte et la même liste d’appareils. Vous pouvez changer de route dans les paramètres.';

  @override
  String get serverPlanOptimized => 'Accélération en Chine continentale';

  @override
  String get serverPlanInternational => 'Accélération internationale';

  @override
  String get serverPlanOptimizedDetail =>
      'Disponible dans le monde entier, optimisée pour la Chine continentale, Hong Kong et Macao.';

  @override
  String get serverPlanInternationalDetail =>
      'Optimisée pour l’Asie-Pacifique, notamment Taïwan, l’ouest des États-Unis et l’Europe.';

  @override
  String get serverPlanSelect => 'Utiliser cette route';

  @override
  String get serverPlanCurrent => 'En cours d’utilisation';

  @override
  String get serverPlanChange => 'Changer de route';

  @override
  String get serverPlanCustom => 'Adresse personnalisée';

  @override
  String get serverPlanCustomTitle => 'Serveur personnalisé';

  @override
  String get serverPlanPrivateWarning =>
      'Ce serveur est géré par un tiers. Connectez-vous avec un compte distinct et n’utilisez pas le mot de passe de votre compte officiel.';

  @override
  String get serverPlanIdentityError =>
      'Impossible de confirmer l’identité du serveur. Vérifiez l’adresse et l’heure du système ou demandez à l’administrateur de confirmer la version et la clé du serveur.';

  @override
  String get serverPlanUseHttps => 'Utiliser HTTPS';

  @override
  String get serverPlanHttpWarning =>
      'HTTP ne chiffre pas les informations de connexion. D’autres personnes sur le réseau pourraient lire ou modifier vos mots de passe, codes de validation et données d’appareils. Utilisez HTTP uniquement sur un réseau de confiance et jamais avec le mot de passe de votre compte officiel.';

  @override
  String get serverPlanCustomHint =>
      'Saisissez le domaine ou l’adresse de votre serveur. Vous pouvez préciser un port.';

  @override
  String get serverPlanInvalidAddress =>
      'Vérifiez l’adresse et le port du serveur. Les serveurs officiels acceptent uniquement HTTPS.';

  @override
  String get serverPlanTcpPing => 'TCPing';

  @override
  String get serverPlanPing => 'Ping';

  @override
  String get serverPlanEdgeRegion => 'Région d’accès au CDN';

  @override
  String get serverPlanEdgeCandidate => 'Nœuds CDN candidats';

  @override
  String get serverPlanEdgeIndirect =>
      'Cette route ne fournit aucune adresse publique de nœud.';

  @override
  String get serverPlanEdgeUnverified =>
      'Impossible de vérifier les nœuds CDN. Réessayez.';

  @override
  String get serverPlanPingNoReply => 'Aucune réponse';

  @override
  String get serverPlanMetricUnavailable => 'Non mesuré';

  @override
  String get serverPlanResponse => 'Réponse de l’API';

  @override
  String get serverPlanChecking => 'Comparaison des routes';

  @override
  String get serverPlanCheckingShort => 'Connexion…';

  @override
  String get serverPlanRetry => 'Comparer à nouveau';

  @override
  String get serverPlanDetails => 'Diagnostic réseau';

  @override
  String get serverPlanHide => 'Réduire le diagnostic';

  @override
  String get serverPlanCopy => 'Copier les résultats';

  @override
  String get serverPlanCopied => 'Copié';

  @override
  String get serverPlanSamples => 'Requêtes réussies';

  @override
  String get serverPlanFirst => 'Première réponse';

  @override
  String get serverPlanLocal => 'Région du réseau actuel';

  @override
  String get serverPlanGateway => 'Région de sortie de la route';

  @override
  String get serverPlanMainland => 'Chine continentale';

  @override
  String get serverPlanHongKongMacau => 'Hong Kong ou Macao';

  @override
  String get serverPlanTaiwan => 'Taïwan';

  @override
  String get serverPlanOther => 'Autres régions';

  @override
  String get serverPlanUnknown => 'Inconnu';

  @override
  String get serverPlanDns => 'Échec de la résolution du domaine';

  @override
  String get serverPlanTimeout => 'Délai de connexion dépassé';

  @override
  String get serverPlanTls =>
      'Problème de certificat ou de connexion sécurisée';

  @override
  String get serverPlanRedirect => 'Le réseau peut exiger une authentification';

  @override
  String get serverPlanDenied => 'Requête limitée';

  @override
  String get serverPlanService => 'Service temporairement indisponible';

  @override
  String get serverPlanNetwork => 'Échec de la connexion';

  @override
  String get serverPlanInvalid => 'Réponse inattendue';

  @override
  String get serverPlanOffline =>
      'Aucune des deux routes n’est accessible. Réessayez ou enregistrez votre choix dès maintenant.';

  @override
  String get serverPlanSplit =>
      'Les deux routes sortent dans des régions différentes, peut-être en raison des règles de routage du proxy.';

  @override
  String get serverPlanWarnIntl =>
      'Utiliser quand même l’accélération internationale ?';

  @override
  String get serverPlanWarnIntlBody =>
      'En Chine continentale, l’accélération internationale peut ralentir la connexion au compte et rendre la liaison instable.';

  @override
  String get serverPlanWarnProxy => 'Détour possible de la connexion';

  @override
  String get serverPlanWarnProxyBody =>
      'Cette route peut passer par l’étranger. Si votre proxy répartit le trafic, configurez un accès direct à api.osmium.org.cn et réessayez.';

  @override
  String get serverPlanWarnSlow => 'Cette route répond lentement';

  @override
  String get serverPlanWarnSlowBody =>
      'La connexion au compte ou le chargement de la liste d’appareils peut prendre plus de temps.';

  @override
  String get serverPlanWarnUnavailable => 'Connexion temporairement impossible';

  @override
  String get serverPlanWarnUnavailableBody =>
      'Changez de route ou enregistrez votre choix et réessayez plus tard.';

  @override
  String get serverPlanProceed => 'Continuer à utiliser';

  @override
  String get serverPlanBack => 'Revenir au choix';

  @override
  String get serverPlanCancel => 'Annuler';

  @override
  String get serverPlanSaveError =>
      'Impossible d’enregistrer les paramètres de la route. Réessayez.';

  @override
  String get serverPlanBusy =>
      'Terminez le contrôle à distance avant de changer de route.';

  @override
  String get serverPlanSummary => 'Route de connexion';

  @override
  String get serverPlanMs => 'ms';

  @override
  String get sessionSignOut => 'Fermer la session système à la fin';

  @override
  String get sessionSignOutConfirm =>
      'Dès cette session, Osmium tentera de fermer la session système sur cet ordinateur à la fin de chaque contrôle à distance. Les programmes ouverts seront fermés et les modifications non enregistrées risquent d’être perdues. Activer cette option ?';

  @override
  String get sessionSignOutUnavailable =>
      'Fermeture de session à la fin non prise en charge par cette connexion';

  @override
  String get sessionSignOutPending =>
      'En attente de la confirmation de l’ordinateur distant. Patientez avant de vous déconnecter.';

  @override
  String get sessionSignOutFailed =>
      'Impossible de fermer la session système. Vérifiez les autorisations système de cet appareil.';

  @override
  String get allowSessionClipboard =>
      'Autoriser le partage du presse-papiers à distance';

  @override
  String get sessionClipboardScope =>
      'S’applique à cet appareil comme client et comme hôte. La désactivation arrête la synchronisation du texte et des images ainsi que le collage de fichiers, sans effacer les préférences des appareils. Le transfert de fichiers indépendant reste inchangé.';

  @override
  String get sessionClipboardLocked =>
      'Pendant le contrôle à distance, vous pouvez seulement désactiver le partage. Vous pourrez le réactiver à la fin de la session.';

  @override
  String get cloudProviderLabel => 'Services cloud fournis par';

  @override
  String get cloudProviderLambda => 'Λ Lambda';

  @override
  String get cloudProviderAnd => 'et';

  @override
  String get cloudProviderAliyun => 'Aliyun';

  @override
  String get hardwareKeyTitle => 'Clé de sécurité';

  @override
  String get hardwareKeyCreate => 'Ajouter une clé de sécurité';

  @override
  String get hardwareKeySignIn => 'Se connecter avec une clé de sécurité';

  @override
  String get hardwareKeyPick => 'Choisir une clé de sécurité';

  @override
  String get hardwareKeyLabel => 'Nom de la clé';

  @override
  String get hardwareKeyCreateHelp =>
      'Saisissez votre mot de passe puis suivez les instructions du système pour créer une clé sur cet appareil.';

  @override
  String get hardwareKeyNoLocal =>
      'Aucune clé disponible sur cet appareil. Connectez-vous autrement, puis ajoutez une clé de sécurité dans « Compte et sécurité ».';

  @override
  String get hardwareKeyFailed =>
      'Vérification par clé de sécurité inachevée. Vérifiez que le verrouillage de l’écran est pris en charge et configuré ou choisissez un autre mode de connexion.';

  @override
  String get hardwareKeyAdded =>
      'Clé de sécurité ajoutée. Vous pouvez l’utiliser pour la connexion rapide.';

  @override
  String get hardwareKeyNameLimit => 'Nommez la clé en 40 caractères maximum.';

  @override
  String get termAdmin => 'Demander les droits d’administrateur';

  @override
  String get termAdminHost =>
      'Demander les droits d’administrateur dans le terminal actuel';

  @override
  String get termAdminPrompt =>
      'L’appareil de contrôle demande les droits d’administrateur dans le terminal actuel. N’acceptez que si vous lui faites confiance. L’autorisation du système reste nécessaire. Saisissez exit pour revenir au terminal standard.';

  @override
  String get termAdminInfo =>
      'Après autorisation, vous resterez dans le terminal actuel. Sous Windows, confirmez la demande système sur l’ordinateur distant. Sous macOS et Linux, suivez les instructions du terminal. Saisissez exit pour revenir au terminal standard.';

  @override
  String get termAdminDenied =>
      'Autorisation système non accordée ou opération non prise en charge par l’appareil distant.';

  @override
  String get termAdminRequested =>
      'Autorisation demandée. Suivez les instructions du système.';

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
  String get termList => 'Liste des terminaux';

  @override
  String get termLocal => 'Terminal local';

  @override
  String get termNew => 'Nouveau terminal';

  @override
  String get termRefresh => 'Actualiser';

  @override
  String get termOpen => 'Ouvrir';

  @override
  String get termDetach => 'Conserver et revenir';

  @override
  String get termTerminate => 'Terminer';

  @override
  String get termEndConfirm =>
      'Le terminal et les tâches en cours seront arrêtés immédiatement, sans possibilité de reprise.';

  @override
  String get termCancel => 'Annuler';

  @override
  String get termOK => 'OK';

  @override
  String get termEmpty => 'Aucun terminal';

  @override
  String get termLoading => 'Chargement de la liste des terminaux';

  @override
  String get termDefault => 'Terminal par défaut';

  @override
  String get termPowerShell => 'PowerShell';

  @override
  String get termCmd => 'Invite de commandes';

  @override
  String get termShell => 'Shell système';

  @override
  String get termGit => 'Terminal Git';

  @override
  String get termGitBash => 'Git Bash';

  @override
  String get termAttached => 'En cours d’utilisation';

  @override
  String get termIdle => 'Conservé';

  @override
  String get termUnavailable =>
      'Terminal momentanément indisponible. Vérifiez que le chiffrement et le contrôle des entrées sont activés.';

  @override
  String get termDenied =>
      'L’hôte n’a pas autorisé cette opération sur le terminal.';

  @override
  String get termBusy =>
      'Terminal occupé ou nombre maximal de terminaux atteint.';

  @override
  String get termWait => 'En attente de confirmation de l’hôte';

  @override
  String get termEnded => 'Le terminal actuel est déconnecté.';

  @override
  String get termTimeout => 'Délai de confirmation dépassé. Réessayez.';

  @override
  String get termOld =>
      'La version distante ne permet qu’une connexion ponctuelle au terminal. Fermer la fenêtre mettra fin au terminal.';

  @override
  String get termIdleTime => 'Délai d’inactivité du terminal';

  @override
  String get termIdleInfo =>
      'Après déconnexion, au bout de combien de temps d’inactivité fermer automatiquement le terminal ? De 1 à 10 080 minutes, par défaut 1 440 minutes.';

  @override
  String get termMinutes => 'minutes';

  @override
  String get termHours => 'heures';

  @override
  String get termSeconds => 'secondes';

  @override
  String get termRetained =>
      'Délai d’inactivité avant fermeture après déconnexion';

  @override
  String get termElapsed => 'Durée d’exécution';

  @override
  String get termLeft => 'Temps restant';

  @override
  String get termManage => 'Gérer les terminaux';

  @override
  String get termBack => 'Retour à la liste';

  @override
  String get termKeys => 'Actions rapides';

  @override
  String get termCopy => 'Copier la sélection';

  @override
  String get termPaste => 'Coller';

  @override
  String get termPasteConfirm =>
      'Le presse-papiers contient des sauts de ligne ou des caractères de contrôle. Le collage risque d’exécuter immédiatement des commandes. Continuer ?';

  @override
  String get termClear => 'Effacer l’écran';

  @override
  String get termInterrupt => 'Interrompre';

  @override
  String get termUp => 'Commande précédente';

  @override
  String get termDown => 'Commande suivante';

  @override
  String get termFind => 'Rechercher';

  @override
  String get termZoomIn => 'Agrandir le texte';

  @override
  String get termZoomOut => 'Réduire le texte';

  @override
  String get termResetFont => 'Rétablir la taille du texte';

  @override
  String get termKeyboard => 'Clavier';

  @override
  String get termExpired => 'Ce terminal est fermé. Actualisez la liste.';

  @override
  String get termDefaultInfo => 'Utiliser PowerShell en priorité, sinon cmd.';

  @override
  String get termQuick => 'Touches courantes';

  @override
  String get termAuth =>
      'Autoriser l’autre appareil à gérer les terminaux de cet ordinateur ? Après déconnexion, ils resteront actifs jusqu’à expiration du délai d’inactivité. Seuls les appareils authentifiés du même compte pourront se reconnecter sans confirmation.';

  @override
  String get termLocalInfo =>
      'Gérez les terminaux conservés sur cet ordinateur. Mettre fin à un terminal arrête aussi les tâches en cours.';

  @override
  String get termMore => 'Autres actions';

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
  String get termEnter => 'Entrée';

  @override
  String get termSwitch => 'Changer de terminal';

  @override
  String get termTooLong =>
      'Le contenu dépasse 128 Kio. Collez-le en plusieurs fois.';

  @override
  String get termSession => 'Session de terminal';

  @override
  String get termLocalOnly => 'Gérez les terminaux sur cet ordinateur.';

  @override
  String get inkMode => 'Annotations';

  @override
  String get inkPencil => 'Crayon';

  @override
  String get inkWatercolor => 'Pinceau aquarelle';

  @override
  String get inkCrayon => 'Crayon de cire';

  @override
  String get inkArrow => 'Flèche';

  @override
  String get inkRectangle => 'Rectangle';

  @override
  String get inkOval => 'Ellipse';

  @override
  String get inkErase => 'Gomme';

  @override
  String get inkUndo => 'Annuler';

  @override
  String get inkRedo => 'Rétablir';

  @override
  String get inkColor => 'Couleur';

  @override
  String get inkWidth => 'Épaisseur';

  @override
  String get inkClear => 'Effacer les annotations';

  @override
  String get inkClose => 'Terminer l’annotation';

  @override
  String get inkShared => 'Visible sur l’hôte';

  @override
  String get inkPrivate => 'Visible uniquement par moi';

  @override
  String get inkThrough => 'Laisser passer les clics';

  @override
  String get inkDraw => 'Reprendre le dessin';

  @override
  String get inkMove => 'Déplacer la barre d’outils';

  @override
  String get inkTools => 'Pinceaux et formes';

  @override
  String get inkLocalOnly =>
      'Les annotations ne sont visibles qu’en local pour le moment.';

  @override
  String get steamAccount => 'Se connecter à Steam ou changer de compte';

  @override
  String get steamSwitch => 'Choisir un compte et lancer';

  @override
  String get steamGuest =>
      'La sélection de compte Steam s’ouvrira sur l’ordinateur cible. Steam pourra redémarrer s’il est inactif. Ne vous connectez temporairement que sur un ordinateur de confiance. Choisissez « Ajouter un compte », décochez « Se souvenir de moi » puis scannez le code avec l’application mobile Steam. La fin du contrôle à distance ne ferme pas votre session Steam. Déconnectez-vous manuellement avant de terminer.';

  @override
  String get steamLibrary => 'Bibliothèque Steam';

  @override
  String get steamLibraryHint =>
      'Voir les jeux et logiciels Steam installés sur les appareils Windows';

  @override
  String get steamSearch => 'Rechercher par nom ou AppID Steam';

  @override
  String get steamRefresh => 'Relancer l’analyse';

  @override
  String get steamInstalled => 'Installé';

  @override
  String get steamAdded => 'Ajouté';

  @override
  String get steamSelect => 'Choisir une application';

  @override
  String get steamAdd => 'Ajouter au lancement rapide';

  @override
  String get steamEmpty =>
      'Aucune application installée ne correspond à ces critères.';

  @override
  String get steamPartial =>
      'Certaines bibliothèques sont inaccessibles. Les autres applications sont affichées.';

  @override
  String get steamMissing =>
      'Steam introuvable. Installez-le d’abord sur l’ordinateur cible.';

  @override
  String get steamGameMissing =>
      'Application introuvable sur l’ordinateur cible. Relancez l’analyse de la bibliothèque Steam.';

  @override
  String get steamOfflineHost =>
      'Appareil hors ligne. Lecture de la bibliothèque Steam impossible pour le moment.';

  @override
  String get steamNotSupported =>
      'Sur le PC Windows cible, installez une version d’Osmium compatible avec la bibliothèque Steam.';

  @override
  String get steamUnavailable =>
      'Données Steam illisibles pour le moment. Réessayez plus tard.';

  @override
  String get steamDisabled =>
      'Activez le lancement rapide sur le PC Windows cible et vérifiez que vous utilisez le même compte.';

  @override
  String get steamBusy =>
      'Un programme ou une mise à jour est en cours dans Steam. Fermez le programme ou laissez la mise à jour se terminer sur l’ordinateur cible avant de changer de mode.';

  @override
  String get steamRestart =>
      'Impossible de changer de mode Steam en toute sécurité. Quittez Steam normalement sur l’ordinateur cible et réessayez.';

  @override
  String get accountPickerTitle => 'Changer de compte';

  @override
  String get accountPickerAdd => 'Ajouter un compte';

  @override
  String get accountPickerCurrent => 'Compte actuel';

  @override
  String get accountPickerSwitch => 'Changer';

  @override
  String get accountPickerRemove => 'Retirer de cet appareil';

  @override
  String get accountPickerForget =>
      'Vous devrez vous reconnecter après le retrait. Votre compte et vos données dans le cloud seront conservés.';

  @override
  String get accountPickerFailed =>
      'Impossible de vérifier le compte ou d’enregistrer les identifiants. Réessayez plus tard.';

  @override
  String get accountPickerBusy =>
      'Terminez d’abord le contrôle à distance ou l’opération en cours sur le compte.';

  @override
  String get accountPickerExpired => 'Session expirée. Reconnectez-vous.';

  @override
  String get accountPickerNoEmail => 'Aucune adresse e-mail associée';

  @override
  String get accountPickerEmpty =>
      'Aucun autre compte enregistré sur cet appareil.';

  @override
  String get steamOfflineUnavailable =>
      'Le mode hors connexion de Steam n’est pas confirmé. Connectez-vous sur l’ordinateur cible et terminez les mises à jour des jeux.';

  @override
  String get steamInvalidClient =>
      'Impossible de vérifier la signature Valve du client Steam. Lancement annulé.';

  @override
  String get steamTitle => 'Mode de lancement de Steam';

  @override
  String get steamGlobal => 'Mode de lancement global';

  @override
  String get steamSpecific => 'Mode de lancement de cette application';

  @override
  String get steamInherit => 'Utiliser le réglage global';

  @override
  String get steamAsk => 'Toujours demander';

  @override
  String get steamOnline => 'Lancer en ligne';

  @override
  String get steamOffline => 'Lancer hors connexion';

  @override
  String get steamRemember => 'Mémoriser ce choix pour cette application';

  @override
  String get steamNote =>
      'Changer de mode peut nécessiter un redémarrage de Steam. Pour lancer hors connexion, connectez-vous au préalable et terminez les mises à jour. Certaines applications exigent tout de même une vérification en ligne.';

  @override
  String get steamPolicyHint =>
      'Ce réglage est partagé par tous les appareils du compte. Les réglages propres à chaque application sont prioritaires.';

  @override
  String get steamSettings => 'Paramètres de lancement de Steam';

  @override
  String get steamOverrides => 'Applications avec réglages spécifiques';

  @override
  String get steamSaveFailed =>
      'Impossible de synchroniser les paramètres de lancement de Steam. Réessayez plus tard.';

  @override
  String get steamChoose => 'Choisir le mode de lancement';

  @override
  String get steamConfirm => 'Confirmer';

  @override
  String get steamCancel => 'Annuler';

  @override
  String get steamBack => 'Retour';

  @override
  String get steamNext => 'Page suivante';

  @override
  String get steamPrevious => 'Page précédente';

  @override
  String get steamManage => 'Gérer';

  @override
  String get steamLaunch => 'Lancer';

  @override
  String get steamPublisher => 'Éditeur';

  @override
  String get steamVersion => 'Version du fichier';

  @override
  String get steamBuild => 'Numéro de build Steam';

  @override
  String get steamSize => 'Taille installée';

  @override
  String get steamId => 'ID de l’application';

  @override
  String get steamAbout => 'Présentation';

  @override
  String get steamCommunity => 'Hub de la communauté';

  @override
  String get steamWorkshop => 'Workshop';

  @override
  String get steamOpenWorkshop => 'Ouvrir le Workshop dans Steam';

  @override
  String get steamNoWorkshop =>
      'Cette application ne prend pas en charge le Workshop Steam.';

  @override
  String get steamNoDescription =>
      'Présentation du magasin indisponible. Vous pouvez tout de même essayer de lancer l’application.';

  @override
  String get steamUnknown => 'Aucune donnée disponible';

  @override
  String get steamAuthHint =>
      'Si nécessaire, connectez-vous ou choisissez une option de lancement dans la fenêtre Steam de l’ordinateur cible.';

  @override
  String get steamTarget => 'Ordinateur cible';

  @override
  String get steamNoHost =>
      'Aucun PC Windows en ligne avec le lancement rapide activé.';

  @override
  String get steamLoading => 'Lecture de la bibliothèque Steam';

  @override
  String get steamOpenError =>
      'Impossible d’ouvrir le lien. Réessayez plus tard.';

  @override
  String get steamDetails => 'Voir les détails';

  @override
  String get steamAlreadyAdded =>
      'Cette application figure déjà dans le lancement rapide de cet ordinateur.';

  @override
  String get steamSaved => 'Enregistré';

  @override
  String get crashReporting => 'Envoyer les rapports d’erreur et de plantage';

  @override
  String get crashReportingHint =>
      'Après la connexion, l’UID du compte, le mode de connexion, le texte d’origine de l’erreur, la pile d’appels et l’environnement d’exécution sont envoyés aux administrateurs. Désactiver cette option efface les rapports en attente.';

  @override
  String get crashReportingFailed =>
      'Impossible d’enregistrer les préférences d’envoi. Vérifiez les droits d’accès au stockage local.';

  @override
  String get factorPassword => 'Mot de passe de connexion';

  @override
  String get factorOtp =>
      'Code à 6 chiffres de l’application d’authentification';

  @override
  String get factorFailed => 'Vérification inachevée. Réessayez plus tard.';

  @override
  String get factorPhoneTitle => 'Confirmer la connexion sur le téléphone';

  @override
  String get factorPhoneDenied => 'Cette connexion a été refusée.';

  @override
  String get factorPhoneExpired =>
      'Demande de confirmation expirée. Relancez la connexion.';

  @override
  String get factorPhoneDisable => 'Désactiver la confirmation par téléphone';

  @override
  String get factorPhoneDisabled => 'Confirmation par téléphone désactivée.';

  @override
  String get factorPhoneConfirm => 'Confirmer';

  @override
  String get factorPhoneSeconds => 'Temps restant';

  @override
  String get factorPhoneUseCode =>
      'Utiliser une application d’authentification';

  @override
  String get hardwareKeyCancel => 'Annuler';

  @override
  String get hardwareKeyLinuxHint =>
      'Branchez une clé de sécurité FIDO2. Si nécessaire, saisissez son code PIN et touchez la clé. Si elle intègre un lecteur d’empreintes, vous pouvez laisser le champ vide.';

  @override
  String get hardwareKeyLinuxPin =>
      'Code PIN de la clé de sécurité (facultatif)';

  @override
  String get hardwareKeyLinuxFailed =>
      'Impossible d’utiliser la clé de sécurité. Vérifiez que libfido2 est installé, branchez une seule clé FIDO2 prenant en charge la vérification de l’utilisateur et réessayez.';

  @override
  String get factorPhoneSend => 'Envoyer au téléphone pour confirmation';

  @override
  String get factorPhoneInstructions =>
      'Ouvrez Osmium sur le téléphone associé, vérifiez l’appareil qui se connecte puis saisissez le nombre ci-dessous et confirmez.';

  @override
  String get factorPhoneWaiting =>
      'En attente de confirmation sur le téléphone';

  @override
  String get factorEmailSend => 'Recevoir un code par e-mail';

  @override
  String get factorEmailCode => 'Code reçu par e-mail';

  @override
  String get factorEmailSent =>
      'Saisissez le code à 6 chiffres correspondant à l’adresse e-mail ci-dessous.';

  @override
  String get factorEmailRetry => 'Recevoir un nouveau code par e-mail';

  @override
  String get factorEmailWrong => 'Code reçu par e-mail non valide ou expiré.';

  @override
  String get factorEmailExisting => 'Utiliser le code déjà reçu par e-mail';

  @override
  String get factorPhoneSetupOnMobile =>
      'Associez un téléphone dans « Compte et sécurité » sur l’application mobile.';

  @override
  String get factorPhoneManage => 'Gérer la confirmation par téléphone';

  @override
  String get feedbackTitle => 'Signaler un problème';

  @override
  String get feedbackSuggest => 'Suggérer une fonctionnalité';

  @override
  String get feedbackNew => 'Donner son avis';

  @override
  String get feedbackMine => 'Mes retours';

  @override
  String get feedbackUpdate => 'Compléter le message initial';

  @override
  String get feedbackUpload => 'Envoyer et continuer';

  @override
  String get feedbackLatest => 'Envoyer le dernier journal';

  @override
  String get feedbackLocal =>
      'Journaux locaux de contrôle à distance (6 maximum, 10 Mo au total)';

  @override
  String get feedbackHint =>
      'En continuant, vous enverrez les journaux complets des sessions sélectionnées. Seuls vous et les administrateurs pourrez les consulter. Les adresses IP publiques seront masquées. Les adresses IP locales et les autres contenus seront conservés. Sur la page des retours, vous pourrez prévisualiser les journaux avant de les joindre à un nouveau message ou à un message existant.';

  @override
  String get feedbackSizeExceeded =>
      'Les journaux sélectionnés dépassent 10 Mo au total. Sélectionnez-en moins et réessayez.';

  @override
  String get feedbackLegacy => 'Ancien journal, compte non vérifié';

  @override
  String get feedbackHost => 'Hôte';

  @override
  String get feedbackController => 'Appareil de contrôle';

  @override
  String get feedbackEmpty =>
      'Aucun journal de session local disponible. Vous pouvez remplir directement le formulaire.';

  @override
  String get feedbackManual =>
      'Vous pouvez vous connecter à Osmium sur la page des retours. Pour joindre des journaux locaux, connectez-vous d’abord au serveur officiel dans l’application.';

  @override
  String get feedbackOpenFailed =>
      'Impossible d’ouvrir la page des retours. Réessayez ou connectez-vous manuellement pour envoyer un commentaire sans journaux.';

  @override
  String get feedbackWeb => 'Se connecter manuellement';

  @override
  String get feedbackReadFailed =>
      'Impossible de lire les journaux locaux. Vous pouvez tout de même remplir le formulaire.';

  @override
  String get superScreen => 'Super écran';

  @override
  String get superScreenStart => 'Activer le super écran';

  @override
  String get superScreenAdjust => 'Régler le super écran';

  @override
  String get superScreenExit => 'Quitter le super écran';

  @override
  String get superScreenHint =>
      'Seul l’écran virtuel reste actif. Les écrans physiques de l’hôte deviennent noirs et peuvent se rallumer brièvement lors des réglages. La disposition initiale est rétablie à la sortie ou à la déconnexion. Réservé aux appareils du même compte. De 30 à 240 Hz, jusqu’à 144 Hz en 4K.';

  @override
  String get superScreenLocal => 'Écran local';

  @override
  String get superScreenPreset =>
      'Choisissez un préréglage ou personnalisez les valeurs ci-dessous';

  @override
  String get superScreenInvalid =>
      'Saisissez des dimensions paires de 320 à 3840 pixels, avec 2160 pixels maximum sur le petit côté. La fréquence doit être comprise entre 30 et 240 Hz, pour un débit de pixels limité à la 4K à 144 Hz.';

  @override
  String get aBXYFaceSwapActive => 'Inversion A/B et X/Y activée';

  @override
  String get about => 'À propos';

  @override
  String get absoluteMouseMode => 'Mode souris absolu';

  @override
  String get accessCode => 'Saisissez le code de contrôle à distance';

  @override
  String get accessCodeLabel => 'Code de contrôle à distance';

  @override
  String get accessDeniedWhileReadingTheTargetFolder =>
      'Accès refusé à ce dossier de l’ordinateur cible.';

  @override
  String get accessSecurity => 'Accès et sécurité';

  @override
  String get accessibility => 'Accessibilité';

  @override
  String get accessibilityPermissionHint =>
      'Dans « Réglages Système », sous « Accessibilité », autorisez Osmium à contrôler le clavier et la souris.';

  @override
  String accessibleFoldersHint(Object folders) {
    return 'Accès à $folders et à ses sous-dossiers.';
  }

  @override
  String get accessibleRootHint =>
      'L’accès inclut le dossier racine et les disques externes montés, à l’exception de certains dossiers virtuels du système.';

  @override
  String get account => 'Gestion du compte';

  @override
  String accountActionPrompt(Object action) {
    return '$action le compte ?';
  }

  @override
  String get accountEmail => 'Adresse e-mail du compte';

  @override
  String get accountLinkedElsewhere =>
      'Ce compte est déjà associé à un autre compte Osmium.';

  @override
  String get accountLockedHint =>
      'Le verrouillage de sécurité est actif. Déverrouillez d’abord le compte.';

  @override
  String get accountRequiredForSession =>
      'Seul un compte connecté et actif peut lancer le contrôle à distance. Aucune connexion au compte n’est nécessaire sur l’hôte.';

  @override
  String get accountSecurity => 'Compte et sécurité';

  @override
  String get accountSecurityLock => 'Verrouillage de sécurité du compte';

  @override
  String get accountServiceUnavailable =>
      'Impossible de joindre le service des comptes';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionConfirm => 'OK';

  @override
  String get actionContinue => 'Continuer';

  @override
  String get actionDelete => 'Supprimer';

  @override
  String get actionFailedTryAgain => 'Échec de l’opération. Réessayez.';

  @override
  String get actionOk => 'OK';

  @override
  String get actionRemove => 'Retirer';

  @override
  String get actionRetry => 'Réessayer';

  @override
  String get actionSave => 'Enregistrer';

  @override
  String get active => ' (actif)';

  @override
  String get activeLabel => 'État normal';

  @override
  String get activityMonitor => 'Moniteur d’activité';

  @override
  String get add => 'Ajouter';

  @override
  String get addAndManage => 'Ajouter et gérer';

  @override
  String get addApp => 'Ajouter un programme';

  @override
  String get addDisplay => 'Ajouter un écran supplémentaire';

  @override
  String get addFolder => 'Ajouter un dossier';

  @override
  String get addMapping => 'Ajouter une redirection de port';

  @override
  String get addPermissionHint =>
      'Cliquez sur + sous la liste des autorisations pour ajouter l’application. Redémarrez Osmium pour appliquer l’autorisation d’enregistrement de l’écran.';

  @override
  String get addQuickLaunchApp => 'Ajouter un programme au lancement rapide';

  @override
  String get addRule => 'Ajouter une règle';

  @override
  String get advancedOptions => 'Options avancées';

  @override
  String get afterEachSession => 'Renouveler après chaque session';

  @override
  String get allComputers => 'Tous les ordinateurs';

  @override
  String get allow => 'Autoriser';

  @override
  String get allowCaptureSettingsDuringSession =>
      'Autoriser la modification des paramètres de capture pendant le contrôle à distance';

  @override
  String get allowControllerFileTransfers =>
      'Autoriser le transfert de fichiers depuis le client';

  @override
  String get allowFileTransfersBetweenMyDevices =>
      'Autoriser les transferts de fichiers pour les appareils du même compte';

  @override
  String get allowKeyboardAndMouseControl =>
      'Autoriser le contrôle du clavier et de la souris';

  @override
  String get allowScreenRecording => 'Autoriser l’enregistrement de l’écran';

  @override
  String get macPermissionHelp => 'Autorisation activée mais sans effet ?';

  @override
  String get macPermissionRepairHint =>
      'Dans « Réglages Système », ouvrez « Confidentialité et sécurité ». Choisissez « Enregistrement de l’écran et de l’audio système » pour la capture et « Accessibilité » pour le clavier et la souris.\n\nLes autorisations peuvent concerner une autre copie. Si vous avez modifié ou signé à nouveau l’app, installez d’abord la version signée d’origine dans « Applications ». Supprimez les anciennes entrées Osmium avec « - », ajoutez l’app actuelle avec « + » et activez les autorisations. Quittez toutes les copies puis rouvrez l’app que vous venez d’autoriser.';

  @override
  String get macPermissionInstallHint =>
      'Copiez Osmium dans « Applications », quittez la copie actuelle puis ouvrez Osmium depuis « Applications » pour lui accorder les autorisations.';

  @override
  String get revealCurrentApp => 'Afficher l’app actuelle dans le Finder';

  @override
  String get allowLabel => 'Autoriser l’accès';

  @override
  String get allowMapping => 'Autoriser la redirection';

  @override
  String get allowMyDevicesToAccessThisFolder =>
      'Autoriser les appareils du même compte à accéder à ce dossier';

  @override
  String get allowOpenAtLoginInSystemSettings =>
      'Autorisez l’ouverture à la connexion dans Réglages Système';

  @override
  String get allowPortMapping => 'Autoriser la redirection de port ?';

  @override
  String get allowPrivacyScreen => 'Autoriser l’écran de confidentialité';

  @override
  String get allowQuickLaunch => 'Autoriser le lancement rapide de programmes';

  @override
  String get allowRemoteAssist =>
      'Autoriser l’assistance à distance par des tiers';

  @override
  String get allowRemoteInputControl =>
      'Autoriser le contrôle à distance par clavier, souris et manette';

  @override
  String get allowRemotePowerControlFromSameAccount =>
      'Autoriser les appareils du même compte à allumer, éteindre ou redémarrer cet appareil à distance';

  @override
  String get allowRemoteShellAssistance =>
      'Autoriser l’assistance à distance par shell ?';

  @override
  String get allowViewingOnly => 'Autoriser l’affichage seul';

  @override
  String get alternateSignInHint =>
      'Vous pouvez toujours utiliser l’e-mail, un code QR ou une clé de connexion.';

  @override
  String get appReadyForRemoteControl =>
      'Fenêtre au premier plan. Démarrage du contrôle à distance…';

  @override
  String get appUpgradeRequired =>
      'Cette version du client a été désactivée. Installez la dernière version.';

  @override
  String get appearance => 'Thème';

  @override
  String get audio => 'Son';

  @override
  String get audioInput => 'Audio et saisie';

  @override
  String get audioOn => 'Son activé';

  @override
  String get audioPermissions => 'Son et autorisations';

  @override
  String get authenticatingFileChannel =>
      'Authentification du canal de transfert';

  @override
  String get authorizationExpired => 'Autorisation expirée';

  @override
  String get authorizationTimedOutPleaseTryAgain =>
      'Délai d’autorisation de connexion dépassé. Réessayez.';

  @override
  String get authorizationWasnTCompletedPleaseTryAgain =>
      'Autorisation inachevée. Réessayez.';

  @override
  String get authorizeRemoteAccess => 'Autoriser la connexion à distance';

  @override
  String get authorizeRemoteAccess1PermissionNeeded =>
      'Autoriser la connexion à distance (encore 1 autorisation)';

  @override
  String get authorizeRemoteAccess2PermissionsNeeded =>
      'Autoriser la connexion à distance (encore 2 autorisations)';

  @override
  String get auto => 'Automatique';

  @override
  String get autoAdjustBitrate =>
      'Appliquer automatiquement le débit conseillé';

  @override
  String get autoGeneratedOrCustomUsername => 'Générez un nom ou saisissez-le';

  @override
  String get autoLabel => 'Sélection automatique';

  @override
  String automaticOrByteRange(Object min, Object max) {
    return '0 pour le mode automatique ou $min à $max octets';
  }

  @override
  String get automationPermissionHint =>
      'Dans les autorisations d’automatisation de Réglages Système, autorisez Osmium à contrôler System Events.';

  @override
  String get av1HardwareUnsupported =>
      'Ce Mac ne prend pas en charge le décodage matériel AV1. Changez de codec dans les réglages.';

  @override
  String get av1Unavailable => 'AV1 (indisponible)';

  @override
  String get avatar => 'Avatar';

  @override
  String get avatarChangeCooldown =>
      'Avatar modifié récemment. Réessayez plus tard.';

  @override
  String avatarRetry(Object remaining) {
    return 'Vous pourrez modifier l’avatar dans $remaining.';
  }

  @override
  String get avatarReviewApproved => 'Avatar approuvé et mis à jour.';

  @override
  String get avatarReviewRejected =>
      'Avatar refusé. Consultez le centre de messages.';

  @override
  String get avatarReviewRejectedBody =>
      'Votre nouvel avatar a été refusé. L’ancien est conservé. Dans les paramètres du compte, envoyez une image fixe et nette conforme aux règles de la communauté.';

  @override
  String get avatarReviewRejectedTitle => 'Avatar refusé';

  @override
  String get avatarReviewUnavailable =>
      'Vérification des avatars temporairement indisponible. Renvoyez l’image plus tard.';

  @override
  String get avatarSizeOrFormatError => 'Avatar non valide ou trop volumineux';

  @override
  String get avatarZoom => 'Zoom de l’avatar';

  @override
  String get back => 'Retour';

  @override
  String get beingControlled => 'Appareil local sous contrôle à distance';

  @override
  String get blacklistedByHost =>
      'Le compte de l’hôte vous a bloqué. Vous ne pouvez pas lancer le contrôle à distance.';

  @override
  String blankUsesDefault(Object defaultValue) {
    return 'Laissez vide pour la valeur par défaut ($defaultValue)';
  }

  @override
  String get block => 'Bloquer';

  @override
  String get blockController => 'Bloquer le compte de contrôle…';

  @override
  String get blockTheCurrentController =>
      'Bloquer le compte qui contrôle cet appareil ?';

  @override
  String get blocklist => 'Liste de blocage';

  @override
  String get blocklistIsEmpty => 'Liste de blocage vide';

  @override
  String get bossKey => 'Raccourci de masquage rapide';

  @override
  String get bossKeyCaptureHint => 'Appuyez sur la combinaison de touches…';

  @override
  String get bossKeyConflict => 'Conflit avec un raccourci de session intégré';

  @override
  String get bossKeyInvalid =>
      'Utilisez une touche de modification avec A-Z, 0-9 ou F1-F24.';

  @override
  String get bossKeyRegisterFailed =>
      'Impossible d’enregistrer ce raccourci. Choisissez une autre combinaison.';

  @override
  String get bossKeyResetDefault => 'Rétablir les valeurs par défaut';

  @override
  String get bossKeyShortcutTitle => 'Définir le raccourci de masquage rapide';

  @override
  String get bounceDockIconOnConnection => 'Alerte dans le Dock à la connexion';

  @override
  String get browserVerificationHint =>
      'Osmium poursuivra la connexion après la vérification dans le navigateur.';

  @override
  String get buttonA => 'Bouton A';

  @override
  String get buttonB => 'Bouton B';

  @override
  String get buttonX => 'Bouton X';

  @override
  String get buttonY => 'Bouton Y';

  @override
  String get bypassLocalProxy => 'Ignorer le proxy local';

  @override
  String byteCount(Object count) {
    return '$count octets';
  }

  @override
  String get canTFindOsmiumInTheList => 'Osmium n’apparaît pas dans la liste ?';

  @override
  String get canTStartTheMicrophone => 'Impossible d’activer le microphone';

  @override
  String get cancel => 'Annuler la détection';

  @override
  String get cancelLabel => 'Annuler la connexion';

  @override
  String get cannotAccessThisFolderChooseAnotherFolder =>
      'Impossible d’accéder à ce dossier. Choisissez-en un autre.';

  @override
  String get cannotConnectToThisDeviceItself =>
      'Cet appareil ne peut pas se connecter à lui-même.';

  @override
  String get cannotEstablishAnEncryptedFileChannel =>
      'Impossible d’établir le canal de transfert chiffré';

  @override
  String get cannotReadFolder => 'Impossible de lire ce dossier';

  @override
  String get captureEncoding => 'Capture et encodage';

  @override
  String get captureGamepadInBackground =>
      'Maintenir les commandes de la manette lorsque la fenêtre est inactive';

  @override
  String get captureLocalCursor => 'Capturer le pointeur local';

  @override
  String get capturePolicy => 'Paramètres de capture';

  @override
  String get captureSecurity => 'Capture et sécurité';

  @override
  String get captureSystemKeys => 'Intercepter les raccourcis système';

  @override
  String get change => 'Modifier';

  @override
  String get changeAvatar => 'Changer d’avatar';

  @override
  String get changeEmail => 'Changer d’adresse e-mail';

  @override
  String get changeImage => 'Changer d’image';

  @override
  String characterLimit(Object max) {
    return '$max caractères maximum';
  }

  @override
  String get checkForUpdates => 'Rechercher des mises à jour';

  @override
  String get checkRemoteAccessAgain =>
      'Vérifier à nouveau la connexion à distance';

  @override
  String get checkTheSignInDetailsBeforeConfirming =>
      'Vérifiez les informations de connexion avant de confirmer.';

  @override
  String get checking => 'Vérification…';

  @override
  String get chooseADeviceToUseAsADisplay =>
      'Choisir un appareil comme écran supplémentaire';

  @override
  String get chooseAJpgPngOrBmpImageUp =>
      'Impossible d’importer l’image. Choisissez un fichier JPG, PNG ou BMP de 64 Mo maximum.';

  @override
  String get chooseAppOrFolder =>
      'Sélectionnez ou saisissez d’abord le dossier cible et le chemin du programme.';

  @override
  String get chooseFolder => 'Choisir un dossier';

  @override
  String get chooseImage => 'Choisir une image';

  @override
  String get chooseSaveLocation => 'Choisir l’emplacement d’enregistrement';

  @override
  String get clear => 'Effacer les entrées';

  @override
  String get clearBinding => 'Effacer l’affectation';

  @override
  String get clearRecentConnections =>
      'Effacer l’historique des connexions récentes ?';

  @override
  String get clientUpdateRequired => 'Mise à jour du client requise';

  @override
  String get clipboard => 'Presse-papiers';

  @override
  String get clipboardFileDirection =>
      'Sens de transfert des fichiers du presse-papiers';

  @override
  String get clipboardLimitMib => 'Taille maximale du presse-papiers (Mio)';

  @override
  String clipboardReadyToPaste(Object name) {
    return 'Fichier $name prêt à être collé';
  }

  @override
  String get clipboardSizeLimit => 'Taille maximale du presse-papiers';

  @override
  String get clipboardSync => 'État de synchronisation du presse-papiers';

  @override
  String get clipboardSyncCanceled =>
      'Synchronisation du presse-papiers annulée';

  @override
  String get clipboardSyncDenied =>
      'L’hôte n’autorise pas la synchronisation du presse-papiers.';

  @override
  String get clipboardSyncDisabled => 'Presse-papiers désactivé';

  @override
  String get clipboardSyncEnabled =>
      'Synchronisation du presse-papiers activée';

  @override
  String get clipboardSyncFailed =>
      'Échec de la synchronisation du presse-papiers';

  @override
  String get clipboardSyncHint =>
      'Les textes, images et autres contenus hors fichiers dépassant la limite ne peuvent pas être collés.';

  @override
  String get clipboardSyncPaused =>
      'Synchronisation du presse-papiers suspendue';

  @override
  String get clipboardSyncPending =>
      'Activé en local, en attente de confirmation à distance';

  @override
  String clipboardSyncStatusLabel(Object prefix) {
    return '$prefix Afficher l’état de synchronisation du presse-papiers';
  }

  @override
  String get clipboardSyncedFromHost =>
      'Presse-papiers synchronisé depuis l’hôte';

  @override
  String get clipboardSyncedToHost => 'Presse-papiers synchronisé vers l’hôte';

  @override
  String get clipboardTooLargeToPaste =>
      'Contenu du presse-papiers trop volumineux pour être collé';

  @override
  String get clipboardTransferFailed => 'Presse-papiers non synchronisé';

  @override
  String get closeAndDisconnect => 'Fermer et déconnecter';

  @override
  String get closeRemoteWindowPrompt =>
      'La fermeture de la fenêtre interrompra cette connexion à distance.';

  @override
  String get closeTheFileTransferWindowAndTryAgain =>
      'Impossible d’ouvrir la fenêtre de transfert. Fermez-la et réessayez.';

  @override
  String get closeTheRemoteWindow =>
      'Fermer la fenêtre de contrôle à distance ?';

  @override
  String get cloudRelayConnectionTimedOut =>
      'Délai de connexion au relais cloud dépassé';

  @override
  String get cloudRelayOnly => 'Utiliser uniquement le relais cloud';

  @override
  String get code => 'Code de validation :';

  @override
  String get codeConfirmation => 'Code et confirmation locale';

  @override
  String get commandKeyMapping => 'Affectation de la touche Commande';

  @override
  String get compact => 'Compact';

  @override
  String get completeYourAccountSecuritySetup =>
      'Complétez les informations de sécurité du compte';

  @override
  String get confirm => 'Confirmer l’ajout';

  @override
  String get confirmBeforeClosingARemoteWindow =>
      'Demander confirmation avant de fermer la fenêtre de contrôle';

  @override
  String get confirmPassword => 'Confirmer le mot de passe';

  @override
  String get confirmPasswordLabel => 'Confirmer le mot de passe du compte';

  @override
  String get confirmRecoveryEmail => 'Confirmer l’adresse de récupération';

  @override
  String get confirmSignInOnYourPhone =>
      'Confirmez la connexion sur votre téléphone.';

  @override
  String get confirmUpload => 'Confirmer et envoyer';

  @override
  String get confirmationTimedOut => 'Délai de confirmation dépassé.';

  @override
  String get connect => 'Se connecter';

  @override
  String get connectADeviceToAddAMapping =>
      'Connectez l’appareil pour ajouter des règles de redirection de ports.';

  @override
  String get connectAsDisplay => 'Connecter comme écran supplémentaire';

  @override
  String get connectDevice => 'Démarrer l’assistance';

  @override
  String get connectToADeviceToEnableMappings =>
      'Connectez d’abord l’appareil, puis activez la redirection.';

  @override
  String get connected => 'Connecté';

  @override
  String connectedCount(Object count) {
    return 'Écrans connectés : $count';
  }

  @override
  String get connecting => ' - Connexion en cours…';

  @override
  String get connectingLabel => 'Connexion en cours…';

  @override
  String connectingTo(Object device) {
    return 'Connexion en cours - $device';
  }

  @override
  String get connectingToTheCloudRelay => 'Connexion au relais cloud';

  @override
  String connectionException(Object error) {
    return 'Erreur de connexion : $error';
  }

  @override
  String get connectionFailed => 'Échec de la connexion';

  @override
  String get connectionLost => 'Connexion interrompue';

  @override
  String get connectionPromptsOff =>
      'Confirmation des connexions entrantes désactivée';

  @override
  String get connectionPromptsOn =>
      'Confirmation des connexions entrantes activée';

  @override
  String connectionRejectedReason(Object reason) {
    return 'Connexion refusée - $reason';
  }

  @override
  String get ipv6Direct => 'Connexion directe IPv6';

  @override
  String get ipv6DirectHint =>
      'Pour les nouvelles connexions directes IPv6, activez cette option des deux côtés. Le P2P IPv4 est utilisé par défaut et le réseau local utilise toujours IPv4.';

  @override
  String get conservativeNatPunch => 'Perforation NAT en mode prudent';

  @override
  String get constantFrameRateHint =>
      'Maintenir la fréquence cible même lorsque l’image est fixe.';

  @override
  String get contactingTheHost => 'Contact de l’hôte cible';

  @override
  String get continueLabel => 'Suivant';

  @override
  String get controlling => 'Contrôle en cours';

  @override
  String get controlCenter => 'Centre de contrôle';

  @override
  String get controlPartnerDevice =>
      'Contrôler l’appareil d’un tiers à distance';

  @override
  String get controlThisDevice => 'Contrôler cet ordinateur à distance';

  @override
  String get controller => 'Choisir une manette';

  @override
  String controllerAndHost(Object controller, Object host) {
    return '$controller contrôle $host à distance';
  }

  @override
  String get controllerBehavior => 'Comportement de la manette';

  @override
  String get controllerHostOnly => 'Client → hôte uniquement';

  @override
  String get copied => 'Copié ✓';

  @override
  String get copyAndPasteBothWays => 'Copier-coller dans les deux sens';

  @override
  String get copyClose => 'Copier et fermer';

  @override
  String get copyDeviceId => 'Copier l’identifiant';

  @override
  String get copySetupKey => 'Copier la clé de configuration';

  @override
  String get copyShare => 'Copier et partager';

  @override
  String get couldNotChangeThisMacosSetting =>
      'Impossible de modifier ce réglage macOS.';

  @override
  String get couldNotCheckForUpdates =>
      'Impossible de rechercher les mises à jour';

  @override
  String get couldNotConnectToCloudRelay =>
      'Échec de la connexion au relais cloud';

  @override
  String get couldNotConnectToTheRemoteDevice =>
      'Impossible d’établir la connexion de contrôle à distance.';

  @override
  String get couldNotGenerateQrCode => 'Impossible de générer le code QR';

  @override
  String get couldNotGetTheTwoStepVerificationKey =>
      'Impossible de récupérer la clé de validation en deux étapes';

  @override
  String get couldNotLoadHistory => 'Impossible de récupérer l’historique';

  @override
  String get couldNotLoadTheNativeEngine =>
      'Impossible de charger le module de contrôle à distance. Rouvrez Osmium et réessayez.';

  @override
  String get couldNotOpenBrowser => 'Impossible d’ouvrir le navigateur';

  @override
  String get couldNotOpenFileTransfer =>
      'Impossible d’ouvrir la fenêtre de transfert de fichiers';

  @override
  String get couldNotOpenSessionWindow =>
      'Impossible d’ouvrir la fenêtre de contrôle à distance';

  @override
  String get couldNotOpenSystemSettings =>
      'Impossible d’ouvrir Réglages Système';

  @override
  String get couldNotOpenTheFolderPicker =>
      'Impossible d’ouvrir la fenêtre de sélection de dossier.';

  @override
  String get couldNotOpenTheLink => 'Impossible d’ouvrir le lien';

  @override
  String get couldNotReadAppVersion =>
      'Impossible de lire la version du logiciel';

  @override
  String get couldNotReadHostPermissionsTryAgain =>
      'Impossible de lire les autorisations de contrôle à distance pour le moment. Réessayez.';

  @override
  String get couldNotReadImage => 'Impossible de lire l’image';

  @override
  String get couldNotReadImageChooseADifferentImage =>
      'Image sélectionnée illisible. Choisissez-en une autre et réessayez.';

  @override
  String get couldNotSignOutThisDevice =>
      'Échec de la déconnexion de l’appareil';

  @override
  String get couldNotStartLinking => 'Impossible de lancer l’association';

  @override
  String get couldNotStartTheExtendedDisplayStream =>
      'Échec du lancement de la diffusion de l’écran supplémentaire sur l’hôte';

  @override
  String get couldnTCreateTheLoginKey =>
      'Impossible de créer la clé de connexion';

  @override
  String get couldnTFindTheAccount => 'Échec de la recherche du compte';

  @override
  String get couldnTGetTheLoginKey =>
      'Impossible de récupérer les clés de connexion';

  @override
  String get couldnTLoadLinkedPlatformAccounts =>
      'Impossible de récupérer les comptes tiers associés';

  @override
  String get couldnTLoadQuickLaunchApps =>
      'Impossible de récupérer la liste de lancement rapide';

  @override
  String get couldnTLoadTheAccount =>
      'Impossible de récupérer les données du compte';

  @override
  String get couldnTLoadTheDeviceList =>
      'Impossible de récupérer la liste des appareils';

  @override
  String get couldnTRemoveTheLoginKey =>
      'Impossible de supprimer la clé de connexion';

  @override
  String get couldnTRemoveTheRecoveryEmail =>
      'Impossible de supprimer l’adresse de récupération';

  @override
  String get couldnTSend => 'Échec de l’envoi';

  @override
  String get couldnTSendTheCode => 'Échec de l’envoi du code de validation';

  @override
  String get couldnTSetThePassword => 'Impossible de définir le mot de passe';

  @override
  String get couldnTStartLinkingPleaseTryAgain =>
      'Impossible de lancer l’association. Réessayez.';

  @override
  String get couldnTStartTheSignInPleaseTryAgain =>
      'Impossible de lancer la connexion. Réessayez.';

  @override
  String get couldnTUnlinkPleaseTryAgain =>
      'Impossible de dissocier le compte. Réessayez.';

  @override
  String get couldnTUpdateTheEmail =>
      'Impossible de mettre à jour l’adresse e-mail';

  @override
  String get couldnTUpdateTheProfile => 'Échec de la mise à jour du profil';

  @override
  String get couldnTUpdateTheRecoveryEmail =>
      'Impossible de mettre à jour l’adresse de récupération';

  @override
  String get create => 'Créer';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get cropAvatar => 'Recadrer l’avatar';

  @override
  String get cropAvatarReset => 'Réinitialiser';

  @override
  String get cropAvatarRotate => 'Faire pivoter';

  @override
  String get currentEmail => 'Adresse e-mail actuelle';

  @override
  String get custom => 'Personnalisé';

  @override
  String get customFrameRate => 'Fréquence d’images personnalisée';

  @override
  String get customResolution => 'Résolution personnalisée';

  @override
  String customResolutionLabel(Object width, Object height) {
    return 'Personnalisée - $width×$height';
  }

  @override
  String get dPadDown => 'Croix directionnelle ↓';

  @override
  String get dPadLeft => 'Croix directionnelle ←';

  @override
  String get dPadRight => 'Croix directionnelle →';

  @override
  String get dPadUp => 'Croix directionnelle ↑';

  @override
  String get dailySessionLimit =>
      'Le nombre de sessions du jour impose une vérification de sécurité. Effectuez la vérification anti-robot.';

  @override
  String get dark => 'Sombre';

  @override
  String defaultServerName(Object server) {
    return 'Serveur officiel par défaut ($server)';
  }

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String deleteItemPrompt(Object name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get deny => 'Refuser';

  @override
  String get destinationExistsOrFolderChanged =>
      'Fichier cible existant ou dossier modifié';

  @override
  String get destinationFolderChanged => 'Dossier de destination modifié';

  @override
  String get detailsMode => 'Détaillé';

  @override
  String get detectedNetworkAdapter => 'Cartes réseau physiques détectées';

  @override
  String get device => 'Appareils';

  @override
  String get deviceAnnotationsSaveFailed =>
      'Échec de l’enregistrement. Réessayez plus tard.';

  @override
  String get deviceConfirmationTimedOut =>
      'Délai de confirmation de l’appareil cible dépassé';

  @override
  String get deviceDisplayName => 'Nom affiché de cet ordinateur';

  @override
  String deviceFingerprint(Object fingerprint) {
    return 'Empreinte de l’appareil  $fingerprint';
  }

  @override
  String get deviceId => 'ID de cet appareil';

  @override
  String get deviceIdConflictPleaseTryAgain =>
      'Conflit d’ID d’appareil. Réessayez.';

  @override
  String get deviceNameUpdated => 'Nom de l’appareil mis à jour';

  @override
  String get deviceNote => 'Note sur l’appareil';

  @override
  String get deviceOperationFailed =>
      'Échec de l’opération. Vérifiez le réseau et l’état de l’ordinateur cible, puis réessayez.';

  @override
  String get deviceRemoved => 'Appareil retiré';

  @override
  String get deviceSignedOut => 'Appareil déconnecté du compte';

  @override
  String get deviceStatusChangedRefreshAndTryAgain =>
      'L’état de l’appareil a changé. Actualisez la page et réessayez.';

  @override
  String get deviceTagBlue => 'Bleu';

  @override
  String get deviceTagColor => 'Couleur de l’étiquette';

  @override
  String get deviceTagGreen => 'Vert';

  @override
  String get deviceTagNone => 'Couleur par défaut';

  @override
  String get deviceTagOrange => 'Orange';

  @override
  String get deviceTagPurple => 'Violet';

  @override
  String get deviceTagRed => 'Rouge';

  @override
  String get deviceUnavailable => 'Appareil indisponible pour le moment';

  @override
  String get devices => 'Gestion des appareils';

  @override
  String directAndRelayFailed(Object directError, Object relayError) {
    return 'Échec de la connexion ($directError, $relayError)';
  }

  @override
  String directConnectionRetry(Object attempt, Object total) {
    return 'Nouvelle tentative de connexion directe ($attempt/$total)…';
  }

  @override
  String get directP2PConnectionFailed => 'Échec de la connexion directe/P2P';

  @override
  String get directVideoUdpPacketSize =>
      'Taille des paquets vidéo UDP en connexion directe';

  @override
  String get directoryListingExpired =>
      'Le dossier distant a changé ou la liste est obsolète. Actualisez-la.';

  @override
  String get disablePrivacyScreen => 'Désactiver l’écran de confidentialité';

  @override
  String get disabled => 'Désactivé';

  @override
  String get disconnect => 'Déconnecter';

  @override
  String get disconnectAndBlockHint =>
      'La session en cours sera interrompue et ce compte ne pourra plus contrôler aucun appareil associé à votre compte.';

  @override
  String get disconnectDisplay => 'Déconnecter l’écran supplémentaire';

  @override
  String get disconnectLabel => 'Interrompre la connexion à distance';

  @override
  String get disconnectRemoteControl => 'Interrompre le contrôle à distance';

  @override
  String get displayAlreadyConnected =>
      'Cet appareil est déjà connecté comme écran supplémentaire.';

  @override
  String displayAlreadyConnectedLabel(Object device) {
    return '« $device » est connecté comme écran supplémentaire.';
  }

  @override
  String get displayDeviceBusy =>
      'Appareil cible occupé. Impossible de l’utiliser comme écran supplémentaire.';

  @override
  String get displayInvitationDeclined =>
      'L’autre appareil a refusé la connexion comme écran supplémentaire.';

  @override
  String displayInviteAccepted(Object device) {
    return '« $device » a accepté. Configuration de l’écran supplémentaire…';
  }

  @override
  String displayInviteFailed(Object error) {
    return 'Échec de l’invitation : $error';
  }

  @override
  String displayInviteSent(Object device) {
    return 'Invitation envoyée à « $device » pour servir d’écran supplémentaire. Confirmez sur l’appareil cible…';
  }

  @override
  String get displayMenu => 'Écran';

  @override
  String get displayName => 'Nom affiché';

  @override
  String get displayNameChangeCooldown =>
      'Nom modifié récemment. Réessayez plus tard.';

  @override
  String displayNameRetry(Object remaining) {
    return 'Vous pourrez modifier le nom dans $remaining.';
  }

  @override
  String get displaySettings => 'Réglages d’affichage du système';

  @override
  String get download => 'Télécharger';

  @override
  String get downloadComplete => 'Téléchargement terminé';

  @override
  String get downloadIncompleteOrFileAlreadyExists =>
      'Téléchargement incomplet ou fichier cible déjà présent';

  @override
  String get dragToRepositionScrollOrSlideToZoom =>
      'Faites glisser pour déplacer, utilisez la molette ou le curseur pour zoomer';

  @override
  String get drives => 'Liste des disques';

  @override
  String get duplicateFilename => 'Nom de fichier déjà utilisé';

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
  String get edit => 'Modifier';

  @override
  String get editDeviceAnnotations => 'Notes et étiquettes de couleur';

  @override
  String get editMapping => 'Modifier la redirection de port';

  @override
  String get editMappingText => 'Modifier le texte de mappage';

  @override
  String get editText => 'Modifier le texte';

  @override
  String get email => 'E-mail';

  @override
  String get emailAddress => 'E-mail';

  @override
  String get emailAddressDoesNotMatch =>
      'Les adresses e-mail ne correspondent pas';

  @override
  String emailChangeCooldown(Object remaining) {
    return 'Vous ne pouvez changer d’adresse e-mail qu’une fois par période de 24 h. Réessayez dans $remaining.';
  }

  @override
  String get emailChangeLimit =>
      'Vous ne pouvez changer d’adresse e-mail qu’une fois par période de 24 h. Réessayez plus tard.';

  @override
  String get emailNotLinked => 'Aucune adresse e-mail associée';

  @override
  String get emailVerificationCode => 'Code reçu par e-mail';

  @override
  String get emailCodeSpamHint =>
      'Si vous avez demandé un code et n’avez reçu aucun e-mail, vérifiez vos courriers indésirables.';

  @override
  String get enable2Fa => 'Activer la 2FA';

  @override
  String get enableClipboardFilePastingByDefault =>
      'Activer par défaut le collage de fichiers depuis le presse-papiers';

  @override
  String get enableFixedSecurityCode => 'Activer le code de sécurité permanent';

  @override
  String enableGamepadMapping(Object mapping) {
    return 'Activer la redirection $mapping';
  }

  @override
  String get enableInput => 'Activer la saisie';

  @override
  String get enableMicrophoneMayPlayOnHost =>
      'Activer le microphone (son potentiellement diffusé sur l’hôte)';

  @override
  String get enablePrivacyScreen => 'Activer l’écran de confidentialité';

  @override
  String get enableSharedClipboardByDefault =>
      'Activer le presse-papiers partagé par défaut';

  @override
  String get enableTargetFileTransfer =>
      'Activez le transfert de fichiers indépendant sur l’appareil cible. S’il est déjà activé, vérifiez que l’appareil et le serveur autorisent les transferts lorsque le contrôle à distance est désactivé.';

  @override
  String get enableWindowsFileTransfer =>
      'Transfert de fichiers indépendant désactivé. Activez-le sur l’appareil Windows cible dans « Paramètres → Transfert de fichiers indépendant ».';

  @override
  String get encoderMode => 'Mode d’encodage';

  @override
  String get encodingScaleHint =>
      'Limite la résolution du flux encodé. Les images plus grandes sont réduites à proportions constantes, sans modifier la résolution physique de l’écran.';

  @override
  String get encodingSizeHint =>
      'Limite la résolution du flux encodé. Les images plus grandes sont réduites en conservant leurs proportions, sans modifier la résolution de l’écran distant.';

  @override
  String get encryptedTransport => 'Transmission chiffrée';

  @override
  String get encryptionScopeHint =>
      'Si le serveur exige le chiffrement, la connexion reste chiffrée même si cette option est désactivée.';

  @override
  String get engineIsnTReady => 'Moteur non prêt';

  @override
  String get enter065535 => 'Saisissez une valeur de 0 à 65535';

  @override
  String get enter6DigitCode => 'Saisissez le code de validation à 6 chiffres.';

  @override
  String get enterAFolderOrApplicationPathExeApp =>
      'Saisissez le chemin du dossier ou de l’application (.exe, .app)';

  @override
  String get enterANameAValidHostAndPorts =>
      'Saisissez un nom, une adresse de destination valide et des ports de 1 à 65535.';

  @override
  String get enterAValidEmailAddress => 'Saisissez une adresse e-mail valide.';

  @override
  String get enterAnAbsoluteLocalFolderPath =>
      'Saisissez le chemin absolu d’un dossier local';

  @override
  String get enterAnotherDeviceS9DigitId =>
      'Saisissez l’ID à 9 chiffres de l’autre appareil';

  @override
  String get enterAtLeast8Characters =>
      'Saisissez un mot de passe d’au moins 8 caractères';

  @override
  String get enterDeviceId => 'Saisissez l’ID de l’appareil';

  @override
  String get enterEmailAddress => 'Saisissez votre adresse e-mail';

  @override
  String enterFpsRange(Object min, Object max) {
    return 'Saisissez de $min à $max i/s';
  }

  @override
  String get enterLoginKeyStartingWithOsmk =>
      'Saisissez une clé de connexion commençant par osmk_';

  @override
  String get enterPassword => 'Saisissez le mot de passe';

  @override
  String enterRangeFromOne(Object max) {
    return 'Saisissez une valeur de 1 à $max';
  }

  @override
  String get enterRecoveryEmail => 'Saisissez l’adresse de récupération';

  @override
  String get enterText => 'Saisir du texte';

  @override
  String get enterTextLabel => 'Saisissez du texte…';

  @override
  String get enterThe6DigitEmailCode =>
      'Saisissez le code à 6 chiffres reçu par e-mail.';

  @override
  String get enterTheCodeFromYourAuthenticator =>
      'Saisissez le code affiché dans l’application d’authentification';

  @override
  String get enterYourLoginKey => 'Saisissez votre clé de connexion.';

  @override
  String get escReleasesTheMouse => 'Échap pour libérer la souris';

  @override
  String get establishingADirectConnection =>
      'Établissement de la connexion directe';

  @override
  String get exitFullscreen => 'Quitter le plein écran';

  @override
  String get exitPrivacyModeShortcut =>
      'Appuyez sur ⌃⌥⇧P sur cet appareil pour désactiver l’écran de confidentialité et couper la connexion.';

  @override
  String get extendThisScreen =>
      'Utiliser comme écran supplémentaire de cet ordinateur';

  @override
  String get extendedDisplay => 'Écran supplémentaire';

  @override
  String get extendedDisplayChange => 'Modifier';

  @override
  String get extendedDisplaySameAccount =>
      'Les écrans supplémentaires sans fil sont réservés aux appareils du même compte.';

  @override
  String get externalQr => ' - Scan externe';

  @override
  String get failedToInitializeTheTransport =>
      'Échec de l’initialisation du transport réseau';

  @override
  String get failedToInitializeTheVideoCanvas =>
      'Impossible d’afficher l’écran distant. Reconnectez-vous.';

  @override
  String get failedToStartTheDecoder =>
      'Échec du démarrage de la session de décodage';

  @override
  String get fileAccess => 'Accès aux fichiers';

  @override
  String get fileAccessRevoked =>
      'Autorisation de transfert de fichiers révoquée';

  @override
  String get fileAlreadyExistsChooseAnotherLocalFolder =>
      'Un fichier du même nom existe déjà en local. Choisissez un autre dossier.';

  @override
  String get fileChangedBeforeTransfer => 'Fichier modifié avant le transfert';

  @override
  String get fileChannelConnected => 'Canal de transfert connecté';

  @override
  String get fileChannelDisconnected => 'Canal de transfert déconnecté';

  @override
  String get fileDirectConnectionFailed =>
      'Connexion directe P2P impossible. Le transfert de fichiers exige une liaison P2P.';

  @override
  String get fileOperationTimedOut =>
      'Délai de l’opération sur le fichier dépassé';

  @override
  String get fileProviderSettingsHint =>
      'Activez le fournisseur de fichiers Osmium dans « Ouverture et extensions » pour suivre le transfert dans le Finder.';

  @override
  String get fileReadyToPaste => 'Fichier prêt à être collé';

  @override
  String get fileSaveConflict =>
      'Enregistrement impossible. Fichier cible existant ou disque indisponible.';

  @override
  String get fileTooLarge => 'Fichier trop volumineux';

  @override
  String get fileTransfer => 'Transfert de fichiers';

  @override
  String get fileTransferComplete => 'Transfert de fichiers terminé';

  @override
  String get fileTransferDisconnected => 'Connexion de transfert interrompue';

  @override
  String get fileTransferFailed => 'Échec du transfert de fichiers';

  @override
  String fileTransferTitle(Object device) {
    return 'Transfert de fichiers - $device';
  }

  @override
  String get fixedCodeLengthHint =>
      'Le code de sécurité permanent doit compter au moins 4 caractères.';

  @override
  String get fixedFrameRate => 'Transmettre à fréquence d’images fixe';

  @override
  String get fixedSecurityCode => 'Utiliser un code de sécurité permanent';

  @override
  String get fixedSecurityCodeLabel => 'Code de sécurité permanent';

  @override
  String get folderPath => 'Chemin du dossier';

  @override
  String get folderUnavailable => 'Dossier indisponible';

  @override
  String get frameRateLimit => 'Limite de fréquence d’images';

  @override
  String get fullControl => 'Clavier et souris activés';

  @override
  String get fullscreen => 'Plein écran';

  @override
  String get fullscreenLabel => 'Vue plein écran';

  @override
  String gamepadBindingAssigned(Object button, Object target) {
    return '[$button] associé à $target';
  }

  @override
  String gamepadBindingCleared(Object button) {
    return 'Affectation de [$button] effacée';
  }

  @override
  String gamepadListening(Object button) {
    return 'En attente d’une commande pour [$button] - Appuyez sur un bouton de la manette ou déplacez un stick…';
  }

  @override
  String get gamepadMapper => 'Mappage de la manette';

  @override
  String get gamepadTestHint =>
      'Cliquez sur un bouton ou un stick du schéma de la manette pour personnaliser son mappage.';

  @override
  String get general => 'Général';

  @override
  String get generate => 'Générer au hasard';

  @override
  String get generatedMapping => 'Aperçu du mappage';

  @override
  String get grantAccess => 'Autoriser';

  @override
  String get grantFileAccess => 'Autoriser l’accès aux fichiers';

  @override
  String get grantMicrophoneAccess => 'Autorisez l’accès au microphone.';

  @override
  String get granted => 'Autorisé';

  @override
  String get guide => 'Guide - Bouton d’accueil';

  @override
  String get hardwareEncoderUnavailable =>
      'Encodage matériel indisponible sur l’hôte. Sélectionnez l’encodage automatique ou vérifiez le pilote graphique.';

  @override
  String get hardwareEncoding => 'Encodage matériel';

  @override
  String get hdrStreaming => 'Diffusion HDR';

  @override
  String get hdrStreamingHint =>
      'Activer le flux PQ 10 bits et l’adaptation automatique des tons lorsque le HDR est actif sur l’hôte';

  @override
  String get hideCode => 'Masquer le code de validation';

  @override
  String get hidePerformanceStats => 'Masquer les statistiques de performances';

  @override
  String get holdStartForGamepadMouse =>
      'Maintenir Start pour utiliser la manette comme souris';

  @override
  String hostCodecUnsupported(Object codec) {
    return 'L’hôte ne prend pas en charge le mode d’encodage $codec actuel.';
  }

  @override
  String get hostControllerOnly => 'Hôte → client uniquement';

  @override
  String get hostDirectVideoUdpPacketSize =>
      'Taille des paquets vidéo UDP de l’hôte en connexion directe';

  @override
  String hostEncoderInitFailed(Object codec) {
    return 'Impossible d’initialiser l’encodeur vidéo $codec de l’hôte';
  }

  @override
  String get hostEncoderStopped =>
      'L’encodeur vidéo de l’hôte ne répond plus. Connexion terminée. Reconnectez-vous.';

  @override
  String hostEncoderUnavailable(Object codec) {
    return 'L’hôte ne prend pas en charge l’encodage matériel $codec ou ne peut pas le démarrer. Changez de codec ou choisissez l’encodage automatique.';
  }

  @override
  String get hostEncryptionMismatch =>
      'Paramètres de chiffrement incompatibles. Activez ou désactivez le chiffrement sur les deux appareils.';

  @override
  String get hostEndedTheSession => 'L’hôte a interrompu la connexion.';

  @override
  String get hostEngineUnavailable =>
      'Moteur de contrôle de l’hôte indisponible.';

  @override
  String get hostPermissionsExpired =>
      'Autorisation de contrôle expirée. Cliquez sur « Autoriser la connexion à distance ».';

  @override
  String get hostScreenCaptureInitializationFailed =>
      'Impossible de lancer la capture d’écran sur l’hôte';

  @override
  String get hostTimedOut => 'Délai de réponse de l’hôte dépassé';

  @override
  String get hostTransferPermissionHint =>
      'Transfert indépendant désactivé sur l’appareil cible. Vérifiez les autorisations dans ses réglages.';

  @override
  String get hostVideoEncoderInitializationFailed =>
      'Impossible d’initialiser l’encodeur vidéo de l’hôte';

  @override
  String get hostVirtualAudioDriverIsUnavailable =>
      'Activation impossible. Le pilote audio virtuel de l’hôte n’est pas prêt.';

  @override
  String get hostingRequiresMacos123OrLater =>
      'Le contrôle de ce Mac nécessite macOS 12.3 ou une version ultérieure.';

  @override
  String get imagesMustBe20MbOrSmaller => 'Image de 20 Mo maximum';

  @override
  String get inProgress => 'En cours';

  @override
  String get inReview => 'En cours de validation';

  @override
  String get inUse => 'Contrôlé à distance';

  @override
  String get incoming => 'Appareil contrôlé';

  @override
  String get incomingConnectionAlerts =>
      'Alertes de prise de contrôle à distance';

  @override
  String incomingConnectionPrompt(
    Object device,
    Object deviceId,
    Object action,
    Object ip,
  ) {
    return 'Demande de l’appareil « $device » - $deviceId : $action.\nIP source : $ip\n\nAutoriser la connexion ?';
  }

  @override
  String get incomingRemoteControlRequest => 'Demande de contrôle à distance';

  @override
  String get incompatibleRemoteVersions =>
      'Les versions d’Osmium sont incompatibles. Mettez Osmium à jour sur les deux appareils et réessayez.';

  @override
  String get incorrect2FaCodePleaseTryAgain =>
      'Code à usage unique incorrect. Réessayez.';

  @override
  String get incorrectAccessCode =>
      'Code de contrôle à distance incorrect. L’appareil distant a refusé l’accès.';

  @override
  String get incorrectCode => 'Code de validation incorrect';

  @override
  String get incorrectEmailOrPassword =>
      'Adresse e-mail ou mot de passe incorrect';

  @override
  String get inputControlNotAllowed =>
      'L’appareil distant n’a pas encore autorisé le contrôle au clavier et à la souris.';

  @override
  String get interfaceLanguage => 'Langue de l’interface';

  @override
  String get invalidAccessCode => 'Code d’accès non valide';

  @override
  String get invalidAuthorizationSession => 'Session d’autorisation non valide';

  @override
  String get invalidDeviceId => 'Identifiant de l’appareil cible non valide';

  @override
  String get invalidOrRevokedLoginKey =>
      'Clé de connexion non valide ou supprimée';

  @override
  String get invalidQrSession => 'Session de scan non valide';

  @override
  String get invalidResumeRequest =>
      'Demande de reprise de transfert non valide';

  @override
  String get invalidServerAddress =>
      'Saisissez une adresse de serveur valide ou laissez le champ vide pour utiliser le serveur officiel par défaut.';

  @override
  String get invalidSessionOrAccessDenied =>
      'Session non valide ou accès à cet appareil non autorisé';

  @override
  String get invalidSignInQrCode =>
      'Code QR de connexion introuvable ou expiré';

  @override
  String invertedAxis(Object axis) {
    return '$axis (inversé)';
  }

  @override
  String get inviting => 'Envoi de l’invitation…';

  @override
  String itemCount(Object count) {
    return '$count éléments';
  }

  @override
  String get keyGenerationFailed => 'Échec de la génération de la clé';

  @override
  String get keyNegotiationFailed => 'Échec de la négociation de clé';

  @override
  String get keyboardAndMouse => 'Contrôle du clavier et de la souris';

  @override
  String get keyboardMousePermissionHint =>
      'Dans la fenêtre du système, autorisez le contrôle du clavier et de la souris.';

  @override
  String get lanAddress => 'Adresse IPv4 locale de l’ordinateur';

  @override
  String get lanAllow => 'Les codes correspondent, associer';

  @override
  String get lanAllowControl =>
      'Autoriser les appareils du réseau local à contrôler cet ordinateur';

  @override
  String get lanAuthorized => 'Appareils de contrôle autorisés';

  @override
  String get lanBusy => 'Appareil occupé. Réessayez plus tard.';

  @override
  String get lanPairingRateLimited =>
      'Trop de demandes d’association. Réessayez plus tard.';

  @override
  String get lanInvalidPairingCode =>
      'Code QR d’association expiré. Scannez à nouveau le code affiché sur l’ordinateur.';

  @override
  String get lanConnected => 'Connexion au réseau local établie';

  @override
  String get lanConnecting =>
      'Établissement d’une connexion directe sur le réseau local';

  @override
  String get lanControlHint =>
      'Les appareils à proximité pourront demander une association. La connexion n’est possible qu’après vérification du code et votre accord.';

  @override
  String get lanDenied => 'Association ou connexion annulée.';

  @override
  String get lanDirectHint => 'Non détecté. Essayez une connexion directe.';

  @override
  String get lanDisconnected => 'Connexion au réseau local interrompue';

  @override
  String get lanEnableHostFirst =>
      'Activez d’abord le contrôle à distance sur cet ordinateur et accordez les autorisations système.';

  @override
  String get lanForgetHint =>
      'Une nouvelle association sera nécessaire à la prochaine connexion.';

  @override
  String get lanFull =>
      'Liste des appareils associés pleine. Retirez les appareils inutilisés.';

  @override
  String get lanHostOnly =>
      'Autoriser uniquement le contrôle de cet ordinateur';

  @override
  String get lanShowPairingQr => 'Associer un téléphone par code QR';

  @override
  String get lanHidePairingQr => 'Masquer le code QR';

  @override
  String get lanPairingQrHint =>
      'Dans Osmium sur un téléphone du même réseau local, ouvrez « Scanner ». Le scan autorise immédiatement l’association. Ne montrez le code qu’aux appareils de confiance. Il se renouvelle chaque minute et expire après une utilisation ou dès que vous le masquez.';

  @override
  String get lanPairingQrNoNetwork =>
      'Aucune adresse IPv4 locale disponible. Connectez-vous au réseau local.';

  @override
  String get lanIdentityMismatch =>
      'Le certificat ne correspond pas. Vérifiez l’identité de l’autre appareil.';

  @override
  String get lanIncoming => 'Demande d’association sur le réseau local';

  @override
  String get lanIncomingHint =>
      'Après association, cet appareil pourra accéder à votre ordinateur via le réseau local. N’acceptez que si le même code s’affiche sur l’appareil de contrôle.';

  @override
  String get lanInvalidAddress =>
      'Utilisez une adresse IPv4 du même réseau local et un port de 1024 à 65535.';

  @override
  String get lanMedia =>
      'Impossible d’établir un flux chiffré sur le réseau local.';

  @override
  String get lanNearbyAndPaired => 'Ordinateurs à proximité et associés';

  @override
  String get lanNoPeers =>
      'Aucun ordinateur détecté. Activez le contrôle par réseau local sur l’autre ordinateur ou saisissez son adresse locale.';

  @override
  String get lanNotPaired => 'Non associé';

  @override
  String get lanPair => 'Associer';

  @override
  String get lanPairClosed =>
      'Autorisez l’association de nouveaux appareils sur l’ordinateur distant utilisant l’ancienne version ou mettez à jour le client.';

  @override
  String get lanPort => 'Port';

  @override
  String get lanProbe => 'Détecter';

  @override
  String get lanReject => 'Dissocier';

  @override
  String get lanRevoke => 'Révoquer l’autorisation';

  @override
  String get lanRevoked =>
      'Appareil non autorisé. Supprimez l’ancienne association et recommencez.';

  @override
  String get lanSaved => 'Associé';

  @override
  String get lanScanning => 'Détection en cours';

  @override
  String get lanSearch => 'Relancer la détection';

  @override
  String get lanSearchFailed =>
      'Échec de la recherche. Vérifiez l’autorisation d’accès au réseau local et la connexion réseau.';

  @override
  String get lanStorage =>
      'Impossible de lire ou d’enregistrer les données d’association. Vérifiez le trousseau du système.';

  @override
  String get lanSuccess => 'Association réussie';

  @override
  String get lanTimeout => 'Délai de requête sur le réseau local dépassé.';

  @override
  String get lanUnavailable =>
      'Échec de la connexion. Vérifiez l’autorisation d’accès au réseau local et les réglages réseau local de l’autre appareil.';

  @override
  String get lanVerify =>
      'En attente de confirmation de l’association sur l’ordinateur';

  @override
  String get lanVerifyHint =>
      'Vérifiez le code sur l’ordinateur distant et autorisez l’association. Annulez si les codes diffèrent.';

  @override
  String get lanVerifying => 'Vérification de l’appareil du réseau local';

  @override
  String get lanWaiting =>
      'En attente du retour de l’appareil associé sur le réseau local…';

  @override
  String get languageName => 'Français';

  @override
  String get languageSystem => 'Selon le système';

  @override
  String largeFolderLimit(Object count) {
    return 'Dossier volumineux. Limite de $count éléments affichés';
  }

  @override
  String get lastActiveTime => 'Dernière activité';

  @override
  String get lastLoginIp => 'IP de la dernière connexion';

  @override
  String get launchAtStartup => 'Lancer automatiquement au démarrage';

  @override
  String get launchAtStartupDescription =>
      'Lancer automatiquement Osmium à l’ouverture de session.';

  @override
  String get launchExitedEarly =>
      'Le programme s’est arrêté avant l’ouverture de la fenêtre.';

  @override
  String get launchLocally => 'Lancer sur cet ordinateur';

  @override
  String get launchRemoteControl => 'Lancer et contrôler à distance';

  @override
  String get launchTargetNotFound =>
      'Aucun exécutable valide dans le dossier cible.';

  @override
  String get launchVerifying =>
      'Vérification de la connexion de l’appareil cible, des autorisations et du dossier du programme…';

  @override
  String get launchWaitingForWindow =>
      'Vérification réussie. Lancement du programme et attente du passage de sa fenêtre au premier plan…';

  @override
  String get launchWindowTimeout =>
      'La fenêtre n’est pas passée au premier plan à temps. Vérifiez l’état de l’ordinateur cible.';

  @override
  String launchingApp(Object app) {
    return 'Lancement de $app';
  }

  @override
  String get layoutExchangeMore => 'Page suivante';

  @override
  String get layoutExchangePrevious => 'Page précédente';

  @override
  String get layoutIconRejectedBody =>
      'L’icône proposée pour votre disposition de touches a été refusée. La modification n’a pas été publiée. Dans l’historique des publications, choisissez une icône conforme aux règles de la communauté et soumettez à nouveau la disposition.';

  @override
  String get layoutIconRejectedTitle =>
      'Icône de la disposition des touches refusée';

  @override
  String get layoutShareMessageTitle => 'Nouvelle disposition de touches reçue';

  @override
  String get layoutShareSender => 'Partagé par';

  @override
  String get leftBumperLb => 'LB - Gâchette haute gauche';

  @override
  String get leftStickClickL3 => 'L3 - Clic du stick gauche';

  @override
  String get leftStickXAxis => 'Stick gauche, axe X';

  @override
  String get leftStickYAxis => 'Stick gauche, axe Y';

  @override
  String get leftTriggerLt => 'LT - Gâchette gauche';

  @override
  String get light => 'Clair';

  @override
  String get limitFrameRateAndBitrate =>
      'Limiter la fréquence d’images et le débit';

  @override
  String get link => 'Associer';

  @override
  String get linkEmail => 'Associer une adresse e-mail';

  @override
  String get linkEmailAndPasswordHint =>
      'Avant de continuer, associez une adresse e-mail et définissez un mot de passe.';

  @override
  String get linked => 'Associé';

  @override
  String get linkedAccountsLoadFailed =>
      'Impossible de vérifier les associations de comptes tiers. Réessayez plus tard.';

  @override
  String get linkingIncomplete => 'Association inachevée';

  @override
  String linuxDecoderResolutionLimit(Object width, Object height) {
    return 'La résolution d’origine dépasse la limite de décodage sous Linux. Flux demandé en $width×$height.';
  }

  @override
  String get linuxDisplayRequirements =>
      'Cet environnement de bureau ne prend pas en charge le contrôle à distance. Utilisez X11 ou un bureau Wayland doté d’un portail de contrôle à distance.';

  @override
  String loadMoreCount(Object count) {
    return 'Charger la suite ($count éléments affichés)';
  }

  @override
  String get loadingApps => 'Chargement de la liste des programmes…';

  @override
  String get loadingLinkedAccounts =>
      'Vérification des associations de comptes tiers…';

  @override
  String get local => 'Local';

  @override
  String localDeviceLabel(Object device) {
    return '$device (local)';
  }

  @override
  String get localListenerClosed => 'Écoute locale arrêtée.';

  @override
  String get localListenerFailed => 'Échec de l’écoute locale.';

  @override
  String get localNetworkDevices => 'Appareils du réseau local';

  @override
  String get localPort => 'Port local';

  @override
  String get localPortListenFailed =>
      'Impossible de mettre le port local en écoute. Vérifiez s’il est déjà utilisé.';

  @override
  String get lock => 'Verrouiller';

  @override
  String get lockAccount => 'Verrouiller le compte';

  @override
  String get lockAppWindowWhileControlled =>
      'Verrouiller la fenêtre de l’app pendant le contrôle à distance';

  @override
  String get lockLabel => 'Verrouiller l’écran';

  @override
  String get lockMouse => 'Verrouiller la souris';

  @override
  String get lockOnDisconnectHint =>
      'Verrouiller l’écran local à la fin de la diffusion. Osmium doit avoir accès aux fonctions d’accessibilité.';

  @override
  String get lockScreenAfterAnIncomingStreamEnds =>
      'Verrouiller automatiquement l’écran à la fin de la diffusion';

  @override
  String get locked => 'Verrouillé';

  @override
  String get loggedInDevices => 'Appareils connectés';

  @override
  String get loginHistoryPastYear => 'Connexions des 12 derniers mois';

  @override
  String get loginKey => 'Clé de connexion';

  @override
  String get loginPassword => 'Mot de passe de connexion';

  @override
  String get loginPasswordAlreadySet =>
      'Ce compte dispose déjà d’un mot de passe.';

  @override
  String get manageBlacklist => 'Gérer la liste de blocage';

  @override
  String get manageKeys => 'Gérer les clés';

  @override
  String get manualOnly => 'Manuellement uniquement';

  @override
  String get mappingPairHint =>
      'Séparez les paires « sortie:entrée » par des virgules. Chaque sortie doit être unique.';

  @override
  String get maximumCaptureFrameRate => 'Fréquence de capture maximale';

  @override
  String get maximumCaptureResolution => 'Résolution de capture maximale';

  @override
  String get maximumLimitOf10LoginKeysReached =>
      'Limite de clés de connexion atteinte (10 maximum)';

  @override
  String get maximumQuickLaunchAppLimitReached100Apps =>
      'Limite du lancement rapide atteinte (100 programmes maximum)';

  @override
  String get maximumVideoBitrate => 'Débit vidéo maximal';

  @override
  String get menuStart => 'Menu - Bouton Menu';

  @override
  String get messageCenter => 'Centre de messages';

  @override
  String get messageCenterDelete => 'Supprimer le message';

  @override
  String get messageCenterDeleteBody =>
      'Ce message sera supprimé de votre centre de messages dans le cloud et de tous vos appareils connectés. Cette action est irréversible.';

  @override
  String get messageCenterDeleteFailed =>
      'Impossible de supprimer le message. Actualisez la page et réessayez.';

  @override
  String get messageCenterDeleteSignIn =>
      'Connectez-vous pour supprimer des messages.';

  @override
  String get messageCenterDeleteTitle =>
      'Supprimer définitivement ce message ?';

  @override
  String get messageCenterEmpty => 'Aucun message';

  @override
  String get messageCenterLoadFailed =>
      'Impossible de charger les messages. Réessayez.';

  @override
  String get messageCenterMarkAllRead => 'Tout marquer comme lu';

  @override
  String get messageCenterMore => 'Charger la suite';

  @override
  String get messageNoEmail => 'Aucune adresse e-mail associée';

  @override
  String get microphone => 'Microphone';

  @override
  String get microphonePassthrough => 'Transfert du microphone';

  @override
  String get min4Characters => 'Au moins 4 caractères';

  @override
  String get missingLoginCredentials => 'Identifiants manquants';

  @override
  String get missingSignInCredentialsPleaseTryAgain =>
      'Identifiants manquants. Réessayez.';

  @override
  String get more => 'Plus';

  @override
  String get mouseInput => 'Souris et commandes';

  @override
  String get multiControllerSupport => 'Autoriser plusieurs manettes';

  @override
  String get muteHostFailed =>
      'Impossible de modifier la mise en sourdine de l’hôte. Réessayez.';

  @override
  String get muteHostSpeakers => 'Couper les haut-parleurs de l’hôte';

  @override
  String get muteHostSpeakersOnConnection =>
      'Couper les haut-parleurs de l’hôte à la connexion';

  @override
  String get muteWhenUnfocused => 'Couper le son en arrière-plan';

  @override
  String get muted => 'Son coupé';

  @override
  String get mutedLabel => 'Couper le son';

  @override
  String get myDevice => 'Appareil local';

  @override
  String get myDevices => 'Mes appareils';

  @override
  String get name => 'Nom';

  @override
  String get navigationBack => 'Précédent';

  @override
  String get network => 'Réseau';

  @override
  String get networkOsd => 'Suivi réseau en surimpression';

  @override
  String get networkOsdLarge => 'Grand';

  @override
  String get networkOsdMedium => 'Moyen';

  @override
  String get networkOsdSize => 'Taille de la surimpression réseau';

  @override
  String get networkOsdSmall => 'Petit';

  @override
  String osdSignalProtocol(String protocol) {
    return 'Signalisation $protocol';
  }

  @override
  String osdRelayProtocol(String protocol) {
    return 'Relais $protocol';
  }

  @override
  String get networkOsdTitle => 'Réseau';

  @override
  String osdLossPercent(Object percent) {
    return 'Perte de paquets $percent %';
  }

  @override
  String get osdPositionLocked => 'Verrouiller la position de la surimpression';

  @override
  String get osdPositionReset =>
      'Réinitialiser la position de la surimpression';

  @override
  String get performanceOverlay => 'Performances en surimpression';

  @override
  String get networkAdapterWakeEnvironment =>
      'Cartes réseau et conditions de réveil';

  @override
  String networkException(Object error) {
    return 'Échec de la connexion réseau : $error';
  }

  @override
  String get networkInterrupted => 'Connexion réseau interrompue';

  @override
  String get networkReconnecting => 'Réseau interrompu. Reconnexion en cours…';

  @override
  String get newLoginKey => 'Nouvelle clé de connexion';

  @override
  String get newPassword => 'Nouveau mot de passe';

  @override
  String get newPasswordLabel => 'Définir un nouveau mot de passe';

  @override
  String newVersionAvailable(Object version) {
    return 'Nouvelle version $version disponible';
  }

  @override
  String get noAccountFoundForThisEmailAddress =>
      'Aucun compte associé à cette adresse e-mail.';

  @override
  String get noAppsAddedYet => 'Aucun programme ajouté';

  @override
  String get noControllerDetected => 'Aucune manette connectée';

  @override
  String get noDisplaysAvailable =>
      'Aucun appareil disponible comme écran supplémentaire';

  @override
  String get noDownloadLinkAvailable =>
      'Aucun lien de téléchargement disponible pour le moment.';

  @override
  String get noFoldersAvailable => 'Aucun dossier disponible pour le moment.';

  @override
  String get noLoginKeys => 'Aucune clé de connexion';

  @override
  String get noLoginRecordsInThePastYear =>
      'Aucune connexion au cours des 12 derniers mois';

  @override
  String get noRecentConnections => 'Aucune connexion antérieure';

  @override
  String get noRecoveryEmailSet => 'Aucune adresse de récupération définie';

  @override
  String get noRemoteControlRecordsInThePastYear =>
      'Aucune session à distance au cours des 12 derniers mois';

  @override
  String get noVideoReceived =>
      'Aucune image reçue. Vérifiez le réseau ou changez de codec vidéo puis réessayez.';

  @override
  String get notConnectedToSignalingYetTryAgainShortly =>
      'Serveur momentanément injoignable. Réessayez plus tard.';

  @override
  String get notGranted => 'Non autorisé';

  @override
  String get notLinked => 'Non associé';

  @override
  String get notSet => 'Non défini';

  @override
  String get notSignedIn => 'Aucun compte connecté';

  @override
  String get notSignedInLabel => 'Non connecté';

  @override
  String noteCharacterLimit(Object max) {
    return 'Note limitée à $max caractères';
  }

  @override
  String get off => 'Fermer';

  @override
  String get offLabel => 'Désactivé';

  @override
  String get offline => 'Hors ligne';

  @override
  String get onStartupAndAfterSessions =>
      'Renouveler à chaque démarrage et en fin de session';

  @override
  String get onTheMacHostChooseAFolderUnder =>
      'Transfert indépendant non autorisé. Sur le Mac cible, choisissez un dossier dans « Capture et sécurité → Accès aux fichiers » puis activez le transfert de fichiers indépendant.';

  @override
  String get online => 'En ligne';

  @override
  String get onlyRegularFilesCanBeUploaded =>
      'Seuls les fichiers ordinaires peuvent être envoyés.';

  @override
  String get open => 'Ouvrir';

  @override
  String get openLabel => 'Accéder';

  @override
  String get openRemoteAssist => 'Ouvrir l’assistance à distance';

  @override
  String get openSystemSettings => 'Ouvrir Réglages Système';

  @override
  String get openVerificationPage => 'Ouvrir la page de vérification';

  @override
  String get operatingSystem => 'Système d’exploitation';

  @override
  String get operationFailed => 'Échec de l’opération';

  @override
  String get option0ForAuto => '0 : automatique';

  @override
  String get option2FaSessionExpiredPleaseSignInAgain =>
      'Délai de validation en deux étapes dépassé. Reconnectez-vous.';

  @override
  String get option6DigitCode => 'Code à usage unique';

  @override
  String get option6DigitVerificationCode => 'Code de validation à 6 chiffres';

  @override
  String get orContinueWith => 'Autres modes de connexion';

  @override
  String get outgoing => 'Appareil de contrôle';

  @override
  String get p2PDirect => 'Connexion directe P2P';

  @override
  String get parentFolder => 'Dossier parent';

  @override
  String get partialFileExpired => 'Fichier temporaire expiré';

  @override
  String get partnerDeviceId => 'ID de l’appareil de votre interlocuteur';

  @override
  String get password => 'Mot de passe du compte';

  @override
  String get passwordLabel => 'Vérifier le mot de passe';

  @override
  String get passwordMatchesAccount =>
      'Le mot de passe doit être différent du nom d’utilisateur et de l’adresse e-mail.';

  @override
  String get passwordMustBeBetween8And128Characters =>
      'Le mot de passe doit comporter entre 8 et 128 caractères.';

  @override
  String passwordResetCooldown(Object remaining) {
    return 'Vous ne pouvez réinitialiser le mot de passe qu’une fois par période de 24 h. Réessayez dans $remaining.';
  }

  @override
  String get passwordResetFailed =>
      'Échec de la réinitialisation du mot de passe';

  @override
  String get passwordResetLimit =>
      'Vous ne pouvez réinitialiser le mot de passe qu’une fois par période de 24 h. Réessayez plus tard.';

  @override
  String get passwordResetSuccess =>
      'Mot de passe réinitialisé. Connectez-vous avec le nouveau mot de passe.';

  @override
  String get passwordsDoNotMatch => 'Les mots de passe ne correspondent pas';

  @override
  String get passwordsDoNotMatchLabel =>
      'Les mots de passe ne correspondent pas.';

  @override
  String get pasteFilesInFinder => 'Coller des fichiers dans le Finder';

  @override
  String get peerResponseTimeout => 'Délai de confirmation de l’hôte dépassé';

  @override
  String get permanentlyDeleteAccount => 'Supprimer définitivement le compte ?';

  @override
  String get physicalKeyboardShortcutsEnabled => 'Activé';

  @override
  String get pickExecutable =>
      'Ce dossier contient plusieurs exécutables. Choisissez le programme à lancer.';

  @override
  String get playHostAudio => 'Lire le son de l’hôte';

  @override
  String get playMicrophoneAudioOnHost =>
      'Diffuser le son du microphone sur l’hôte';

  @override
  String get pleaseEnterAValidEmailAddress =>
      'Saisissez une adresse e-mail valide.';

  @override
  String get pleaseEnterAValidUsername =>
      'Saisissez un nom d’utilisateur valide.';

  @override
  String get pleaseEnterThe6DigitAuthenticatorCode =>
      'Saisissez le code à usage unique à 6 chiffres.';

  @override
  String get pleaseLinkAnEmailAddressFirst =>
      'Associez d’abord une adresse e-mail';

  @override
  String portAccessPrompt(Object device, Object target) {
    return 'L’appareil « $device » demande à accéder à $target via cet ordinateur.';
  }

  @override
  String get portEnabled => 'Activé';

  @override
  String get portMapping => 'Redirection de ports';

  @override
  String get portMappingRequirements =>
      'La redirection nécessite une session à distance chiffrée avec autorisation de contrôle.';

  @override
  String get portMappingUnavailable =>
      'L’hôte ne peut pas activer cette redirection pour le moment.';

  @override
  String get portMappingUnsupported =>
      'L’appareil distant ne prend pas en charge la redirection de ports ou le canal de transmission est indisponible.';

  @override
  String get portPending => 'En attente de confirmation';

  @override
  String get portRuleAlreadyExists =>
      'Une règle sur cet appareil utilise déjà ce port local.';

  @override
  String get powerCommandRateLimit =>
      'Commandes d’alimentation trop fréquentes. Réessayez dans quelques secondes.';

  @override
  String get powerRestart => 'Redémarrer à distance';

  @override
  String get powerTargetOffline =>
      'Ordinateur cible hors ligne. Impossible de l’éteindre ou de le redémarrer.';

  @override
  String get preferredDisplay => 'Écran préféré';

  @override
  String get preparingFileTransfer => 'Préparation du transfert de fichiers…';

  @override
  String get preparingRemoteConnection =>
      'Préparation de la connexion à distance…';

  @override
  String get preventSleepWhileStreaming =>
      'Empêcher la mise en veille pendant la diffusion';

  @override
  String nativeDisplayResolution(
    Object width,
    Object height,
    Object refreshRate,
  ) {
    return 'Natif $width×$height à $refreshRate Hz';
  }

  @override
  String get primary => ' (principal)';

  @override
  String get primaryDisplay => 'Écran principal';

  @override
  String get privacyScreen => 'Écran de confidentialité';

  @override
  String get privacyScreenWallpaper => 'Fond de l’écran de confidentialité';

  @override
  String get probingForADirectConnection => 'Détection d’une connexion directe';

  @override
  String get profileSecurity => 'Profil et sécurité';

  @override
  String get profileUpdated => 'Profil mis à jour';

  @override
  String get qr => ' - Scan';

  @override
  String get qrCodeExpired => 'Code QR non valide';

  @override
  String get qrCodeExpiredLabel =>
      'Code QR expiré. Actualisez-le sur l’ordinateur et scannez-le à nouveau.';

  @override
  String get qrCodeSignIn => 'Connexion par code QR';

  @override
  String get qrCodeSignatureCheckFailed =>
      'Échec de la vérification de la signature du code QR';

  @override
  String get qrSignInFailedRefreshTheCode =>
      'Échec de la connexion par code QR. Actualisez le code.';

  @override
  String get qrSignInHint =>
      'Vérifiez qu’Osmium est ouvert sur un téléphone ou une tablette du même compte et que cet appareil est en ligne.';

  @override
  String get qrSignInLocked =>
      'Compte verrouillé. Impossible d’autoriser la connexion par code QR.';

  @override
  String get quality => 'Qualité d’image';

  @override
  String get quickLaunch => 'Démarrage rapide';

  @override
  String get quickLaunchFailed =>
      'Échec du lancement. Vérifiez le réseau et l’état de l’ordinateur cible, puis réessayez.';

  @override
  String get quickLaunchIsDisabledOnTheTargetComputer =>
      'Le lancement rapide est désactivé sur l’ordinateur cible.';

  @override
  String get quickLaunchNoDevices =>
      'Aucun ordinateur de ce compte n’est en ligne avec le lancement rapide activé. Activez « Autoriser le lancement rapide de programmes » ci-dessus ou dans les paramètres d’un autre ordinateur.';

  @override
  String get quickLaunchSignIn =>
      'Connectez-vous au même compte avant d’utiliser le lancement rapide.';

  @override
  String get reEnterPassword => 'Saisissez à nouveau le mot de passe';

  @override
  String get received => 'Reçu';

  @override
  String receivedFilesCount(Object count) {
    return 'Fichiers reçus : $count';
  }

  @override
  String get receiverFailedToSaveFile =>
      'Le destinataire n’a pas pu enregistrer le fichier';

  @override
  String get recentConnections => 'Connexions récentes';

  @override
  String recommendedBitrate(Object mbps) {
    return 'Débit conseillé : $mbps Mbit/s';
  }

  @override
  String reconnectCooldown(Object seconds) {
    return 'Trop de tentatives. Réessayez dans $seconds s.';
  }

  @override
  String get reconnectDevice => 'Reconnecter l’appareil';

  @override
  String get recoveryEmail => 'Adresse de récupération';

  @override
  String get recoveryEmailChangeLimit =>
      'Vous ne pouvez modifier l’adresse de récupération qu’une fois par période de 24 h.';

  @override
  String get recoveryEmailCode => 'Code de l’adresse de récupération';

  @override
  String get recoveryEmailMustDifferFromPrimaryEmail =>
      'L’adresse de récupération doit être différente de l’adresse principale.';

  @override
  String recoveryEmailRetry(Object remaining) {
    return 'Vous pourrez modifier l’adresse de récupération dans $remaining.';
  }

  @override
  String get reduceProbeTrafficHint =>
      'En cas de coupures ou de saccades dues au routeur, réduisez le nombre de sondes P2P simultanées';

  @override
  String get refresh => 'Actualiser';

  @override
  String get refreshCode => 'Renouveler le code';

  @override
  String get refreshDevicesAfterFailure =>
      'Échec de l’opération. Actualisez la liste des appareils et réessayez.';

  @override
  String get refreshFolder => 'Actualiser le dossier';

  @override
  String get refreshLabel => 'Actualiser le code QR';

  @override
  String get refreshRemoteFolderHint =>
      'Dossier distant modifié ou liste non valide. Actualisez-la.';

  @override
  String get refreshingSignInState => 'Actualisation de la session';

  @override
  String get registerSignIn => 'Terminer l’inscription et se connecter';

  @override
  String get relay => 'Relais';

  @override
  String relayQueuePosition(Object position, Object total) {
    return 'Relais saturé. Position $position sur $total dans la file.';
  }

  @override
  String get releaseMouse => 'Libérer la souris';

  @override
  String get rememberRemoteAccessPermission =>
      'Mémoriser l’autorisation de contrôle à distance';

  @override
  String get remoteAccessUnavailableCheckAgain =>
      'Contrôle à distance indisponible pour le moment. Relancez la vérification.';

  @override
  String get remoteAssist => 'Assistance à distance';

  @override
  String get remoteClipboardUnchanged => 'Non envoyé au presse-papiers distant';

  @override
  String remoteCommandSent(Object command) {
    return 'Commande « $command » envoyée';
  }

  @override
  String get remoteControl => 'Contrôle à distance';

  @override
  String get remoteControlBlacklist =>
      'Comptes bloqués pour le contrôle à distance';

  @override
  String get remoteControlDisabled =>
      'L’ordinateur cible n’autorise pas le contrôle à distance.';

  @override
  String get remoteDevice => 'Appareil distant';

  @override
  String get remoteDirectoryMissing =>
      'Dossier introuvable sur l’ordinateur cible. Vérifiez le chemin.';

  @override
  String get remoteFileLimitReached =>
      'Limite d’affichage de la liste des fichiers distants atteinte';

  @override
  String get remoteHistoryPastYear =>
      'Sessions à distance des 12 derniers mois';

  @override
  String remotePermissionsRequired(Object count, Object permissions) {
    return 'Autoriser la connexion à distance (autorisations manquantes : $count - $permissions)';
  }

  @override
  String get remotePower => 'Allumage et arrêt à distance';

  @override
  String get remotePowerActionFailed =>
      'Échec de la commande d’alimentation à distance';

  @override
  String get remotePowerCanTBeAppliedToThisDevice =>
      'Commandes d’alimentation à distance impossibles sur cet appareil.';

  @override
  String get remotePowerDisabled =>
      'L’allumage et l’arrêt à distance sont désactivés sur l’ordinateur cible.';

  @override
  String remotePowerFailure(Object reason) {
    return 'Échec de la commande d’alimentation à distance ($reason)';
  }

  @override
  String get remotePowerLocked =>
      'Compte verrouillé. Commandes d’alimentation à distance indisponibles.';

  @override
  String get remotePowerSameAccount =>
      'Les commandes d’alimentation à distance sont réservées aux ordinateurs du même compte.';

  @override
  String get remotePowerSignIn =>
      'Connectez-vous au même compte avant d’utiliser les commandes d’alimentation à distance.';

  @override
  String get remotePowerUnsupported =>
      'L’appareil cible ne prend pas encore en charge l’allumage et l’arrêt à distance ou son adresse MAC manque.';

  @override
  String get remoteUpdate => 'Mettre à jour à distance';

  @override
  String get remoteUpdateBusy =>
      'L’appareil distant est en cours d’utilisation. Réessayez dès qu’il sera libre.';

  @override
  String get remoteUpdateCurrent =>
      'L’appareil distant dispose déjà de la dernière version disponible.';

  @override
  String get remoteUpdateFailed =>
      'Impossible de lancer la mise à jour à distance. Réessayez plus tard.';

  @override
  String remoteUpdatePrompt(Object device) {
    return 'Demander à $device de rechercher et d’installer la dernière version disponible ? L’appareil sera temporairement hors ligne pendant la mise à jour.';
  }

  @override
  String get remoteUpdateStarted =>
      'La mise à jour a démarré sur l’appareil distant.';

  @override
  String get remoteUpdateUnavailable =>
      'L’appareil distant est hors ligne ou ne prend pas encore en charge la mise à jour à distance.';

  @override
  String get remoteUpdateUnconfirmed =>
      'L’appareil distant n’a pas confirmé la demande. Vérifiez son état plus tard.';

  @override
  String get remoteUser => 'Utilisateur distant';

  @override
  String get remoteWakeNotes => 'Instructions pour l’allumage à distance';

  @override
  String get removalFailed => 'Échec du retrait';

  @override
  String get remove2Fa => 'Supprimer la 2FA';

  @override
  String get removeDevice => 'Retirer l’appareil';

  @override
  String get removeFromBlocklist => 'Retirer de la liste de blocage ?';

  @override
  String removeItemPrompt(Object name) {
    return 'Retirer « $name » ?';
  }

  @override
  String get removeQuickLaunchApp => 'Supprimer du lancement rapide';

  @override
  String removeQuickLaunchPrompt(Object app) {
    return 'Retirer $app ? Les fichiers du programme resteront sur l’ordinateur cible.';
  }

  @override
  String get removeRecoveryEmail => 'Supprimer l’adresse de récupération ?';

  @override
  String get rename => 'Renommer';

  @override
  String get renameDevice => 'Renommer l’appareil';

  @override
  String get renameFailed => 'Échec du changement de nom';

  @override
  String requestFailure(Object reason) {
    return 'Échec de la requête ($reason)';
  }

  @override
  String get requestingCloudRelay => 'Demande de relais cloud';

  @override
  String get resend => 'Demander à nouveau';

  @override
  String get resetPassword => 'Récupérer ou réinitialiser le mot de passe';

  @override
  String get resetPasswordLabel =>
      'Confirmer la réinitialisation du mot de passe';

  @override
  String get resetToBlack => 'Rétablir l’écran noir';

  @override
  String get resetToStandardControllerLayout =>
      'Disposition par défaut de la manette standard rétablie';

  @override
  String get resolution => 'Résolution';

  @override
  String get resolutionLimitHint =>
      'Limite de décodage sous Linux dépassée. Réduisez le nombre total de pixels à 16 777 216 maximum.';

  @override
  String get restart => 'Redémarrer';

  @override
  String restartCommandSent(Object device, Object seconds) {
    return 'Commande de redémarrage envoyée à « $device ». L’ordinateur redémarrera dans environ $seconds s.';
  }

  @override
  String get restore => 'Rétablir';

  @override
  String get restoreAccessibilityHint =>
      'Verrouillage automatique indisponible. Rétablissez les autorisations d’accessibilité d’Osmium.';

  @override
  String get restoreDefaults => 'Rétablir la disposition par défaut';

  @override
  String get restoreHostSpeakers => 'Réactiver les haut-parleurs de l’hôte';

  @override
  String get restoreTheDefaultLayout => 'Rétablir la disposition par défaut ?';

  @override
  String resumeConnectionTo(Object target) {
    return 'Rétablir la dernière connexion interrompue - $target';
  }

  @override
  String get resumeEnterCode =>
      'Saisissez à nouveau le code de contrôle à distance.';

  @override
  String get resumeTransferFailed =>
      'Impossible de reprendre le dernier transfert';

  @override
  String get reuseHostPermissions =>
      'Réutiliser en priorité les autorisations existantes à la prochaine activation';

  @override
  String get reverseControlPrompt =>
      'L’appareil visé contrôle actuellement cet ordinateur. Fermez d’abord cette session.';

  @override
  String get reverseScrollDirection => 'Inverser le sens de la molette';

  @override
  String get revoke => 'Annuler';

  @override
  String get revokeLoginKey => 'Révoquer la clé de connexion ?';

  @override
  String get rightBumperRb => 'RB - Gâchette haute droite';

  @override
  String get rightStickClickR3 => 'R3 - Clic du stick droit';

  @override
  String get rightStickXAxis => 'Stick droit, axe X';

  @override
  String get rightStickYAxis => 'Stick droit, axe Y';

  @override
  String get rightTriggerRt => 'RT - Gâchette droite';

  @override
  String get sameAccount => 'Même compte';

  @override
  String get sameAccountControlOnly =>
      'Seuls les appareils connectés au même compte peuvent contrôler l’ordinateur cible.';

  @override
  String get saveLoginKey => 'Enregistrer la clé de connexion';

  @override
  String get scanWithOsmiumMobileApp =>
      'Scannez avec Osmium sur votre téléphone';

  @override
  String get scannedCompleteVerificationOnPhone =>
      'Code QR scanné. Terminez la vérification de sécurité sur le téléphone.';

  @override
  String get screenCaptureTimedOut => 'Délai de capture de l’écran dépassé.';

  @override
  String get screenLockFailed =>
      'Échec du verrouillage automatique. Vérifiez les autorisations d’accessibilité d’Osmium.';

  @override
  String get screenLocked => 'Écran verrouillé';

  @override
  String get screenRecording => 'Enregistrement de l’écran';

  @override
  String get screenRecordingPermissionHint =>
      'Autorisez d’abord Osmium à enregistrer l’écran dans Réglages Système.';

  @override
  String get screenRecordingSettingsHint =>
      'Cette copie d’Osmium n’a pas accès à l’enregistrement de l’écran. Si « Enregistrement de l’écran et de l’audio système » est déjà activé, quittez complètement l’app et rouvrez-la ou consultez l’aide sur les autorisations.';

  @override
  String get screenSharing => 'Partage d’écran';

  @override
  String get screenSharingCancelled =>
      'Autorisation de partage annulée. Cliquez sur « Autoriser la connexion à distance » pour la redemander.';

  @override
  String get screenSharingFailed =>
      'Partage d’écran impossible. Vérifiez le branchement de l’écran et les autorisations d’enregistrement de l’écran et d’accessibilité.';

  @override
  String get screenSharingStopped =>
      'Partage d’écran interrompu. Vérifiez les autorisations ou réactivez « Autoriser le contrôle à distance ».';

  @override
  String screenSharingWith(Object controller) {
    return 'Partage d’écran en cours - $controller';
  }

  @override
  String get secureAccountHint =>
      'Dans « Mon espace », associez une adresse e-mail et définissez un mot de passe pour utiliser l’allumage et l’arrêt à distance.';

  @override
  String get securityCheckCancelled => 'Vérification anti-robot annulée';

  @override
  String get securityVerification => 'Vérification de sécurité';

  @override
  String get selectPc => 'Choisir un ordinateur';

  @override
  String get sendClipboard => 'Envoyer le presse-papiers';

  @override
  String get sendCodeAndContinue => 'Recevoir un code et continuer';

  @override
  String get sendFile => 'Envoyer des fichiers';

  @override
  String get sendInvite => 'Envoyer l’invitation';

  @override
  String get sent => 'Envoyé';

  @override
  String get sentToRemoteClipboard => 'Envoyé au presse-papiers distant';

  @override
  String get serverUnreachableTitle => 'Impossible de joindre le serveur';

  @override
  String get serviceTemporarilyUnavailable =>
      'Service momentanément indisponible. Réessayez plus tard.';

  @override
  String get sessionAccount => 'Connexion et compte';

  @override
  String get sessionActionsPaused =>
      'Cet ordinateur est contrôlé à distance. Les opérations à distance sont suspendues.';

  @override
  String sessionConnected(Object device) {
    return 'Connecté - $device';
  }

  @override
  String get sessionEncryptionMismatch =>
      'Paramètres de chiffrement différents. Activez ou désactivez le chiffrement à la fois sur l’hôte et sur le client.';

  @override
  String get sessionEnded => 'Session terminée';

  @override
  String get sessionExpiredPleaseSignInAgain =>
      'Votre session n’est plus valide. Reconnectez-vous.';

  @override
  String get sessionExpiredPleaseTryAgain => 'Vérification expirée. Réessayez.';

  @override
  String get sessionLoadFailed =>
      'La fenêtre de contrôle n’a pas reçu les données de connexion. Fermez-la et reconnectez-vous.';

  @override
  String get sessionNoLongerActive =>
      'Le contrôle à distance a pris fin ou le compte de contrôle a changé. Vérifiez la session en cours.';

  @override
  String get sessionResponseTimeout =>
      'Aucun résultat reçu. Vérifiez l’état de la session en cours.';

  @override
  String get sessionStartUnavailable =>
      'Impossible de lancer un contrôle à distance depuis cet ordinateur pour le moment.';

  @override
  String get sessionWindowAlreadyOpen =>
      'Fenêtre de contrôle à distance déjà ouverte pour cet appareil';

  @override
  String get setEmail => 'Définir une adresse e-mail';

  @override
  String get setPassword => 'Définir un mot de passe';

  @override
  String get setRecoveryEmail => 'Définir l’adresse de récupération';

  @override
  String get setUpTwoStepVerification =>
      'Configurer la validation en deux étapes';

  @override
  String get settings => 'Paramètres';

  @override
  String shareDeviceCredentials(Object deviceId, Object accessCode) {
    return 'ID de l’appareil Osmium : $deviceId | Code de contrôle à distance : $accessCode';
  }

  @override
  String get sharedFoldersHint =>
      'Les appareils du même compte peuvent parcourir, envoyer et télécharger des fichiers dans la limite des autorisations système. L’activation manuelle permet les transferts même lorsque le contrôle à distance est désactivé. La désactivation interrompt les connexions de transfert indépendantes et en empêche de nouvelles.';

  @override
  String sharedLayoutDescription(Object layout) {
    return 'La disposition de touches « $layout » a été partagée avec vous.';
  }

  @override
  String get sharingThisPc => 'Cet ordinateur est contrôlé à distance';

  @override
  String get showCode => 'Afficher le code de validation';

  @override
  String get showMenuBarIcon => 'Afficher l’icône dans la barre des menus';

  @override
  String get showNotificationOnConnection =>
      'Afficher une notification système à la connexion';

  @override
  String get showPerformanceHudByDefault =>
      'Afficher par défaut les performances en surimpression';

  @override
  String get showPerformanceStats =>
      'Afficher les statistiques de performances';

  @override
  String get showSameAccountDevicesInSidebar =>
      'Afficher les appareils du même compte dans la barre latérale';

  @override
  String showSidebarItem(Object item) {
    return 'Afficher $item dans la barre latérale';
  }

  @override
  String get showThisDeviceInSidebar =>
      'Afficher cet appareil dans la barre latérale';

  @override
  String get shutDown => 'Éteindre';

  @override
  String get shutDownLabel => 'Éteindre à distance';

  @override
  String shutdownCommandSent(Object device, Object seconds) {
    return 'Commande d’arrêt envoyée à « $device ». L’ordinateur s’éteindra dans environ $seconds s.';
  }

  @override
  String get sidebar => 'Afficher dans la barre latérale';

  @override
  String get signIn => 'Se connecter';

  @override
  String get signInCancelled => 'Cette connexion par code QR a été annulée.';

  @override
  String get signInFailed => 'Échec de la connexion';

  @override
  String get signInLabel => 'Se connecter à un compte existant';

  @override
  String get signInMethodAlreadyLinked =>
      'Ce compte est déjà associé à cette plateforme.';

  @override
  String get signInMethodUnavailable =>
      'Ce mode de connexion est indisponible pour le moment. Réessayez plus tard ou connectez-vous par e-mail.';

  @override
  String get signInNow => 'Se connecter maintenant';

  @override
  String get signInRequired => 'Connectez-vous d’abord à votre compte.';

  @override
  String get signInToInitiateRemoteControl =>
      'Connectez-vous avant de lancer le contrôle à distance.';

  @override
  String get signInToTheSameAccountToEnable =>
      'Connectez-vous au même compte avant d’activer le transfert de fichiers.';

  @override
  String get signInToTheSameAccountToUse =>
      'Connectez-vous au même compte pour utiliser l’écran supplémentaire sans fil.';

  @override
  String get signInToUseWirelessDisplays =>
      'Connectez-vous pour utiliser l’écran supplémentaire sans fil.';

  @override
  String get signInToYourOsmiumAccountFirst =>
      'Connectez-vous d’abord à Osmium.';

  @override
  String get signInWasNotCompletedPleaseTryAgain =>
      'Autorisation de connexion inachevée. Réessayez.';

  @override
  String get signInWithLoginKey => 'Se connecter avec une clé de connexion';

  @override
  String get signInWithTheSameAccountOnMobile =>
      'Dans les 30 jours, avec le même compte, ouvrez « Mon espace - Atelier des touches - Boîte de réception » sur mobile ou « Dispositions des touches - Gérer les dispositions - Boîte de réception » sous Windows. Vérifiez les touches et choisissez « Confirmer la réception ».';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get signOutLabel => 'Déconnecter l’appareil';

  @override
  String get signOutOfThisAccount => 'Se déconnecter du compte actuel ?';

  @override
  String signOutPrompt(Object account) {
    return 'Se déconnecter de « $account » ?';
  }

  @override
  String get signalingDisconnectedPleaseTryAgain =>
      'Connexion au serveur interrompue. Réessayez.';

  @override
  String get signalingIsnTAvailableTryAgainShortly =>
      'Serveur momentanément injoignable. Réessayez plus tard.';

  @override
  String get signalingServer => 'Serveur de signalisation';

  @override
  String get signalingServerDisconnected => 'Non connecté au serveur';

  @override
  String get signalingUnavailable =>
      'Serveur injoignable. Vérifiez le réseau et réessayez.';

  @override
  String get signalingUnavailableTryAgain =>
      'Impossible de joindre le serveur. Réessayez.';

  @override
  String get signedInAccountDevices => 'Appareils connectés au même compte';

  @override
  String get signingIn => 'Connexion en cours…';

  @override
  String get softwareEncoding => 'Encodage logiciel';

  @override
  String get softwareUpdate => 'Mise à jour du logiciel';

  @override
  String get sourceFileChanged => 'Fichier source modifié';

  @override
  String get sourceFileChangedRefreshAndTryAgain =>
      'Le fichier source a changé. Actualisez et réessayez.';

  @override
  String get standaloneFileTransfer => 'Transfert de fichiers indépendant';

  @override
  String get standaloneTransfersRequireTheSameAccount =>
      'Transfert de fichiers indépendant réservé aux appareils du même compte';

  @override
  String get standardMode => 'Standard';

  @override
  String startFolder(Object path) {
    return 'Dossier de départ : $path';
  }

  @override
  String get startRemoteAssist => 'Démarrer l’assistance à distance';

  @override
  String get startRemoteControl => 'Lancer le contrôle à distance';

  @override
  String get startViewing => 'Commencer la visualisation';

  @override
  String get startingHardwareLowLatencyDecoding =>
      'Démarrage du décodage matériel à faible latence';

  @override
  String get startingVideoDecoder => 'Démarrage du décodage vidéo';

  @override
  String stepProgress(Object current, Object total) {
    return 'Étape $current sur $total';
  }

  @override
  String get streamAuthenticationFailed =>
      'Échec de l’authentification du flux';

  @override
  String streamStats(Object lossPercent, Object decodeMillis) {
    return 'Perte de paquets $lossPercent %  -  Décodage $decodeMillis ms';
  }

  @override
  String get streamSystemAudio => 'Transmettre le son du système';

  @override
  String get streamWindowMode => 'Mode de fenêtre du flux';

  @override
  String get stunPort => 'Port STUN';

  @override
  String get swapABAndXYFaceButtons =>
      'Inverser les boutons A/B et X/Y de la manette';

  @override
  String get smartMouseMode => 'Souris intelligente';

  @override
  String get swapMouseButtons =>
      'Inverser les boutons gauche et droit de la souris';

  @override
  String switchingDisplay(Object display) {
    return 'Passage à l’écran $display';
  }

  @override
  String get syncThisClipboard =>
      'Autoriser la synchronisation du presse-papiers local';

  @override
  String get syncingClipboard => 'Synchronisation du presse-papiers';

  @override
  String get systemScreenPickerHint =>
      'Choisissez l’écran à partager dans la fenêtre du système.';

  @override
  String get systemService => 'Service système d’accès sans surveillance';

  @override
  String get systemServiceActionFailed =>
      'Échec de la mise à jour du service système';

  @override
  String get systemServiceActive => 'Installé';

  @override
  String get systemServiceCredentialHint =>
      'Connectez-vous au compte ou activez un code de sécurité permanent pour autoriser les connexions avant l’ouverture de session.';

  @override
  String get systemServiceDescription =>
      'Après le démarrage ou la fermeture de session, Osmium fonctionne en arrière-plan et permet de se connecter à l’écran de connexion macOS. Si FileVault est activé, déverrouillez d’abord le disque.';

  @override
  String get systemServiceInactive => 'Non installé';

  @override
  String get systemServiceInstall => 'Installer';

  @override
  String get systemServiceInstalledToast => 'Service système installé';

  @override
  String get systemServiceMoveToApplications =>
      'Placez d’abord Osmium dans le dossier « Applications ».';

  @override
  String get systemServiceNeedsRepair => 'Réparation nécessaire';

  @override
  String get systemServiceNeedsRepairHint =>
      'Le chemin du service ne correspond pas à l’app actuelle. Une réparation est nécessaire.';

  @override
  String get systemServiceReinstall => 'Réinstaller';

  @override
  String get systemServiceRepair => 'Réparer';

  @override
  String get systemServiceUninstall => 'Désinstaller';

  @override
  String get systemServiceUninstallMessage =>
      'Après désinstallation, vous ne pourrez plus accéder à ce Mac à distance avant l’ouverture de session macOS.';

  @override
  String get systemServiceUninstallTitle => 'Désinstaller le service système ?';

  @override
  String get systemServiceUninstalledToast => 'Service système désinstallé';

  @override
  String get systemSettings => 'Réglages Système';

  @override
  String get targetAddress => 'Adresse de destination';

  @override
  String get targetAlreadyControlled =>
      'L’appareil cible est contrôlé à distance par un autre appareil.';

  @override
  String get targetComputerDoesNotBelongToYourAccount =>
      'Opération impossible. L’appareil cible n’est pas associé à ce compte.';

  @override
  String get targetComputerIsCurrentlyOffline =>
      'Ordinateur cible hors ligne. Impossible de vérifier ou de lancer le programme.';

  @override
  String get targetConnectionTimeout =>
      'Délai de connexion dépassé. Vérifiez que l’appareil cible est en ligne.';

  @override
  String get targetDeviceHasDisabledRemoteControl =>
      'Le contrôle à distance est désactivé sur l’appareil distant.';

  @override
  String get targetOffline => 'Appareil cible hors ligne';

  @override
  String get targetPort => 'Port de destination';

  @override
  String get targetSessionBusy =>
      'Une autre session à distance est en cours sur l’ordinateur cible. Réessayez plus tard.';

  @override
  String get taskManager => 'Gestionnaire des tâches';

  @override
  String get temporaryCode => 'Accès direct par code temporaire';

  @override
  String get temporaryCodeRefreshPolicy => 'Renouvellement du code temporaire';

  @override
  String terminalAccessPrompt(Object device) {
    return 'L’appareil $device demande à ouvrir un terminal sur cet ordinateur. Si vous acceptez, il pourra exécuter des commandes avec les droits de l’utilisateur local.';
  }

  @override
  String get theAccountIsLockedUnlockItFirst =>
      'Compte verrouillé. Déverrouillez-le d’abord.';

  @override
  String get theCodeExpiredRequestANewOne =>
      'Code expiré. Demandez-en un nouveau.';

  @override
  String get theDeviceDidNotAcceptTheFileChannel =>
      'L’appareil cible n’a pas accepté le canal de transfert';

  @override
  String get theDeviceIsBusyWithAnotherFile =>
      'L’appareil cible traite d’autres fichiers';

  @override
  String get theHostDeclinedTheConnection =>
      'L’hôte cible a refusé la connexion';

  @override
  String get theHostRefusedTheTransfer => 'Réception refusée par l’hôte';

  @override
  String get theMailServerTimedOutTryAgainLater =>
      'Délai de réponse du serveur de messagerie dépassé. Réessayez plus tard.';

  @override
  String get theOtherSideDeclinedThisConnection =>
      'L’autre appareil a refusé la connexion.';

  @override
  String get theQrCodeChangedPleaseScanAgain =>
      'L’état du code QR a changé. Scannez-le à nouveau.';

  @override
  String get theRemoteDeviceDeclinedThisMapping =>
      'L’hôte a refusé cette redirection.';

  @override
  String get theTargetDeviceDidNotAuthorizeThisAction =>
      'L’appareil cible n’a pas autorisé cette opération';

  @override
  String get theTargetDeviceIsCurrentlyOffline =>
      'L’appareil distant est actuellement hors ligne.';

  @override
  String get themeColorReset => 'Rétablir les valeurs par défaut';

  @override
  String get thirdPartySignInAccounts => 'Comptes tiers associés';

  @override
  String get thirdPartySignInIsTemporarilyUnavailable =>
      'Modes de connexion tiers momentanément indisponibles';

  @override
  String get thisActionCannotBeUndone => 'Cette action est irréversible.';

  @override
  String get thisAppIsLocatedOnTheCurrentComputer =>
      'Ce programme se trouve sur cet ordinateur, qui ne peut pas se contrôler lui-même. Ouvrez-le ici ou lancez-le à distance via cette icône sur un téléphone ou un autre ordinateur du même compte.';

  @override
  String get thisDevice => 'Cet appareil';

  @override
  String get thisDeviceCannotHandleTheFilePath =>
      'L’appareil cible ne peut pas traiter ce chemin de fichier.';

  @override
  String thisDeviceDetails(Object name, Object deviceId) {
    return '$name - $deviceId - Local';
  }

  @override
  String get thisDeviceDoesNotSupportWirelessDisplays =>
      'L’appareil cible ne prend pas en charge les écrans supplémentaires sans fil';

  @override
  String get thisDeviceHasNoMappings =>
      'Aucune redirection de ports pour cet appareil.';

  @override
  String thisDeviceLabel(Object device) {
    return '$device (local)';
  }

  @override
  String get thisEmailAddressIsAlreadyRegistered =>
      'Cette adresse e-mail est déjà enregistrée.';

  @override
  String get thisEmailIsAlreadyInUse =>
      'Cette adresse e-mail est déjà utilisée.';

  @override
  String get thisPcRemotePower =>
      'Allumage et arrêt à distance de cet ordinateur';

  @override
  String get thisServerDoesnTAcceptSignUpsYet =>
      'Inscriptions pas encore ouvertes sur ce serveur';

  @override
  String get thisServerHasnTConfiguredEmailDeliveryYet =>
      'Envoi des codes par e-mail non configuré sur le serveur';

  @override
  String get thisSignInRequestWasCancelled => 'Demande de connexion annulée';

  @override
  String timeoutCountdown(Object seconds) {
    return 'Délai restant : $seconds s';
  }

  @override
  String get todaysRegistrationLimitHasBeenReached =>
      'La limite d’inscriptions du jour est atteinte.';

  @override
  String get toggleConfirmationPrompt =>
      'Activer ou désactiver la demande de confirmation des connexions';

  @override
  String get tooManyAttemptsTryAgainLater =>
      'Trop de tentatives. Réessayez plus tard.';

  @override
  String get tooManyIncorrectAttemptsTryAgainLater =>
      'Trop d’adresses e-mail incorrectes. Réessayez plus tard.';

  @override
  String get tooManyIncorrectCodesRequestANewOne =>
      'Trop de codes incorrects. Demandez un nouveau code.';

  @override
  String get tooManyItemsInFolder => 'Le dossier contient trop d’éléments';

  @override
  String get tooManyRequestsPleaseTryAgainShortly =>
      'Trop de requêtes. Réessayez plus tard.';

  @override
  String get tools => 'Outils';

  @override
  String get transferFailed => 'Échec du transfert';

  @override
  String get transferTimedOut => 'Délai de transfert dépassé';

  @override
  String get transferringClipboardFiles =>
      'Transfert des fichiers du presse-papiers';

  @override
  String get turnOffEndToEndEncryption =>
      'Désactiver le chiffrement de bout en bout ?';

  @override
  String get turnOffMicrophone => 'Couper le microphone';

  @override
  String get turnOffTwoStepVerification =>
      'Désactiver la validation en deux étapes ?';

  @override
  String get twoFactorAuthentication2Fa => 'Validation en deux étapes (2FA)';

  @override
  String get unableToOpenTheDownloadLink =>
      'Impossible d’ouvrir le lien de téléchargement';

  @override
  String get unexpectedVerificationDomain =>
      'Domaine de vérification suspect. Demande refusée.';

  @override
  String get unknown => 'Inconnu';

  @override
  String get unknownLocation => 'Lieu inconnu';

  @override
  String get unlink => 'Dissocier';

  @override
  String unlinkAccountPrompt(Object provider) {
    return 'Dissocier $provider ?';
  }

  @override
  String get unlock => 'Déverrouiller';

  @override
  String get unlockAccount => 'Déverrouiller le compte';

  @override
  String get unlockUltraBitrate => 'Débloquer les débits très élevés';

  @override
  String get unmute => 'Rétablir le son';

  @override
  String get unsafeDestinationVolume =>
      'Le disque cible ne permet pas l’enregistrement sécurisé. Choisissez un autre disque.';

  @override
  String get unsafeFileDestination =>
      'Le disque local ne permet pas l’enregistrement sécurisé. Choisissez un autre disque.';

  @override
  String get unsupportedEncoderConfig =>
      'L’hôte ne prend pas en charge les paramètres d’encodage actuels.';

  @override
  String get unsupportedSignInMethod => 'Mode de connexion non pris en charge';

  @override
  String get up => 'Dossier parent';

  @override
  String get upToDate => 'Déjà à jour';

  @override
  String get update => 'Mettre à jour';

  @override
  String get upload => 'Envoyer';

  @override
  String get uploadComplete => 'Envoi terminé';

  @override
  String get uploadIncomplete => 'Envoi incomplet';

  @override
  String get useAsExtendedDisplay => 'Utiliser comme écran supplémentaire';

  @override
  String get useEvenDimensionsSuchAs19201080 =>
      'Saisissez une résolution valide avec des dimensions paires, par exemple 1920×1080.';

  @override
  String get username => 'Nom d’utilisateur';

  @override
  String get verification => 'Vérification par e-mail';

  @override
  String verificationCodeSentTo(Object email) {
    return 'Saisissez le code à 6 chiffres pour $email.';
  }

  @override
  String get verificationEmailFailed =>
      'Impossible d’envoyer le code par e-mail. Réessayez plus tard.';

  @override
  String get mailRejected =>
      'Le serveur du destinataire a refusé l’e-mail. Vérifiez l’adresse ou choisissez une autre méthode de vérification.';

  @override
  String get errorCodeReference => 'Table des codes d’erreur';

  @override
  String get errorCodeReferenceOpen => 'Consulter la table';

  @override
  String get errorCodeReferenceUnavailable =>
      'Impossible de lire la table locale des codes d’erreur.';

  @override
  String get verificationExpired => 'Vérification expirée';

  @override
  String get verificationExpiredPleaseTryAgain =>
      'Vérification expirée. Réessayez.';

  @override
  String get verificationFailed => 'Échec de la vérification';

  @override
  String get verificationLabel => 'Mode de vérification :';

  @override
  String get verificationRateLimit =>
      'Envois de codes trop fréquents. Réessayez plus tard.';

  @override
  String get verifySignIn => 'Valider et se connecter';

  @override
  String get verifyingTheSecurityKey => 'Vérification de la clé de sécurité';

  @override
  String get version => 'Version du logiciel';

  @override
  String get video => 'Image';

  @override
  String get videoBitrate => 'Débit vidéo';

  @override
  String get videoChangesHint =>
      'Les réglages de qualité d’image, de fréquence et d’encodage s’appliqueront à la prochaine connexion. Pour modifier les droits d’accès et la sécurité, déconnectez-vous d’abord.';

  @override
  String get videoCodec => 'Codec vidéo';

  @override
  String get viewBack => 'View - Bouton Affichage';

  @override
  String get viewOnly => 'Lecture seule';

  @override
  String get viewOnlyLabel => 'Affichage seul';

  @override
  String get viewOnlyMode => 'Mode spectateur';

  @override
  String get viewOnlyReconnectForInput =>
      'Affichage seul (reconnexion requise pour demander le contrôle)';

  @override
  String get viewRequest => 'Demande de visualisation reçue';

  @override
  String get viewThisScreen => 'Voir l’écran de cet ordinateur';

  @override
  String get virtualAudioAttachFailed =>
      'Impossible de connecter le périphérique audio virtuel sur l’hôte. Réessayez.';

  @override
  String get virtualDisplayCreationFailed =>
      'L’hôte n’a pas pu créer l’écran virtuel étendu. Réessayez.';

  @override
  String virtualDisplayDetails(
    Object width,
    Object height,
    Object refreshRate,
    Object index,
    Object suffix,
  ) {
    return '$width × $height - $refreshRate Hz - Écran virtuel nº $index$suffix';
  }

  @override
  String get virtualDisplayRequirements =>
      'Le pilote d’écran virtuel étendu ou l’autorisation d’enregistrement de l’écran manque sur l’hôte.';

  @override
  String get virtualDisplaysRequireMacos123OrLater =>
      'Cette version de macOS ne prend pas en charge les écrans virtuels étendus (macOS 12.3 ou ultérieur requis).';

  @override
  String get visualControllerMapperLiveTester =>
      'Mappage graphique et test en temps réel';

  @override
  String waitSeconds(Object seconds) {
    return 'Patientez $seconds s';
  }

  @override
  String get waitingForBrowserAuthorization =>
      'En attente d’autorisation dans le navigateur';

  @override
  String get waitingForRelayPeer =>
      'En attente de l’autre appareil sur le relais';

  @override
  String get waitingForSystemPermission =>
      'En attente de l’autorisation du système…';

  @override
  String get waitingForTheOtherDeviceToPaste =>
      'En attente du collage des fichiers sur l’autre appareil';

  @override
  String wakeAlreadyOnline(Object device) {
    return '« $device » est déjà en ligne. Inutile de le réveiller.';
  }

  @override
  String get wakeOnLanRequirements =>
      'Le réveil par le réseau nécessite une connexion filaire. Dans les réglages de macOS, activez « Réactiver lors des accès réseau ».';

  @override
  String get wakeUpWol => 'Allumer à distance';

  @override
  String wakeViaLan(Object device) {
    return 'Signal de réveil envoyé à « $device » sur le réseau local. Si le réseau Wi-Fi ou local est différent, un ordinateur du même compte doit être en ligne sur le réseau cible pour relayer le signal.';
  }

  @override
  String wakeViaPeers(Object device, Object count) {
    return 'Signal de réveil envoyé à « $device » via le réseau local et avec l’aide de $count appareils en ligne. Patientez de 15 à 60 secondes.';
  }

  @override
  String get waylandPortalHint =>
      'Impossible d’activer le partage d’écran Wayland. Vérifiez le portail de contrôle à distance du bureau et réessayez.';

  @override
  String get dismissForSession => 'Ne plus afficher pendant cette session';

  @override
  String get showNetworkQualityWarnings =>
      'Afficher les alertes de qualité du réseau';

  @override
  String get weakNetworkNotice =>
      'Réseau instable. L’image et les commandes peuvent subir un retard.';

  @override
  String get wechat => ' - WeChat';

  @override
  String get wechatLabel => 'WeChat';

  @override
  String get window => 'Fenêtre';

  @override
  String windowsFrameRateLimit(Object requested, Object limit) {
    return 'La fréquence du flux est réglée sur $requested i/s, au-delà de la limite de $limit i/s de l’hôte Windows.';
  }

  @override
  String get wirelessDisplayEligibility =>
      'Seuls les téléphones, tablettes ou appareils macOS du même compte peuvent servir d’écrans supplémentaires sans fil.';

  @override
  String get wirelessDisplayInvitation =>
      'Invitation à servir d’écran supplémentaire sans fil';

  @override
  String wirelessDisplayInvite(Object device, Object deviceId) {
    return 'L’appareil « $device » ($deviceId) du même compte souhaite utiliser ce Mac comme écran supplémentaire sans fil.\n\nSon bureau étendu s’affichera en plein écran ou dans une fenêtre. Autoriser ?';
  }

  @override
  String wirelessDisplayLimit(Object limit) {
    return 'Limite de $limit écrans supplémentaires sans fil atteinte';
  }

  @override
  String get wirelessDisplayLimitHint =>
      'Utiliser les téléphones ou tablettes du même compte comme écrans supplémentaires sans fil (8 maximum)';

  @override
  String get wirelessExtendedDisplayConnected =>
      'Écran supplémentaire sans fil connecté';

  @override
  String get wirelessExtendedDisplays => 'Écran supplémentaire sans fil';

  @override
  String get working => 'Traitement…';

  @override
  String get youAcceptedThisLayout => 'Vous avez accepté cette disposition.';

  @override
  String get youCanTStartARemoteSessionOnThisDevice =>
      'Cet appareil ne peut pas se contrôler lui-même à distance.';

  @override
  String get yourSignInCredentialsExpired =>
      'Identifiants de connexion expirés';

  @override
  String get hostDisplaySettings => 'Paramètres d’affichage Windows de l’hôte';

  @override
  String get hostDisplayScale => 'Mise à l’échelle du système';

  @override
  String get hostDisplayRefreshRate =>
      'Fréquence de rafraîchissement de l’écran';

  @override
  String get hostDisplayOrientation => 'Orientation de l’écran de l’hôte';

  @override
  String get hostDisplayHdr => 'HDR système';

  @override
  String get hostDisplayUpdated =>
      'Paramètres d’affichage de l’hôte mis à jour';

  @override
  String get hostDisplayFailed =>
      'Impossible de modifier les paramètres d’affichage de l’hôte';

  @override
  String get rotateDefault => 'Orientation par défaut';

  @override
  String get rotateClockwise => '90° dans le sens horaire';

  @override
  String get rotateHalfTurn => 'Rotation de 180°';

  @override
  String get rotateCounterclockwise => '90° dans le sens antihoraire';

  @override
  String get sessionVirtualDisplay => 'Écran virtuel';

  @override
  String get createVirtualDisplay => 'Créer un écran virtuel';

  @override
  String get configureVirtualDisplay => 'Régler l’écran virtuel';

  @override
  String get removeVirtualDisplay => 'Désactiver l’écran virtuel';

  @override
  String get virtualDisplayWidth => 'Largeur (pixels)';

  @override
  String get virtualDisplayHeight => 'Hauteur (pixels)';

  @override
  String get virtualDisplayRefresh => 'Fréquence de rafraîchissement (Hz)';

  @override
  String get virtualDisplayLimits =>
      'Jusqu’à 3840×2160 et 240 Hz. La diffusion dépend des performances de l’hôte et de la qualité de la connexion.';

  @override
  String get virtualDisplayAdjustHint =>
      'L’écran virtuel sera reconnecté lors des réglages. Windows peut déplacer les applications ouvertes vers d’autres écrans.';

  @override
  String get virtualDisplayInvalidMode =>
      'La largeur et la hauteur doivent être paires et d’au moins 320 pixels. Maximum de 3840 pixels sur le grand côté et 2160 sur le petit. La fréquence doit être un nombre entier de 30 à 240 Hz.';

  @override
  String get virtualDisplayDriverRequired =>
      'Dans les paramètres de l’hôte Windows, installez le pilote d’écran virtuel étendu puis réessayez.';

  @override
  String get virtualDisplayApplying => 'Configuration de l’écran virtuel…';

  @override
  String get virtualDisplayRemoving => 'Désactivation de l’écran virtuel…';

  @override
  String virtualDisplayReady(Object width, Object height, Object refreshRate) {
    return 'Écran virtuel prêt, $width×$height, $refreshRate Hz';
  }

  @override
  String get virtualDisplayRemoved => 'Écran virtuel désactivé';

  @override
  String get virtualDisplayFailed =>
      'L’hôte n’a pas pu appliquer les modifications de l’écran virtuel.';

  @override
  String get virtualDisplayStreamFailed =>
      'Impossible de démarrer la diffusion de l’écran virtuel. Retour à un autre écran.';

  @override
  String get virtualDisplayRestricted =>
      'Pour gérer l’écran virtuel, les deux appareils doivent être connectés au même compte et l’hôte Windows doit être déverrouillé.';

  @override
  String get virtualDisplayTimedOut =>
      'L’hôte n’a pas encore confirmé les modifications de l’écran virtuel. Vérifiez la liste des écrans avant de réessayer.';

  @override
  String get mainBackground => 'Arrière-plan de la fenêtre principale';

  @override
  String get chooseBackground => 'Choisir une image';

  @override
  String get changeBackground => 'Changer d’image';

  @override
  String get backgroundFile => 'Choisir une image locale';

  @override
  String get backgroundUrl => 'Utiliser le lien d’une image';

  @override
  String get backgroundUrlHint =>
      'Saisissez un lien direct vers l’image commençant par https:// ou http://';

  @override
  String get backgroundRemove => 'Retirer';

  @override
  String get backgroundError =>
      'Impossible de charger l’arrière-plan. Vérifiez l’image ou le lien. Le fichier ne doit pas dépasser 64 Mo.';

  @override
  String get backgroundDeleteError =>
      'Impossible de supprimer la copie de l’arrière-plan. Vérifiez les autorisations du fichier et réessayez.';

  @override
  String get backgroundAccent =>
      'Choisir automatiquement une couleur de l’arrière-plan';

  @override
  String get backgroundAccentNeutral =>
      'Aucune couleur dominante détectée. La couleur du thème reste inchangée.';

  @override
  String get accentColor => 'Couleur du thème';

  @override
  String get accentReset => 'Rétablir les valeurs par défaut';

  @override
  String get accentPresets => 'Couleurs prédéfinies';

  @override
  String get accentHex => 'Code couleur hexadécimal';

  @override
  String get shellAssistance => 'Assistance par shell';

  @override
  String shellWindowTitle(Object device) {
    return 'Shell distant - $device';
  }

  @override
  String get shellWaitingForApproval =>
      'En attente de confirmation de la demande de shell distant par l’hôte…';

  @override
  String shellConnected(Object device) {
    return 'Distant - $device';
  }

  @override
  String get shellDisconnected => 'Shell distant déconnecté';

  @override
  String get shellConnectionFailed => 'Impossible d’ouvrir le shell distant';

  @override
  String get shellTerminalLabel => 'Terminal distant';

  @override
  String get shellErrorSessionEnded => 'Session à distance terminée';

  @override
  String get shellErrorUnavailable =>
      'Assistance par shell non prise en charge par l’appareil distant ou canal indisponible';

  @override
  String get shellErrorDenied => 'L’hôte a refusé l’assistance par shell';

  @override
  String get shellErrorBusy =>
      'L’hôte ne peut pas accepter l’assistance par shell pour le moment';

  @override
  String get shellErrorApprovalTimeout =>
      'Délai de confirmation de l’hôte dépassé';

  @override
  String get shellCredentials => 'Identifiants du shell';

  @override
  String get shellManageCredentials => 'Gérer';

  @override
  String get shellDeleteSelectedCredential =>
      'Supprimer l’archive sélectionnée';

  @override
  String get shellSelectedCredentialDeleted => 'Archive sélectionnée supprimée';

  @override
  String get shellCredentialDeleteFailed => 'Échec de la suppression';

  @override
  String get shellCloudCredential => 'Cloud';

  @override
  String get shellLocalCredential => 'Local';

  @override
  String get shellCloudLoadFailed =>
      'Impossible de charger les archives du cloud';

  @override
  String get shellNoCredentials => 'Aucune archive';

  @override
  String get actionClose => 'Fermer';

  @override
  String get layoutsTitle => 'Dispositions des touches';

  @override
  String get layoutsManage => 'Gérer les dispositions';

  @override
  String get layoutsMy => 'Mes dispositions';

  @override
  String get layoutsInbox => 'Boîte de réception';

  @override
  String get layoutsMarket => 'Boutique de dispositions';

  @override
  String get layoutsMine => 'Historique des publications';

  @override
  String get layoutsGame => 'Rechercher un jeu';

  @override
  String get layoutsAllGames => 'Tous les jeux';

  @override
  String get layoutsSearch => 'Rechercher par nom ou ID';

  @override
  String get layoutsSearchButton => 'Rechercher';

  @override
  String get layoutsName => 'Nom de la disposition';

  @override
  String get layoutsSelectButton => 'Choisir une touche';

  @override
  String layoutsButtonChoice(Object index, Object label) {
    return '$index - $label';
  }

  @override
  String get layoutsButtonName => 'Nom de la touche';

  @override
  String get layoutsButtonNameInvalid =>
      'Le nom de la touche doit comporter de 1 à 32 caractères.';

  @override
  String get layoutsButtonTextRejected =>
      'Le libellé de la touche a été refusé. Modifiez-le et réessayez.';

  @override
  String get layoutsBack => 'Retour à la liste';

  @override
  String get layoutsDelete => 'Supprimer la disposition';

  @override
  String get layoutsDeletePrompt =>
      'Supprimer cette disposition de votre compte ?';

  @override
  String get layoutsPublished => 'Publié';

  @override
  String get layoutsRejected => 'Refusé';

  @override
  String get layoutsIconPending =>
      'L’icône est en cours de vérification. La publication sera automatique après validation.';

  @override
  String get layoutsIconUnavailable =>
      'Vérification des icônes temporairement indisponible. Soumettez à nouveau l’icône plus tard.';

  @override
  String get layoutsIconUpdateRejected =>
      'Nouvelle icône refusée. La disposition d’origine est conservée.';

  @override
  String get layoutsDeleteListing => 'Supprimer la publication';

  @override
  String get layoutsDeleteListingPrompt =>
      'Supprimer la disposition soumise à publication ?';

  @override
  String get layoutsListingDeleted => 'Disposition publique supprimée.';

  @override
  String get layoutsAccept => 'Confirmer la réception';

  @override
  String get layoutsAcceptPrompt =>
      'Accepter cette disposition de touches et l’ajouter à « Mes dispositions » ?';

  @override
  String get layoutsAdd => 'Ajouter à mes dispositions';

  @override
  String get layoutsImported => 'Ajout effectué dans « Mes dispositions ».';

  @override
  String get layoutsEmpty => 'Aucune disposition correspondante';

  @override
  String get layoutsConflict =>
      'La disposition a changé. Actualisez la liste et réessayez.';

  @override
  String layoutsIdentifier(Object id) {
    return 'ID de disposition - $id';
  }

  @override
  String layoutsEngagement(Object game, Object uses, Object shares) {
    return '$game - Utilisateurs : $uses - Destinataires du partage : $shares';
  }

  @override
  String zeroOrRange(Object min, Object max) {
    return 'Saisissez 0 ou une valeur de $min à $max.';
  }

  @override
  String get lockPinMenu => 'Code PIN de déverrouillage…';

  @override
  String get lockPinTitle => 'Code PIN de déverrouillage Windows';

  @override
  String get lockPinPausedHint =>
      'Le dernier déverrouillage automatique n’a pas abouti. Saisie automatique suspendue. Enregistrez de nouveau le code PIN pour la réactiver.';

  @override
  String get lockPinSavedHint =>
      'Le code PIN Windows de cet appareil a été enregistré sous forme chiffrée. Il sera saisi automatiquement lorsque l’écran sera verrouillé.';

  @override
  String get lockPinEmptyHint =>
      'Enregistré sous forme chiffrée uniquement dans le trousseau local pour déverrouiller automatiquement l’appareil Windows lors d’une connexion avec le même compte.';

  @override
  String get lockPinPlaceholder => 'Saisir un code PIN de 4 à 127 chiffres';

  @override
  String get lockPinInvalid =>
      'Saisissez un code PIN composé de 4 à 127 chiffres.';

  @override
  String get lockPinRemoved =>
      'Code PIN de déverrouillage de cet appareil supprimé';

  @override
  String get lockPinSaved =>
      'Code PIN de déverrouillage de cet appareil enregistré';

  @override
  String get lockPinKeychainError =>
      'Impossible d’accéder au trousseau local pour enregistrer le code PIN';

  @override
  String get lockPinOpenInputFailed =>
      'Impossible d’afficher le champ du code PIN Windows. Déverrouillez l’appareil manuellement.';

  @override
  String get lockPinAutofillFailed =>
      'Échec de la saisie automatique du code PIN. Saisissez-le manuellement.';

  @override
  String get lockPinAutofillPausedNotice =>
      'Le dernier déverrouillage automatique n’a pas abouti. La saisie automatique du code PIN est suspendue jusqu’à son prochain enregistrement.';

  @override
  String get lockPinStateUpdateFailed =>
      'Impossible d’actualiser l’état local du code PIN de déverrouillage';

  @override
  String get yuv444FallbackSuffix => ' (retour au 4:2:0)';

  @override
  String get yuv444FallbackToast =>
      'Le décodeur ne prend pas en charge le YUV 4:4:4. Retour automatique au YUV 4:2:0.';

  @override
  String get yuv444Hint =>
      'Conserve tous les détails de couleur pour un texte et du code plus nets. Nécessite un débit supérieur. Retour automatique au 4:2:0 si le décodeur est incompatible.';

  @override
  String get outputVolume => 'Volume de sortie';

  @override
  String nativeResolutionOption(Object width, Object height) {
    return '$width × $height (native)';
  }

  @override
  String nativeFpsOption(Object fps) {
    return '$fps i/s (natif)';
  }

  @override
  String confirmTargetAction(Object action, Object target) {
    return '$action “$target”?';
  }

  @override
  String get listSeparator => '、';

  @override
  String get loginLinkConfirm =>
      'Se connecter avec le lien de connexion du navigateur ?';

  @override
  String get uiQrExternal => 'Connexion par code QR externe';

  @override
  String uiQrLocation(String location) {
    return 'Emplacement : $location';
  }

  @override
  String uiQrDevice(String id) {
    return 'Appareil : $id';
  }

  @override
  String get uiTrayShow => 'Afficher Osmium';

  @override
  String get uiTrayQuit => 'Quitter Osmium';

  @override
  String get uiShareFolder =>
      'Autoriser les appareils du même compte à accéder à ce dossier';

  @override
  String get uiFolderAllow => 'Autoriser';

  @override
  String get uiRemoteJoined => 'Connexion de contrôle à distance reçue';

  @override
  String uiRemoteFrom(String peer) {
    return '$peer s’est connecté à ce Mac.';
  }

  @override
  String get uiPasteChoose => 'Choisir où coller';

  @override
  String get uiPasteHere => 'Coller ici';

  @override
  String get uiPasteCancel => 'Annuler';

  @override
  String get uiTextureFailure => 'Impossible de créer la texture vidéo';
}
