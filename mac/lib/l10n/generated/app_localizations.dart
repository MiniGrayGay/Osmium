import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_zh.dart';

abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('zh'),
    Locale('de'),
    Locale('es'),
    Locale('es', 'MX'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('ru'),
    Locale('zh', 'HK'),
    Locale('zh', 'TW'),
  ];

  String get serverPlanCert;

  String get serverPlanHostMismatch;

  String get serverPlanCertHelp;

  String get serverPlanMismatchHelp;

  String get serverPlanPortalHelp;

  String get serverPlanNetworkHelp;

  String get serverPlanTryAgain;

  String get serverPlanRestricted;

  String get serverPlanRestrictedBody;

  String get serverPlanUnsafe;

  String get serverPlanVerify;

  String get serverPlanRegionMismatch;

  String get serverPlanLimited;

  String get serverPlanRules;

  String get serverPlanClosed;

  String get serverPlanUnknownDelay;

  String get networkTestOpen;

  String get networkTestTesting;

  String get networkTestComplete;

  String get networkTestRelaysRunning;

  String get networkTestChecks;

  String get networkTestRetry;

  String get networkTestCopy;

  String get networkTestCopied;

  String get networkTestCopyFailed;

  String get networkTestExpandAll;

  String get networkTestCollapseAll;

  String get networkTestExpand;

  String get networkTestCollapse;

  String get networkTestProblems;

  String get networkTestHelp;

  String get networkTestRelayHelp;

  String get networkTestAccess;

  String get networkTestSignal;

  String get networkTestDns;

  String get networkTestSecurity;

  String get networkTestMainlandLatency;

  String get networkTestInternationalLatency;

  String get networkTestMainlandHealth;

  String get networkTestInternationalHealth;

  String get networkTestRelays;

  String get networkTestAllRelays;

  String get networkTestRunGlobal;

  String get networkTestRunCandidates;

  String get networkTestCandidate;

  String get networkTestStop;

  String get networkTestStopped;

  String get networkTestConnected;

  String get networkTestOffline;

  String get networkTestPortal;

  String get networkTestDenied;

  String get networkTestUnknown;

  String get networkTestUnknownRegion;

  String get networkTestWired;

  String get networkTestPassed;

  String get networkTestPartial;

  String get networkTestFailed;

  String get networkTestCertificate;

  String get networkTestAvailable;

  String get networkTestUnavailable;

  String get networkTestNoReport;

  String get networkTestRunning;

  String get networkTestDisconnected;

  String get networkTestLogin;

  String get networkTestBusy;

  String get networkTestTimeout;

  String get networkTestNoNodes;

  String get networkTestNodeOffline;

  String get networkTestIneligible;

  String get networkTestPaused;

  String get networkTestLatency;

  String get networkTestDbm;

  String get networkTestBars;

  String get networkTestReachable;

  String get networkTestLoginHelp;

  String get networkTestDisconnectedHelp;

  String get networkTestTestingLog;

  String get serverPlanTitle;

  String get serverPlanSubtitle;

  String get serverPlanOptimized;

  String get serverPlanInternational;

  String get serverPlanOptimizedDetail;

  String get serverPlanInternationalDetail;

  String get serverPlanSelect;

  String get serverPlanCurrent;

  String get serverPlanChange;

  String get serverPlanCustom;

  String get serverPlanCustomTitle;

  String get serverPlanPrivateWarning;

  String get serverPlanIdentityError;

  String get serverPlanUseHttps;

  String get serverPlanHttpWarning;

  String get serverPlanCustomHint;

  String get serverPlanInvalidAddress;

  String get serverPlanTcpPing;

  String get serverPlanPing;

  String get serverPlanEdgeRegion;

  String get serverPlanEdgeCandidate;

  String get serverPlanEdgeIndirect;

  String get serverPlanEdgeUnverified;

  String get serverPlanPingNoReply;

  String get serverPlanMetricUnavailable;

  String get serverPlanResponse;

  String get serverPlanChecking;

  String get serverPlanCheckingShort;

  String get serverPlanRetry;

  String get serverPlanDetails;

  String get serverPlanHide;

  String get serverPlanCopy;

  String get serverPlanCopied;

  String get serverPlanSamples;

  String get serverPlanFirst;

  String get serverPlanLocal;

  String get serverPlanGateway;

  String get serverPlanMainland;

  String get serverPlanHongKongMacau;

  String get serverPlanTaiwan;

  String get serverPlanOther;

  String get serverPlanUnknown;

  String get serverPlanDns;

  String get serverPlanTimeout;

  String get serverPlanTls;

  String get serverPlanRedirect;

  String get serverPlanDenied;

  String get serverPlanService;

  String get serverPlanNetwork;

  String get serverPlanInvalid;

  String get serverPlanOffline;

  String get serverPlanSplit;

  String get serverPlanWarnIntl;

  String get serverPlanWarnIntlBody;

  String get serverPlanWarnProxy;

  String get serverPlanWarnProxyBody;

  String get serverPlanWarnSlow;

  String get serverPlanWarnSlowBody;

  String get serverPlanWarnUnavailable;

  String get serverPlanWarnUnavailableBody;

  String get serverPlanProceed;

  String get serverPlanBack;

  String get serverPlanCancel;

  String get serverPlanSaveError;

  String get serverPlanBusy;

  String get serverPlanSummary;

  String get serverPlanMs;

  String get sessionSignOut;

  String get sessionSignOutConfirm;

  String get sessionSignOutUnavailable;

  String get sessionSignOutPending;

  String get sessionSignOutFailed;

  String get allowSessionClipboard;

  String get sessionClipboardScope;

  String get sessionClipboardLocked;

  String get cloudProviderLabel;

  String get cloudProviderLambda;

  String get cloudProviderAnd;

  String get cloudProviderAliyun;

  String get hardwareKeyTitle;

  String get hardwareKeyCreate;

  String get hardwareKeySignIn;

  String get hardwareKeyPick;

  String get hardwareKeyLabel;

  String get hardwareKeyCreateHelp;

  String get hardwareKeyNoLocal;

  String get hardwareKeyFailed;

  String get hardwareKeyAdded;

  String get hardwareKeyNameLimit;

  String get termAdmin;

  String get termAdminHost;

  String get termAdminPrompt;

  String get termAdminInfo;

  String get termAdminDenied;

  String get termAdminRequested;

  String get termLeftKey;

  String get termRightKey;

  String get termUpKey;

  String get termDownKey;

  String get termTitle;

  String get termList;

  String get termLocal;

  String get termNew;

  String get termRefresh;

  String get termOpen;

  String get termDetach;

  String get termTerminate;

  String get termEndConfirm;

  String get termCancel;

  String get termOK;

  String get termEmpty;

  String get termLoading;

  String get termDefault;

  String get termPowerShell;

  String get termCmd;

  String get termShell;

  String get termGit;

  String get termGitBash;

  String get termAttached;

  String get termIdle;

  String get termUnavailable;

  String get termDenied;

  String get termBusy;

  String get termWait;

  String get termEnded;

  String get termTimeout;

  String get termOld;

  String get termIdleTime;

  String get termIdleInfo;

  String get termMinutes;

  String get termHours;

  String get termSeconds;

  String get termRetained;

  String get termElapsed;

  String get termLeft;

  String get termManage;

  String get termBack;

  String get termKeys;

  String get termCopy;

  String get termPaste;

  String get termPasteConfirm;

  String get termClear;

  String get termInterrupt;

  String get termUp;

  String get termDown;

  String get termFind;

  String get termZoomIn;

  String get termZoomOut;

  String get termResetFont;

  String get termKeyboard;

  String get termExpired;

  String get termDefaultInfo;

  String get termQuick;

  String get termAuth;

  String get termLocalInfo;

  String get termMore;

  String get termCtrl;

  String get termAlt;

  String get termTab;

  String get termEsc;

  String get termHome;

  String get termEnd;

  String get termEnter;

  String get termSwitch;

  String get termTooLong;

  String get termSession;

  String get termLocalOnly;

  String get inkMode;

  String get inkPencil;

  String get inkWatercolor;

  String get inkCrayon;

  String get inkArrow;

  String get inkRectangle;

  String get inkOval;

  String get inkErase;

  String get inkUndo;

  String get inkRedo;

  String get inkColor;

  String get inkWidth;

  String get inkClear;

  String get inkClose;

  String get inkShared;

  String get inkPrivate;

  String get inkThrough;

  String get inkDraw;

  String get inkMove;

  String get inkTools;

  String get inkLocalOnly;

  String get steamAccount;

  String get steamSwitch;

  String get steamGuest;

  String get steamLibrary;

  String get steamLibraryHint;

  String get steamSearch;

  String get steamRefresh;

  String get steamInstalled;

  String get steamAdded;

  String get steamSelect;

  String get steamAdd;

  String get steamEmpty;

  String get steamPartial;

  String get steamMissing;

  String get steamGameMissing;

  String get steamOfflineHost;

  String get steamNotSupported;

  String get steamUnavailable;

  String get steamDisabled;

  String get steamBusy;

  String get steamRestart;

  String get accountPickerTitle;

  String get accountPickerAdd;

  String get accountPickerCurrent;

  String get accountPickerSwitch;

  String get accountPickerRemove;

  String get accountPickerForget;

  String get accountPickerFailed;

  String get accountPickerBusy;

  String get accountPickerExpired;

  String get accountPickerNoEmail;

  String get accountPickerEmpty;

  String get steamOfflineUnavailable;

  String get steamInvalidClient;

  String get steamTitle;

  String get steamGlobal;

  String get steamSpecific;

  String get steamInherit;

  String get steamAsk;

  String get steamOnline;

  String get steamOffline;

  String get steamRemember;

  String get steamNote;

  String get steamPolicyHint;

  String get steamSettings;

  String get steamOverrides;

  String get steamSaveFailed;

  String get steamChoose;

  String get steamConfirm;

  String get steamCancel;

  String get steamBack;

  String get steamNext;

  String get steamPrevious;

  String get steamManage;

  String get steamLaunch;

  String get steamPublisher;

  String get steamVersion;

  String get steamBuild;

  String get steamSize;

  String get steamId;

  String get steamAbout;

  String get steamCommunity;

  String get steamWorkshop;

  String get steamOpenWorkshop;

  String get steamNoWorkshop;

  String get steamNoDescription;

  String get steamUnknown;

  String get steamAuthHint;

  String get steamTarget;

  String get steamNoHost;

  String get steamLoading;

  String get steamOpenError;

  String get steamDetails;

  String get steamAlreadyAdded;

  String get steamSaved;

  String get crashReporting;

  String get crashReportingHint;

  String get crashReportingFailed;

  String get factorPassword;

  String get factorOtp;

  String get factorFailed;

  String get factorPhoneTitle;

  String get factorPhoneDenied;

  String get factorPhoneExpired;

  String get factorPhoneDisable;

  String get factorPhoneDisabled;

  String get factorPhoneConfirm;

  String get factorPhoneSeconds;

  String get factorPhoneUseCode;

  String get hardwareKeyCancel;

  String get hardwareKeyLinuxHint;

  String get hardwareKeyLinuxPin;

  String get hardwareKeyLinuxFailed;

  String get factorPhoneSend;

  String get factorPhoneInstructions;

  String get factorPhoneWaiting;

  String get factorEmailSend;

  String get factorEmailCode;

  String get factorEmailSent;

  String get factorEmailRetry;

  String get factorEmailWrong;

  String get factorEmailExisting;

  String get factorPhoneSetupOnMobile;

  String get factorPhoneManage;

  String get feedbackTitle;

  String get feedbackSuggest;

  String get feedbackNew;

  String get feedbackMine;

  String get feedbackUpdate;

  String get feedbackUpload;

  String get feedbackLatest;

  String get feedbackLocal;

  String get feedbackHint;

  String get feedbackSizeExceeded;

  String get feedbackLegacy;

  String get feedbackHost;

  String get feedbackController;

  String get feedbackEmpty;

  String get feedbackManual;

  String get feedbackOpenFailed;

  String get feedbackWeb;

  String get feedbackReadFailed;

  String get superScreen;

  String get superScreenStart;

  String get superScreenAdjust;

  String get superScreenExit;

  String get superScreenHint;

  String get superScreenLocal;

  String get superScreenPreset;

  String get superScreenInvalid;

  String get aBXYFaceSwapActive;

  String get about;

  String get absoluteMouseMode;

  String get accessCode;

  String get accessCodeLabel;

  String get accessDeniedWhileReadingTheTargetFolder;

  String get accessSecurity;

  String get accessibility;

  String get accessibilityPermissionHint;

  String accessibleFoldersHint(Object folders);

  String get accessibleRootHint;

  String get account;

  String accountActionPrompt(Object action);

  String get accountEmail;

  String get accountLinkedElsewhere;

  String get accountLockedHint;

  String get accountRequiredForSession;

  String get accountSecurity;

  String get accountSecurityLock;

  String get accountServiceUnavailable;

  String get actionCancel;

  String get actionConfirm;

  String get actionContinue;

  String get actionDelete;

  String get actionFailedTryAgain;

  String get actionOk;

  String get actionRemove;

  String get actionRetry;

  String get actionSave;

  String get active;

  String get activeLabel;

  String get activityMonitor;

  String get add;

  String get addAndManage;

  String get addApp;

  String get addDisplay;

  String get addFolder;

  String get addMapping;

  String get addPermissionHint;

  String get addQuickLaunchApp;

  String get addRule;

  String get advancedOptions;

  String get afterEachSession;

  String get allComputers;

  String get allow;

  String get allowCaptureSettingsDuringSession;

  String get allowControllerFileTransfers;

  String get allowFileTransfersBetweenMyDevices;

  String get allowKeyboardAndMouseControl;

  String get allowScreenRecording;

  String get macPermissionHelp;

  String get macPermissionRepairHint;

  String get macPermissionInstallHint;

  String get revealCurrentApp;

  String get allowLabel;

  String get allowMapping;

  String get allowMyDevicesToAccessThisFolder;

  String get allowOpenAtLoginInSystemSettings;

  String get allowPortMapping;

  String get allowPrivacyScreen;

  String get allowQuickLaunch;

  String get allowRemoteAssist;

  String get allowRemoteInputControl;

  String get allowRemotePowerControlFromSameAccount;

  String get allowRemoteShellAssistance;

  String get allowViewingOnly;

  String get alternateSignInHint;

  String get appReadyForRemoteControl;

  String get appUpgradeRequired;

  String get appearance;

  String get audio;

  String get audioInput;

  String get audioOn;

  String get audioPermissions;

  String get authenticatingFileChannel;

  String get authorizationExpired;

  String get authorizationTimedOutPleaseTryAgain;

  String get authorizationWasnTCompletedPleaseTryAgain;

  String get authorizeRemoteAccess;

  String get authorizeRemoteAccess1PermissionNeeded;

  String get authorizeRemoteAccess2PermissionsNeeded;

  String get auto;

  String get autoAdjustBitrate;

  String get autoGeneratedOrCustomUsername;

  String get autoLabel;

  String automaticOrByteRange(Object min, Object max);

  String get automationPermissionHint;

  String get av1HardwareUnsupported;

  String get av1Unavailable;

  String get avatar;

  String get avatarChangeCooldown;

  String avatarRetry(Object remaining);

  String get avatarReviewApproved;

  String get avatarReviewRejected;

  String get avatarReviewRejectedBody;

  String get avatarReviewRejectedTitle;

  String get avatarReviewUnavailable;

  String get avatarSizeOrFormatError;

  String get avatarZoom;

  String get back;

  String get beingControlled;

  String get blacklistedByHost;

  String blankUsesDefault(Object defaultValue);

  String get block;

  String get blockController;

  String get blockTheCurrentController;

  String get blocklist;

  String get blocklistIsEmpty;

  String get bossKey;

  String get bossKeyCaptureHint;

  String get bossKeyConflict;

  String get bossKeyInvalid;

  String get bossKeyRegisterFailed;

  String get bossKeyResetDefault;

  String get bossKeyShortcutTitle;

  String get bounceDockIconOnConnection;

  String get browserVerificationHint;

  String get buttonA;

  String get buttonB;

  String get buttonX;

  String get buttonY;

  String get bypassLocalProxy;

  String byteCount(Object count);

  String get canTFindOsmiumInTheList;

  String get canTStartTheMicrophone;

  String get cancel;

  String get cancelLabel;

  String get cannotAccessThisFolderChooseAnotherFolder;

  String get cannotConnectToThisDeviceItself;

  String get cannotEstablishAnEncryptedFileChannel;

  String get cannotReadFolder;

  String get captureEncoding;

  String get captureGamepadInBackground;

  String get captureLocalCursor;

  String get capturePolicy;

  String get captureSecurity;

  String get captureSystemKeys;

  String get change;

  String get changeAvatar;

  String get changeEmail;

  String get changeImage;

  String characterLimit(Object max);

  String get checkForUpdates;

  String get checkRemoteAccessAgain;

  String get checkTheSignInDetailsBeforeConfirming;

  String get checking;

  String get chooseADeviceToUseAsADisplay;

  String get chooseAJpgPngOrBmpImageUp;

  String get chooseAppOrFolder;

  String get chooseFolder;

  String get chooseImage;

  String get chooseSaveLocation;

  String get clear;

  String get clearBinding;

  String get clearRecentConnections;

  String get clientUpdateRequired;

  String get clipboard;

  String get clipboardFileDirection;

  String get clipboardLimitMib;

  String clipboardReadyToPaste(Object name);

  String get clipboardSizeLimit;

  String get clipboardSync;

  String get clipboardSyncCanceled;

  String get clipboardSyncDenied;

  String get clipboardSyncDisabled;

  String get clipboardSyncEnabled;

  String get clipboardSyncFailed;

  String get clipboardSyncHint;

  String get clipboardSyncPaused;

  String get clipboardSyncPending;

  String clipboardSyncStatusLabel(Object prefix);

  String get clipboardSyncedFromHost;

  String get clipboardSyncedToHost;

  String get clipboardTooLargeToPaste;

  String get clipboardTransferFailed;

  String get closeAndDisconnect;

  String get closeRemoteWindowPrompt;

  String get closeTheFileTransferWindowAndTryAgain;

  String get closeTheRemoteWindow;

  String get cloudRelayConnectionTimedOut;

  String get cloudRelayOnly;

  String get code;

  String get codeConfirmation;

  String get commandKeyMapping;

  String get compact;

  String get completeYourAccountSecuritySetup;

  String get confirm;

  String get confirmBeforeClosingARemoteWindow;

  String get confirmPassword;

  String get confirmPasswordLabel;

  String get confirmRecoveryEmail;

  String get confirmSignInOnYourPhone;

  String get confirmUpload;

  String get confirmationTimedOut;

  String get connect;

  String get connectADeviceToAddAMapping;

  String get connectAsDisplay;

  String get connectDevice;

  String get connectToADeviceToEnableMappings;

  String get connected;

  String connectedCount(Object count);

  String get connecting;

  String get connectingLabel;

  String connectingTo(Object device);

  String get connectingToTheCloudRelay;

  String connectionException(Object error);

  String get connectionFailed;

  String get connectionLost;

  String get connectionPromptsOff;

  String get connectionPromptsOn;

  String connectionRejectedReason(Object reason);

  String get ipv6Direct;

  String get ipv6DirectHint;

  String get conservativeNatPunch;

  String get constantFrameRateHint;

  String get contactingTheHost;

  String get continueLabel;

  String get controlling;

  String get controlCenter;

  String get controlPartnerDevice;

  String get controlThisDevice;

  String get controller;

  String controllerAndHost(Object controller, Object host);

  String get controllerBehavior;

  String get controllerHostOnly;

  String get copied;

  String get copyAndPasteBothWays;

  String get copyClose;

  String get copyDeviceId;

  String get copySetupKey;

  String get copyShare;

  String get couldNotChangeThisMacosSetting;

  String get couldNotCheckForUpdates;

  String get couldNotConnectToCloudRelay;

  String get couldNotConnectToTheRemoteDevice;

  String get couldNotGenerateQrCode;

  String get couldNotGetTheTwoStepVerificationKey;

  String get couldNotLoadHistory;

  String get couldNotLoadTheNativeEngine;

  String get couldNotOpenBrowser;

  String get couldNotOpenFileTransfer;

  String get couldNotOpenSessionWindow;

  String get couldNotOpenSystemSettings;

  String get couldNotOpenTheFolderPicker;

  String get couldNotOpenTheLink;

  String get couldNotReadAppVersion;

  String get couldNotReadHostPermissionsTryAgain;

  String get couldNotReadImage;

  String get couldNotReadImageChooseADifferentImage;

  String get couldNotSignOutThisDevice;

  String get couldNotStartLinking;

  String get couldNotStartTheExtendedDisplayStream;

  String get couldnTCreateTheLoginKey;

  String get couldnTFindTheAccount;

  String get couldnTGetTheLoginKey;

  String get couldnTLoadLinkedPlatformAccounts;

  String get couldnTLoadQuickLaunchApps;

  String get couldnTLoadTheAccount;

  String get couldnTLoadTheDeviceList;

  String get couldnTRemoveTheLoginKey;

  String get couldnTRemoveTheRecoveryEmail;

  String get couldnTSend;

  String get couldnTSendTheCode;

  String get couldnTSetThePassword;

  String get couldnTStartLinkingPleaseTryAgain;

  String get couldnTStartTheSignInPleaseTryAgain;

  String get couldnTUnlinkPleaseTryAgain;

  String get couldnTUpdateTheEmail;

  String get couldnTUpdateTheProfile;

  String get couldnTUpdateTheRecoveryEmail;

  String get create;

  String get createAccount;

  String get cropAvatar;

  String get cropAvatarReset;

  String get cropAvatarRotate;

  String get currentEmail;

  String get custom;

  String get customFrameRate;

  String get customResolution;

  String customResolutionLabel(Object width, Object height);

  String get dPadDown;

  String get dPadLeft;

  String get dPadRight;

  String get dPadUp;

  String get dailySessionLimit;

  String get dark;

  String defaultServerName(Object server);

  String get deleteAccount;

  String deleteItemPrompt(Object name);

  String get deny;

  String get destinationExistsOrFolderChanged;

  String get destinationFolderChanged;

  String get detailsMode;

  String get detectedNetworkAdapter;

  String get device;

  String get deviceAnnotationsSaveFailed;

  String get deviceConfirmationTimedOut;

  String get deviceDisplayName;

  String deviceFingerprint(Object fingerprint);

  String get deviceId;

  String get deviceIdConflictPleaseTryAgain;

  String get deviceNameUpdated;

  String get deviceNote;

  String get deviceOperationFailed;

  String get deviceRemoved;

  String get deviceSignedOut;

  String get deviceStatusChangedRefreshAndTryAgain;

  String get deviceTagBlue;

  String get deviceTagColor;

  String get deviceTagGreen;

  String get deviceTagNone;

  String get deviceTagOrange;

  String get deviceTagPurple;

  String get deviceTagRed;

  String get deviceUnavailable;

  String get devices;

  String directAndRelayFailed(Object directError, Object relayError);

  String directConnectionRetry(Object attempt, Object total);

  String get directP2PConnectionFailed;

  String get directVideoUdpPacketSize;

  String get directoryListingExpired;

  String get disablePrivacyScreen;

  String get disabled;

  String get disconnect;

  String get disconnectAndBlockHint;

  String get disconnectDisplay;

  String get disconnectLabel;

  String get disconnectRemoteControl;

  String get displayAlreadyConnected;

  String displayAlreadyConnectedLabel(Object device);

  String get displayDeviceBusy;

  String get displayInvitationDeclined;

  String displayInviteAccepted(Object device);

  String displayInviteFailed(Object error);

  String displayInviteSent(Object device);

  String get displayMenu;

  String get displayName;

  String get displayNameChangeCooldown;

  String displayNameRetry(Object remaining);

  String get displaySettings;

  String get download;

  String get downloadComplete;

  String get downloadIncompleteOrFileAlreadyExists;

  String get dragToRepositionScrollOrSlideToZoom;

  String get drives;

  String get duplicateFilename;

  String durationHours(Object hours);

  String durationHoursMinutes(Object hours, Object minutes);

  String durationMinutes(Object minutes);

  String durationMinutesSeconds(Object minutes, Object seconds);

  String durationSeconds(Object seconds);

  String get edit;

  String get editDeviceAnnotations;

  String get editMapping;

  String get editMappingText;

  String get editText;

  String get email;

  String get emailAddress;

  String get emailAddressDoesNotMatch;

  String emailChangeCooldown(Object remaining);

  String get emailChangeLimit;

  String get emailNotLinked;

  String get emailVerificationCode;

  String get emailCodeSpamHint;

  String get enable2Fa;

  String get enableClipboardFilePastingByDefault;

  String get enableFixedSecurityCode;

  String enableGamepadMapping(Object mapping);

  String get enableInput;

  String get enableMicrophoneMayPlayOnHost;

  String get enablePrivacyScreen;

  String get enableSharedClipboardByDefault;

  String get enableTargetFileTransfer;

  String get enableWindowsFileTransfer;

  String get encoderMode;

  String get encodingScaleHint;

  String get encodingSizeHint;

  String get encryptedTransport;

  String get encryptionScopeHint;

  String get engineIsnTReady;

  String get enter065535;

  String get enter6DigitCode;

  String get enterAFolderOrApplicationPathExeApp;

  String get enterANameAValidHostAndPorts;

  String get enterAValidEmailAddress;

  String get enterAnAbsoluteLocalFolderPath;

  String get enterAnotherDeviceS9DigitId;

  String get enterAtLeast8Characters;

  String get enterDeviceId;

  String get enterEmailAddress;

  String enterFpsRange(Object min, Object max);

  String get enterLoginKeyStartingWithOsmk;

  String get enterPassword;

  String enterRangeFromOne(Object max);

  String get enterRecoveryEmail;

  String get enterText;

  String get enterTextLabel;

  String get enterThe6DigitEmailCode;

  String get enterTheCodeFromYourAuthenticator;

  String get enterYourLoginKey;

  String get escReleasesTheMouse;

  String get establishingADirectConnection;

  String get exitFullscreen;

  String get exitPrivacyModeShortcut;

  String get extendThisScreen;

  String get extendedDisplay;

  String get extendedDisplayChange;

  String get extendedDisplaySameAccount;

  String get externalQr;

  String get failedToInitializeTheTransport;

  String get failedToInitializeTheVideoCanvas;

  String get failedToStartTheDecoder;

  String get fileAccess;

  String get fileAccessRevoked;

  String get fileAlreadyExistsChooseAnotherLocalFolder;

  String get fileChangedBeforeTransfer;

  String get fileChannelConnected;

  String get fileChannelDisconnected;

  String get fileDirectConnectionFailed;

  String get fileOperationTimedOut;

  String get fileProviderSettingsHint;

  String get fileReadyToPaste;

  String get fileSaveConflict;

  String get fileTooLarge;

  String get fileTransfer;

  String get fileTransferComplete;

  String get fileTransferDisconnected;

  String get fileTransferFailed;

  String fileTransferTitle(Object device);

  String get fixedCodeLengthHint;

  String get fixedFrameRate;

  String get fixedSecurityCode;

  String get fixedSecurityCodeLabel;

  String get folderPath;

  String get folderUnavailable;

  String get frameRateLimit;

  String get fullControl;

  String get fullscreen;

  String get fullscreenLabel;

  String gamepadBindingAssigned(Object button, Object target);

  String gamepadBindingCleared(Object button);

  String gamepadListening(Object button);

  String get gamepadMapper;

  String get gamepadTestHint;

  String get general;

  String get generate;

  String get generatedMapping;

  String get grantAccess;

  String get grantFileAccess;

  String get grantMicrophoneAccess;

  String get granted;

  String get guide;

  String get hardwareEncoderUnavailable;

  String get hardwareEncoding;

  String get hdrStreaming;

  String get hdrStreamingHint;

  String get hideCode;

  String get hidePerformanceStats;

  String get holdStartForGamepadMouse;

  String hostCodecUnsupported(Object codec);

  String get hostControllerOnly;

  String get hostDirectVideoUdpPacketSize;

  String hostEncoderInitFailed(Object codec);

  String get hostEncoderStopped;

  String hostEncoderUnavailable(Object codec);

  String get hostEncryptionMismatch;

  String get hostEndedTheSession;

  String get hostEngineUnavailable;

  String get hostPermissionsExpired;

  String get hostScreenCaptureInitializationFailed;

  String get hostTimedOut;

  String get hostTransferPermissionHint;

  String get hostVideoEncoderInitializationFailed;

  String get hostVirtualAudioDriverIsUnavailable;

  String get hostingRequiresMacos123OrLater;

  String get imagesMustBe20MbOrSmaller;

  String get inProgress;

  String get inReview;

  String get inUse;

  String get incoming;

  String get incomingConnectionAlerts;

  String incomingConnectionPrompt(
    Object device,
    Object deviceId,
    Object action,
    Object ip,
  );

  String get incomingRemoteControlRequest;

  String get incompatibleRemoteVersions;

  String get incorrect2FaCodePleaseTryAgain;

  String get incorrectAccessCode;

  String get incorrectCode;

  String get incorrectEmailOrPassword;

  String get inputControlNotAllowed;

  String get interfaceLanguage;

  String get invalidAccessCode;

  String get invalidAuthorizationSession;

  String get invalidDeviceId;

  String get invalidOrRevokedLoginKey;

  String get invalidQrSession;

  String get invalidResumeRequest;

  String get invalidServerAddress;

  String get invalidSessionOrAccessDenied;

  String get invalidSignInQrCode;

  String invertedAxis(Object axis);

  String get inviting;

  String itemCount(Object count);

  String get keyGenerationFailed;

  String get keyNegotiationFailed;

  String get keyboardAndMouse;

  String get keyboardMousePermissionHint;

  String get lanAddress;

  String get lanAllow;

  String get lanAllowControl;

  String get lanAuthorized;

  String get lanBusy;

  String get lanPairingRateLimited;

  String get lanInvalidPairingCode;

  String get lanConnected;

  String get lanConnecting;

  String get lanControlHint;

  String get lanDenied;

  String get lanDirectHint;

  String get lanDisconnected;

  String get lanEnableHostFirst;

  String get lanForgetHint;

  String get lanFull;

  String get lanHostOnly;

  String get lanShowPairingQr;

  String get lanHidePairingQr;

  String get lanPairingQrHint;

  String get lanPairingQrNoNetwork;

  String get lanIdentityMismatch;

  String get lanIncoming;

  String get lanIncomingHint;

  String get lanInvalidAddress;

  String get lanMedia;

  String get lanNearbyAndPaired;

  String get lanNoPeers;

  String get lanNotPaired;

  String get lanPair;

  String get lanPairClosed;

  String get lanPort;

  String get lanProbe;

  String get lanReject;

  String get lanRevoke;

  String get lanRevoked;

  String get lanSaved;

  String get lanScanning;

  String get lanSearch;

  String get lanSearchFailed;

  String get lanStorage;

  String get lanSuccess;

  String get lanTimeout;

  String get lanUnavailable;

  String get lanVerify;

  String get lanVerifyHint;

  String get lanVerifying;

  String get lanWaiting;

  String get languageName;

  String get languageSystem;

  String largeFolderLimit(Object count);

  String get lastActiveTime;

  String get lastLoginIp;

  String get launchAtStartup;

  String get launchAtStartupDescription;

  String get launchExitedEarly;

  String get launchLocally;

  String get launchRemoteControl;

  String get launchTargetNotFound;

  String get launchVerifying;

  String get launchWaitingForWindow;

  String get launchWindowTimeout;

  String launchingApp(Object app);

  String get layoutExchangeMore;

  String get layoutExchangePrevious;

  String get layoutIconRejectedBody;

  String get layoutIconRejectedTitle;

  String get layoutShareMessageTitle;

  String get layoutShareSender;

  String get leftBumperLb;

  String get leftStickClickL3;

  String get leftStickXAxis;

  String get leftStickYAxis;

  String get leftTriggerLt;

  String get light;

  String get limitFrameRateAndBitrate;

  String get link;

  String get linkEmail;

  String get linkEmailAndPasswordHint;

  String get linked;

  String get linkedAccountsLoadFailed;

  String get linkingIncomplete;

  String linuxDecoderResolutionLimit(Object width, Object height);

  String get linuxDisplayRequirements;

  String loadMoreCount(Object count);

  String get loadingApps;

  String get loadingLinkedAccounts;

  String get local;

  String localDeviceLabel(Object device);

  String get localListenerClosed;

  String get localListenerFailed;

  String get localNetworkDevices;

  String get localPort;

  String get localPortListenFailed;

  String get lock;

  String get lockAccount;

  String get lockAppWindowWhileControlled;

  String get lockLabel;

  String get lockMouse;

  String get lockOnDisconnectHint;

  String get lockScreenAfterAnIncomingStreamEnds;

  String get locked;

  String get loggedInDevices;

  String get loginHistoryPastYear;

  String get loginKey;

  String get loginPassword;

  String get loginPasswordAlreadySet;

  String get manageBlacklist;

  String get manageKeys;

  String get manualOnly;

  String get mappingPairHint;

  String get maximumCaptureFrameRate;

  String get maximumCaptureResolution;

  String get maximumLimitOf10LoginKeysReached;

  String get maximumQuickLaunchAppLimitReached100Apps;

  String get maximumVideoBitrate;

  String get menuStart;

  String get messageCenter;

  String get messageCenterDelete;

  String get messageCenterDeleteBody;

  String get messageCenterDeleteFailed;

  String get messageCenterDeleteSignIn;

  String get messageCenterDeleteTitle;

  String get messageCenterEmpty;

  String get messageCenterLoadFailed;

  String get messageCenterMarkAllRead;

  String get messageCenterMore;

  String get messageNoEmail;

  String get microphone;

  String get microphonePassthrough;

  String get min4Characters;

  String get missingLoginCredentials;

  String get missingSignInCredentialsPleaseTryAgain;

  String get more;

  String get mouseInput;

  String get multiControllerSupport;

  String get muteHostFailed;

  String get muteHostSpeakers;

  String get muteHostSpeakersOnConnection;

  String get muteWhenUnfocused;

  String get muted;

  String get mutedLabel;

  String get myDevice;

  String get myDevices;

  String get name;

  String get navigationBack;

  String get network;

  String get networkOsd;

  String get networkOsdLarge;

  String get networkOsdMedium;

  String get networkOsdSize;

  String get networkOsdSmall;

  String osdSignalProtocol(String protocol);

  String osdRelayProtocol(String protocol);

  String get networkOsdTitle;

  String osdLossPercent(Object percent);

  String get osdPositionLocked;

  String get osdPositionReset;

  String get performanceOverlay;

  String get networkAdapterWakeEnvironment;

  String networkException(Object error);

  String get networkInterrupted;

  String get networkReconnecting;

  String get newLoginKey;

  String get newPassword;

  String get newPasswordLabel;

  String newVersionAvailable(Object version);

  String get noAccountFoundForThisEmailAddress;

  String get noAppsAddedYet;

  String get noControllerDetected;

  String get noDisplaysAvailable;

  String get noDownloadLinkAvailable;

  String get noFoldersAvailable;

  String get noLoginKeys;

  String get noLoginRecordsInThePastYear;

  String get noRecentConnections;

  String get noRecoveryEmailSet;

  String get noRemoteControlRecordsInThePastYear;

  String get noVideoReceived;

  String get notConnectedToSignalingYetTryAgainShortly;

  String get notGranted;

  String get notLinked;

  String get notSet;

  String get notSignedIn;

  String get notSignedInLabel;

  String noteCharacterLimit(Object max);

  String get off;

  String get offLabel;

  String get offline;

  String get onStartupAndAfterSessions;

  String get onTheMacHostChooseAFolderUnder;

  String get online;

  String get onlyRegularFilesCanBeUploaded;

  String get open;

  String get openLabel;

  String get openRemoteAssist;

  String get openSystemSettings;

  String get openVerificationPage;

  String get operatingSystem;

  String get operationFailed;

  String get option0ForAuto;

  String get option2FaSessionExpiredPleaseSignInAgain;

  String get option6DigitCode;

  String get option6DigitVerificationCode;

  String get orContinueWith;

  String get outgoing;

  String get p2PDirect;

  String get parentFolder;

  String get partialFileExpired;

  String get partnerDeviceId;

  String get password;

  String get passwordLabel;

  String get passwordMatchesAccount;

  String get passwordMustBeBetween8And128Characters;

  String passwordResetCooldown(Object remaining);

  String get passwordResetFailed;

  String get passwordResetLimit;

  String get passwordResetSuccess;

  String get passwordsDoNotMatch;

  String get passwordsDoNotMatchLabel;

  String get pasteFilesInFinder;

  String get peerResponseTimeout;

  String get permanentlyDeleteAccount;

  String get physicalKeyboardShortcutsEnabled;

  String get pickExecutable;

  String get playHostAudio;

  String get playMicrophoneAudioOnHost;

  String get pleaseEnterAValidEmailAddress;

  String get pleaseEnterAValidUsername;

  String get pleaseEnterThe6DigitAuthenticatorCode;

  String get pleaseLinkAnEmailAddressFirst;

  String portAccessPrompt(Object device, Object target);

  String get portEnabled;

  String get portMapping;

  String get portMappingRequirements;

  String get portMappingUnavailable;

  String get portMappingUnsupported;

  String get portPending;

  String get portRuleAlreadyExists;

  String get powerCommandRateLimit;

  String get powerRestart;

  String get powerTargetOffline;

  String get preferredDisplay;

  String get preparingFileTransfer;

  String get preparingRemoteConnection;

  String get preventSleepWhileStreaming;

  String nativeDisplayResolution(
    Object width,
    Object height,
    Object refreshRate,
  );

  String get primary;

  String get primaryDisplay;

  String get privacyScreen;

  String get privacyScreenWallpaper;

  String get probingForADirectConnection;

  String get profileSecurity;

  String get profileUpdated;

  String get qr;

  String get qrCodeExpired;

  String get qrCodeExpiredLabel;

  String get qrCodeSignIn;

  String get qrCodeSignatureCheckFailed;

  String get qrSignInFailedRefreshTheCode;

  String get qrSignInHint;

  String get qrSignInLocked;

  String get quality;

  String get quickLaunch;

  String get quickLaunchFailed;

  String get quickLaunchIsDisabledOnTheTargetComputer;

  String get quickLaunchNoDevices;

  String get quickLaunchSignIn;

  String get reEnterPassword;

  String get received;

  String receivedFilesCount(Object count);

  String get receiverFailedToSaveFile;

  String get recentConnections;

  String recommendedBitrate(Object mbps);

  String reconnectCooldown(Object seconds);

  String get reconnectDevice;

  String get recoveryEmail;

  String get recoveryEmailChangeLimit;

  String get recoveryEmailCode;

  String get recoveryEmailMustDifferFromPrimaryEmail;

  String recoveryEmailRetry(Object remaining);

  String get reduceProbeTrafficHint;

  String get refresh;

  String get refreshCode;

  String get refreshDevicesAfterFailure;

  String get refreshFolder;

  String get refreshLabel;

  String get refreshRemoteFolderHint;

  String get refreshingSignInState;

  String get registerSignIn;

  String get relay;

  String relayQueuePosition(Object position, Object total);

  String get releaseMouse;

  String get rememberRemoteAccessPermission;

  String get remoteAccessUnavailableCheckAgain;

  String get remoteAssist;

  String get remoteClipboardUnchanged;

  String remoteCommandSent(Object command);

  String get remoteControl;

  String get remoteControlBlacklist;

  String get remoteControlDisabled;

  String get remoteDevice;

  String get remoteDirectoryMissing;

  String get remoteFileLimitReached;

  String get remoteHistoryPastYear;

  String remotePermissionsRequired(Object count, Object permissions);

  String get remotePower;

  String get remotePowerActionFailed;

  String get remotePowerCanTBeAppliedToThisDevice;

  String get remotePowerDisabled;

  String remotePowerFailure(Object reason);

  String get remotePowerLocked;

  String get remotePowerSameAccount;

  String get remotePowerSignIn;

  String get remotePowerUnsupported;

  String get remoteUpdate;

  String get remoteUpdateBusy;

  String get remoteUpdateCurrent;

  String get remoteUpdateFailed;

  String remoteUpdatePrompt(Object device);

  String get remoteUpdateStarted;

  String get remoteUpdateUnavailable;

  String get remoteUpdateUnconfirmed;

  String get remoteUser;

  String get remoteWakeNotes;

  String get removalFailed;

  String get remove2Fa;

  String get removeDevice;

  String get removeFromBlocklist;

  String removeItemPrompt(Object name);

  String get removeQuickLaunchApp;

  String removeQuickLaunchPrompt(Object app);

  String get removeRecoveryEmail;

  String get rename;

  String get renameDevice;

  String get renameFailed;

  String requestFailure(Object reason);

  String get requestingCloudRelay;

  String get resend;

  String get resetPassword;

  String get resetPasswordLabel;

  String get resetToBlack;

  String get resetToStandardControllerLayout;

  String get resolution;

  String get resolutionLimitHint;

  String get restart;

  String restartCommandSent(Object device, Object seconds);

  String get restore;

  String get restoreAccessibilityHint;

  String get restoreDefaults;

  String get restoreHostSpeakers;

  String get restoreTheDefaultLayout;

  String resumeConnectionTo(Object target);

  String get resumeEnterCode;

  String get resumeTransferFailed;

  String get reuseHostPermissions;

  String get reverseControlPrompt;

  String get reverseScrollDirection;

  String get revoke;

  String get revokeLoginKey;

  String get rightBumperRb;

  String get rightStickClickR3;

  String get rightStickXAxis;

  String get rightStickYAxis;

  String get rightTriggerRt;

  String get sameAccount;

  String get sameAccountControlOnly;

  String get saveLoginKey;

  String get scanWithOsmiumMobileApp;

  String get scannedCompleteVerificationOnPhone;

  String get screenCaptureTimedOut;

  String get screenLockFailed;

  String get screenLocked;

  String get screenRecording;

  String get screenRecordingPermissionHint;

  String get screenRecordingSettingsHint;

  String get screenSharing;

  String get screenSharingCancelled;

  String get screenSharingFailed;

  String get screenSharingStopped;

  String screenSharingWith(Object controller);

  String get secureAccountHint;

  String get securityCheckCancelled;

  String get securityVerification;

  String get selectPc;

  String get sendClipboard;

  String get sendCodeAndContinue;

  String get sendFile;

  String get sendInvite;

  String get sent;

  String get sentToRemoteClipboard;

  String get serverUnreachableTitle;

  String get serviceTemporarilyUnavailable;

  String get sessionAccount;

  String get sessionActionsPaused;

  String sessionConnected(Object device);

  String get sessionEncryptionMismatch;

  String get sessionEnded;

  String get sessionExpiredPleaseSignInAgain;

  String get sessionExpiredPleaseTryAgain;

  String get sessionLoadFailed;

  String get sessionNoLongerActive;

  String get sessionResponseTimeout;

  String get sessionStartUnavailable;

  String get sessionWindowAlreadyOpen;

  String get setEmail;

  String get setPassword;

  String get setRecoveryEmail;

  String get setUpTwoStepVerification;

  String get settings;

  String shareDeviceCredentials(Object deviceId, Object accessCode);

  String get sharedFoldersHint;

  String sharedLayoutDescription(Object layout);

  String get sharingThisPc;

  String get showCode;

  String get showMenuBarIcon;

  String get showNotificationOnConnection;

  String get showPerformanceHudByDefault;

  String get showPerformanceStats;

  String get showSameAccountDevicesInSidebar;

  String showSidebarItem(Object item);

  String get showThisDeviceInSidebar;

  String get shutDown;

  String get shutDownLabel;

  String shutdownCommandSent(Object device, Object seconds);

  String get sidebar;

  String get signIn;

  String get signInCancelled;

  String get signInFailed;

  String get signInLabel;

  String get signInMethodAlreadyLinked;

  String get signInMethodUnavailable;

  String get signInNow;

  String get signInRequired;

  String get signInToInitiateRemoteControl;

  String get signInToTheSameAccountToEnable;

  String get signInToTheSameAccountToUse;

  String get signInToUseWirelessDisplays;

  String get signInToYourOsmiumAccountFirst;

  String get signInWasNotCompletedPleaseTryAgain;

  String get signInWithLoginKey;

  String get signInWithTheSameAccountOnMobile;

  String get signOut;

  String get signOutLabel;

  String get signOutOfThisAccount;

  String signOutPrompt(Object account);

  String get signalingDisconnectedPleaseTryAgain;

  String get signalingIsnTAvailableTryAgainShortly;

  String get signalingServer;

  String get signalingServerDisconnected;

  String get signalingUnavailable;

  String get signalingUnavailableTryAgain;

  String get signedInAccountDevices;

  String get signingIn;

  String get softwareEncoding;

  String get softwareUpdate;

  String get sourceFileChanged;

  String get sourceFileChangedRefreshAndTryAgain;

  String get standaloneFileTransfer;

  String get standaloneTransfersRequireTheSameAccount;

  String get standardMode;

  String startFolder(Object path);

  String get startRemoteAssist;

  String get startRemoteControl;

  String get startViewing;

  String get startingHardwareLowLatencyDecoding;

  String get startingVideoDecoder;

  String stepProgress(Object current, Object total);

  String get streamAuthenticationFailed;

  String streamStats(Object lossPercent, Object decodeMillis);

  String get streamSystemAudio;

  String get streamWindowMode;

  String get stunPort;

  String get swapABAndXYFaceButtons;

  String get smartMouseMode;

  String get swapMouseButtons;

  String switchingDisplay(Object display);

  String get syncThisClipboard;

  String get syncingClipboard;

  String get systemScreenPickerHint;

  String get systemService;

  String get systemServiceActionFailed;

  String get systemServiceActive;

  String get systemServiceCredentialHint;

  String get systemServiceDescription;

  String get systemServiceInactive;

  String get systemServiceInstall;

  String get systemServiceInstalledToast;

  String get systemServiceMoveToApplications;

  String get systemServiceNeedsRepair;

  String get systemServiceNeedsRepairHint;

  String get systemServiceReinstall;

  String get systemServiceRepair;

  String get systemServiceUninstall;

  String get systemServiceUninstallMessage;

  String get systemServiceUninstallTitle;

  String get systemServiceUninstalledToast;

  String get systemSettings;

  String get targetAddress;

  String get targetAlreadyControlled;

  String get targetComputerDoesNotBelongToYourAccount;

  String get targetComputerIsCurrentlyOffline;

  String get targetConnectionTimeout;

  String get targetDeviceHasDisabledRemoteControl;

  String get targetOffline;

  String get targetPort;

  String get targetSessionBusy;

  String get taskManager;

  String get temporaryCode;

  String get temporaryCodeRefreshPolicy;

  String terminalAccessPrompt(Object device);

  String get theAccountIsLockedUnlockItFirst;

  String get theCodeExpiredRequestANewOne;

  String get theDeviceDidNotAcceptTheFileChannel;

  String get theDeviceIsBusyWithAnotherFile;

  String get theHostDeclinedTheConnection;

  String get theHostRefusedTheTransfer;

  String get theMailServerTimedOutTryAgainLater;

  String get theOtherSideDeclinedThisConnection;

  String get theQrCodeChangedPleaseScanAgain;

  String get theRemoteDeviceDeclinedThisMapping;

  String get theTargetDeviceDidNotAuthorizeThisAction;

  String get theTargetDeviceIsCurrentlyOffline;

  String get themeColorReset;

  String get thirdPartySignInAccounts;

  String get thirdPartySignInIsTemporarilyUnavailable;

  String get thisActionCannotBeUndone;

  String get thisAppIsLocatedOnTheCurrentComputer;

  String get thisDevice;

  String get thisDeviceCannotHandleTheFilePath;

  String thisDeviceDetails(Object name, Object deviceId);

  String get thisDeviceDoesNotSupportWirelessDisplays;

  String get thisDeviceHasNoMappings;

  String thisDeviceLabel(Object device);

  String get thisEmailAddressIsAlreadyRegistered;

  String get thisEmailIsAlreadyInUse;

  String get thisPcRemotePower;

  String get thisServerDoesnTAcceptSignUpsYet;

  String get thisServerHasnTConfiguredEmailDeliveryYet;

  String get thisSignInRequestWasCancelled;

  String timeoutCountdown(Object seconds);

  String get todaysRegistrationLimitHasBeenReached;

  String get toggleConfirmationPrompt;

  String get tooManyAttemptsTryAgainLater;

  String get tooManyIncorrectAttemptsTryAgainLater;

  String get tooManyIncorrectCodesRequestANewOne;

  String get tooManyItemsInFolder;

  String get tooManyRequestsPleaseTryAgainShortly;

  String get tools;

  String get transferFailed;

  String get transferTimedOut;

  String get transferringClipboardFiles;

  String get turnOffEndToEndEncryption;

  String get turnOffMicrophone;

  String get turnOffTwoStepVerification;

  String get twoFactorAuthentication2Fa;

  String get unableToOpenTheDownloadLink;

  String get unexpectedVerificationDomain;

  String get unknown;

  String get unknownLocation;

  String get unlink;

  String unlinkAccountPrompt(Object provider);

  String get unlock;

  String get unlockAccount;

  String get unlockUltraBitrate;

  String get unmute;

  String get unsafeDestinationVolume;

  String get unsafeFileDestination;

  String get unsupportedEncoderConfig;

  String get unsupportedSignInMethod;

  String get up;

  String get upToDate;

  String get update;

  String get upload;

  String get uploadComplete;

  String get uploadIncomplete;

  String get useAsExtendedDisplay;

  String get useEvenDimensionsSuchAs19201080;

  String get username;

  String get verification;

  String verificationCodeSentTo(Object email);

  String get verificationEmailFailed;

  String get mailRejected;

  String get errorCodeReference;

  String get errorCodeReferenceOpen;

  String get errorCodeReferenceUnavailable;

  String get verificationExpired;

  String get verificationExpiredPleaseTryAgain;

  String get verificationFailed;

  String get verificationLabel;

  String get verificationRateLimit;

  String get verifySignIn;

  String get verifyingTheSecurityKey;

  String get version;

  String get video;

  String get videoBitrate;

  String get videoChangesHint;

  String get videoCodec;

  String get viewBack;

  String get viewOnly;

  String get viewOnlyLabel;

  String get viewOnlyMode;

  String get viewOnlyReconnectForInput;

  String get viewRequest;

  String get viewThisScreen;

  String get virtualAudioAttachFailed;

  String get virtualDisplayCreationFailed;

  String virtualDisplayDetails(
    Object width,
    Object height,
    Object refreshRate,
    Object index,
    Object suffix,
  );

  String get virtualDisplayRequirements;

  String get virtualDisplaysRequireMacos123OrLater;

  String get visualControllerMapperLiveTester;

  String waitSeconds(Object seconds);

  String get waitingForBrowserAuthorization;

  String get waitingForRelayPeer;

  String get waitingForSystemPermission;

  String get waitingForTheOtherDeviceToPaste;

  String wakeAlreadyOnline(Object device);

  String get wakeOnLanRequirements;

  String get wakeUpWol;

  String wakeViaLan(Object device);

  String wakeViaPeers(Object device, Object count);

  String get waylandPortalHint;

  String get dismissForSession;

  String get showNetworkQualityWarnings;

  String get weakNetworkNotice;

  String get wechat;

  String get wechatLabel;

  String get window;

  String windowsFrameRateLimit(Object requested, Object limit);

  String get wirelessDisplayEligibility;

  String get wirelessDisplayInvitation;

  String wirelessDisplayInvite(Object device, Object deviceId);

  String wirelessDisplayLimit(Object limit);

  String get wirelessDisplayLimitHint;

  String get wirelessExtendedDisplayConnected;

  String get wirelessExtendedDisplays;

  String get working;

  String get youAcceptedThisLayout;

  String get youCanTStartARemoteSessionOnThisDevice;

  String get yourSignInCredentialsExpired;

  String get hostDisplaySettings;

  String get hostDisplayScale;

  String get hostDisplayRefreshRate;

  String get hostDisplayOrientation;

  String get hostDisplayHdr;

  String get hostDisplayUpdated;

  String get hostDisplayFailed;

  String get rotateDefault;

  String get rotateClockwise;

  String get rotateHalfTurn;

  String get rotateCounterclockwise;

  String get sessionVirtualDisplay;

  String get createVirtualDisplay;

  String get configureVirtualDisplay;

  String get removeVirtualDisplay;

  String get virtualDisplayWidth;

  String get virtualDisplayHeight;

  String get virtualDisplayRefresh;

  String get virtualDisplayLimits;

  String get virtualDisplayAdjustHint;

  String get virtualDisplayInvalidMode;

  String get virtualDisplayDriverRequired;

  String get virtualDisplayApplying;

  String get virtualDisplayRemoving;

  String virtualDisplayReady(Object width, Object height, Object refreshRate);

  String get virtualDisplayRemoved;

  String get virtualDisplayFailed;

  String get virtualDisplayStreamFailed;

  String get virtualDisplayRestricted;

  String get virtualDisplayTimedOut;

  String get mainBackground;

  String get chooseBackground;

  String get changeBackground;

  String get backgroundFile;

  String get backgroundUrl;

  String get backgroundUrlHint;

  String get backgroundRemove;

  String get backgroundError;

  String get backgroundDeleteError;

  String get backgroundAccent;

  String get backgroundAccentNeutral;

  String get accentColor;

  String get accentReset;

  String get accentPresets;

  String get accentHex;

  String get shellAssistance;

  String shellWindowTitle(Object device);

  String get shellWaitingForApproval;

  String shellConnected(Object device);

  String get shellDisconnected;

  String get shellConnectionFailed;

  String get shellTerminalLabel;

  String get shellErrorSessionEnded;

  String get shellErrorUnavailable;

  String get shellErrorDenied;

  String get shellErrorBusy;

  String get shellErrorApprovalTimeout;

  String get shellCredentials;

  String get shellManageCredentials;

  String get shellDeleteSelectedCredential;

  String get shellSelectedCredentialDeleted;

  String get shellCredentialDeleteFailed;

  String get shellCloudCredential;

  String get shellLocalCredential;

  String get shellCloudLoadFailed;

  String get shellNoCredentials;

  String get actionClose;

  String get layoutsTitle;

  String get layoutsManage;

  String get layoutsMy;

  String get layoutsInbox;

  String get layoutsMarket;

  String get layoutsMine;

  String get layoutsGame;

  String get layoutsAllGames;

  String get layoutsSearch;

  String get layoutsSearchButton;

  String get layoutsName;

  String get layoutsSelectButton;

  String layoutsButtonChoice(Object index, Object label);

  String get layoutsButtonName;

  String get layoutsButtonNameInvalid;

  String get layoutsButtonTextRejected;

  String get layoutsBack;

  String get layoutsDelete;

  String get layoutsDeletePrompt;

  String get layoutsPublished;

  String get layoutsRejected;

  String get layoutsIconPending;

  String get layoutsIconUnavailable;

  String get layoutsIconUpdateRejected;

  String get layoutsDeleteListing;

  String get layoutsDeleteListingPrompt;

  String get layoutsListingDeleted;

  String get layoutsAccept;

  String get layoutsAcceptPrompt;

  String get layoutsAdd;

  String get layoutsImported;

  String get layoutsEmpty;

  String get layoutsConflict;

  String layoutsIdentifier(Object id);

  String layoutsEngagement(Object game, Object uses, Object shares);

  String zeroOrRange(Object min, Object max);

  String get lockPinMenu;

  String get lockPinTitle;

  String get lockPinPausedHint;

  String get lockPinSavedHint;

  String get lockPinEmptyHint;

  String get lockPinPlaceholder;

  String get lockPinInvalid;

  String get lockPinRemoved;

  String get lockPinSaved;

  String get lockPinKeychainError;

  String get lockPinOpenInputFailed;

  String get lockPinAutofillFailed;

  String get lockPinAutofillPausedNotice;

  String get lockPinStateUpdateFailed;

  String get yuv444FallbackSuffix;

  String get yuv444FallbackToast;

  String get yuv444Hint;

  String get outputVolume;

  String nativeResolutionOption(Object width, Object height);

  String nativeFpsOption(Object fps);

  String confirmTargetAction(Object action, Object target);

  String get listSeparator;

  String get loginLinkConfirm;

  String get uiQrExternal;

  String uiQrLocation(String location);

  String uiQrDevice(String id);

  String get uiTrayShow;

  String get uiTrayQuit;

  String get uiShareFolder;

  String get uiFolderAllow;

  String get uiRemoteJoined;

  String uiRemoteFrom(String peer);

  String get uiPasteChoose;

  String get uiPasteHere;

  String get uiPasteCancel;

  String get uiTextureFailure;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'pt',
    'ru',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  switch (locale.languageCode) {
    case 'es':
      {
        switch (locale.countryCode) {
          case 'MX':
            return AppLocalizationsEsMx();
        }
        break;
      }
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'HK':
            return AppLocalizationsZhHk();
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
