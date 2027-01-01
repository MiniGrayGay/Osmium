import 'app_localizations.dart';

class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get serverPlanCert => 'सर्टिफ़िकेट भरोसेमंद नहीं है';

  @override
  String get serverPlanHostMismatch => 'सर्टिफ़िकेट का डोमेन मेल नहीं खाता';

  @override
  String get serverPlanCertHelp =>
      'सर्वर का सर्टिफ़िकेट सत्यापित नहीं हुआ (कोड -5)। कैंपस, दफ़्तर या सार्वजनिक वाई-फ़ाई पर सर्टिफ़िकेट बदला गया हो सकता है। नेटवर्क में साइन इन करें, सिस्टम का समय और प्रॉक्सी सेटिंग जाँचें या भरोसेमंद नेटवर्क चुनें।';

  @override
  String get serverPlanMismatchHelp =>
      'सर्वर का सर्टिफ़िकेट डोमेन से मेल नहीं खाता (कोड -5)। कैंपस जैसे नेटवर्क का साइन इन पेज बीच में आ सकता है। नेटवर्क में साइन इन करें, DNS और प्रॉक्सी सेटिंग जाँचें या भरोसेमंद नेटवर्क चुनें।';

  @override
  String get serverPlanPortalHelp =>
      'सिस्टम की नेटवर्क सेटिंग में इस नेटवर्क पर साइन इन करके फिर कोशिश करें।';

  @override
  String get serverPlanNetworkHelp =>
      'सर्वर से कनेक्ट नहीं हुआ। फिर कोशिश करें या रूट बदलें।';

  @override
  String get serverPlanTryAgain => 'फिर से कोशिश करें';

  @override
  String get serverPlanRestricted => 'इस नेटवर्क पर पाबंदियाँ हो सकती हैं';

  @override
  String get serverPlanRestrictedBody =>
      'इस नेटवर्क पर अंतरराष्ट्रीय ऐक्सेलरेशन शायद उपलब्ध न हो। नेटवर्क में साइन इन करें या नेटवर्क एडमिन से संपर्क करें।';

  @override
  String get serverPlanUnsafe =>
      'कनेक्शन की सुरक्षा की पुष्टि नहीं हुई। सिस्टम का समय और सर्टिफ़िकेट सेटिंग जाँचें या भरोसेमंद नेटवर्क चुनें।';

  @override
  String get serverPlanVerify => 'सर्वर के जवाब की पुष्टि नहीं हुई';

  @override
  String get serverPlanRegionMismatch =>
      'IPv4 और IPv6 के इंटरनेट निकास अलग-अलग क्षेत्रों में हैं।';

  @override
  String get serverPlanLimited => 'प्रतिबंधित नेटवर्क मोड';

  @override
  String get serverPlanRules => 'सीधे कनेक्शन का डोमेन कॉपी करें';

  @override
  String get serverPlanClosed => 'बंद करें';

  @override
  String get serverPlanUnknownDelay => 'डेटा नहीं है';

  @override
  String get networkTestOpen => 'जाँच शुरू करें';

  @override
  String get networkTestTesting => 'नेटवर्क की जाँच हो रही है';

  @override
  String get networkTestComplete => 'जाँच पूरी हुई';

  @override
  String get networkTestRelaysRunning => 'रिले नोड की जाँच हो रही है';

  @override
  String get networkTestChecks => 'जाँच के आइटम';

  @override
  String get networkTestRetry => 'फिर से जाँचें';

  @override
  String get networkTestCopy => 'लॉग कॉपी करें';

  @override
  String get networkTestCopied => 'कॉपी हो गया';

  @override
  String get networkTestCopyFailed => 'कॉपी नहीं हुआ। लॉग चुनकर खुद कॉपी करें।';

  @override
  String get networkTestExpandAll => 'सभी फैलाएँ';

  @override
  String get networkTestCollapseAll => 'सभी समेटें';

  @override
  String get networkTestExpand => 'लॉग फैलाएँ';

  @override
  String get networkTestCollapse => 'लॉग समेटें';

  @override
  String get networkTestProblems => 'कुछ जाँचों में समस्याएँ मिलीं';

  @override
  String get networkTestHelp =>
      'जानकारी के लिए विफल जाँचें खोलें। नेटवर्क या प्रॉक्सी सेटिंग जाँचकर फिर कोशिश करें।';

  @override
  String get networkTestRelayHelp =>
      'कुछ रिले नोड से कनेक्शन अस्थिर है। जानकारी के लिए नोड खोलें।';

  @override
  String get networkTestAccess => 'नेटवर्क ऐक्सेस और अनुमतियाँ';

  @override
  String get networkTestSignal => 'सिग्नल की ताकत';

  @override
  String get networkTestDns => 'DNS रिज़ॉल्यूशन';

  @override
  String get networkTestSecurity => 'सुरक्षित कनेक्शन';

  @override
  String get networkTestMainlandLatency => 'मुख्यभूमि चीन ऐक्सेलरेशन - देरी';

  @override
  String get networkTestInternationalLatency =>
      'अंतरराष्ट्रीय ऐक्सेलरेशन - देरी';

  @override
  String get networkTestMainlandHealth =>
      'मुख्यभूमि चीन ऐक्सेलरेशन - सेवा की स्थिति';

  @override
  String get networkTestInternationalHealth =>
      'अंतरराष्ट्रीय ऐक्सेलरेशन - सेवा की स्थिति';

  @override
  String get networkTestRelays => 'संभावित रिले नोड';

  @override
  String get networkTestAllRelays => 'दुनिया भर के रिले नोड';

  @override
  String get networkTestRunGlobal => 'दुनिया भर के नोड जाँचें';

  @override
  String get networkTestRunCandidates => 'सिर्फ़ संभावित नोड जाँचें';

  @override
  String get networkTestCandidate => 'संभावित';

  @override
  String get networkTestStop => 'जाँच रोकें';

  @override
  String get networkTestStopped => 'रोक दिया गया';

  @override
  String get networkTestConnected => 'कनेक्ट है';

  @override
  String get networkTestOffline => 'नेटवर्क नहीं है';

  @override
  String get networkTestPortal => 'नेटवर्क में साइन इन ज़रूरी है';

  @override
  String get networkTestDenied => 'नेटवर्क की अनुमति नहीं है';

  @override
  String get networkTestUnknown => 'सिस्टम ने जानकारी नहीं दी';

  @override
  String get networkTestUnknownRegion => 'क्षेत्र अज्ञात';

  @override
  String get networkTestWired => 'लागू नहीं';

  @override
  String get networkTestPassed => 'सामान्य';

  @override
  String get networkTestPartial => 'आंशिक सफलता';

  @override
  String get networkTestFailed => 'विफल';

  @override
  String get networkTestCertificate => 'सर्टिफ़िकेट की गड़बड़ी (-5)';

  @override
  String get networkTestAvailable => 'उपलब्ध';

  @override
  String get networkTestUnavailable => 'उपलब्ध नहीं';

  @override
  String get networkTestNoReport => 'स्थिति नहीं मिली';

  @override
  String get networkTestRunning => 'जाँच जारी है';

  @override
  String get networkTestDisconnected => 'सर्वर से कनेक्शन नहीं है';

  @override
  String get networkTestLogin => 'पहले साइन इन करें';

  @override
  String get networkTestBusy => 'बाद में फिर कोशिश करें';

  @override
  String get networkTestTimeout => 'समय खत्म';

  @override
  String get networkTestNoNodes => 'जाँच के लिए कोई नोड नहीं है';

  @override
  String get networkTestNodeOffline => 'ऑफ़लाइन';

  @override
  String get networkTestIneligible => 'अभी जाँच संभव नहीं';

  @override
  String get networkTestPaused => 'अभी रुका है';

  @override
  String get networkTestLatency => 'ms';

  @override
  String get networkTestDbm => 'dBm';

  @override
  String get networkTestBars => 'बार';

  @override
  String get networkTestReachable => 'पहुँच योग्य';

  @override
  String get networkTestLoginHelp =>
      'दुनिया भर के नोड जाँचने से पहले साइन इन करें।';

  @override
  String get networkTestDisconnectedHelp =>
      'रिले नोड नहीं मिले। सर्वर से कनेक्ट होकर फिर कोशिश करें।';

  @override
  String get networkTestTestingLog => 'Waiting for results...';

  @override
  String get serverPlanTitle => 'सेवा का रूट चुनें';

  @override
  String get serverPlanSubtitle =>
      'दोनों रूट पर खाता और डिवाइस सूची एक ही हैं। रूट सेटिंग में बदल सकते हैं।';

  @override
  String get serverPlanOptimized => 'मुख्यभूमि चीन ऐक्सेलरेशन';

  @override
  String get serverPlanInternational => 'अंतरराष्ट्रीय ऐक्सेलरेशन';

  @override
  String get serverPlanOptimizedDetail =>
      'दुनिया भर में उपलब्ध। मुख्यभूमि चीन, हांगकांग और मकाऊ के लिए अनुकूलित।';

  @override
  String get serverPlanInternationalDetail =>
      'ताइवान समेत एशिया-प्रशांत क्षेत्र, पश्चिमी अमेरिका और यूरोप के लिए अनुकूलित।';

  @override
  String get serverPlanSelect => 'यह रूट इस्तेमाल करें';

  @override
  String get serverPlanCurrent => 'इस्तेमाल में';

  @override
  String get serverPlanChange => 'रूट बदलें';

  @override
  String get serverPlanCustom => 'कस्टम पता';

  @override
  String get serverPlanCustomTitle => 'कस्टम सर्वर';

  @override
  String get serverPlanPrivateWarning =>
      'यह सर्वर तीसरा पक्ष चलाता है। अलग खाते से साइन इन करें। आधिकारिक खाते का पासवर्ड इस्तेमाल न करें।';

  @override
  String get serverPlanIdentityError =>
      'सर्वर की पहचान की पुष्टि नहीं हुई। पता और सिस्टम का समय जाँचें या एडमिन से सर्वर वर्शन और कुंजी की पुष्टि करें।';

  @override
  String get serverPlanUseHttps => 'HTTPS इस्तेमाल करें';

  @override
  String get serverPlanHttpWarning =>
      'HTTP साइन इन जानकारी एन्क्रिप्ट नहीं करता। नेटवर्क पर दूसरे लोग पासवर्ड, पुष्टि कोड और डिवाइस की जानकारी पढ़ या बदल सकते हैं। सिर्फ़ भरोसेमंद नेटवर्क पर इस्तेमाल करें। आधिकारिक खाते का पासवर्ड कभी न डालें।';

  @override
  String get serverPlanCustomHint =>
      'अपने सर्वर का डोमेन या पता डालें। पोर्ट भी दे सकते हैं।';

  @override
  String get serverPlanInvalidAddress =>
      'सर्वर का पता और पोर्ट जाँचें। आधिकारिक सर्वर सिर्फ़ HTTPS का समर्थन करते हैं।';

  @override
  String get serverPlanTcpPing => 'TCPing';

  @override
  String get serverPlanPing => 'Ping';

  @override
  String get serverPlanEdgeRegion => 'CDN कनेक्शन क्षेत्र';

  @override
  String get serverPlanEdgeCandidate => 'संभावित CDN नोड';

  @override
  String get serverPlanEdgeIndirect =>
      'इस रूट पर नोड का सार्वजनिक पता उपलब्ध नहीं है';

  @override
  String get serverPlanEdgeUnverified =>
      'CDN नोड की पुष्टि नहीं हुई। फिर कोशिश करें।';

  @override
  String get serverPlanPingNoReply => 'जवाब नहीं मिला';

  @override
  String get serverPlanMetricUnavailable => 'माप नहीं मिला';

  @override
  String get serverPlanResponse => 'API का जवाब';

  @override
  String get serverPlanChecking => 'रूट की तुलना हो रही है';

  @override
  String get serverPlanCheckingShort => 'कनेक्ट हो रहा है';

  @override
  String get serverPlanRetry => 'फिर तुलना करें';

  @override
  String get serverPlanDetails => 'नेटवर्क की जाँच';

  @override
  String get serverPlanHide => 'जाँच समेटें';

  @override
  String get serverPlanCopy => 'नतीजे कॉपी करें';

  @override
  String get serverPlanCopied => 'कॉपी हो गया';

  @override
  String get serverPlanSamples => 'सफल अनुरोध';

  @override
  String get serverPlanFirst => 'पहला जवाब';

  @override
  String get serverPlanLocal => 'मौजूदा नेटवर्क का क्षेत्र';

  @override
  String get serverPlanGateway => 'रूट के निकास का क्षेत्र';

  @override
  String get serverPlanMainland => 'मुख्यभूमि चीन';

  @override
  String get serverPlanHongKongMacau => 'हांगकांग या मकाऊ';

  @override
  String get serverPlanTaiwan => 'ताइवान';

  @override
  String get serverPlanOther => 'अन्य क्षेत्र';

  @override
  String get serverPlanUnknown => 'अज्ञात';

  @override
  String get serverPlanDns => 'डोमेन का पता नहीं मिला';

  @override
  String get serverPlanTimeout => 'कनेक्शन का समय खत्म';

  @override
  String get serverPlanTls => 'सर्टिफ़िकेट या सुरक्षित कनेक्शन की गड़बड़ी';

  @override
  String get serverPlanRedirect => 'नेटवर्क में साइन इन करना पड़ सकता है';

  @override
  String get serverPlanDenied => 'अनुरोध पर रोक है';

  @override
  String get serverPlanService => 'सेवा फ़िलहाल उपलब्ध नहीं';

  @override
  String get serverPlanNetwork => 'कनेक्शन विफल';

  @override
  String get serverPlanInvalid => 'अमान्य जवाब';

  @override
  String get serverPlanOffline =>
      'दोनों रूट से कनेक्ट नहीं हुआ। फिर कोशिश करें या अभी अपना चुनाव सेव कर लें।';

  @override
  String get serverPlanSplit =>
      'दोनों रूट के निकास अलग क्षेत्रों में हैं। इसकी वजह प्रॉक्सी के रूटिंग नियम हो सकते हैं।';

  @override
  String get serverPlanWarnIntl =>
      'फिर भी अंतरराष्ट्रीय ऐक्सेलरेशन इस्तेमाल करें?';

  @override
  String get serverPlanWarnIntlBody =>
      'मुख्यभूमि चीन में अंतरराष्ट्रीय ऐक्सेलरेशन से साइन इन धीमा और कनेक्शन अस्थिर हो सकता है।';

  @override
  String get serverPlanWarnProxy => 'कनेक्शन लंबा रास्ता ले सकता है';

  @override
  String get serverPlanWarnProxyBody =>
      'यह रूट विदेश से होकर जा सकता है। स्प्लिट प्रॉक्सी इस्तेमाल करते हैं तो api.osmium.org.cn के लिए सीधा कनेक्शन सेट करके फिर कोशिश करें।';

  @override
  String get serverPlanWarnSlow => 'इस रूट पर जवाब धीमा है';

  @override
  String get serverPlanWarnSlowBody =>
      'साइन इन करने या डिवाइस सूची लोड होने में ज़्यादा समय लग सकता है।';

  @override
  String get serverPlanWarnUnavailable => 'अभी कनेक्ट नहीं कर सकते';

  @override
  String get serverPlanWarnUnavailableBody =>
      'रूट बदलें या अपना चुनाव सेव करके बाद में फिर कोशिश करें।';

  @override
  String get serverPlanProceed => 'इस्तेमाल जारी रखें';

  @override
  String get serverPlanBack => 'चुनने के लिए वापस जाएँ';

  @override
  String get serverPlanCancel => 'रद्द करें';

  @override
  String get serverPlanSaveError =>
      'रूट की सेटिंग सेव नहीं हुई। फिर कोशिश करें।';

  @override
  String get serverPlanBusy => 'रूट बदलने से पहले रिमोट कंट्रोल खत्म करें।';

  @override
  String get serverPlanSummary => 'सेवा का रूट';

  @override
  String get serverPlanMs => 'मिलीसेकंड';

  @override
  String get sessionSignOut => 'सत्र के बाद सिस्टम खाते से साइन आउट करें';

  @override
  String get sessionSignOutConfirm =>
      'इस सत्र से हर बार रिमोट कंट्रोल खत्म होने पर Osmium इस कंप्यूटर के सिस्टम खाते से साइन आउट करने की कोशिश करेगा। खुले प्रोग्राम बंद होंगे और सेव न किया गया काम खो सकता है। चालू करें?';

  @override
  String get sessionSignOutUnavailable =>
      'इस कनेक्शन पर सत्र खत्म होने के बाद साइन आउट समर्थित नहीं है।';

  @override
  String get sessionSignOutPending =>
      'होस्ट की पुष्टि का इंतज़ार है। अभी डिसकनेक्ट न करें।';

  @override
  String get sessionSignOutFailed =>
      'सिस्टम खाते से साइन आउट नहीं हुआ। इस डिवाइस की सिस्टम अनुमतियाँ जाँचें।';

  @override
  String get allowSessionClipboard =>
      'रिमोट कंट्रोल में क्लिपबोर्ड शेयरिंग की अनुमति दें';

  @override
  String get sessionClipboardScope =>
      'यह सेटिंग इस डिवाइस पर क्लाइंट और होस्ट दोनों के लिए है। बंद करने पर टेक्स्ट और तस्वीरों का सिंक और फ़ाइल पेस्ट करना रुक जाएगा। हर डिवाइस की पसंद बनी रहेगी। स्वतंत्र फ़ाइल ट्रांसफ़र पर असर नहीं होगा।';

  @override
  String get sessionClipboardLocked =>
      'रिमोट कंट्रोल मिलने के दौरान शेयरिंग सिर्फ़ बंद कर सकते हैं। सत्र खत्म होने पर फिर चालू करें।';

  @override
  String get cloudProviderLabel => 'क्लाउड सेवा प्रदाता';

  @override
  String get cloudProviderLambda => 'Λ Lambda';

  @override
  String get cloudProviderAnd => 'और';

  @override
  String get cloudProviderAliyun => 'Aliyun';

  @override
  String get hardwareKeyTitle => 'हार्डवेयर कुंजी';

  @override
  String get hardwareKeyCreate => 'हार्डवेयर कुंजी जोड़ें';

  @override
  String get hardwareKeySignIn => 'हार्डवेयर कुंजी से साइन इन करें';

  @override
  String get hardwareKeyPick => 'हार्डवेयर कुंजी चुनें';

  @override
  String get hardwareKeyLabel => 'कुंजी का नाम';

  @override
  String get hardwareKeyCreateHelp =>
      'साइन इन पासवर्ड डालें, फिर सिस्टम के निर्देशों के अनुसार इस डिवाइस पर कुंजी बनाएँ।';

  @override
  String get hardwareKeyNoLocal =>
      'इस डिवाइस पर मान्य कुंजी नहीं है। दूसरे तरीके से साइन इन करके “खाता और सुरक्षा” में हार्डवेयर कुंजी जोड़ें।';

  @override
  String get hardwareKeyFailed =>
      'हार्डवेयर कुंजी से पुष्टि पूरी नहीं हुई। जाँचें कि डिवाइस पर स्क्रीन लॉक समर्थित और सेट है या दूसरे तरीके से साइन इन करें।';

  @override
  String get hardwareKeyAdded =>
      'हार्डवेयर कुंजी जुड़ गई। इससे तुरंत साइन इन कर सकते हैं।';

  @override
  String get hardwareKeyNameLimit => 'कुंजी का नाम 40 वर्ण तक का रखें।';

  @override
  String get termAdmin => 'एडमिन अधिकार माँगें';

  @override
  String get termAdminHost => 'मौजूदा टर्मिनल में एडमिन अधिकार माँगें';

  @override
  String get termAdminPrompt =>
      'नियंत्रक इस टर्मिनल में एडमिन अधिकार चाहता है। भरोसा हो तभी अनुमति दें। सिस्टम की मंज़ूरी भी ज़रूरी होगी। सामान्य टर्मिनल में लौटने के लिए exit डालें।';

  @override
  String get termAdminInfo =>
      'अनुमति मिलने पर इसी टर्मिनल में काम जारी रहेगा। Windows पर होस्ट में सिस्टम की पुष्टि करें। macOS और Linux पर टर्मिनल के निर्देश मानें। सामान्य टर्मिनल पर लौटने के लिए exit डालें।';

  @override
  String get termAdminDenied =>
      'सिस्टम की अनुमति नहीं मिली या दूसरा डिवाइस यह कार्रवाई नहीं कर सकता।';

  @override
  String get termAdminRequested =>
      'अनुमति का अनुरोध भेजा गया। सिस्टम के निर्देश मानें।';

  @override
  String get termLeftKey => '←';

  @override
  String get termRightKey => '→';

  @override
  String get termUpKey => '↑';

  @override
  String get termDownKey => '↓';

  @override
  String get termTitle => 'टर्मिनल';

  @override
  String get termList => 'टर्मिनल सूची';

  @override
  String get termLocal => 'लोकल टर्मिनल';

  @override
  String get termNew => 'नया टर्मिनल बनाएँ';

  @override
  String get termRefresh => 'रीफ़्रेश करें';

  @override
  String get termOpen => 'खोलें';

  @override
  String get termDetach => 'चालू छोड़कर लौटें';

  @override
  String get termTerminate => 'खत्म करें';

  @override
  String get termEndConfirm =>
      'टर्मिनल और उसमें चल रहे काम तुरंत खत्म हो जाएँगे। इन्हें बहाल नहीं कर सकेंगे।';

  @override
  String get termCancel => 'रद्द करें';

  @override
  String get termOK => 'ठीक है';

  @override
  String get termEmpty => 'अभी कोई टर्मिनल नहीं है';

  @override
  String get termLoading => 'टर्मिनल सूची लोड हो रही है';

  @override
  String get termDefault => 'डिफ़ॉल्ट टर्मिनल';

  @override
  String get termPowerShell => 'PowerShell';

  @override
  String get termCmd => 'कमांड प्रॉम्प्ट';

  @override
  String get termShell => 'सिस्टम शेल';

  @override
  String get termGit => 'Git टर्मिनल';

  @override
  String get termGitBash => 'Git Bash';

  @override
  String get termAttached => 'इस्तेमाल में';

  @override
  String get termIdle => 'चालू छोड़ा गया';

  @override
  String get termUnavailable =>
      'टर्मिनल अभी उपलब्ध नहीं है। जाँचें कि एन्क्रिप्शन और इनपुट कंट्रोल चालू हैं।';

  @override
  String get termDenied => 'होस्ट ने टर्मिनल की इस कार्रवाई की अनुमति नहीं दी।';

  @override
  String get termBusy =>
      'टर्मिनल व्यस्त है या टर्मिनल की संख्या की सीमा पूरी हो गई है।';

  @override
  String get termWait => 'होस्ट की पुष्टि का इंतज़ार है';

  @override
  String get termEnded => 'मौजूदा टर्मिनल डिसकनेक्ट हो गया।';

  @override
  String get termTimeout => 'पुष्टि का समय खत्म हो गया। फिर कोशिश करें।';

  @override
  String get termOld =>
      'दूसरे डिवाइस का वर्शन टर्मिनल से सिर्फ़ एक बार कनेक्शन की अनुमति देता है। विंडो बंद होने पर टर्मिनल खत्म होगा।';

  @override
  String get termIdleTime => 'टर्मिनल की निष्क्रियता अवधि';

  @override
  String get termIdleInfo =>
      'डिसकनेक्ट होने के कितनी देर बाद निष्क्रिय टर्मिनल अपने आप बंद हो? 1 से 10,080 मिनट चुनें। डिफ़ॉल्ट 1,440 मिनट है।';

  @override
  String get termMinutes => 'मिनट';

  @override
  String get termHours => 'घंटे';

  @override
  String get termSeconds => 'सेकंड';

  @override
  String get termRetained => 'डिसकनेक्ट के बाद अपने आप बंद होने का समय';

  @override
  String get termElapsed => 'चलने की अवधि';

  @override
  String get termLeft => 'बाकी';

  @override
  String get termManage => 'टर्मिनल मैनेज करें';

  @override
  String get termBack => 'सूची पर लौटें';

  @override
  String get termKeys => 'त्वरित कार्रवाइयाँ';

  @override
  String get termCopy => 'चुनी सामग्री कॉपी करें';

  @override
  String get termPaste => 'पेस्ट करें';

  @override
  String get termPasteConfirm =>
      'क्लिपबोर्ड में नई लाइन या कंट्रोल वर्ण हैं। पेस्ट करते ही कमांड चल सकती हैं। आगे बढ़ें?';

  @override
  String get termClear => 'स्क्रीन साफ़ करें';

  @override
  String get termInterrupt => 'बीच में रोकें';

  @override
  String get termUp => 'पिछली कमांड';

  @override
  String get termDown => 'अगली कमांड';

  @override
  String get termFind => 'खोजें';

  @override
  String get termZoomIn => 'फ़ॉन्ट बढ़ाएँ';

  @override
  String get termZoomOut => 'फ़ॉन्ट घटाएँ';

  @override
  String get termResetFont => 'फ़ॉन्ट का आकार रीसेट करें';

  @override
  String get termKeyboard => 'कीबोर्ड';

  @override
  String get termExpired => 'टर्मिनल खत्म हो गया। सूची रीफ़्रेश करें।';

  @override
  String get termDefaultInfo =>
      'पहले PowerShell इस्तेमाल करें। उपलब्ध न हो तो cmd चलाएँ।';

  @override
  String get termQuick => 'अक्सर इस्तेमाल होने वाली कुंजियाँ';

  @override
  String get termAuth =>
      'दूसरे पक्ष को इस कंप्यूटर के टर्मिनल मैनेज करने दें? डिसकनेक्ट होने के बाद टर्मिनल निष्क्रियता की समयसीमा तक चलते रहेंगे। सिर्फ़ इसी खाते के सत्यापित डिवाइस बिना दोबारा अनुमति के फिर जुड़ सकेंगे।';

  @override
  String get termLocalInfo =>
      'इस कंप्यूटर पर चालू छोड़े गए टर्मिनल मैनेज करें। टर्मिनल खत्म करने पर उसमें चल रहे काम भी खत्म होंगे।';

  @override
  String get termMore => 'अन्य कार्रवाइयाँ';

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
  String get termSwitch => 'टर्मिनल बदलें';

  @override
  String get termTooLong =>
      'सामग्री 128 KiB से बड़ी है। हिस्सों में पेस्ट करें।';

  @override
  String get termSession => 'टर्मिनल सत्र';

  @override
  String get termLocalOnly => 'इस कंप्यूटर पर टर्मिनल मैनेज करें।';

  @override
  String get inkMode => 'मार्कअप';

  @override
  String get inkPencil => 'पेंसिल';

  @override
  String get inkWatercolor => 'वॉटरकलर ब्रश';

  @override
  String get inkCrayon => 'क्रेयॉन';

  @override
  String get inkArrow => 'तीर';

  @override
  String get inkRectangle => 'आयत';

  @override
  String get inkOval => 'दीर्घवृत्त';

  @override
  String get inkErase => 'रबर';

  @override
  String get inkUndo => 'पहले जैसा करें';

  @override
  String get inkRedo => 'फिर लागू करें';

  @override
  String get inkColor => 'रंग';

  @override
  String get inkWidth => 'मोटाई';

  @override
  String get inkClear => 'सारे निशान मिटाएँ';

  @override
  String get inkClose => 'मार्कअप खत्म करें';

  @override
  String get inkShared => 'होस्ट को दिखता है';

  @override
  String get inkPrivate => 'सिर्फ़ मुझे दिखता है';

  @override
  String get inkThrough => 'मार्कअप के नीचे क्लिक करने दें';

  @override
  String get inkDraw => 'फिर ड्रॉ करें';

  @override
  String get inkMove => 'टूलबार खिसकाएँ';

  @override
  String get inkTools => 'ब्रश और आकृतियाँ';

  @override
  String get inkLocalOnly => 'मार्कअप अभी सिर्फ़ इस डिवाइस पर दिखता है';

  @override
  String get steamAccount => 'Steam में साइन इन करें या खाता बदलें';

  @override
  String get steamSwitch => 'खाता चुनकर शुरू करें';

  @override
  String get steamGuest =>
      'रिमोट कंप्यूटर पर Steam का खाता चयन खुलेगा। ज़रूरत पड़ने पर खाली Steam क्लाइंट रीस्टार्ट होगा। अस्थायी साइन इन सिर्फ़ भरोसेमंद कंप्यूटर पर करें। “खाता जोड़ें” चुनें, “मुझे याद रखें” का निशान हटाएँ और Steam मोबाइल ऐप से कोड स्कैन करें। रिमोट कनेक्शन बंद होने पर Steam से साइन आउट नहीं होगा। सत्र खत्म करने से पहले खुद साइन आउट करें।';

  @override
  String get steamLibrary => 'Steam गेम लाइब्रेरी';

  @override
  String get steamLibraryHint =>
      'Windows डिवाइस पर इंस्टॉल किए गए Steam गेम और सॉफ़्टवेयर देखें';

  @override
  String get steamSearch => 'नाम या Steam ऐप आईडी से खोजें';

  @override
  String get steamRefresh => 'फिर स्कैन करें';

  @override
  String get steamInstalled => 'इंस्टॉल है';

  @override
  String get steamAdded => 'जोड़ दिया गया';

  @override
  String get steamSelect => 'ऐप चुनें';

  @override
  String get steamAdd => 'क्विक स्टार्ट में जोड़ें';

  @override
  String get steamEmpty => 'इंस्टॉल किए गए ऐप में कोई मेल नहीं मिला।';

  @override
  String get steamPartial =>
      'कुछ लाइब्रेरी नहीं खुलीं। बाकी ऐप दिखाए जा रहे हैं।';

  @override
  String get steamMissing =>
      'Steam नहीं मिला। पहले रिमोट कंप्यूटर पर इंस्टॉल करें।';

  @override
  String get steamGameMissing =>
      'उस कंप्यूटर पर यह ऐप नहीं मिला। Steam लाइब्रेरी फिर स्कैन करें।';

  @override
  String get steamOfflineHost =>
      'डिवाइस ऑफ़लाइन है। अभी Steam लाइब्रेरी नहीं पढ़ सकते।';

  @override
  String get steamNotSupported =>
      'रिमोट Windows कंप्यूटर पर Osmium को Steam लाइब्रेरी समर्थित वर्शन पर अपडेट करें।';

  @override
  String get steamUnavailable =>
      'अभी Steam डेटा नहीं पढ़ सकते। बाद में फिर कोशिश करें।';

  @override
  String get steamDisabled =>
      'रिमोट Windows कंप्यूटर पर क्विक स्टार्ट चालू करें और देखें कि उसी खाते से साइन इन है।';

  @override
  String get steamBusy =>
      'Steam में प्रोग्राम चल रहा है या अपडेट हो रहा है। मोड बदलने से पहले उस कंप्यूटर पर इसे पूरा करें।';

  @override
  String get steamRestart =>
      'Steam का मोड सुरक्षित रूप से नहीं बदला जा सका। रिमोट कंप्यूटर पर सामान्य तरीके से Steam बंद करके फिर कोशिश करें।';

  @override
  String get accountPickerTitle => 'खाता बदलें';

  @override
  String get accountPickerAdd => 'खाता जोड़ें';

  @override
  String get accountPickerCurrent => 'मौजूदा खाता';

  @override
  String get accountPickerSwitch => 'बदलें';

  @override
  String get accountPickerRemove => 'इस डिवाइस से हटाएँ';

  @override
  String get accountPickerForget =>
      'हटाने के बाद इस खाते में फिर साइन इन करना होगा। खाता और क्लाउड डेटा बने रहेंगे।';

  @override
  String get accountPickerFailed =>
      'खाते की पुष्टि या साइन इन जानकारी सेव नहीं हो सकी। बाद में फिर कोशिश करें।';

  @override
  String get accountPickerBusy =>
      'पहले रिमोट कंट्रोल या खाते पर चल रही कार्रवाई खत्म करें।';

  @override
  String get accountPickerExpired =>
      'साइन इन की समयसीमा खत्म हो गई। फिर साइन इन करें।';

  @override
  String get accountPickerNoEmail => 'ईमेल लिंक नहीं है';

  @override
  String get accountPickerEmpty => 'इस डिवाइस पर दूसरा खाता सेव नहीं है।';

  @override
  String get steamOfflineUnavailable =>
      'Steam के ऑफ़लाइन मोड की पुष्टि नहीं हुई। पहले रिमोट कंप्यूटर पर साइन इन करके गेम अपडेट पूरा करें।';

  @override
  String get steamInvalidClient =>
      'Steam क्लाइंट के Valve हस्ताक्षर की पुष्टि नहीं हुई। लॉन्च रद्द हो गया।';

  @override
  String get steamTitle => 'Steam शुरू करने का तरीका';

  @override
  String get steamGlobal => 'सभी ऐप के लिए लॉन्च मोड';

  @override
  String get steamSpecific => 'इस ऐप का लॉन्च मोड';

  @override
  String get steamInherit => 'ग्लोबल सेटिंग के अनुसार';

  @override
  String get steamAsk => 'हर बार पूछें';

  @override
  String get steamOnline => 'ऑनलाइन शुरू करें';

  @override
  String get steamOffline => 'ऑफ़लाइन शुरू करें';

  @override
  String get steamRemember => 'इस ऐप के लिए चुनाव याद रखें';

  @override
  String get steamNote =>
      'मोड बदलने के लिए Steam रीस्टार्ट करना पड़ सकता है। ऑफ़लाइन खोलने से पहले साइन इन और अपडेट पूरे कर लें। कुछ ऐप में फिर भी ऑनलाइन पुष्टि ज़रूरी है।';

  @override
  String get steamPolicyHint =>
      'इसी खाते के सभी डिवाइस पर सेटिंग एक है। ऐप की अलग सेटिंग को प्राथमिकता मिलेगी।';

  @override
  String get steamSettings => 'Steam लॉन्च सेटिंग';

  @override
  String get steamOverrides => 'अलग सेटिंग वाले ऐप';

  @override
  String get steamSaveFailed =>
      'Steam लॉन्च सेटिंग सिंक नहीं हुई। बाद में फिर कोशिश करें।';

  @override
  String get steamChoose => 'लॉन्च मोड चुनें';

  @override
  String get steamConfirm => 'पुष्टि करें';

  @override
  String get steamCancel => 'रद्द करें';

  @override
  String get steamBack => 'वापस';

  @override
  String get steamNext => 'अगला पेज';

  @override
  String get steamPrevious => 'पिछला पेज';

  @override
  String get steamManage => 'मैनेज करें';

  @override
  String get steamLaunch => 'शुरू करें';

  @override
  String get steamPublisher => 'प्रकाशक';

  @override
  String get steamVersion => 'फ़ाइल वर्शन';

  @override
  String get steamBuild => 'Steam बिल्ड नंबर';

  @override
  String get steamSize => 'इंस्टॉल होने पर आकार';

  @override
  String get steamId => 'ऐप आईडी';

  @override
  String get steamAbout => 'परिचय';

  @override
  String get steamCommunity => 'कम्युनिटी हब';

  @override
  String get steamWorkshop => 'वर्कशॉप';

  @override
  String get steamOpenWorkshop => 'Steam में वर्कशॉप खोलें';

  @override
  String get steamNoWorkshop => 'यह ऐप Steam वर्कशॉप का समर्थन नहीं करता';

  @override
  String get steamNoDescription =>
      'स्टोर का परिचय अभी नहीं मिला। फिर भी ऐप चला सकते हैं।';

  @override
  String get steamUnknown => 'डेटा नहीं है';

  @override
  String get steamAuthHint =>
      'साइन इन करना या लॉन्च विकल्प चुनना हो तो रिमोट कंप्यूटर की Steam विंडो में करें।';

  @override
  String get steamTarget => 'रिमोट कंप्यूटर';

  @override
  String get steamNoHost =>
      'क्विक स्टार्ट वाला कोई Windows कंप्यूटर ऑनलाइन नहीं है।';

  @override
  String get steamLoading => 'Steam लाइब्रेरी पढ़ी जा रही है';

  @override
  String get steamOpenError => 'लिंक नहीं खुला। बाद में फिर कोशिश करें।';

  @override
  String get steamDetails => 'जानकारी देखें';

  @override
  String get steamAlreadyAdded =>
      'यह ऐप इस कंप्यूटर के क्विक स्टार्ट में जुड़ चुका है।';

  @override
  String get steamSaved => 'सेव हो गया';

  @override
  String get crashReporting => 'गड़बड़ी और क्रैश की रिपोर्ट भेजें';

  @override
  String get crashReportingHint =>
      'साइन इन के बाद एडमिन को खाते का UID, साइन इन का तरीका, गड़बड़ी का मूल संदेश, कॉल स्टैक और रनटाइम की जानकारी भेजी जाती है। बंद करने पर लंबित रिपोर्ट मिट जाएँगी।';

  @override
  String get crashReportingFailed =>
      'रिपोर्ट की सेटिंग सेव नहीं हुई। स्थानीय स्टोरेज की अनुमति जाँचें।';

  @override
  String get factorPassword => 'साइन इन पासवर्ड';

  @override
  String get factorOtp => 'Authenticator ऐप का 6 अंकों का कोड';

  @override
  String get factorFailed => 'पुष्टि पूरी नहीं हुई। बाद में फिर कोशिश करें।';

  @override
  String get factorPhoneTitle => 'फ़ोन से साइन इन की पुष्टि';

  @override
  String get factorPhoneDenied => 'साइन इन का यह अनुरोध अस्वीकार कर दिया गया।';

  @override
  String get factorPhoneExpired =>
      'पुष्टि के अनुरोध का समय खत्म हो गया। फिर साइन इन करें।';

  @override
  String get factorPhoneDisable => 'फ़ोन से पुष्टि बंद करें';

  @override
  String get factorPhoneDisabled => 'फ़ोन से पुष्टि बंद हो गई।';

  @override
  String get factorPhoneConfirm => 'पुष्टि करें';

  @override
  String get factorPhoneSeconds => 'बचा समय';

  @override
  String get factorPhoneUseCode => 'Authenticator ऐप इस्तेमाल करें';

  @override
  String get hardwareKeyCancel => 'रद्द करें';

  @override
  String get hardwareKeyLinuxHint =>
      'FIDO2 समर्थित सुरक्षा कुंजी कनेक्ट करें। ज़रूरत हो तो कुंजी का PIN डालकर उसे छुएँ। कुंजी में फ़िंगरप्रिंट की सुविधा हो तो PIN खाली छोड़ सकते हैं।';

  @override
  String get hardwareKeyLinuxPin => 'सुरक्षा कुंजी का PIN (वैकल्पिक)';

  @override
  String get hardwareKeyLinuxFailed =>
      'सुरक्षा कुंजी नहीं चली। देखें कि libfido2 इंस्टॉल है। उपयोगकर्ता की पुष्टि करने वाली सिर्फ़ एक FIDO2 कुंजी कनेक्ट करके फिर कोशिश करें।';

  @override
  String get factorPhoneSend => 'पुष्टि के लिए फ़ोन पर भेजें';

  @override
  String get factorPhoneInstructions =>
      'लिंक किए फ़ोन पर Osmium खोलें। साइन इन डिवाइस जाँचें, फिर नीचे दिया नंबर डालकर पुष्टि करें।';

  @override
  String get factorPhoneWaiting => 'फ़ोन पर पुष्टि का इंतज़ार है';

  @override
  String get factorEmailSend => 'ईमेल पर कोड पाएँ';

  @override
  String get factorEmailCode => 'ईमेल का पुष्टि कोड';

  @override
  String get factorEmailSent => 'नीचे दिए ईमेल का 6 अंकों का कोड डालें।';

  @override
  String get factorEmailRetry => 'ईमेल पर कोड फिर से पाएँ';

  @override
  String get factorEmailWrong => 'ईमेल कोड अमान्य है या उसका समय खत्म हो गया।';

  @override
  String get factorEmailExisting => 'ईमेल पर पहले से मिला कोड इस्तेमाल करें';

  @override
  String get factorPhoneSetupOnMobile =>
      'मोबाइल ऐप में “खाता और सुरक्षा” से फ़ोन लिंक करें।';

  @override
  String get factorPhoneManage => 'फ़ोन से पुष्टि मैनेज करें';

  @override
  String get feedbackTitle => 'समस्या बताएँ';

  @override
  String get feedbackSuggest => 'सुविधा का सुझाव दें';

  @override
  String get feedbackNew => 'फ़ीडबैक लिखें';

  @override
  String get feedbackMine => 'मेरा फ़ीडबैक';

  @override
  String get feedbackUpdate => 'मूल पोस्ट में जानकारी जोड़ें';

  @override
  String get feedbackUpload => 'अपलोड करके आगे बढ़ें';

  @override
  String get feedbackLatest => 'पिछला लॉग अपलोड करें';

  @override
  String get feedbackLocal => 'स्थानीय रिमोट सत्र लॉग (अधिकतम 6, कुल 10 MB)';

  @override
  String get feedbackHint =>
      'आगे बढ़ने पर चुने सत्रों के पूरे लॉग अपलोड होंगे। इन्हें सिर्फ़ आप और एडमिन देख सकेंगे। सार्वजनिक IP पते छिपेंगे, स्थानीय IP और बाकी सामग्री बनी रहेगी। फ़ीडबैक पेज पर लॉग देखकर नई या मौजूदा पोस्ट में जोड़ सकते हैं।';

  @override
  String get feedbackSizeExceeded =>
      'चुने गए लॉग कुल 10 MB से ज़्यादा हैं। कम लॉग चुनकर फिर कोशिश करें।';

  @override
  String get feedbackLegacy => 'पुराना लॉग, खाते की पुष्टि नहीं हुई';

  @override
  String get feedbackHost => 'होस्ट';

  @override
  String get feedbackController => 'क्लाइंट';

  @override
  String get feedbackEmpty =>
      'इस डिवाइस पर कोई रिमोट लॉग उपलब्ध नहीं है। सीधे फ़ीडबैक लिख सकते हैं।';

  @override
  String get feedbackManual =>
      'फ़ीडबैक पेज पर Osmium खाते से साइन इन कर सकते हैं। स्थानीय लॉग जोड़ने के लिए पहले ऐप में आधिकारिक सर्वर पर साइन इन करें।';

  @override
  String get feedbackOpenFailed =>
      'फ़ीडबैक पेज नहीं खुला। फिर कोशिश करें या खुद साइन इन करके बिना लॉग के फ़ीडबैक भेजें।';

  @override
  String get feedbackWeb => 'खुद साइन इन करें';

  @override
  String get feedbackReadFailed =>
      'स्थानीय लॉग पढ़े नहीं जा सके। फिर भी सीधे फ़ीडबैक लिख सकते हैं।';

  @override
  String get superScreen => 'सुपर स्क्रीन';

  @override
  String get superScreenStart => 'सुपर स्क्रीन चालू करें';

  @override
  String get superScreenAdjust => 'सुपर स्क्रीन बदलें';

  @override
  String get superScreenExit => 'सुपर स्क्रीन से बाहर निकलें';

  @override
  String get superScreenHint =>
      'सिर्फ़ वर्चुअल स्क्रीन इस्तेमाल होगी। होस्ट की असली स्क्रीन काली हो जाएगी और सेटिंग बदलते समय कुछ देर जल सकती है। बाहर निकलने या डिसकनेक्ट होने पर पुराना लेआउट लौटेगा। सिर्फ़ एक ही खाते के लिए। 30-240 Hz, 4K पर अधिकतम 144 Hz।';

  @override
  String get superScreenLocal => 'इस डिवाइस की स्क्रीन';

  @override
  String get superScreenPreset => 'प्रीसेट चुनें या नीचे खुद सेट करें';

  @override
  String get superScreenInvalid =>
      '320 से 3840 तक सम पिक्सल संख्या डालें। छोटी भुजा अधिकतम 2160 हो। रीफ़्रेश दर 30-240 Hz और कुल पिक्सल दर अधिकतम 4K 144 Hz के बराबर हो।';

  @override
  String get aBXYFaceSwapActive => 'A/B और X/Y के बटन आपस में बदल गए';

  @override
  String get about => 'परिचय';

  @override
  String get absoluteMouseMode => 'माउस का एब्सोल्यूट मोड';

  @override
  String get accessCode => 'रिमोट कंट्रोल कोड डालें';

  @override
  String get accessCodeLabel => 'रिमोट कंट्रोल कोड';

  @override
  String get accessDeniedWhileReadingTheTargetFolder =>
      'उस कंप्यूटर पर इस फ़ोल्डर को खोलने की अनुमति नहीं है';

  @override
  String get accessSecurity => 'ऐक्सेस और सुरक्षा';

  @override
  String get accessibility => 'सुलभता';

  @override
  String get accessibilityPermissionHint =>
      '“सिस्टम सेटिंग” में “सुलभता” खोलकर Osmium को कीबोर्ड और माउस नियंत्रित करने दें।';

  @override
  String accessibleFoldersHint(Object folders) {
    return 'उपलब्ध फ़ोल्डर: $folders और उसके सबफ़ोल्डर।';
  }

  @override
  String get accessibleRootHint =>
      'रूट डायरेक्ट्री और माउंट की गई बाहरी ड्राइव उपलब्ध हैं। कुछ वर्चुअल सिस्टम डायरेक्ट्री इसमें शामिल नहीं हैं।';

  @override
  String get account => 'खाता मैनेज करें';

  @override
  String accountActionPrompt(Object action) {
    return 'खाते पर “$action” कार्रवाई करें?';
  }

  @override
  String get accountEmail => 'खाते का ईमेल';

  @override
  String get accountLinkedElsewhere =>
      'यह खाता दूसरे Osmium खाते से पहले ही लिंक है';

  @override
  String get accountLockedHint =>
      'खाते पर सुरक्षा लॉक लगा है। पहले अनलॉक करें।';

  @override
  String get accountRequiredForSession =>
      'रिमोट कंट्रोल शुरू करने के लिए सक्रिय खाते से साइन इन ज़रूरी है। होस्ट पर साइन इन की ज़रूरत नहीं है।';

  @override
  String get accountSecurity => 'खाता और सुरक्षा';

  @override
  String get accountSecurityLock => 'खाते का सुरक्षा लॉक';

  @override
  String get accountServiceUnavailable => 'खाता सेवा से कनेक्ट नहीं हुआ';

  @override
  String get actionCancel => 'रद्द करें';

  @override
  String get actionConfirm => 'ठीक है';

  @override
  String get actionContinue => 'जारी रखें';

  @override
  String get actionDelete => 'हटाएँ';

  @override
  String get actionFailedTryAgain => 'कार्रवाई विफल हुई। फिर कोशिश करें।';

  @override
  String get actionOk => 'ठीक है';

  @override
  String get actionRemove => 'हटाएँ';

  @override
  String get actionRetry => 'फिर से कोशिश करें';

  @override
  String get actionSave => 'सेव करें';

  @override
  String get active => ' (लागू है)';

  @override
  String get activeLabel => 'स्थिति सामान्य है';

  @override
  String get activityMonitor => 'ऐक्टिविटी मॉनिटर';

  @override
  String get add => 'जोड़ें';

  @override
  String get addAndManage => 'जोड़ें और मैनेज करें';

  @override
  String get addApp => 'प्रोग्राम जोड़ें';

  @override
  String get addDisplay => 'अतिरिक्त स्क्रीन जोड़ें';

  @override
  String get addFolder => 'फ़ोल्डर जोड़ें';

  @override
  String get addMapping => 'पोर्ट फ़ॉरवर्डिंग जोड़ें';

  @override
  String get addPermissionHint =>
      'ऐप जोड़ने के लिए अनुमति सूची के नीचे + दबाएँ। स्क्रीन रिकॉर्डिंग की अनुमति के बाद Osmium फिर शुरू करना होगा।';

  @override
  String get addQuickLaunchApp => 'क्विक स्टार्ट में प्रोग्राम जोड़ें';

  @override
  String get addRule => 'नियम जोड़ें';

  @override
  String get advancedOptions => 'उन्नत विकल्प';

  @override
  String get afterEachSession => 'हर सत्र के बाद बदलें';

  @override
  String get allComputers => 'सभी कंप्यूटर';

  @override
  String get allow => 'अनुमति दें';

  @override
  String get allowCaptureSettingsDuringSession =>
      'रिमोट कंट्रोल के दौरान कैप्चर सेटिंग बदलने दें';

  @override
  String get allowControllerFileTransfers =>
      'क्लाइंट को फ़ाइल ट्रांसफ़र की अनुमति दें';

  @override
  String get allowFileTransfersBetweenMyDevices =>
      'इसी खाते के डिवाइस को फ़ाइल ट्रांसफ़र करने दें';

  @override
  String get allowKeyboardAndMouseControl =>
      'कीबोर्ड और माउस नियंत्रण की अनुमति दें';

  @override
  String get allowScreenRecording => 'स्क्रीन रिकॉर्डिंग की अनुमति दें';

  @override
  String get macPermissionHelp => 'चालू है लेकिन काम नहीं कर रहा?';

  @override
  String get macPermissionRepairHint =>
      '“सिस्टम सेटिंग” के “निजता और सुरक्षा” में स्क्रीन रिकॉर्डिंग के लिए “स्क्रीन और सिस्टम ऑडियो रिकॉर्डिंग” और कीबोर्ड-माउस के लिए “सुलभता” चुनें।\n\nअनुमति किसी दूसरी कॉपी को मिली हो सकती है। ऐप में बदलाव या दोबारा हस्ताक्षर किए हों तो पहले मूल हस्ताक्षर वाला ऐप Applications में इंस्टॉल करें। “-” से Osmium की पुरानी एंट्री हटाएँ। “+” से मौजूदा ऐप जोड़कर अनुमति चालू करें। सभी कॉपी पूरी तरह बंद करके अभी अनुमति मिला ऐप दोबारा खोलें।';

  @override
  String get macPermissionInstallHint =>
      'Osmium को Applications में कॉपी करें। मौजूदा कॉपी बंद करके Applications से Osmium खोलें और अनुमतियाँ दें।';

  @override
  String get revealCurrentApp => 'मौजूदा ऐप Finder में दिखाएँ';

  @override
  String get allowLabel => 'कनेक्ट करने दें';

  @override
  String get allowMapping => 'फ़ॉरवर्डिंग की अनुमति दें';

  @override
  String get allowMyDevicesToAccessThisFolder =>
      'इसी खाते के डिवाइस को इस फ़ोल्डर का ऐक्सेस दें';

  @override
  String get allowOpenAtLoginInSystemSettings =>
      'सिस्टम सेटिंग में लॉगिन के समय खोलने की अनुमति दें।';

  @override
  String get allowPortMapping => 'पोर्ट फ़ॉरवर्डिंग की अनुमति दें?';

  @override
  String get allowPrivacyScreen => 'प्राइवेसी स्क्रीन की अनुमति दें';

  @override
  String get allowQuickLaunch => 'प्रोग्राम का क्विक स्टार्ट इस्तेमाल करने दें';

  @override
  String get allowRemoteAssist => 'दूसरों को रिमोट सहायता देने दें';

  @override
  String get allowRemoteInputControl =>
      'दूर से कीबोर्ड, माउस और गेमपैड के इस्तेमाल की अनुमति दें';

  @override
  String get allowRemotePowerControlFromSameAccount =>
      'इसी खाते के डिवाइस को दूर से चालू, बंद या रीस्टार्ट करने दें';

  @override
  String get allowRemoteShellAssistance => 'रिमोट शेल सहायता की अनुमति दें?';

  @override
  String get allowViewingOnly => 'सिर्फ़ देखने की अनुमति दें';

  @override
  String get alternateSignInHint =>
      'आप अब भी ईमेल, QR कोड या साइन इन कुंजी इस्तेमाल कर सकते हैं।';

  @override
  String get appReadyForRemoteControl =>
      'प्रोग्राम विंडो सामने आ गई। रिमोट कंट्रोल शुरू हो रहा है…';

  @override
  String get appUpgradeRequired =>
      'क्लाइंट का यह वर्शन बंद हो गया है। नवीनतम वर्शन पर अपडेट करें।';

  @override
  String get appearance => 'थीम';

  @override
  String get audio => 'आवाज़';

  @override
  String get audioInput => 'ऑडियो और इनपुट';

  @override
  String get audioOn => 'आवाज़ चालू';

  @override
  String get audioPermissions => 'आवाज़ और अनुमतियाँ';

  @override
  String get authenticatingFileChannel => 'फ़ाइल चैनल की पुष्टि हो रही है';

  @override
  String get authorizationExpired => 'अनुमति की समयसीमा खत्म';

  @override
  String get authorizationTimedOutPleaseTryAgain =>
      'साइन इन की अनुमति देने का समय खत्म हो गया। फिर कोशिश करें।';

  @override
  String get authorizationWasnTCompletedPleaseTryAgain =>
      'अनुमति नहीं मिली। फिर कोशिश करें।';

  @override
  String get authorizeRemoteAccess => 'रिमोट कनेक्शन की अनुमति दें';

  @override
  String get authorizeRemoteAccess1PermissionNeeded =>
      'रिमोट कनेक्शन की अनुमति दें (1 और अनुमति चाहिए)';

  @override
  String get authorizeRemoteAccess2PermissionsNeeded =>
      'रिमोट कनेक्शन की अनुमति दें (2 और अनुमतियाँ चाहिए)';

  @override
  String get auto => 'अपने आप';

  @override
  String get autoAdjustBitrate => 'सुझाया गया बिटरेट अपने आप सेट करें';

  @override
  String get autoGeneratedOrCustomUsername => 'नाम अपने आप बनाएँ या खुद डालें';

  @override
  String get autoLabel => 'अपने आप चुनें';

  @override
  String automaticOrByteRange(Object min, Object max) {
    return 'ऑटो के लिए 0 या $min से $max बाइट डालें';
  }

  @override
  String get automationPermissionHint =>
      'सिस्टम सेटिंग की ऑटोमेशन अनुमतियों में Osmium को System Events नियंत्रित करने दें।';

  @override
  String get av1HardwareUnsupported =>
      'यह Mac AV1 हार्डवेयर डिकोडिंग का समर्थन नहीं करता। सेटिंग में कोडेक बदलें।';

  @override
  String get av1Unavailable => 'AV1 (उपलब्ध नहीं)';

  @override
  String get avatar => 'प्रोफ़ाइल फ़ोटो';

  @override
  String get avatarChangeCooldown =>
      'फ़ोटो अभी बदली गई थी। बाद में फिर कोशिश करें।';

  @override
  String avatarRetry(Object remaining) {
    return '$remaining बाद प्रोफ़ाइल फ़ोटो बदलें।';
  }

  @override
  String get avatarReviewApproved => 'प्रोफ़ाइल फ़ोटो मंज़ूर होकर अपडेट हो गई।';

  @override
  String get avatarReviewRejected =>
      'प्रोफ़ाइल फ़ोटो मंज़ूर नहीं हुई। मैसेज सेंटर देखें।';

  @override
  String get avatarReviewRejectedBody =>
      'आपकी नई प्रोफ़ाइल फ़ोटो मंज़ूर नहीं हुई। पुरानी फ़ोटो बरकरार है। समुदाय के नियमों के अनुरूप साफ़ और स्थिर तस्वीर चुनकर खाते की सेटिंग से फिर अपलोड करें।';

  @override
  String get avatarReviewRejectedTitle => 'प्रोफ़ाइल फ़ोटो मंज़ूर नहीं हुई';

  @override
  String get avatarReviewUnavailable =>
      'फ़ोटो की समीक्षा अभी उपलब्ध नहीं है। बाद में फिर अपलोड करें।';

  @override
  String get avatarSizeOrFormatError =>
      'प्रोफ़ाइल फ़ोटो अमान्य है या बहुत बड़ी है';

  @override
  String get avatarZoom => 'प्रोफ़ाइल फ़ोटो ज़ूम';

  @override
  String get back => 'वापस';

  @override
  String get beingControlled => 'इस डिवाइस को दूर से नियंत्रित किया जा रहा है';

  @override
  String get blacklistedByHost =>
      'होस्ट खाते ने आपको ब्लॉक कर दिया है। रिमोट कंट्रोल शुरू नहीं कर सकते।';

  @override
  String blankUsesDefault(Object defaultValue) {
    return 'डिफ़ॉल्ट ($defaultValue) के लिए खाली छोड़ें';
  }

  @override
  String get block => 'ब्लॉक करें';

  @override
  String get blockController => 'नियंत्रित कर रहे उपयोगकर्ता को ब्लॉक करें…';

  @override
  String get blockTheCurrentController =>
      'अभी नियंत्रण कर रहे उपयोगकर्ता को ब्लॉक करें?';

  @override
  String get blocklist => 'ब्लॉक सूची';

  @override
  String get blocklistIsEmpty => 'ब्लॉक सूची खाली है';

  @override
  String get bossKey => 'तुरंत छिपाने का शॉर्टकट';

  @override
  String get bossKeyCaptureHint => 'कुंजियों का संयोजन दबाएँ…';

  @override
  String get bossKeyConflict => 'सत्र के मौजूदा शॉर्टकट से टकराव';

  @override
  String get bossKeyInvalid => 'मॉडिफ़ायर के साथ A-Z, 0-9 या F1-F24 दबाएँ।';

  @override
  String get bossKeyRegisterFailed =>
      'शॉर्टकट रजिस्टर नहीं हुआ। दूसरा संयोजन चुनें।';

  @override
  String get bossKeyResetDefault => 'डिफ़ॉल्ट पर रीसेट करें';

  @override
  String get bossKeyShortcutTitle => 'तुरंत छिपाने का शॉर्टकट सेट करें';

  @override
  String get bounceDockIconOnConnection => 'कनेक्ट होने पर Dock में सूचना दें';

  @override
  String get browserVerificationHint =>
      'ब्राउज़र में पुष्टि के बाद Osmium साइन इन जारी रखेगा।';

  @override
  String get buttonA => 'A बटन';

  @override
  String get buttonB => 'B बटन';

  @override
  String get buttonX => 'X बटन';

  @override
  String get buttonY => 'Y बटन';

  @override
  String get bypassLocalProxy => 'लोकल प्रॉक्सी बायपास करें';

  @override
  String byteCount(Object count) {
    return '$count बाइट';
  }

  @override
  String get canTFindOsmiumInTheList => 'सूची में Osmium नहीं है?';

  @override
  String get canTStartTheMicrophone => 'माइक्रोफ़ोन शुरू नहीं हुआ';

  @override
  String get cancel => 'इंतज़ार रद्द करें';

  @override
  String get cancelLabel => 'कनेक्शन रद्द करें';

  @override
  String get cannotAccessThisFolderChooseAnotherFolder =>
      'इस फ़ोल्डर का ऐक्सेस नहीं है। दूसरा फ़ोल्डर चुनें।';

  @override
  String get cannotConnectToThisDeviceItself =>
      'इसी डिवाइस से कनेक्ट नहीं कर सकते';

  @override
  String get cannotEstablishAnEncryptedFileChannel =>
      'एन्क्रिप्टेड फ़ाइल चैनल नहीं बना';

  @override
  String get cannotReadFolder => 'यह फ़ोल्डर नहीं पढ़ सके';

  @override
  String get captureEncoding => 'कैप्चर और एन्कोडिंग';

  @override
  String get captureGamepadInBackground =>
      'विंडो से फ़ोकस हटने पर भी गेमपैड इनपुट जारी रखें';

  @override
  String get captureLocalCursor => 'लोकल माउस पॉइंटर कैप्चर करें';

  @override
  String get capturePolicy => 'कैप्चर सेटिंग';

  @override
  String get captureSecurity => 'कैप्चर और सुरक्षा';

  @override
  String get captureSystemKeys => 'सिस्टम शॉर्टकट कैप्चर करें';

  @override
  String get change => 'बदलें';

  @override
  String get changeAvatar => 'फ़ोटो बदलें';

  @override
  String get changeEmail => 'ईमेल बदलें';

  @override
  String get changeImage => 'तस्वीर बदलें';

  @override
  String characterLimit(Object max) {
    return 'अधिकतम $max वर्ण';
  }

  @override
  String get checkForUpdates => 'अपडेट देखें';

  @override
  String get checkRemoteAccessAgain => 'रिमोट कनेक्शन फिर जाँचें';

  @override
  String get checkTheSignInDetailsBeforeConfirming =>
      'पुष्टि से पहले साइन इन जानकारी जाँचें।';

  @override
  String get checking => 'जाँच हो रही है…';

  @override
  String get chooseADeviceToUseAsADisplay =>
      'अतिरिक्त स्क्रीन के लिए डिवाइस चुनें';

  @override
  String get chooseAJpgPngOrBmpImageUp =>
      'तस्वीर इंपोर्ट नहीं हुई। 64 MB तक की JPG, PNG या BMP चुनें।';

  @override
  String get chooseAppOrFolder =>
      'पहले फ़ोल्डर और प्रोग्राम का पाथ चुनें या डालें।';

  @override
  String get chooseFolder => 'फ़ोल्डर चुनें';

  @override
  String get chooseImage => 'तस्वीर चुनें';

  @override
  String get chooseSaveLocation => 'सेव करने की जगह चुनें';

  @override
  String get clear => 'इतिहास मिटाएँ';

  @override
  String get clearBinding => 'बटन की मैपिंग हटाएँ';

  @override
  String get clearRecentConnections => 'हाल के कनेक्शन का इतिहास मिटाएँ?';

  @override
  String get clientUpdateRequired => 'क्लाइंट अपडेट ज़रूरी है';

  @override
  String get clipboard => 'क्लिपबोर्ड';

  @override
  String get clipboardFileDirection => 'क्लिपबोर्ड फ़ाइल की दिशा';

  @override
  String get clipboardLimitMib => 'क्लिपबोर्ड आकार सीमा (MiB)';

  @override
  String clipboardReadyToPaste(Object name) {
    return 'फ़ाइल $name पेस्ट करने के लिए तैयार है';
  }

  @override
  String get clipboardSizeLimit => 'क्लिपबोर्ड आकार सीमा';

  @override
  String get clipboardSync => 'क्लिपबोर्ड सिंक की स्थिति';

  @override
  String get clipboardSyncCanceled => 'क्लिपबोर्ड सिंक रद्द हो गया';

  @override
  String get clipboardSyncDenied =>
      'होस्ट ने क्लिपबोर्ड सिंक की अनुमति नहीं दी है';

  @override
  String get clipboardSyncDisabled => 'क्लिपबोर्ड बंद है';

  @override
  String get clipboardSyncEnabled => 'क्लिपबोर्ड सिंक चालू है';

  @override
  String get clipboardSyncFailed => 'क्लिपबोर्ड सिंक विफल';

  @override
  String get clipboardSyncHint =>
      'सीमा पार होने पर टेक्स्ट, तस्वीरें और फ़ाइल के अलावा दूसरी सामग्री पेस्ट नहीं कर सकते।';

  @override
  String get clipboardSyncPaused => 'क्लिपबोर्ड सिंक अभी रुका है';

  @override
  String get clipboardSyncPending =>
      'यहाँ चालू है। दूसरे डिवाइस से पुष्टि नहीं मिली।';

  @override
  String clipboardSyncStatusLabel(Object prefix) {
    return '$prefixक्लिपबोर्ड सिंक की स्थिति दिखाएँ';
  }

  @override
  String get clipboardSyncedFromHost => 'क्लिपबोर्ड होस्ट से सिंक हुआ';

  @override
  String get clipboardSyncedToHost => 'क्लिपबोर्ड होस्ट पर सिंक हुआ';

  @override
  String get clipboardTooLargeToPaste =>
      'क्लिपबोर्ड का डेटा पेस्ट करने के लिए बहुत बड़ा है';

  @override
  String get clipboardTransferFailed => 'क्लिपबोर्ड सिंक नहीं हुआ';

  @override
  String get closeAndDisconnect => 'बंद करके डिसकनेक्ट करें';

  @override
  String get closeRemoteWindowPrompt =>
      'विंडो बंद करने पर यह रिमोट कनेक्शन टूट जाएगा।';

  @override
  String get closeTheFileTransferWindowAndTryAgain =>
      'फ़ाइल ट्रांसफ़र विंडो नहीं खुली। बंद करके फिर कोशिश करें।';

  @override
  String get closeTheRemoteWindow => 'रिमोट कंट्रोल विंडो बंद करें?';

  @override
  String get cloudRelayConnectionTimedOut => 'क्लाउड रिले कनेक्शन का समय खत्म';

  @override
  String get cloudRelayOnly => 'सिर्फ़ क्लाउड रिले';

  @override
  String get code => 'पुष्टि कोड:';

  @override
  String get codeConfirmation => 'कोड और इस डिवाइस पर पुष्टि';

  @override
  String get commandKeyMapping => 'Command कुंजी मैपिंग';

  @override
  String get compact => 'संक्षिप्त';

  @override
  String get completeYourAccountSecuritySetup =>
      'खाते की सुरक्षा सेटिंग पूरी करें।';

  @override
  String get confirm => 'जोड़ने की पुष्टि करें';

  @override
  String get confirmBeforeClosingARemoteWindow =>
      'रिमोट कंट्रोल विंडो बंद करने से पहले पुष्टि माँगें';

  @override
  String get confirmPassword => 'पासवर्ड की पुष्टि';

  @override
  String get confirmPasswordLabel => 'खाते के पासवर्ड की पुष्टि करें';

  @override
  String get confirmRecoveryEmail => 'रिकवरी ईमेल की पुष्टि करें';

  @override
  String get confirmSignInOnYourPhone => 'फ़ोन पर साइन इन की पुष्टि करें।';

  @override
  String get confirmUpload => 'पुष्टि करके अपलोड करें';

  @override
  String get confirmationTimedOut => 'पुष्टि का इंतज़ार खत्म हुआ।';

  @override
  String get connect => 'कनेक्ट करें';

  @override
  String get connectADeviceToAddAMapping =>
      'डिवाइस से कनेक्ट होने पर पोर्ट फ़ॉरवर्डिंग नियम जोड़ सकते हैं।';

  @override
  String get connectAsDisplay => 'अतिरिक्त स्क्रीन के तौर पर कनेक्ट करें';

  @override
  String get connectDevice => 'सहायता शुरू करें';

  @override
  String get connectToADeviceToEnableMappings =>
      'पहले डिवाइस से कनेक्ट करें, फिर पोर्ट फ़ॉरवर्डिंग चालू करें।';

  @override
  String get connected => 'कनेक्ट है';

  @override
  String connectedCount(Object count) {
    return '$count स्क्रीन जुड़ी हैं';
  }

  @override
  String get connecting => ' - कनेक्ट हो रहा है…';

  @override
  String get connectingLabel => 'कनेक्ट हो रहा है…';

  @override
  String connectingTo(Object device) {
    return 'कनेक्ट हो रहा है - $device';
  }

  @override
  String get connectingToTheCloudRelay => 'क्लाउड रिले से कनेक्ट हो रहा है';

  @override
  String connectionException(Object error) {
    return 'कनेक्शन में गड़बड़ी: $error';
  }

  @override
  String get connectionFailed => 'कनेक्शन विफल';

  @override
  String get connectionLost => 'कनेक्शन टूट गया';

  @override
  String get connectionPromptsOff => 'कनेक्शन पुष्टि का पॉप-अप बंद है';

  @override
  String get connectionPromptsOn => 'कनेक्शन पुष्टि का पॉप-अप चालू है';

  @override
  String connectionRejectedReason(Object reason) {
    return 'कनेक्शन अस्वीकार हुआ - $reason';
  }

  @override
  String get ipv6Direct => 'सीधा IPv6 कनेक्शन';

  @override
  String get ipv6DirectHint =>
      'नए सीधे IPv6 कनेक्शन के लिए दोनों डिवाइस पर यह विकल्प चालू करें। डिफ़ॉल्ट रूप से IPv4 P2P और लोकल नेटवर्क पर हमेशा IPv4 इस्तेमाल होता है।';

  @override
  String get conservativeNatPunch => 'सीमित होल पंचिंग मोड';

  @override
  String get constantFrameRateHint =>
      'स्क्रीन स्थिर रहने पर भी तय फ़्रेम दर से वीडियो भेजें।';

  @override
  String get contactingTheHost => 'होस्ट से संपर्क हो रहा है';

  @override
  String get continueLabel => 'आगे';

  @override
  String get controlling => 'नियंत्रित कर रहे हैं';

  @override
  String get controlCenter => 'कंट्रोल सेंटर';

  @override
  String get controlPartnerDevice => 'साथी का डिवाइस दूर से नियंत्रित करें';

  @override
  String get controlThisDevice => 'इस डिवाइस का रिमोट कंट्रोल';

  @override
  String get controller => 'कंट्रोलर चुनें';

  @override
  String controllerAndHost(Object controller, Object host) {
    return '$controller दूर से $host को नियंत्रित कर रहा है';
  }

  @override
  String get controllerBehavior => 'गेमपैड कंट्रोल का व्यवहार';

  @override
  String get controllerHostOnly => 'सिर्फ़ क्लाइंट → होस्ट';

  @override
  String get copied => 'कॉपी हो गया ✓';

  @override
  String get copyAndPasteBothWays => 'दोनों दिशाओं में कॉपी-पेस्ट';

  @override
  String get copyClose => 'कॉपी करके बंद करें';

  @override
  String get copyDeviceId => 'पहचान कोड कॉपी करें';

  @override
  String get copySetupKey => 'सेटअप कुंजी कॉपी करें';

  @override
  String get copyShare => 'कॉपी करके शेयर करें';

  @override
  String get couldNotChangeThisMacosSetting =>
      'macOS की यह सेटिंग नहीं बदल सकी।';

  @override
  String get couldNotCheckForUpdates => 'अपडेट नहीं जाँच सके';

  @override
  String get couldNotConnectToCloudRelay => 'क्लाउड रिले से कनेक्ट नहीं हुआ';

  @override
  String get couldNotConnectToTheRemoteDevice =>
      'रिमोट कंट्रोल के लिए कनेक्शन नहीं बना।';

  @override
  String get couldNotGenerateQrCode => 'QR कोड नहीं बना';

  @override
  String get couldNotGetTheTwoStepVerificationKey =>
      'दो चरणों में पुष्टि की कुंजी नहीं मिली';

  @override
  String get couldNotLoadHistory => 'रिकॉर्ड नहीं मिले';

  @override
  String get couldNotLoadTheNativeEngine =>
      'रिमोट कंट्रोल मॉड्यूल लोड नहीं हुआ। Osmium दोबारा खोलकर फिर कोशिश करें।';

  @override
  String get couldNotOpenBrowser => 'ब्राउज़र नहीं खुला';

  @override
  String get couldNotOpenFileTransfer => 'फ़ाइल ट्रांसफ़र विंडो नहीं खुली';

  @override
  String get couldNotOpenSessionWindow => 'रिमोट कंट्रोल विंडो नहीं खुली';

  @override
  String get couldNotOpenSystemSettings => 'सिस्टम सेटिंग नहीं खुली';

  @override
  String get couldNotOpenTheFolderPicker => 'फ़ोल्डर चुनने की विंडो नहीं खुली।';

  @override
  String get couldNotOpenTheLink => 'लिंक नहीं खुला';

  @override
  String get couldNotReadAppVersion => 'सॉफ़्टवेयर वर्शन नहीं पढ़ सके';

  @override
  String get couldNotReadHostPermissionsTryAgain =>
      'अभी होस्ट की अनुमतियाँ नहीं पढ़ सके। फिर कोशिश करें।';

  @override
  String get couldNotReadImage => 'तस्वीर नहीं पढ़ सके';

  @override
  String get couldNotReadImageChooseADifferentImage =>
      'चुनी तस्वीर नहीं पढ़ सके। दूसरी तस्वीर चुनें।';

  @override
  String get couldNotSignOutThisDevice => 'डिवाइस से साइन आउट नहीं हुआ';

  @override
  String get couldNotStartLinking => 'लिंक करना शुरू नहीं हुआ';

  @override
  String get couldNotStartTheExtendedDisplayStream =>
      'होस्ट पर अतिरिक्त स्क्रीन की स्ट्रीम शुरू नहीं हुई';

  @override
  String get couldnTCreateTheLoginKey => 'साइन इन कुंजी नहीं बनी';

  @override
  String get couldnTFindTheAccount => 'खाता नहीं मिला';

  @override
  String get couldnTGetTheLoginKey => 'साइन इन कुंजी नहीं मिली';

  @override
  String get couldnTLoadLinkedPlatformAccounts =>
      'दूसरी सेवाओं के लिंक किए खातों की जानकारी नहीं मिली';

  @override
  String get couldnTLoadQuickLaunchApps => 'क्विक स्टार्ट सूची नहीं मिली';

  @override
  String get couldnTLoadTheAccount => 'खाते की जानकारी नहीं मिली';

  @override
  String get couldnTLoadTheDeviceList => 'डिवाइस सूची नहीं मिली';

  @override
  String get couldnTRemoveTheLoginKey => 'साइन इन कुंजी नहीं हटी';

  @override
  String get couldnTRemoveTheRecoveryEmail => 'रिकवरी ईमेल नहीं हटा';

  @override
  String get couldnTSend => 'नहीं भेजा जा सका';

  @override
  String get couldnTSendTheCode => 'कोड नहीं भेजा जा सका';

  @override
  String get couldnTSetThePassword => 'पासवर्ड सेट नहीं हुआ';

  @override
  String get couldnTStartLinkingPleaseTryAgain =>
      'लिंक करना शुरू नहीं हुआ। फिर कोशिश करें।';

  @override
  String get couldnTStartTheSignInPleaseTryAgain =>
      'साइन इन शुरू नहीं हुआ। फिर कोशिश करें।';

  @override
  String get couldnTUnlinkPleaseTryAgain => 'लिंक नहीं हटा। फिर कोशिश करें।';

  @override
  String get couldnTUpdateTheEmail => 'ईमेल अपडेट नहीं हुआ';

  @override
  String get couldnTUpdateTheProfile => 'प्रोफ़ाइल अपडेट नहीं हुई';

  @override
  String get couldnTUpdateTheRecoveryEmail => 'रिकवरी ईमेल अपडेट नहीं हुआ';

  @override
  String get create => 'बनाएँ';

  @override
  String get createAccount => 'नया खाता बनाएँ';

  @override
  String get cropAvatar => 'फ़ोटो क्रॉप करें';

  @override
  String get cropAvatarReset => 'रीसेट करें';

  @override
  String get cropAvatarRotate => 'घुमाएँ';

  @override
  String get currentEmail => 'मौजूदा ईमेल';

  @override
  String get custom => 'कस्टम';

  @override
  String get customFrameRate => 'कस्टम फ़्रेम दर';

  @override
  String get customResolution => 'कस्टम रिज़ॉल्यूशन';

  @override
  String customResolutionLabel(Object width, Object height) {
    return 'कस्टम - $width×$height';
  }

  @override
  String get dPadDown => 'डी-पैड ↓';

  @override
  String get dPadLeft => 'डी-पैड ←';

  @override
  String get dPadRight => 'डी-पैड →';

  @override
  String get dPadUp => 'डी-पैड ↑';

  @override
  String get dailySessionLimit =>
      'आज के रिमोट सत्रों की संख्या सुरक्षा जाँच की सीमा तक पहुँच गई। पहले पुष्टि करें कि आप इंसान हैं।';

  @override
  String get dark => 'गहरी';

  @override
  String defaultServerName(Object server) {
    return 'डिफ़ॉल्ट आधिकारिक सर्वर ($server)';
  }

  @override
  String get deleteAccount => 'खाता मिटाएँ';

  @override
  String deleteItemPrompt(Object name) {
    return '“$name” हटाएँ?';
  }

  @override
  String get deny => 'अस्वीकार करें';

  @override
  String get destinationExistsOrFolderChanged =>
      'फ़ाइल पहले से है या फ़ोल्डर बदल गया';

  @override
  String get destinationFolderChanged => 'गंतव्य फ़ोल्डर बदल गया';

  @override
  String get detailsMode => 'विस्तृत';

  @override
  String get detectedNetworkAdapter => 'पहचाने गए भौतिक नेटवर्क अडैप्टर';

  @override
  String get device => 'डिवाइस';

  @override
  String get deviceAnnotationsSaveFailed =>
      'सेव नहीं हुआ। बाद में फिर कोशिश करें।';

  @override
  String get deviceConfirmationTimedOut => 'डिवाइस की पुष्टि का समय खत्म';

  @override
  String get deviceDisplayName => 'इस डिवाइस का डिसप्ले नाम';

  @override
  String deviceFingerprint(Object fingerprint) {
    return 'डिवाइस फ़िंगरप्रिंट  $fingerprint';
  }

  @override
  String get deviceId => 'इस डिवाइस की आईडी';

  @override
  String get deviceIdConflictPleaseTryAgain =>
      'डिवाइस आईडी में टकराव है। फिर कोशिश करें।';

  @override
  String get deviceNameUpdated => 'डिवाइस का नाम बदल गया';

  @override
  String get deviceNote => 'डिवाइस का नोट';

  @override
  String get deviceOperationFailed =>
      'कार्रवाई पूरी नहीं हुई। नेटवर्क और उस कंप्यूटर की स्थिति जाँचकर फिर कोशिश करें।';

  @override
  String get deviceRemoved => 'डिवाइस हट गया';

  @override
  String get deviceSignedOut => 'डिवाइस पर खाते से साइन आउट हो गया';

  @override
  String get deviceStatusChangedRefreshAndTryAgain =>
      'डिवाइस की स्थिति बदल गई। रीफ़्रेश करके फिर कोशिश करें।';

  @override
  String get deviceTagBlue => 'नीला';

  @override
  String get deviceTagColor => 'टैग का रंग';

  @override
  String get deviceTagGreen => 'हरा';

  @override
  String get deviceTagNone => 'डिफ़ॉल्ट रंग';

  @override
  String get deviceTagOrange => 'नारंगी';

  @override
  String get deviceTagPurple => 'बैंगनी';

  @override
  String get deviceTagRed => 'लाल';

  @override
  String get deviceUnavailable => 'डिवाइस अभी उपलब्ध नहीं है';

  @override
  String get devices => 'डिवाइस मैनेज करें';

  @override
  String directAndRelayFailed(Object directError, Object relayError) {
    return 'कनेक्शन विफल ($directError, $relayError)';
  }

  @override
  String directConnectionRetry(Object attempt, Object total) {
    return 'सीधे कनेक्शन की फिर कोशिश हो रही है (प्रयास $attempt/$total)...';
  }

  @override
  String get directP2PConnectionFailed => 'सीधा कनेक्शन/P2P प्रयास विफल';

  @override
  String get directVideoUdpPacketSize =>
      'सीधे कनेक्शन के वीडियो UDP पैकेट का आकार';

  @override
  String get directoryListingExpired =>
      'रिमोट फ़ोल्डर बदल गया या सूची पुरानी है। रीफ़्रेश करें।';

  @override
  String get disablePrivacyScreen => 'प्राइवेसी स्क्रीन बंद करें';

  @override
  String get disabled => 'बंद';

  @override
  String get disconnect => 'डिसकनेक्ट करें';

  @override
  String get disconnectAndBlockHint =>
      'मौजूदा रिमोट सत्र खत्म होगा। उस खाते से आपके खाते के किसी भी डिवाइस को नियंत्रित नहीं कर सकेंगे।';

  @override
  String get disconnectDisplay => 'अतिरिक्त स्क्रीन डिसकनेक्ट करें';

  @override
  String get disconnectLabel => 'रिमोट कनेक्शन काटें';

  @override
  String get disconnectRemoteControl => 'रिमोट कंट्रोल बंद करें';

  @override
  String get displayAlreadyConnected =>
      'डिवाइस पहले से अतिरिक्त स्क्रीन के तौर पर जुड़ा है';

  @override
  String displayAlreadyConnectedLabel(Object device) {
    return '“$device” अतिरिक्त स्क्रीन के तौर पर कनेक्ट है';
  }

  @override
  String get displayDeviceBusy =>
      'डिवाइस व्यस्त है। इसे अभी अतिरिक्त स्क्रीन नहीं बना सकते।';

  @override
  String get displayInvitationDeclined =>
      'दूसरे पक्ष ने अतिरिक्त स्क्रीन के तौर पर कनेक्ट होने से मना कर दिया';

  @override
  String displayInviteAccepted(Object device) {
    return '“$device” ने स्वीकार किया। अतिरिक्त स्क्रीन जुड़ रही है…';
  }

  @override
  String displayInviteFailed(Object error) {
    return 'आमंत्रण विफल: $error';
  }

  @override
  String displayInviteSent(Object device) {
    return '“$device” को अतिरिक्त स्क्रीन का आमंत्रण भेजा गया। उस डिवाइस पर पुष्टि करें…';
  }

  @override
  String get displayMenu => 'मॉनिटर';

  @override
  String get displayName => 'डिसप्ले नाम';

  @override
  String get displayNameChangeCooldown =>
      'नाम अभी बदला गया था। बाद में फिर कोशिश करें।';

  @override
  String displayNameRetry(Object remaining) {
    return '$remaining बाद नाम बदलें।';
  }

  @override
  String get displaySettings => 'सिस्टम डिसप्ले सेटिंग';

  @override
  String get download => 'डाउनलोड करें';

  @override
  String get downloadComplete => 'डाउनलोड पूरा हुआ';

  @override
  String get downloadIncompleteOrFileAlreadyExists =>
      'डाउनलोड अधूरा है या फ़ाइल पहले से मौजूद है';

  @override
  String get dragToRepositionScrollOrSlideToZoom =>
      'खींचकर जगह बदलें। व्हील या स्लाइडर से ज़ूम करें।';

  @override
  String get drives => 'डिस्क सूची';

  @override
  String get duplicateFilename => 'इस नाम की फ़ाइल पहले से है';

  @override
  String durationHours(Object hours) {
    return '$hours घंटे';
  }

  @override
  String durationHoursMinutes(Object hours, Object minutes) {
    return '$hours घंटे $minutes मिनट';
  }

  @override
  String durationMinutes(Object minutes) {
    return '$minutes मिनट';
  }

  @override
  String durationMinutesSeconds(Object minutes, Object seconds) {
    return '$minutes मिनट $seconds सेकंड';
  }

  @override
  String durationSeconds(Object seconds) {
    return '$seconds सेकंड';
  }

  @override
  String get edit => 'बदलें';

  @override
  String get editDeviceAnnotations => 'नोट और रंग का टैग';

  @override
  String get editMapping => 'पोर्ट फ़ॉरवर्डिंग बदलें';

  @override
  String get editMappingText => 'मैपिंग टेक्स्ट बदलें';

  @override
  String get editText => 'टेक्स्ट बदलें';

  @override
  String get email => 'ईमेल';

  @override
  String get emailAddress => 'ईमेल';

  @override
  String get emailAddressDoesNotMatch => 'ईमेल पते मेल नहीं खाते';

  @override
  String emailChangeCooldown(Object remaining) {
    return 'ईमेल हर 24 घंटे में एक बार बदल सकते हैं। $remaining बाद फिर कोशिश करें।';
  }

  @override
  String get emailChangeLimit =>
      'ईमेल हर 24 घंटे में एक बार बदल सकते हैं। बाद में फिर कोशिश करें।';

  @override
  String get emailNotLinked => 'ईमेल लिंक नहीं है';

  @override
  String get emailVerificationCode => 'ईमेल का पुष्टि कोड';

  @override
  String get emailCodeSpamHint =>
      'कोड मँगाने के बाद ईमेल न मिले तो स्पैम फ़ोल्डर देखें।';

  @override
  String get enable2Fa => '2FA चालू करें';

  @override
  String get enableClipboardFilePastingByDefault =>
      'डिफ़ॉल्ट रूप से क्लिपबोर्ड से फ़ाइलें पेस्ट करने दें';

  @override
  String get enableFixedSecurityCode => 'स्थायी सुरक्षा कोड चालू करें';

  @override
  String enableGamepadMapping(Object mapping) {
    return 'फ़ॉरवर्डिंग $mapping चालू करें';
  }

  @override
  String get enableInput => 'इनपुट चालू करें';

  @override
  String get enableMicrophoneMayPlayOnHost =>
      'माइक्रोफ़ोन चालू करें (होस्ट पर आवाज़ सुनाई दे सकती है)';

  @override
  String get enablePrivacyScreen => 'प्राइवेसी स्क्रीन चालू करें';

  @override
  String get enableSharedClipboardByDefault =>
      'डिफ़ॉल्ट रूप से क्लिपबोर्ड शेयरिंग चालू करें';

  @override
  String get enableTargetFileTransfer =>
      'रिमोट डिवाइस पर स्वतंत्र फ़ाइल ट्रांसफ़र चालू करें। पहले से चालू हो तो देखें कि डिवाइस और सर्वर रिमोट कंट्रोल बंद होने पर भी फ़ाइल ट्रांसफ़र का समर्थन करते हैं।';

  @override
  String get enableWindowsFileTransfer =>
      'स्वतंत्र फ़ाइल ट्रांसफ़र बंद है। रिमोट Windows कंप्यूटर पर “सेटिंग → स्वतंत्र फ़ाइल ट्रांसफ़र” में इसे चालू करें।';

  @override
  String get encoderMode => 'एन्कोडर मोड';

  @override
  String get encodingScaleHint =>
      'सीमा से बड़ा वीडियो स्ट्रीम में उसी अनुपात में छोटा किया जाता है। मॉनिटर का असल रिज़ॉल्यूशन नहीं बदलता।';

  @override
  String get encodingSizeHint =>
      'वीडियो सीमा से बड़ा होने पर उसी अनुपात में छोटा होगा। रिमोट मॉनिटर का रिज़ॉल्यूशन नहीं बदलेगा।';

  @override
  String get encryptedTransport => 'एन्क्रिप्टेड ट्रांसफ़र';

  @override
  String get encryptionScopeHint =>
      'सर्वर पर एन्क्रिप्शन ज़रूरी है तो यह विकल्प बंद होने पर भी कनेक्शन एन्क्रिप्ट होगा।';

  @override
  String get engineIsnTReady => 'इंजन तैयार नहीं है';

  @override
  String get enter065535 => '0 से 65535 तक डालें';

  @override
  String get enter6DigitCode => '6 अंकों का पुष्टि कोड डालें।';

  @override
  String get enterAFolderOrApplicationPathExeApp =>
      'फ़ोल्डर या ऐप का पाथ डालें (.exe, .app)';

  @override
  String get enterANameAValidHostAndPorts =>
      'नाम, मान्य गंतव्य पता और 1 से 65535 के बीच पोर्ट डालें।';

  @override
  String get enterAValidEmailAddress => 'मान्य ईमेल पता डालें';

  @override
  String get enterAnAbsoluteLocalFolderPath =>
      'स्थानीय फ़ोल्डर का पूरा पाथ डालें';

  @override
  String get enterAnotherDeviceS9DigitId =>
      'दूसरे डिवाइस की 9 अंकों की आईडी डालें';

  @override
  String get enterAtLeast8Characters => 'कम से कम 8 वर्ण का पासवर्ड डालें';

  @override
  String get enterDeviceId => 'डिवाइस आईडी डालें';

  @override
  String get enterEmailAddress => 'ईमेल पता डालें';

  @override
  String enterFpsRange(Object min, Object max) {
    return '$min से $max FPS तक डालें';
  }

  @override
  String get enterLoginKeyStartingWithOsmk =>
      'osmk_ से शुरू होने वाली साइन इन कुंजी डालें';

  @override
  String get enterPassword => 'पासवर्ड डालें';

  @override
  String enterRangeFromOne(Object max) {
    return '1 से $max तक डालें';
  }

  @override
  String get enterRecoveryEmail => 'रिकवरी ईमेल डालें';

  @override
  String get enterText => 'टेक्स्ट लिखें';

  @override
  String get enterTextLabel => 'टेक्स्ट लिखें…';

  @override
  String get enterThe6DigitEmailCode => 'ईमेल का 6 अंकों का कोड डालें।';

  @override
  String get enterTheCodeFromYourAuthenticator =>
      'Authenticator ऐप में दिख रहा कोड डालें';

  @override
  String get enterYourLoginKey => 'साइन इन कुंजी डालें।';

  @override
  String get escReleasesTheMouse => 'माउस छोड़ने के लिए Esc';

  @override
  String get establishingADirectConnection => 'सीधा नेटवर्क कनेक्शन बन रहा है';

  @override
  String get exitFullscreen => 'फ़ुल स्क्रीन से बाहर निकलें';

  @override
  String get exitPrivacyModeShortcut =>
      'प्राइवेसी स्क्रीन बंद करने और डिसकनेक्ट करने के लिए इस कंप्यूटर पर ⌃⌥⇧P दबाएँ।';

  @override
  String get extendThisScreen => 'इस कंप्यूटर की अतिरिक्त स्क्रीन बनाएँ';

  @override
  String get extendedDisplay => 'एक्सटेंडेड डिसप्ले';

  @override
  String get extendedDisplayChange => 'बदलें';

  @override
  String get extendedDisplaySameAccount =>
      'वायरलेस एक्सटेंडेड डिसप्ले सिर्फ़ एक ही खाते के डिवाइस पर चलता है।';

  @override
  String get externalQr => ' - बाहरी स्कैन';

  @override
  String get failedToInitializeTheTransport =>
      'नेटवर्क ट्रांसफ़र शुरू नहीं हुआ';

  @override
  String get failedToInitializeTheVideoCanvas =>
      'रिमोट स्क्रीन नहीं दिख रही। फिर कनेक्ट करें।';

  @override
  String get failedToStartTheDecoder => 'डिकोडिंग सत्र शुरू नहीं हुआ';

  @override
  String get fileAccess => 'फ़ाइल ऐक्सेस';

  @override
  String get fileAccessRevoked => 'फ़ाइल ट्रांसफ़र की अनुमति वापस ले ली गई';

  @override
  String get fileAlreadyExistsChooseAnotherLocalFolder =>
      'इस डिवाइस पर उसी नाम की फ़ाइल है। दूसरा फ़ोल्डर चुनें।';

  @override
  String get fileChangedBeforeTransfer => 'ट्रांसफ़र से पहले फ़ाइल बदल गई';

  @override
  String get fileChannelConnected => 'फ़ाइल चैनल कनेक्ट है';

  @override
  String get fileChannelDisconnected => 'फ़ाइल चैनल डिसकनेक्ट है';

  @override
  String get fileDirectConnectionFailed =>
      'सीधा P2P कनेक्शन नहीं बना। फ़ाइल ट्रांसफ़र सिर्फ़ P2P पर होता है।';

  @override
  String get fileOperationTimedOut => 'फ़ाइल कार्रवाई का समय खत्म हो गया';

  @override
  String get fileProviderSettingsHint =>
      'Finder में ट्रांसफ़र की प्रगति देखने के लिए “Login Items & Extensions” में Osmium फ़ाइल प्रोवाइडर चालू करें।';

  @override
  String get fileReadyToPaste => 'फ़ाइल पेस्ट करने के लिए तैयार है';

  @override
  String get fileSaveConflict =>
      'फ़ाइल सेव नहीं हो सकी। फ़ाइल पहले से है या डिस्क उपलब्ध नहीं है।';

  @override
  String get fileTooLarge => 'फ़ाइल बहुत बड़ी है';

  @override
  String get fileTransfer => 'फ़ाइल ट्रांसफ़र';

  @override
  String get fileTransferComplete => 'फ़ाइल ट्रांसफ़र पूरा हुआ';

  @override
  String get fileTransferDisconnected => 'फ़ाइल ट्रांसफ़र कनेक्शन टूट गया';

  @override
  String get fileTransferFailed => 'फ़ाइल ट्रांसफ़र विफल';

  @override
  String fileTransferTitle(Object device) {
    return 'फ़ाइल ट्रांसफ़र - $device';
  }

  @override
  String get fixedCodeLengthHint =>
      'स्थायी सुरक्षा कोड में कम से कम 4 वर्ण होने चाहिए।';

  @override
  String get fixedFrameRate => 'स्थिर फ़्रेम दर पर स्ट्रीम करें';

  @override
  String get fixedSecurityCode => 'स्थायी सुरक्षा कोड इस्तेमाल करें';

  @override
  String get fixedSecurityCodeLabel => 'स्थायी सुरक्षा कोड';

  @override
  String get folderPath => 'फ़ोल्डर पाथ';

  @override
  String get folderUnavailable => 'फ़ोल्डर उपलब्ध नहीं है';

  @override
  String get frameRateLimit => 'फ़्रेम दर की सीमा';

  @override
  String get fullControl => 'कीबोर्ड और माउस से नियंत्रण';

  @override
  String get fullscreen => 'फ़ुल स्क्रीन';

  @override
  String get fullscreenLabel => 'फ़ुल स्क्रीन व्यू';

  @override
  String gamepadBindingAssigned(Object button, Object target) {
    return '[$button] को $target से जोड़ा गया';
  }

  @override
  String gamepadBindingCleared(Object button) {
    return '[$button] की मैपिंग हटा दी गई';
  }

  @override
  String gamepadListening(Object button) {
    return '[$button] के लिए इनपुट का इंतज़ार है - गेमपैड पर बटन दबाएँ या स्टिक हिलाएँ...';
  }

  @override
  String get gamepadMapper => 'गेमपैड मैपिंग';

  @override
  String get gamepadTestHint =>
      'मैपिंग बदलने के लिए गेमपैड के चित्र में कोई बटन या स्टिक चुनें।';

  @override
  String get general => 'सामान्य';

  @override
  String get generate => 'रैंडम नाम बनाएँ';

  @override
  String get generatedMapping => 'मैपिंग का प्रीव्यू';

  @override
  String get grantAccess => 'अनुमति दें';

  @override
  String get grantFileAccess => 'फ़ाइल ऐक्सेस की अनुमति दें';

  @override
  String get grantMicrophoneAccess => 'माइक्रोफ़ोन की अनुमति दें।';

  @override
  String get granted => 'अनुमति मिली';

  @override
  String get guide => 'Guide होम बटन';

  @override
  String get hardwareEncoderUnavailable =>
      'होस्ट पर हार्डवेयर एन्कोडिंग उपलब्ध नहीं है। ऑटो एन्कोडिंग चुनें या ग्राफ़िक्स ड्राइवर जाँचें।';

  @override
  String get hardwareEncoding => 'हार्डवेयर एन्कोडिंग';

  @override
  String get hdrStreaming => 'HDR स्ट्रीमिंग';

  @override
  String get hdrStreamingHint =>
      'होस्ट पर HDR चालू हो तो 10-बिट PQ स्ट्रीमिंग और ऑटो टोन मैपिंग चालू करें।';

  @override
  String get hideCode => 'कोड छिपाएँ';

  @override
  String get hidePerformanceStats => 'परफ़ॉर्मेंस आँकड़े छिपाएँ';

  @override
  String get holdStartForGamepadMouse =>
      'गेमपैड से माउस चलाने के लिए Start दबाकर रखें';

  @override
  String hostCodecUnsupported(Object codec) {
    return 'होस्ट पर मौजूदा $codec एन्कोडिंग मोड समर्थित नहीं है';
  }

  @override
  String get hostControllerOnly => 'सिर्फ़ होस्ट → क्लाइंट';

  @override
  String get hostDirectVideoUdpPacketSize =>
      'होस्ट पर सीधे कनेक्शन के वीडियो UDP पैकेट का आकार';

  @override
  String hostEncoderInitFailed(Object codec) {
    return 'होस्ट पर $codec वीडियो एन्कोडर शुरू नहीं हुआ';
  }

  @override
  String get hostEncoderStopped =>
      'होस्ट का वीडियो एन्कोडर जवाब नहीं दे रहा था। कनेक्शन बंद हो गया। फिर कनेक्ट करें।';

  @override
  String hostEncoderUnavailable(Object codec) {
    return 'होस्ट पर $codec हार्डवेयर एन्कोडिंग समर्थित नहीं है या शुरू नहीं हुई। कोडेक बदलें या ऑटो एन्कोडिंग चुनें।';
  }

  @override
  String get hostEncryptionMismatch =>
      'एन्क्रिप्शन सेटिंग अलग हैं। दोनों डिवाइस पर इसे चालू या दोनों पर बंद करें।';

  @override
  String get hostEndedTheSession => 'होस्ट ने कनेक्शन बंद कर दिया';

  @override
  String get hostEngineUnavailable => 'होस्ट इंजन उपलब्ध नहीं है।';

  @override
  String get hostPermissionsExpired =>
      'होस्ट की अनुमति अमान्य हो गई। “रिमोट कनेक्शन की अनुमति दें” चुनें।';

  @override
  String get hostScreenCaptureInitializationFailed =>
      'होस्ट पर स्क्रीन कैप्चर शुरू नहीं हुआ';

  @override
  String get hostTimedOut => 'होस्ट के जवाब का समय खत्म';

  @override
  String get hostTransferPermissionHint =>
      'रिमोट डिवाइस पर स्वतंत्र फ़ाइल ट्रांसफ़र बंद है। उसकी सेटिंग में अनुमतियाँ जाँचें।';

  @override
  String get hostVideoEncoderInitializationFailed =>
      'होस्ट पर वीडियो एन्कोडर शुरू नहीं हुआ';

  @override
  String get hostVirtualAudioDriverIsUnavailable =>
      'होस्ट का वर्चुअल ऑडियो ड्राइवर तैयार नहीं है। अभी चालू नहीं कर सकते।';

  @override
  String get hostingRequiresMacos123OrLater =>
      'इस Mac को नियंत्रित करने के लिए macOS 12.3 या नया वर्शन चाहिए।';

  @override
  String get imagesMustBe20MbOrSmaller =>
      'तस्वीर 20 MB से बड़ी नहीं होनी चाहिए';

  @override
  String get inProgress => 'जारी';

  @override
  String get inReview => 'समीक्षा जारी है';

  @override
  String get inUse => 'नियंत्रण में';

  @override
  String get incoming => 'होस्ट';

  @override
  String get incomingConnectionAlerts => 'रिमोट कनेक्शन की सूचना';

  @override
  String incomingConnectionPrompt(
    Object device,
    Object deviceId,
    Object action,
    Object ip,
  ) {
    return 'डिवाइस “$device” - $deviceId ने “$action” का अनुरोध किया है।\nस्रोत IP: $ip\n\nकनेक्शन की अनुमति दें?';
  }

  @override
  String get incomingRemoteControlRequest => 'रिमोट कंट्रोल का अनुरोध';

  @override
  String get incompatibleRemoteVersions =>
      'दोनों डिवाइस के Osmium वर्शन संगत नहीं हैं। दोनों पर Osmium अपडेट करके फिर कोशिश करें।';

  @override
  String get incorrect2FaCodePleaseTryAgain =>
      'एक बार इस्तेमाल होने वाला कोड गलत है। फिर कोशिश करें।';

  @override
  String get incorrectAccessCode =>
      'रिमोट कंट्रोल कोड गलत है। दूसरे पक्ष ने कनेक्शन अस्वीकार कर दिया।';

  @override
  String get incorrectCode => 'पुष्टि कोड गलत है';

  @override
  String get incorrectEmailOrPassword => 'ईमेल पता या पासवर्ड गलत है';

  @override
  String get inputControlNotAllowed =>
      'डिवाइस ने अभी कीबोर्ड और माउस से नियंत्रण की अनुमति नहीं दी है';

  @override
  String get interfaceLanguage => 'इंटरफ़ेस की भाषा';

  @override
  String get invalidAccessCode => 'ऐक्सेस कोड अमान्य है';

  @override
  String get invalidAuthorizationSession => 'अनुमति सत्र अमान्य है';

  @override
  String get invalidDeviceId => 'रिमोट डिवाइस का पहचान कोड अमान्य है';

  @override
  String get invalidOrRevokedLoginKey =>
      'साइन इन कुंजी अमान्य है या हटा दी गई है';

  @override
  String get invalidQrSession => 'स्कैन सत्र अमान्य है';

  @override
  String get invalidResumeRequest =>
      'ट्रांसफ़र फिर शुरू करने का अनुरोध अमान्य है';

  @override
  String get invalidServerAddress =>
      'मान्य सर्वर पता डालें या डिफ़ॉल्ट आधिकारिक सर्वर के लिए खाली छोड़ें।';

  @override
  String get invalidSessionOrAccessDenied =>
      'साइन इन अमान्य है या इस डिवाइस को नियंत्रित करने की अनुमति नहीं है';

  @override
  String get invalidSignInQrCode => 'साइन इन QR कोड मौजूद नहीं है या अमान्य है';

  @override
  String invertedAxis(Object axis) {
    return '$axis (उलटी दिशा)';
  }

  @override
  String get inviting => 'आमंत्रण भेज रहे हैं…';

  @override
  String itemCount(Object count) {
    return '$count आइटम';
  }

  @override
  String get keyGenerationFailed => 'कुंजी नहीं बनी';

  @override
  String get keyNegotiationFailed => 'कुंजी पर सहमति नहीं बनी';

  @override
  String get keyboardAndMouse => 'कीबोर्ड और माउस कंट्रोल';

  @override
  String get keyboardMousePermissionHint =>
      'सिस्टम पॉप-अप में कीबोर्ड और माउस दोनों के नियंत्रण की अनुमति दें।';

  @override
  String get lanAddress => 'कंप्यूटर का लोकल IPv4 पता';

  @override
  String get lanAllow => 'कोड मेल खाते हैं, पेयर करें';

  @override
  String get lanAllowControl =>
      'लोकल नेटवर्क के डिवाइस को यह डिवाइस नियंत्रित करने दें';

  @override
  String get lanAuthorized => 'नियंत्रण की अनुमति वाले डिवाइस';

  @override
  String get lanBusy => 'डिवाइस व्यस्त है। बाद में फिर कोशिश करें।';

  @override
  String get lanPairingRateLimited =>
      'पेयरिंग के बहुत अनुरोध मिले। बाद में फिर कोशिश करें।';

  @override
  String get lanInvalidPairingCode =>
      'पेयरिंग QR कोड अमान्य है। कंप्यूटर पर दिख रहा कोड फिर स्कैन करें।';

  @override
  String get lanConnected => 'लोकल नेटवर्क से कनेक्ट है';

  @override
  String get lanConnecting => 'लोकल नेटवर्क पर सीधा कनेक्शन बन रहा है';

  @override
  String get lanControlHint =>
      'चालू होने पर आसपास के डिवाइस पेयरिंग माँग सकते हैं। कोड मिलाकर अनुमति देने के बाद ही कनेक्शन बनेगा।';

  @override
  String get lanDenied => 'पेयरिंग या कनेक्शन रद्द हो गया।';

  @override
  String get lanDirectHint => 'नहीं मिला। सीधे कनेक्ट करके देखें।';

  @override
  String get lanDisconnected => 'लोकल नेटवर्क कनेक्शन टूट गया';

  @override
  String get lanEnableHostFirst =>
      'पहले इस डिवाइस पर रिमोट कंट्रोल चालू करें और सिस्टम की अनुमति दें।';

  @override
  String get lanForgetHint => 'अगले कनेक्शन पर फिर पेयर करना होगा।';

  @override
  String get lanFull =>
      'पेयरिंग सूची भर गई। जिन डिवाइस का इस्तेमाल नहीं करते उन्हें हटाएँ।';

  @override
  String get lanHostOnly => 'सिर्फ़ इस डिवाइस को नियंत्रित करने की अनुमति';

  @override
  String get lanShowPairingQr => 'फ़ोन से QR कोड स्कैन करके पेयर करें';

  @override
  String get lanHidePairingQr => 'QR कोड छिपाएँ';

  @override
  String get lanPairingQrHint =>
      'उसी लोकल नेटवर्क के फ़ोन पर Osmium का स्कैनर खोलें। स्कैन होते ही पेयरिंग की अनुमति मिलती है, इसलिए कोड सिर्फ़ भरोसेमंद डिवाइस को दिखाएँ। QR कोड हर मिनट बदलता है और एक बार इस्तेमाल करने या छिपाने पर अमान्य हो जाता है।';

  @override
  String get lanPairingQrNoNetwork =>
      'कोई मान्य लोकल IPv4 पता नहीं मिला। लोकल नेटवर्क से कनेक्ट करें।';

  @override
  String get lanIdentityMismatch =>
      'डिवाइस सर्टिफ़िकेट मेल नहीं खाता। दूसरे डिवाइस की पहचान जाँचें।';

  @override
  String get lanIncoming => 'लोकल नेटवर्क पेयरिंग अनुरोध मिला';

  @override
  String get lanIncomingHint =>
      'पेयरिंग के बाद यह डिवाइस लोकल नेटवर्क से इस कंप्यूटर का ऐक्सेस पा सकेगा। नियंत्रक पर वही पेयरिंग कोड दिखे तभी अनुमति दें।';

  @override
  String get lanInvalidAddress =>
      'उसी लोकल नेटवर्क का IPv4 पता और 1024 से 65535 तक का पोर्ट इस्तेमाल करें।';

  @override
  String get lanMedia => 'लोकल नेटवर्क पर एन्क्रिप्टेड स्ट्रीम नहीं बन सकी।';

  @override
  String get lanNearbyAndPaired => 'आसपास के और पेयर किए गए कंप्यूटर';

  @override
  String get lanNoPeers =>
      'कंप्यूटर नहीं मिला। उस कंप्यूटर पर लोकल नेटवर्क कंट्रोल चालू करें या लोकल पता खुद डालें।';

  @override
  String get lanNotPaired => 'पेयर नहीं है';

  @override
  String get lanPair => 'पेयर करें';

  @override
  String get lanPairClosed =>
      'पुराने वर्शन वाले होस्ट पर नए डिवाइस से पेयरिंग की अनुमति दें या क्लाइंट अपडेट करें।';

  @override
  String get lanPort => 'पोर्ट';

  @override
  String get lanProbe => 'पता लगाएँ';

  @override
  String get lanReject => 'पेयरिंग हटाएँ';

  @override
  String get lanRevoke => 'अनुमति वापस लें';

  @override
  String get lanRevoked =>
      'डिवाइस को अनुमति नहीं है। पुरानी पेयरिंग हटाकर फिर पेयर करें।';

  @override
  String get lanSaved => 'पेयर है';

  @override
  String get lanScanning => 'पता लगा रहे हैं';

  @override
  String get lanSearch => 'फिर पता लगाएँ';

  @override
  String get lanSearchFailed =>
      'खोज विफल हुई। लोकल नेटवर्क की अनुमति और कनेक्शन जाँचें।';

  @override
  String get lanStorage =>
      'पेयरिंग जानकारी पढ़ या सेव नहीं कर सके। सिस्टम की कुंजी स्टोरेज जाँचें।';

  @override
  String get lanSuccess => 'पेयरिंग सफल हुई';

  @override
  String get lanTimeout => 'लोकल नेटवर्क अनुरोध का समय खत्म हो गया।';

  @override
  String get lanUnavailable =>
      'कनेक्शन विफल हुआ। लोकल नेटवर्क की अनुमति और दूसरे डिवाइस की लोकल नेटवर्क सेटिंग जाँचें।';

  @override
  String get lanVerify => 'कंप्यूटर पर पेयरिंग की पुष्टि का इंतज़ार है';

  @override
  String get lanVerifyHint =>
      'होस्ट पर पेयरिंग कोड मिलाकर अनुमति दें। कोड अलग हो तो रद्द करें।';

  @override
  String get lanVerifying => 'लोकल नेटवर्क डिवाइस की पुष्टि हो रही है';

  @override
  String get lanWaiting =>
      'जोड़े गए डिवाइस के लोकल नेटवर्क पर लौटने का इंतज़ार है…';

  @override
  String get languageName => 'हिन्दी';

  @override
  String get languageSystem => 'सिस्टम के अनुसार';

  @override
  String largeFolderLimit(Object count) {
    return 'फ़ोल्डर बड़ा है। अधिकतम $count आइटम दिखते हैं।';
  }

  @override
  String get lastActiveTime => 'आखिरी बार सक्रिय';

  @override
  String get lastLoginIp => 'पिछले साइन इन का IP';

  @override
  String get launchAtStartup => 'कंप्यूटर चालू होने पर अपने आप खोलें';

  @override
  String get launchAtStartupDescription =>
      'सिस्टम में लॉगिन होने पर Osmium अपने आप खोलें।';

  @override
  String get launchExitedEarly =>
      'विंडो खुलने से पहले ही प्रोग्राम बंद हो गया।';

  @override
  String get launchLocally => 'इसी कंप्यूटर पर खोलें';

  @override
  String get launchRemoteControl => 'खोलें और रिमोट कंट्रोल शुरू करें';

  @override
  String get launchTargetNotFound =>
      'फ़ोल्डर में कोई मान्य एक्ज़ीक्यूटेबल फ़ाइल नहीं मिली';

  @override
  String get launchVerifying =>
      'डिवाइस की ऑनलाइन स्थिति, अनुमतियाँ और प्रोग्राम फ़ोल्डर जाँचे जा रहे हैं…';

  @override
  String get launchWaitingForWindow =>
      'जाँच पूरी हुई। प्रोग्राम शुरू हो रहा है। विंडो के सामने आने का इंतज़ार है…';

  @override
  String get launchWindowTimeout =>
      'प्रोग्राम विंडो समय पर सामने नहीं आई। कंप्यूटर की स्थिति जाँचें।';

  @override
  String launchingApp(Object app) {
    return '$app शुरू हो रहा है';
  }

  @override
  String get layoutExchangeMore => 'अगला पेज';

  @override
  String get layoutExchangePrevious => 'पिछला पेज';

  @override
  String get layoutIconRejectedBody =>
      'आपके कुंजी लेआउट का आइकन मंज़ूर नहीं हुआ, इसलिए बदलाव प्रकाशित नहीं हुए। प्रकाशन इतिहास में समुदाय के नियमों के अनुरूप आइकन लगाकर फिर भेजें।';

  @override
  String get layoutIconRejectedTitle => 'कुंजी लेआउट का आइकन मंज़ूर नहीं हुआ';

  @override
  String get layoutShareMessageTitle => 'नया कुंजी लेआउट मिला';

  @override
  String get layoutShareSender => 'शेयर करने वाला';

  @override
  String get leftBumperLb => 'LB - बायाँ बंपर';

  @override
  String get leftStickClickL3 => 'L3 - बाईं स्टिक दबाएँ';

  @override
  String get leftStickXAxis => 'बाईं स्टिक की X ऐक्सिस';

  @override
  String get leftStickYAxis => 'बाईं स्टिक की Y ऐक्सिस';

  @override
  String get leftTriggerLt => 'LT - बायाँ ट्रिगर';

  @override
  String get light => 'हल्की';

  @override
  String get limitFrameRateAndBitrate => 'फ़्रेम दर और बिटरेट सीमित करें';

  @override
  String get link => 'लिंक करें';

  @override
  String get linkEmail => 'ईमेल लिंक करें';

  @override
  String get linkEmailAndPasswordHint =>
      'यह कार्रवाई करने से पहले ईमेल लिंक करें और साइन इन पासवर्ड सेट करें।';

  @override
  String get linked => 'लिंक है';

  @override
  String get linkedAccountsLoadFailed =>
      'दूसरी सेवाओं की लिंक स्थिति नहीं मिली। बाद में फिर कोशिश करें।';

  @override
  String get linkingIncomplete => 'लिंक नहीं हुआ';

  @override
  String linuxDecoderResolutionLimit(Object width, Object height) {
    return 'मूल रिज़ॉल्यूशन Linux की डिकोडिंग सीमा से ज़्यादा है। $width×$height स्ट्रीम का अनुरोध किया गया।';
  }

  @override
  String get linuxDisplayRequirements =>
      'इस डेस्कटॉप में रिमोट कंट्रोल की सुविधा नहीं है। X11 या रिमोट कंट्रोल पोर्टल वाला Wayland डेस्कटॉप इस्तेमाल करें।';

  @override
  String loadMoreCount(Object count) {
    return 'और लोड करें ($count आइटम दिख रहे हैं)';
  }

  @override
  String get loadingApps => 'प्रोग्राम सूची लोड हो रही है…';

  @override
  String get loadingLinkedAccounts =>
      'दूसरी सेवाओं के खातों की लिंक स्थिति जाँची जा रही है…';

  @override
  String get local => 'यह डिवाइस';

  @override
  String localDeviceLabel(Object device) {
    return '$device (यह डिवाइस)';
  }

  @override
  String get localListenerClosed => 'लोकल लिसनिंग बंद हो गई।';

  @override
  String get localListenerFailed => 'लोकल लिसनिंग विफल हुई।';

  @override
  String get localNetworkDevices => 'लोकल नेटवर्क के डिवाइस';

  @override
  String get localPort => 'लोकल पोर्ट';

  @override
  String get localPortListenFailed =>
      'लोकल पोर्ट पर लिसनिंग शुरू नहीं हुई। जाँचें कि पोर्ट पहले से इस्तेमाल में तो नहीं है।';

  @override
  String get lock => 'लॉक करें';

  @override
  String get lockAccount => 'खाता लॉक करें';

  @override
  String get lockAppWindowWhileControlled =>
      'रिमोट कंट्रोल मिलने पर ऐप विंडो लॉक करें';

  @override
  String get lockLabel => 'स्क्रीन लॉक करें';

  @override
  String get lockMouse => 'माउस लॉक करें';

  @override
  String get lockOnDisconnectHint =>
      'रिमोट सत्र खत्म होने पर इस डिवाइस की स्क्रीन लॉक करें। Osmium को सुलभता की अनुमति चाहिए।';

  @override
  String get lockScreenAfterAnIncomingStreamEnds =>
      'स्ट्रीम खत्म होने पर स्क्रीन अपने आप लॉक करें';

  @override
  String get locked => 'लॉक है';

  @override
  String get loggedInDevices => 'साइन इन किए गए डिवाइस';

  @override
  String get loginHistoryPastYear => 'पिछले साल का साइन इन इतिहास';

  @override
  String get loginKey => 'साइन इन कुंजी';

  @override
  String get loginPassword => 'साइन इन पासवर्ड';

  @override
  String get loginPasswordAlreadySet =>
      'इस खाते का साइन इन पासवर्ड पहले से सेट है';

  @override
  String get manageBlacklist => 'ब्लॉक सूची मैनेज करें';

  @override
  String get manageKeys => 'कुंजियाँ मैनेज करें';

  @override
  String get manualOnly => 'सिर्फ़ मैन्युअल';

  @override
  String get mappingPairHint =>
      '“आउटपुट:इनपुट” जोड़ों को कॉमा से अलग करें। आउटपुट दोहराएँ नहीं।';

  @override
  String get maximumCaptureFrameRate => 'अधिकतम कैप्चर फ़्रेम दर';

  @override
  String get maximumCaptureResolution => 'अधिकतम कैप्चर रिज़ॉल्यूशन';

  @override
  String get maximumLimitOf10LoginKeysReached =>
      'साइन इन कुंजियों की सीमा पूरी हुई (अधिकतम 10)';

  @override
  String get maximumQuickLaunchAppLimitReached100Apps =>
      'क्विक स्टार्ट की सीमा पूरी हो गई (अधिकतम 100 प्रोग्राम)';

  @override
  String get maximumVideoBitrate => 'अधिकतम वीडियो बिटरेट';

  @override
  String get menuStart => 'Menu बटन';

  @override
  String get messageCenter => 'मैसेज सेंटर';

  @override
  String get messageCenterDelete => 'मैसेज मिटाएँ';

  @override
  String get messageCenterDeleteBody =>
      'यह मैसेज क्लाउड मैसेज सेंटर और साइन इन किए गए सभी डिवाइस से मिट जाएगा। इसे वापस नहीं पा सकेंगे।';

  @override
  String get messageCenterDeleteFailed =>
      'मैसेज नहीं मिटा। रीफ़्रेश करके फिर कोशिश करें।';

  @override
  String get messageCenterDeleteSignIn => 'मैसेज मिटाने से पहले साइन इन करें।';

  @override
  String get messageCenterDeleteTitle => 'यह मैसेज हमेशा के लिए मिटाएँ?';

  @override
  String get messageCenterEmpty => 'अभी कोई मैसेज नहीं है';

  @override
  String get messageCenterLoadFailed => 'मैसेज लोड नहीं हुए। फिर कोशिश करें।';

  @override
  String get messageCenterMarkAllRead => 'सभी को पढ़ा हुआ मार्क करें';

  @override
  String get messageCenterMore => 'और लोड करें';

  @override
  String get messageNoEmail => 'ईमेल लिंक नहीं है';

  @override
  String get microphone => 'माइक्रोफ़ोन';

  @override
  String get microphonePassthrough => 'माइक्रोफ़ोन पासथ्रू';

  @override
  String get min4Characters => 'कम से कम 4 वर्ण';

  @override
  String get missingLoginCredentials => 'साइन इन जानकारी नहीं है';

  @override
  String get missingSignInCredentialsPleaseTryAgain =>
      'साइन इन जानकारी नहीं मिली। फिर कोशिश करें।';

  @override
  String get more => 'और';

  @override
  String get mouseInput => 'माउस और कंट्रोल';

  @override
  String get multiControllerSupport => 'कई गेमपैड कनेक्ट करने दें';

  @override
  String get muteHostFailed =>
      'होस्ट पर म्यूट की स्थिति नहीं बदली। फिर कोशिश करें।';

  @override
  String get muteHostSpeakers => 'होस्ट स्पीकर म्यूट करें';

  @override
  String get muteHostSpeakersOnConnection =>
      'कनेक्शन पर होस्ट स्पीकर म्यूट करें';

  @override
  String get muteWhenUnfocused => 'फ़ोकस हटने पर म्यूट करें';

  @override
  String get muted => 'आवाज़ बंद';

  @override
  String get mutedLabel => 'म्यूट';

  @override
  String get myDevice => 'स्थानीय डिवाइस';

  @override
  String get myDevices => 'मेरे डिवाइस';

  @override
  String get name => 'नाम';

  @override
  String get navigationBack => 'पीछे';

  @override
  String get network => 'नेटवर्क';

  @override
  String get networkOsd => 'नेटवर्क मॉनिटर ओवरले';

  @override
  String get networkOsdLarge => 'बड़ा';

  @override
  String get networkOsdMedium => 'मध्यम';

  @override
  String get networkOsdSize => 'नेटवर्क ओवरले का आकार';

  @override
  String get networkOsdSmall => 'छोटा';

  @override
  String osdSignalProtocol(String protocol) {
    return 'सिग्नलिंग $protocol';
  }

  @override
  String osdRelayProtocol(String protocol) {
    return 'रिले $protocol';
  }

  @override
  String get networkOsdTitle => 'नेटवर्क';

  @override
  String osdLossPercent(Object percent) {
    return 'पैकेट लॉस $percent%';
  }

  @override
  String get osdPositionLocked => 'ओवरले की जगह लॉक करें';

  @override
  String get osdPositionReset => 'ओवरले की जगह रीसेट करें';

  @override
  String get performanceOverlay => 'परफ़ॉर्मेंस ओवरले';

  @override
  String get networkAdapterWakeEnvironment =>
      'नेटवर्क अडैप्टर और जगाने की शर्तें';

  @override
  String networkException(Object error) {
    return 'नेटवर्क कनेक्शन विफल: $error';
  }

  @override
  String get networkInterrupted => 'नेटवर्क कनेक्शन टूट गया';

  @override
  String get networkReconnecting => 'नेटवर्क टूट गया। फिर से कनेक्ट हो रहा है…';

  @override
  String get newLoginKey => 'नई साइन इन कुंजी';

  @override
  String get newPassword => 'नया पासवर्ड';

  @override
  String get newPasswordLabel => 'नया पासवर्ड सेट करें';

  @override
  String newVersionAvailable(Object version) {
    return 'नया वर्शन $version मिला';
  }

  @override
  String get noAccountFoundForThisEmailAddress =>
      'इस ईमेल से जुड़ा खाता नहीं मिला';

  @override
  String get noAppsAddedYet => 'अभी कोई प्रोग्राम नहीं जोड़ा है';

  @override
  String get noControllerDetected => 'गेमपैड कनेक्ट नहीं है';

  @override
  String get noDisplaysAvailable =>
      'अभी अतिरिक्त स्क्रीन के लिए कोई डिवाइस उपलब्ध नहीं है';

  @override
  String get noDownloadLinkAvailable => 'अभी कोई डाउनलोड लिंक उपलब्ध नहीं है।';

  @override
  String get noFoldersAvailable => 'अभी कोई फ़ोल्डर उपलब्ध नहीं है।';

  @override
  String get noLoginKeys => 'अभी कोई साइन इन कुंजी नहीं है';

  @override
  String get noLoginRecordsInThePastYear =>
      'पिछले एक साल में साइन इन का कोई रिकॉर्ड नहीं है';

  @override
  String get noRecentConnections => 'अभी कोई कनेक्शन रिकॉर्ड नहीं है';

  @override
  String get noRecoveryEmailSet => 'रिकवरी ईमेल सेट नहीं है';

  @override
  String get noRemoteControlRecordsInThePastYear =>
      'पिछले एक साल में कोई रिमोट सत्र नहीं है';

  @override
  String get noVideoReceived =>
      'स्ट्रीम का वीडियो नहीं मिला। नेटवर्क जाँचें या वीडियो कोडेक बदलकर फिर कोशिश करें।';

  @override
  String get notConnectedToSignalingYetTryAgainShortly =>
      'अभी सर्वर से कनेक्ट नहीं हो पा रहा है। बाद में फिर कोशिश करें।';

  @override
  String get notGranted => 'अनुमति नहीं है';

  @override
  String get notLinked => 'लिंक नहीं है';

  @override
  String get notSet => 'सेट नहीं है';

  @override
  String get notSignedIn => 'साइन इन नहीं किया है';

  @override
  String get notSignedInLabel => 'साइन इन नहीं है';

  @override
  String noteCharacterLimit(Object max) {
    return 'नोट में अधिकतम $max वर्ण';
  }

  @override
  String get off => 'बंद करें';

  @override
  String get offLabel => 'बंद';

  @override
  String get offline => 'ऑफ़लाइन';

  @override
  String get onStartupAndAfterSessions =>
      'हर बार ऐप खुलने और सत्र खत्म होने पर बदलें';

  @override
  String get onTheMacHostChooseAFolderUnder =>
      'रिमोट Mac पर स्वतंत्र फ़ाइल ट्रांसफ़र की अनुमति नहीं है। “कैप्चर और सुरक्षा → फ़ाइल ऐक्सेस” में फ़ोल्डर चुनकर स्वतंत्र फ़ाइल ट्रांसफ़र चालू करें।';

  @override
  String get online => 'ऑनलाइन';

  @override
  String get onlyRegularFilesCanBeUploaded =>
      'सिर्फ़ सामान्य फ़ाइलें अपलोड कर सकते हैं';

  @override
  String get open => 'खोलें';

  @override
  String get openLabel => 'खोलें';

  @override
  String get openRemoteAssist => 'रिमोट सहायता खोलें';

  @override
  String get openSystemSettings => 'सिस्टम सेटिंग खोलें';

  @override
  String get openVerificationPage => 'पुष्टि पेज खोलें';

  @override
  String get operatingSystem => 'ऑपरेटिंग सिस्टम';

  @override
  String get operationFailed => 'कार्रवाई विफल';

  @override
  String get option0ForAuto => '0 - अपने आप';

  @override
  String get option2FaSessionExpiredPleaseSignInAgain =>
      'दो चरणों में पुष्टि का समय खत्म हो गया। फिर साइन इन करें।';

  @override
  String get option6DigitCode => 'वन-टाइम कोड';

  @override
  String get option6DigitVerificationCode => '6 अंकों का पुष्टि कोड';

  @override
  String get orContinueWith => 'साइन इन के अन्य तरीके';

  @override
  String get outgoing => 'क्लाइंट';

  @override
  String get p2PDirect => 'सीधा P2P कनेक्शन';

  @override
  String get parentFolder => 'पैरेंट फ़ोल्डर';

  @override
  String get partialFileExpired => 'अस्थायी फ़ाइल की समयसीमा खत्म हो गई';

  @override
  String get partnerDeviceId => 'साथी के डिवाइस की आईडी';

  @override
  String get password => 'खाते का पासवर्ड';

  @override
  String get passwordLabel => 'पासवर्ड की पुष्टि करें';

  @override
  String get passwordMatchesAccount =>
      'पासवर्ड यूज़रनेम या ईमेल पते जैसा नहीं हो सकता।';

  @override
  String get passwordMustBeBetween8And128Characters =>
      'पासवर्ड में 8 से 128 वर्ण होने चाहिए।';

  @override
  String passwordResetCooldown(Object remaining) {
    return 'पासवर्ड हर 24 घंटे में एक बार रीसेट कर सकते हैं। $remaining बाद फिर कोशिश करें।';
  }

  @override
  String get passwordResetFailed => 'पासवर्ड रीसेट नहीं हुआ';

  @override
  String get passwordResetLimit =>
      'पासवर्ड हर 24 घंटे में एक बार रीसेट कर सकते हैं। बाद में फिर कोशिश करें।';

  @override
  String get passwordResetSuccess =>
      'पासवर्ड रीसेट हो गया। नए पासवर्ड से साइन इन करें।';

  @override
  String get passwordsDoNotMatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get passwordsDoNotMatchLabel => 'पासवर्ड मेल नहीं खाते।';

  @override
  String get pasteFilesInFinder => 'Finder में फ़ाइलें पेस्ट करना';

  @override
  String get peerResponseTimeout => 'होस्ट की पुष्टि का समय खत्म';

  @override
  String get permanentlyDeleteAccount => 'खाता हमेशा के लिए मिटाएँ?';

  @override
  String get physicalKeyboardShortcutsEnabled => 'चालू';

  @override
  String get pickExecutable =>
      'इस फ़ोल्डर में कई प्रोग्राम हैं। खोलने के लिए प्रोग्राम चुनें।';

  @override
  String get playHostAudio => 'होस्ट की आवाज़ चलाएँ';

  @override
  String get playMicrophoneAudioOnHost => 'होस्ट पर माइक्रोफ़ोन की आवाज़ चलाएँ';

  @override
  String get pleaseEnterAValidEmailAddress => 'मान्य ईमेल पता डालें।';

  @override
  String get pleaseEnterAValidUsername => 'मान्य यूज़रनेम डालें।';

  @override
  String get pleaseEnterThe6DigitAuthenticatorCode =>
      '6 अंकों का वन-टाइम कोड डालें।';

  @override
  String get pleaseLinkAnEmailAddressFirst => 'पहले ईमेल लिंक करें';

  @override
  String portAccessPrompt(Object device, Object target) {
    return 'डिवाइस “$device” इस कंप्यूटर के ज़रिए $target का ऐक्सेस चाहता है।';
  }

  @override
  String get portEnabled => 'चालू है';

  @override
  String get portMapping => 'पोर्ट फ़ॉरवर्डिंग';

  @override
  String get portMappingRequirements =>
      'फ़ॉरवर्डिंग के लिए नियंत्रण की अनुमति वाला एन्क्रिप्टेड रिमोट सत्र चाहिए।';

  @override
  String get portMappingUnavailable =>
      'होस्ट अभी यह फ़ॉरवर्डिंग चालू नहीं कर सकता।';

  @override
  String get portMappingUnsupported =>
      'दूसरे डिवाइस पर पोर्ट फ़ॉरवर्डिंग समर्थित नहीं है या ट्रांसफ़र चैनल उपलब्ध नहीं है।';

  @override
  String get portPending => 'पुष्टि का इंतज़ार है';

  @override
  String get portRuleAlreadyExists =>
      'इस डिवाइस के एक नियम में यह लोकल पोर्ट पहले से इस्तेमाल में है।';

  @override
  String get powerCommandRateLimit =>
      'बहुत ज़्यादा पावर कमांड भेजी गईं। कुछ सेकंड बाद फिर कोशिश करें।';

  @override
  String get powerRestart => 'दूर से रीस्टार्ट करें';

  @override
  String get powerTargetOffline =>
      'कंप्यूटर ऑफ़लाइन है। बंद या रीस्टार्ट नहीं कर सकते।';

  @override
  String get preferredDisplay => 'पसंदीदा मॉनिटर';

  @override
  String get preparingFileTransfer => 'फ़ाइल ट्रांसफ़र की तैयारी हो रही है…';

  @override
  String get preparingRemoteConnection => 'रिमोट कनेक्शन की तैयारी हो रही है…';

  @override
  String get preventSleepWhileStreaming =>
      'स्ट्रीमिंग के दौरान स्लीप मोड रोकें';

  @override
  String nativeDisplayResolution(
    Object width,
    Object height,
    Object refreshRate,
  ) {
    return 'मूल $width×$height @ $refreshRate Hz';
  }

  @override
  String get primary => ' (मुख्य)';

  @override
  String get primaryDisplay => 'मुख्य मॉनिटर';

  @override
  String get privacyScreen => 'प्राइवेसी स्क्रीन';

  @override
  String get privacyScreenWallpaper => 'प्राइवेसी स्क्रीन का वॉलपेपर';

  @override
  String get probingForADirectConnection =>
      'सीधे नेटवर्क कनेक्शन की जाँच हो रही है';

  @override
  String get profileSecurity => 'प्रोफ़ाइल और सुरक्षा';

  @override
  String get profileUpdated => 'प्रोफ़ाइल अपडेट हो गई';

  @override
  String get qr => ' - स्कैन';

  @override
  String get qrCodeExpired => 'QR कोड अमान्य हो गया';

  @override
  String get qrCodeExpiredLabel =>
      'QR कोड का समय खत्म हो गया। कंप्यूटर पर रीफ़्रेश करके फिर स्कैन करें।';

  @override
  String get qrCodeSignIn => 'QR कोड से साइन इन';

  @override
  String get qrCodeSignatureCheckFailed =>
      'QR कोड के हस्ताक्षर की पुष्टि नहीं हुई';

  @override
  String get qrSignInFailedRefreshTheCode =>
      'QR कोड से साइन इन नहीं हुआ। QR कोड रीफ़्रेश करें।';

  @override
  String get qrSignInHint =>
      'देखें कि इसी खाते वाले फ़ोन या टैबलेट पर Osmium खुला है और डिवाइस ऑनलाइन है।';

  @override
  String get qrSignInLocked =>
      'खाता लॉक है। QR कोड से साइन इन की अनुमति नहीं दे सकते।';

  @override
  String get quality => 'वीडियो क्वालिटी';

  @override
  String get quickLaunch => 'क्विक स्टार्ट';

  @override
  String get quickLaunchFailed =>
      'शुरू नहीं हुआ। नेटवर्क और रिमोट कंप्यूटर की स्थिति जाँचकर फिर कोशिश करें।';

  @override
  String get quickLaunchIsDisabledOnTheTargetComputer =>
      'उस कंप्यूटर पर क्विक स्टार्ट बंद है';

  @override
  String get quickLaunchNoDevices =>
      'इस खाते का कोई ऑनलाइन कंप्यूटर नहीं मिला जिसमें क्विक स्टार्ट चालू हो। ऊपर प्रोग्राम का क्विक स्टार्ट चालू करें या दूसरे कंप्यूटर की सेटिंग में इसे चालू करें।';

  @override
  String get quickLaunchSignIn =>
      'क्विक स्टार्ट इस्तेमाल करने से पहले उसी खाते से साइन इन करें।';

  @override
  String get reEnterPassword => 'पासवर्ड फिर से डालें';

  @override
  String get received => 'मिल गया';

  @override
  String receivedFilesCount(Object count) {
    return '$count फ़ाइलें मिलीं';
  }

  @override
  String get receiverFailedToSaveFile =>
      'पाने वाला डिवाइस फ़ाइल सेव नहीं कर सका';

  @override
  String get recentConnections => 'हाल के कनेक्शन';

  @override
  String recommendedBitrate(Object mbps) {
    return 'सुझाव: $mbps Mbps';
  }

  @override
  String reconnectCooldown(Object seconds) {
    return 'बहुत ज़्यादा कोशिशें हुईं। $seconds सेकंड बाद फिर कोशिश करें।';
  }

  @override
  String get reconnectDevice => 'डिवाइस से फिर कनेक्ट करें';

  @override
  String get recoveryEmail => 'रिकवरी ईमेल';

  @override
  String get recoveryEmailChangeLimit =>
      'रिकवरी ईमेल हर 24 घंटे में एक बार बदल सकते हैं';

  @override
  String get recoveryEmailCode => 'रिकवरी ईमेल का कोड';

  @override
  String get recoveryEmailMustDifferFromPrimaryEmail =>
      'रिकवरी ईमेल मुख्य ईमेल से अलग होना चाहिए';

  @override
  String recoveryEmailRetry(Object remaining) {
    return '$remaining बाद रिकवरी ईमेल बदलें।';
  }

  @override
  String get reduceProbeTrafficHint =>
      'राउटर पर स्ट्रीम बार-बार टूटे या अटके तो एक साथ होने वाली P2P जाँच घटाने के लिए इसे चालू करें।';

  @override
  String get refresh => 'रीफ़्रेश करें';

  @override
  String get refreshCode => 'कोड रीफ़्रेश करें';

  @override
  String get refreshDevicesAfterFailure =>
      'कार्रवाई विफल हुई। डिवाइस सूची रीफ़्रेश करके फिर कोशिश करें।';

  @override
  String get refreshFolder => 'फ़ोल्डर रीफ़्रेश करें';

  @override
  String get refreshLabel => 'QR कोड रीफ़्रेश करें';

  @override
  String get refreshRemoteFolderHint =>
      'रिमोट फ़ोल्डर बदल गया या सूची अमान्य है। रीफ़्रेश करें।';

  @override
  String get refreshingSignInState => 'साइन इन की स्थिति रीफ़्रेश हो रही है';

  @override
  String get registerSignIn => 'खाता बनाकर साइन इन करें';

  @override
  String get relay => 'रिले';

  @override
  String relayQueuePosition(Object position, Object total) {
    return 'रिले पूरी क्षमता पर है। कतार में $total में से स्थान $position है।';
  }

  @override
  String get releaseMouse => 'माउस छोड़ें';

  @override
  String get rememberRemoteAccessPermission =>
      'रिमोट कंट्रोल की अनुमति याद रखें';

  @override
  String get remoteAccessUnavailableCheckAgain =>
      'रिमोट कंट्रोल अभी उपलब्ध नहीं है। फिर जाँचें।';

  @override
  String get remoteAssist => 'रिमोट सहायता';

  @override
  String get remoteClipboardUnchanged => 'रिमोट क्लिपबोर्ड पर नहीं भेजा गया';

  @override
  String remoteCommandSent(Object command) {
    return '$command कमांड भेजी गई';
  }

  @override
  String get remoteControl => 'रिमोट कंट्रोल';

  @override
  String get remoteControlBlacklist => 'रिमोट कंट्रोल ब्लॉक सूची';

  @override
  String get remoteControlDisabled =>
      'उस कंप्यूटर पर रिमोट कंट्रोल की अनुमति नहीं है';

  @override
  String get remoteDevice => 'रिमोट डिवाइस';

  @override
  String get remoteDirectoryMissing =>
      'उस कंप्यूटर पर यह फ़ोल्डर नहीं है। पाथ जाँचें।';

  @override
  String get remoteFileLimitReached =>
      'रिमोट फ़ाइल सूची की प्रदर्शन सीमा पूरी हो गई';

  @override
  String get remoteHistoryPastYear => 'पिछले एक साल के रिमोट सत्र';

  @override
  String remotePermissionsRequired(Object count, Object permissions) {
    return 'रिमोट कनेक्शन की अनुमति दें (और अनुमतियाँ: $count - $permissions)';
  }

  @override
  String get remotePower => 'दूर से चालू और बंद करना';

  @override
  String get remotePowerActionFailed => 'रिमोट पावर कार्रवाई विफल';

  @override
  String get remotePowerCanTBeAppliedToThisDevice =>
      'मौजूदा डिवाइस पर रिमोट पावर कंट्रोल उपलब्ध नहीं है';

  @override
  String get remotePowerDisabled =>
      'रिमोट कंप्यूटर पर दूर से चालू या बंद करने की सुविधा बंद है';

  @override
  String remotePowerFailure(Object reason) {
    return 'रिमोट पावर कार्रवाई विफल ($reason)';
  }

  @override
  String get remotePowerLocked =>
      'खाता लॉक है। रिमोट पावर कंट्रोल उपलब्ध नहीं है।';

  @override
  String get remotePowerSameAccount =>
      'रिमोट पावर कंट्रोल सिर्फ़ इसी खाते के कंप्यूटर पर उपलब्ध है।';

  @override
  String get remotePowerSignIn =>
      'रिमोट पावर कंट्रोल के लिए पहले उसी खाते से साइन इन करें।';

  @override
  String get remotePowerUnsupported =>
      'डिवाइस अभी रिमोट पावर कंट्रोल का समर्थन नहीं करता या नेटवर्क अडैप्टर का MAC पता नहीं मिला है।';

  @override
  String get remoteUpdate => 'रिमोट अपडेट';

  @override
  String get remoteUpdateBusy =>
      'रिमोट डिवाइस इस्तेमाल में है। खाली होने पर फिर से कोशिश करें।';

  @override
  String get remoteUpdateCurrent => 'रिमोट डिवाइस पर पहले से नया वर्शन है।';

  @override
  String get remoteUpdateFailed =>
      'रिमोट अपडेट शुरू नहीं हुआ। बाद में फिर से कोशिश करें।';

  @override
  String remoteUpdatePrompt(Object device) {
    return '$device पर अपडेट खोजकर नया वर्शन इंस्टॉल करें? अपडेट के दौरान डिवाइस कुछ समय के लिए ऑफ़लाइन रहेगा।';
  }

  @override
  String get remoteUpdateStarted => 'रिमोट डिवाइस पर अपडेट शुरू हो गया।';

  @override
  String get remoteUpdateUnavailable =>
      'डिवाइस ऑफ़लाइन है या फ़िलहाल रिमोट अपडेट की सुविधा नहीं देता।';

  @override
  String get remoteUpdateUnconfirmed =>
      'डिवाइस से पुष्टि नहीं मिली। कुछ देर बाद उसकी स्थिति देखें।';

  @override
  String get remoteUser => 'रिमोट कंट्रोल उपयोगकर्ता';

  @override
  String get remoteWakeNotes => 'दूर से कंप्यूटर कैसे चालू करें';

  @override
  String get removalFailed => 'हटाया नहीं जा सका';

  @override
  String get remove2Fa => '2FA हटाएँ';

  @override
  String get removeDevice => 'डिवाइस हटाएँ';

  @override
  String get removeFromBlocklist => 'ब्लॉक सूची से हटाएँ?';

  @override
  String removeItemPrompt(Object name) {
    return '“$name” हटाएँ?';
  }

  @override
  String get removeQuickLaunchApp => 'क्विक स्टार्ट से हटाएँ';

  @override
  String removeQuickLaunchPrompt(Object app) {
    return '$app हटाएँ? उस कंप्यूटर की प्रोग्राम फ़ाइलें नहीं हटेंगी।';
  }

  @override
  String get removeRecoveryEmail => 'रिकवरी ईमेल हटाएँ?';

  @override
  String get rename => 'नाम बदलें';

  @override
  String get renameDevice => 'डिवाइस का नाम बदलें';

  @override
  String get renameFailed => 'नाम नहीं बदला';

  @override
  String requestFailure(Object reason) {
    return 'अनुरोध विफल ($reason)';
  }

  @override
  String get requestingCloudRelay => 'क्लाउड रिले का अनुरोध हो रहा है';

  @override
  String get resend => 'फिर से मँगाएँ';

  @override
  String get resetPassword => 'खाता वापस पाएँ और पासवर्ड रीसेट करें';

  @override
  String get resetPasswordLabel => 'पासवर्ड रीसेट करने की पुष्टि करें';

  @override
  String get resetToBlack => 'काली स्क्रीन बहाल करें';

  @override
  String get resetToStandardControllerLayout =>
      'मानक गेमपैड का डिफ़ॉल्ट लेआउट बहाल हो गया';

  @override
  String get resolution => 'रिज़ॉल्यूशन';

  @override
  String get resolutionLimitHint =>
      'Linux की डिकोडिंग सीमा पार हो गई। कुल पिक्सल घटाकर 16,777,216 या उससे कम करें।';

  @override
  String get restart => 'रीस्टार्ट करें';

  @override
  String restartCommandSent(Object device, Object seconds) {
    return '“$device” को रीस्टार्ट कमांड भेजी गई। कंप्यूटर करीब $seconds सेकंड बाद रीस्टार्ट होगा।';
  }

  @override
  String get restore => 'बहाल करें';

  @override
  String get restoreAccessibilityHint =>
      'ऑटो लॉक अभी उपलब्ध नहीं है। Osmium की सुलभता अनुमति बहाल करें।';

  @override
  String get restoreDefaults => 'डिफ़ॉल्ट लेआउट बहाल करें';

  @override
  String get restoreHostSpeakers => 'होस्ट के स्पीकर फिर चालू करें';

  @override
  String get restoreTheDefaultLayout => 'डिफ़ॉल्ट लेआउट बहाल करें?';

  @override
  String resumeConnectionTo(Object target) {
    return 'पिछला टूटा कनेक्शन बहाल करें - $target';
  }

  @override
  String get resumeEnterCode => 'रिमोट कंट्रोल कोड दोबारा डालें।';

  @override
  String get resumeTransferFailed => 'पिछला ट्रांसफ़र जारी नहीं रख सकते';

  @override
  String get reuseHostPermissions =>
      'अगली बार रिमोट कंट्रोल चालू करने पर पहले मौजूदा अनुमतियाँ इस्तेमाल करें';

  @override
  String get reverseControlPrompt =>
      'जो डिवाइस इस कंप्यूटर को नियंत्रित कर रहा है उससे कनेक्ट नहीं कर सकते। पहले वह सत्र खत्म करें।';

  @override
  String get reverseScrollDirection => 'माउस व्हील की दिशा उलटें';

  @override
  String get revoke => 'पहले जैसा करें';

  @override
  String get revokeLoginKey => 'साइन इन कुंजी वापस लें?';

  @override
  String get rightBumperRb => 'RB - दायाँ बंपर';

  @override
  String get rightStickClickR3 => 'R3 - दाईं स्टिक दबाएँ';

  @override
  String get rightStickXAxis => 'दाईं स्टिक की X ऐक्सिस';

  @override
  String get rightStickYAxis => 'दाईं स्टिक की Y ऐक्सिस';

  @override
  String get rightTriggerRt => 'RT - दायाँ ट्रिगर';

  @override
  String get sameAccount => 'एक ही खाता';

  @override
  String get sameAccountControlOnly =>
      'सिर्फ़ उसी खाते से साइन इन किए डिवाइस इस कंप्यूटर को नियंत्रित कर सकते हैं।';

  @override
  String get saveLoginKey => 'साइन इन कुंजी सेव करें';

  @override
  String get scanWithOsmiumMobileApp => 'फ़ोन पर Osmium से कोड स्कैन करें।';

  @override
  String get scannedCompleteVerificationOnPhone =>
      'स्कैन हो गया। फ़ोन पर सुरक्षा जाँच पूरी करें।';

  @override
  String get screenCaptureTimedOut => 'स्क्रीन कैप्चर का समय खत्म हो गया।';

  @override
  String get screenLockFailed =>
      'स्क्रीन अपने आप लॉक नहीं हुई। Osmium की सुलभता अनुमति जाँचें।';

  @override
  String get screenLocked => 'स्क्रीन लॉक है';

  @override
  String get screenRecording => 'स्क्रीन रिकॉर्डिंग';

  @override
  String get screenRecordingPermissionHint =>
      'पहले सिस्टम सेटिंग में Osmium को स्क्रीन रिकॉर्डिंग की अनुमति दें।';

  @override
  String get screenRecordingSettingsHint =>
      'Osmium की इस कॉपी को स्क्रीन रिकॉर्डिंग की अनुमति नहीं मिली। “स्क्रीन और सिस्टम ऑडियो रिकॉर्डिंग” पहले से चालू हो तो ऐप पूरी तरह बंद करके फिर खोलें या अनुमतियों की मदद देखें।';

  @override
  String get screenSharing => 'स्क्रीन शेयरिंग';

  @override
  String get screenSharingCancelled =>
      'स्क्रीन शेयरिंग की अनुमति रद्द हुई। फिर माँगने के लिए “रिमोट कनेक्शन की अनुमति दें” चुनें।';

  @override
  String get screenSharingFailed =>
      'स्क्रीन शेयर नहीं हुई। मॉनिटर कनेक्शन और स्क्रीन रिकॉर्डिंग व सुलभता की अनुमतियाँ जाँचें।';

  @override
  String get screenSharingStopped =>
      'स्क्रीन शेयरिंग रुक गई। अनुमतियाँ जाँचें या “रिमोट कंट्रोल की अनुमति दें” फिर चालू करें।';

  @override
  String screenSharingWith(Object controller) {
    return 'स्क्रीन शेयर हो रही है - $controller';
  }

  @override
  String get secureAccountHint =>
      'रिमोट पावर कंट्रोल के लिए “प्रोफ़ाइल” में ईमेल लिंक करें और साइन इन पासवर्ड सेट करें।';

  @override
  String get securityCheckCancelled => 'मानव सत्यापन रद्द हो गया';

  @override
  String get securityVerification => 'सुरक्षा जाँच';

  @override
  String get selectPc => 'कंप्यूटर चुनें';

  @override
  String get sendClipboard => 'क्लिपबोर्ड भेजें';

  @override
  String get sendCodeAndContinue => 'कोड पाएँ और आगे बढ़ें';

  @override
  String get sendFile => 'फ़ाइल भेजें';

  @override
  String get sendInvite => 'आमंत्रण भेजें';

  @override
  String get sent => 'भेज दिया गया';

  @override
  String get sentToRemoteClipboard => 'रिमोट क्लिपबोर्ड पर भेज दिया गया';

  @override
  String get serverUnreachableTitle => 'सर्वर से कनेक्ट नहीं हुआ';

  @override
  String get serviceTemporarilyUnavailable =>
      'सेवा अभी उपलब्ध नहीं है। बाद में फिर कोशिश करें।';

  @override
  String get sessionAccount => 'साइन इन और खाता';

  @override
  String get sessionActionsPaused =>
      'इस डिवाइस को दूर से नियंत्रित किया जा रहा है। रिमोट कार्रवाइयाँ रोक दी गई हैं।';

  @override
  String sessionConnected(Object device) {
    return 'कनेक्ट है - $device';
  }

  @override
  String get sessionEncryptionMismatch =>
      'एन्क्रिप्शन सेटिंग अलग हैं। होस्ट और क्लाइंट दोनों पर एन्क्रिप्शन चालू करें या दोनों पर बंद करें।';

  @override
  String get sessionEnded => 'सत्र खत्म हो गया';

  @override
  String get sessionExpiredPleaseSignInAgain =>
      'सत्र अमान्य है। फिर से साइन इन करें।';

  @override
  String get sessionExpiredPleaseTryAgain =>
      'पुष्टि की समयसीमा खत्म हो गई। फिर कोशिश करें।';

  @override
  String get sessionLoadFailed =>
      'रिमोट कंट्रोल विंडो को कनेक्शन की जानकारी नहीं मिली। बंद करके फिर कनेक्ट करें।';

  @override
  String get sessionNoLongerActive =>
      'रिमोट कंट्रोल खत्म हो गया या नियंत्रक बदल गया। मौजूदा सत्र जाँचें।';

  @override
  String get sessionResponseTimeout =>
      'कार्रवाई का नतीजा नहीं मिला। मौजूदा सत्र की स्थिति जाँचें।';

  @override
  String get sessionStartUnavailable =>
      'इस डिवाइस से अभी रिमोट कंट्रोल शुरू नहीं कर सकते';

  @override
  String get sessionWindowAlreadyOpen =>
      'इस डिवाइस की रिमोट कंट्रोल विंडो पहले से खुली है';

  @override
  String get setEmail => 'ईमेल सेट करें';

  @override
  String get setPassword => 'पासवर्ड सेट करें';

  @override
  String get setRecoveryEmail => 'रिकवरी ईमेल सेट करें';

  @override
  String get setUpTwoStepVerification => 'दो चरणों में पुष्टि सेट करें';

  @override
  String get settings => 'सेटिंग';

  @override
  String shareDeviceCredentials(Object deviceId, Object accessCode) {
    return 'Osmium डिवाइस आईडी: $deviceId | रिमोट कंट्रोल कोड: $accessCode';
  }

  @override
  String get sharedFoldersHint =>
      'इसी खाते के डिवाइस सिस्टम की अनुमतियों के अनुसार फ़ाइलें देख, अपलोड और डाउनलोड कर सकते हैं। खुद चालू करने पर रिमोट कंट्रोल बंद होने पर भी फ़ाइलें भेज सकेंगे। बंद करने पर मौजूदा स्वतंत्र फ़ाइल कनेक्शन कटेंगे और नए कनेक्शन नहीं बनेंगे।';

  @override
  String sharedLayoutDescription(Object layout) {
    return 'आपके साथ “$layout” कुंजी लेआउट शेयर किया गया है।';
  }

  @override
  String get sharingThisPc => 'इस डिवाइस को दूर से नियंत्रित किया जा रहा है';

  @override
  String get showCode => 'कोड दिखाएँ';

  @override
  String get showMenuBarIcon => 'मेन्यू बार में आइकन दिखाएँ';

  @override
  String get showNotificationOnConnection => 'कनेक्शन पर सिस्टम सूचना दिखाएँ';

  @override
  String get showPerformanceHudByDefault =>
      'डिफ़ॉल्ट रूप से फ़्लोटिंग परफ़ॉर्मेंस मॉनिटर दिखाएँ';

  @override
  String get showPerformanceStats => 'परफ़ॉर्मेंस आँकड़े दिखाएँ';

  @override
  String get showSameAccountDevicesInSidebar =>
      'साइडबार में इसी खाते के डिवाइस दिखाएँ';

  @override
  String showSidebarItem(Object item) {
    return '$item साइडबार में दिखाएँ';
  }

  @override
  String get showThisDeviceInSidebar => 'साइडबार में यह डिवाइस दिखाएँ';

  @override
  String get shutDown => 'बंद करें';

  @override
  String get shutDownLabel => 'दूर से बंद करें';

  @override
  String shutdownCommandSent(Object device, Object seconds) {
    return '“$device” को बंद करने की कमांड भेजी गई। कंप्यूटर करीब $seconds सेकंड बाद बंद होगा।';
  }

  @override
  String get sidebar => 'साइडबार में दिखाएँ';

  @override
  String get signIn => 'साइन इन पर जाएँ';

  @override
  String get signInCancelled => 'इस QR कोड से साइन इन रद्द हो गया';

  @override
  String get signInFailed => 'साइन इन विफल';

  @override
  String get signInLabel => 'मौजूदा खाते में साइन इन करें';

  @override
  String get signInMethodAlreadyLinked =>
      'यह सेवा मौजूदा खाते से पहले ही लिंक है';

  @override
  String get signInMethodUnavailable =>
      'साइन इन का यह तरीका अभी उपलब्ध नहीं है। बाद में फिर कोशिश करें या ईमेल से साइन इन करें।';

  @override
  String get signInNow => 'अभी साइन इन करें';

  @override
  String get signInRequired => 'पहले खाते में साइन इन करें।';

  @override
  String get signInToInitiateRemoteControl =>
      'रिमोट कंट्रोल शुरू करने से पहले साइन इन करें।';

  @override
  String get signInToTheSameAccountToEnable =>
      'फ़ाइल ट्रांसफ़र चालू करने से पहले उसी खाते से साइन इन करें।';

  @override
  String get signInToTheSameAccountToUse =>
      'वायरलेस एक्सटेंडेड डिसप्ले इस्तेमाल करने के लिए उसी खाते से साइन इन करें।';

  @override
  String get signInToUseWirelessDisplays =>
      'वायरलेस एक्सटेंडेड डिसप्ले इस्तेमाल करने से पहले खाते में साइन इन करें।';

  @override
  String get signInToYourOsmiumAccountFirst =>
      'पहले Osmium खाते में साइन इन करें';

  @override
  String get signInWasNotCompletedPleaseTryAgain =>
      'साइन इन की अनुमति नहीं मिली। फिर कोशिश करें।';

  @override
  String get signInWithLoginKey => 'साइन इन कुंजी से साइन इन करें';

  @override
  String get signInWithTheSameAccountOnMobile =>
      '30 दिनों के अंदर उसी खाते से फ़ोन पर “प्रोफ़ाइल - कुंजी वर्कशॉप - इनबॉक्स” या Windows पर “कुंजी लेआउट टेंप्लेट - टेंप्लेट मैनेज करें - इनबॉक्स” खोलें। कुंजियाँ जाँचकर स्वीकार करने की पुष्टि करें।';

  @override
  String get signOut => 'साइन आउट करें';

  @override
  String get signOutLabel => 'डिवाइस से साइन आउट करें';

  @override
  String get signOutOfThisAccount => 'मौजूदा खाते से साइन आउट करें?';

  @override
  String signOutPrompt(Object account) {
    return '“$account” से साइन आउट करें?';
  }

  @override
  String get signalingDisconnectedPleaseTryAgain =>
      'सर्वर से कनेक्शन टूट गया। फिर कोशिश करें।';

  @override
  String get signalingIsnTAvailableTryAgainShortly =>
      'अभी सर्वर से कनेक्ट नहीं हो पा रहा है। बाद में फिर कोशिश करें।';

  @override
  String get signalingServer => 'सिग्नलिंग सर्वर';

  @override
  String get signalingServerDisconnected => 'सर्वर से कनेक्शन नहीं है';

  @override
  String get signalingUnavailable =>
      'सर्वर से कनेक्ट नहीं हुआ। नेटवर्क जाँचकर फिर कोशिश करें।';

  @override
  String get signalingUnavailableTryAgain =>
      'सर्वर से कनेक्ट नहीं हुआ। फिर कोशिश करें।';

  @override
  String get signedInAccountDevices => 'इसी खाते में साइन इन किए गए डिवाइस';

  @override
  String get signingIn => 'साइन इन हो रहा है…';

  @override
  String get softwareEncoding => 'सॉफ़्टवेयर एन्कोडिंग';

  @override
  String get softwareUpdate => 'सॉफ़्टवेयर अपडेट';

  @override
  String get sourceFileChanged => 'मूल फ़ाइल बदल गई';

  @override
  String get sourceFileChangedRefreshAndTryAgain =>
      'मूल फ़ाइल बदल गई। रीफ़्रेश करके फिर कोशिश करें।';

  @override
  String get standaloneFileTransfer => 'स्वतंत्र फ़ाइल ट्रांसफ़र';

  @override
  String get standaloneTransfersRequireTheSameAccount =>
      'स्वतंत्र फ़ाइल ट्रांसफ़र सिर्फ़ एक ही खाते के डिवाइस पर उपलब्ध है।';

  @override
  String get standardMode => 'मानक';

  @override
  String startFolder(Object path) {
    return 'शुरुआती फ़ोल्डर: $path';
  }

  @override
  String get startRemoteAssist => 'रिमोट सहायता शुरू करें';

  @override
  String get startRemoteControl => 'रिमोट कंट्रोल शुरू करें';

  @override
  String get startViewing => 'देखना शुरू करें';

  @override
  String get startingHardwareLowLatencyDecoding =>
      'कम देरी वाली हार्डवेयर डिकोडिंग शुरू हो रही है';

  @override
  String get startingVideoDecoder => 'वीडियो डिकोडिंग शुरू हो रही है';

  @override
  String stepProgress(Object current, Object total) {
    return 'चरण $current / $total';
  }

  @override
  String get streamAuthenticationFailed => 'स्ट्रीम ऐक्सेस की पुष्टि नहीं हुई';

  @override
  String streamStats(Object lossPercent, Object decodeMillis) {
    return 'पैकेट लॉस $lossPercent%  -  डिकोडिंग $decodeMillis ms';
  }

  @override
  String get streamSystemAudio => 'सिस्टम की आवाज़ भेजें';

  @override
  String get streamWindowMode => 'स्ट्रीम विंडो मोड';

  @override
  String get stunPort => 'STUN पोर्ट';

  @override
  String get swapABAndXYFaceButtons => 'गेमपैड के A और B, X और Y आपस में बदलें';

  @override
  String get smartMouseMode => 'स्मार्ट माउस';

  @override
  String get swapMouseButtons => 'माउस के बाएँ और दाएँ बटन आपस में बदलें';

  @override
  String switchingDisplay(Object display) {
    return 'मॉनिटर $display पर जा रहे हैं';
  }

  @override
  String get syncThisClipboard => 'इस डिवाइस का क्लिपबोर्ड सिंक करने दें';

  @override
  String get syncingClipboard => 'क्लिपबोर्ड सिंक हो रहा है';

  @override
  String get systemScreenPickerHint =>
      'सिस्टम पॉप-अप में शेयर करने के लिए स्क्रीन चुनें।';

  @override
  String get systemService =>
      'बिना स्थानीय उपयोगकर्ता के कनेक्शन की सिस्टम सेवा';

  @override
  String get systemServiceActionFailed => 'सिस्टम सेवा अपडेट नहीं हुई';

  @override
  String get systemServiceActive => 'इंस्टॉल है';

  @override
  String get systemServiceCredentialHint =>
      'बूट पर लॉगिन से पहले कनेक्ट करने के लिए खाते में साइन इन करें या स्थायी सुरक्षा कोड चालू करें।';

  @override
  String get systemServiceDescription =>
      'कंप्यूटर चालू होने या लॉग आउट के बाद Osmium बैकग्राउंड में चलेगा और आप macOS लॉगिन स्क्रीन से दूर से जुड़ सकेंगे। FileVault चालू है तो पहले डिस्क अनलॉक करें।';

  @override
  String get systemServiceInactive => 'इंस्टॉल नहीं है';

  @override
  String get systemServiceInstall => 'इंस्टॉल करें';

  @override
  String get systemServiceInstalledToast => 'सिस्टम सेवा इंस्टॉल है';

  @override
  String get systemServiceMoveToApplications =>
      'पहले Osmium को Applications फ़ोल्डर में ले जाएँ।';

  @override
  String get systemServiceNeedsRepair => 'मरम्मत की ज़रूरत है';

  @override
  String get systemServiceNeedsRepairHint =>
      'सेवा और मौजूदा ऐप के पाथ अलग हैं। मरम्मत की ज़रूरत है।';

  @override
  String get systemServiceReinstall => 'फिर इंस्टॉल करें';

  @override
  String get systemServiceRepair => 'मरम्मत करें';

  @override
  String get systemServiceUninstall => 'अनइंस्टॉल करें';

  @override
  String get systemServiceUninstallMessage =>
      'हटाने के बाद बूट पर macOS में लॉगिन से पहले इस Mac से दूर से कनेक्ट नहीं कर पाएँगे।';

  @override
  String get systemServiceUninstallTitle => 'सिस्टम सेवा हटाएँ?';

  @override
  String get systemServiceUninstalledToast => 'सिस्टम सेवा हट गई';

  @override
  String get systemSettings => 'सिस्टम सेटिंग';

  @override
  String get targetAddress => 'गंतव्य पता';

  @override
  String get targetAlreadyControlled =>
      'कोई दूसरा डिवाइस इसे दूर से नियंत्रित कर रहा है';

  @override
  String get targetComputerDoesNotBelongToYourAccount =>
      'यह डिवाइस मौजूदा खाते का नहीं है। कार्रवाई नहीं कर सकते।';

  @override
  String get targetComputerIsCurrentlyOffline =>
      'कंप्यूटर ऑफ़लाइन है। प्रोग्राम जाँच या शुरू नहीं कर सकते।';

  @override
  String get targetConnectionTimeout =>
      'कनेक्शन का समय खत्म हो गया। जाँचें कि डिवाइस ऑनलाइन है।';

  @override
  String get targetDeviceHasDisabledRemoteControl =>
      'रिमोट डिवाइस पर रिमोट कंट्रोल बंद है';

  @override
  String get targetOffline => 'रिमोट डिवाइस ऑफ़लाइन हो गया';

  @override
  String get targetPort => 'गंतव्य पोर्ट';

  @override
  String get targetSessionBusy =>
      'कंप्यूटर पर दूसरा रिमोट सत्र चल रहा है। बाद में फिर कोशिश करें।';

  @override
  String get taskManager => 'टास्क मैनेजर';

  @override
  String get temporaryCode => 'अस्थायी कोड से सीधा कनेक्शन';

  @override
  String get temporaryCodeRefreshPolicy => 'अस्थायी कोड बदलने का समय';

  @override
  String terminalAccessPrompt(Object device) {
    return 'डिवाइस $device इस कंप्यूटर का टर्मिनल खोलना चाहता है। अनुमति देने पर दूसरा पक्ष स्थानीय उपयोगकर्ता के अधिकार से कमांड चला सकेगा।';
  }

  @override
  String get theAccountIsLockedUnlockItFirst => 'खाता लॉक है। पहले अनलॉक करें।';

  @override
  String get theCodeExpiredRequestANewOne =>
      'कोड की समयसीमा खत्म हो गई। नया कोड मँगाएँ।';

  @override
  String get theDeviceDidNotAcceptTheFileChannel =>
      'डिवाइस ने फ़ाइल चैनल स्वीकार नहीं किया';

  @override
  String get theDeviceIsBusyWithAnotherFile =>
      'डिवाइस पर दूसरी फ़ाइलें प्रोसेस हो रही हैं';

  @override
  String get theHostDeclinedTheConnection => 'होस्ट ने कनेक्शन अस्वीकार किया';

  @override
  String get theHostRefusedTheTransfer => 'होस्ट ने फ़ाइल लेने से मना कर दिया';

  @override
  String get theMailServerTimedOutTryAgainLater =>
      'मेल सर्वर ने समय पर जवाब नहीं दिया। बाद में फिर कोशिश करें।';

  @override
  String get theOtherSideDeclinedThisConnection =>
      'दूसरे पक्ष ने कनेक्शन अस्वीकार किया';

  @override
  String get theQrCodeChangedPleaseScanAgain =>
      'QR कोड की स्थिति बदल गई। फिर स्कैन करें।';

  @override
  String get theRemoteDeviceDeclinedThisMapping =>
      'होस्ट ने यह फ़ॉरवर्डिंग अस्वीकार कर दी।';

  @override
  String get theTargetDeviceDidNotAuthorizeThisAction =>
      'डिवाइस ने इस कार्रवाई की अनुमति नहीं दी';

  @override
  String get theTargetDeviceIsCurrentlyOffline => 'रिमोट डिवाइस अभी ऑफ़लाइन है';

  @override
  String get themeColorReset => 'डिफ़ॉल्ट पर रीसेट करें';

  @override
  String get thirdPartySignInAccounts => 'दूसरी सेवाओं के खाते';

  @override
  String get thirdPartySignInIsTemporarilyUnavailable =>
      'अभी दूसरी सेवाओं से साइन इन के तरीके नहीं मिले';

  @override
  String get thisActionCannotBeUndone => 'यह कार्रवाई वापस नहीं ली जा सकती।';

  @override
  String get thisAppIsLocatedOnTheCurrentComputer =>
      'प्रोग्राम इसी कंप्यूटर पर है, इसलिए यहाँ से इसका रिमोट कंट्रोल शुरू नहीं कर सकते। दूर से खोलने के लिए इसी खाते वाले फ़ोन या दूसरे कंप्यूटर पर यह आइकन चुनें या प्रोग्राम यहीं खोलें।';

  @override
  String get thisDevice => 'यह डिवाइस';

  @override
  String get thisDeviceCannotHandleTheFilePath =>
      'डिवाइस इस फ़ाइल पाथ को प्रोसेस नहीं कर सकता';

  @override
  String thisDeviceDetails(Object name, Object deviceId) {
    return '$name - $deviceId - यह डिवाइस';
  }

  @override
  String get thisDeviceDoesNotSupportWirelessDisplays =>
      'डिवाइस पर वायरलेस एक्सटेंडेड डिसप्ले समर्थित नहीं है';

  @override
  String get thisDeviceHasNoMappings =>
      'इस डिवाइस पर अभी कोई पोर्ट फ़ॉरवर्डिंग नहीं है।';

  @override
  String thisDeviceLabel(Object device) {
    return '$device (यह डिवाइस)';
  }

  @override
  String get thisEmailAddressIsAlreadyRegistered =>
      'यह ईमेल पहले से रजिस्टर है';

  @override
  String get thisEmailIsAlreadyInUse => 'यह ईमेल पहले से इस्तेमाल में है';

  @override
  String get thisPcRemotePower => 'इस कंप्यूटर का रिमोट पावर कंट्रोल';

  @override
  String get thisServerDoesnTAcceptSignUpsYet =>
      'इस सर्वर पर अभी रजिस्ट्रेशन बंद है';

  @override
  String get thisServerHasnTConfiguredEmailDeliveryYet =>
      'सर्वर पर ईमेल से कोड भेजने की सेवा सेट नहीं है';

  @override
  String get thisSignInRequestWasCancelled => 'साइन इन अनुरोध रद्द हो गया';

  @override
  String timeoutCountdown(Object seconds) {
    return 'समय खत्म होने में $seconds सेकंड बाकी';
  }

  @override
  String get todaysRegistrationLimitHasBeenReached =>
      'आज नए खातों की सीमा पूरी हो गई';

  @override
  String get toggleConfirmationPrompt =>
      'कनेक्शन की पुष्टि का पॉप-अप चालू या बंद करें';

  @override
  String get tooManyAttemptsTryAgainLater =>
      'बहुत ज़्यादा कोशिशें हुईं। बाद में फिर कोशिश करें।';

  @override
  String get tooManyIncorrectAttemptsTryAgainLater =>
      'कई बार गलत ईमेल पता डाला गया। बाद में फिर कोशिश करें।';

  @override
  String get tooManyIncorrectCodesRequestANewOne =>
      'कई बार गलत कोड डाला गया। नया कोड मँगाएँ।';

  @override
  String get tooManyItemsInFolder => 'फ़ोल्डर में बहुत ज़्यादा आइटम हैं';

  @override
  String get tooManyRequestsPleaseTryAgainShortly =>
      'बहुत ज़्यादा अनुरोध मिले। बाद में फिर कोशिश करें।';

  @override
  String get tools => 'टूल';

  @override
  String get transferFailed => 'ट्रांसफ़र विफल';

  @override
  String get transferTimedOut => 'ट्रांसफ़र का समय खत्म';

  @override
  String get transferringClipboardFiles =>
      'क्लिपबोर्ड की फ़ाइलें ट्रांसफ़र हो रही हैं';

  @override
  String get turnOffEndToEndEncryption => 'एंड-टू-एंड एन्क्रिप्शन बंद करें?';

  @override
  String get turnOffMicrophone => 'माइक्रोफ़ोन बंद करें';

  @override
  String get turnOffTwoStepVerification => 'दो चरणों में पुष्टि बंद करें?';

  @override
  String get twoFactorAuthentication2Fa => 'दो चरणों में पुष्टि (2FA)';

  @override
  String get unableToOpenTheDownloadLink => 'डाउनलोड लिंक नहीं खुला';

  @override
  String get unexpectedVerificationDomain =>
      'पुष्टि पते का डोमेन गलत है। अनुरोध अस्वीकार कर दिया गया।';

  @override
  String get unknown => 'अज्ञात';

  @override
  String get unknownLocation => 'अज्ञात स्थान';

  @override
  String get unlink => 'लिंक हटाएँ';

  @override
  String unlinkAccountPrompt(Object provider) {
    return '$provider का लिंक हटाएँ?';
  }

  @override
  String get unlock => 'अनलॉक करें';

  @override
  String get unlockAccount => 'खाता अनलॉक करें';

  @override
  String get unlockUltraBitrate => 'बहुत ऊँचा बिटरेट इस्तेमाल करने दें';

  @override
  String get unmute => 'म्यूट हटाएँ';

  @override
  String get unsafeDestinationVolume =>
      'गंतव्य डिस्क पर फ़ाइल सुरक्षित रूप से सेव नहीं हो सकती। दूसरी डिस्क चुनें।';

  @override
  String get unsafeFileDestination =>
      'लोकल डिस्क पर फ़ाइल सुरक्षित रूप से सेव नहीं हो सकती। दूसरी डिस्क चुनें।';

  @override
  String get unsupportedEncoderConfig =>
      'होस्ट पर मौजूदा एन्कोडिंग सेटिंग समर्थित नहीं है';

  @override
  String get unsupportedSignInMethod => 'साइन इन का यह तरीका समर्थित नहीं है';

  @override
  String get up => 'एक स्तर ऊपर';

  @override
  String get upToDate => 'नवीनतम वर्शन है';

  @override
  String get update => 'अपडेट करें';

  @override
  String get upload => 'अपलोड करें';

  @override
  String get uploadComplete => 'अपलोड पूरा हुआ';

  @override
  String get uploadIncomplete => 'अपलोड अधूरा है';

  @override
  String get useAsExtendedDisplay => 'अतिरिक्त डिसप्ले बनाएँ';

  @override
  String get useEvenDimensionsSuchAs19201080 =>
      'रिज़ॉल्यूशन में सम संख्या डालें, जैसे 1920×1080।';

  @override
  String get username => 'यूज़रनेम';

  @override
  String get verification => 'ईमेल की पुष्टि';

  @override
  String verificationCodeSentTo(Object email) {
    return '$email का 6 अंकों का कोड डालें।';
  }

  @override
  String get verificationEmailFailed =>
      'कोड वाला ईमेल नहीं भेजा जा सका। बाद में फिर कोशिश करें।';

  @override
  String get mailRejected =>
      'प्राप्तकर्ता के सर्वर ने ईमेल अस्वीकार कर दिया। ईमेल पता जाँचें या पुष्टि का दूसरा तरीका चुनें।';

  @override
  String get errorCodeReference => 'गड़बड़ी कोड की सूची';

  @override
  String get errorCodeReferenceOpen => 'सूची देखें';

  @override
  String get errorCodeReferenceUnavailable =>
      'स्थानीय गड़बड़ी कोड सूची नहीं पढ़ सके।';

  @override
  String get verificationExpired => 'पुष्टि की समयसीमा खत्म हुई';

  @override
  String get verificationExpiredPleaseTryAgain =>
      'पुष्टि की समयसीमा खत्म हो गई। फिर कोशिश करें।';

  @override
  String get verificationFailed => 'पुष्टि विफल';

  @override
  String get verificationLabel => 'पुष्टि का तरीका:';

  @override
  String get verificationRateLimit =>
      'बहुत बार कोड भेजा गया। बाद में फिर कोशिश करें।';

  @override
  String get verifySignIn => 'पुष्टि करके साइन इन करें';

  @override
  String get verifyingTheSecurityKey => 'सुरक्षा कुंजी की जाँच हो रही है';

  @override
  String get version => 'सॉफ़्टवेयर वर्शन';

  @override
  String get video => 'वीडियो';

  @override
  String get videoBitrate => 'वीडियो बिटरेट';

  @override
  String get videoChangesHint =>
      'वीडियो क्वालिटी, फ़्रेम दर और एन्कोडिंग में बदलाव अगले कनेक्शन से लागू होंगे। ऐक्सेस और सुरक्षा सेटिंग बदलने के लिए पहले डिसकनेक्ट करें।';

  @override
  String get videoCodec => 'वीडियो कोडेक';

  @override
  String get viewBack => 'View बटन';

  @override
  String get viewOnly => 'सिर्फ़ देखें';

  @override
  String get viewOnlyLabel => 'सिर्फ़ देखें';

  @override
  String get viewOnlyMode => 'देखने का मोड';

  @override
  String get viewOnlyReconnectForInput =>
      'सिर्फ़ देखें (इनपुट के अनुरोध के लिए फिर कनेक्ट करें)';

  @override
  String get viewRequest => 'देखने का अनुरोध मिला';

  @override
  String get viewThisScreen => 'इस डिवाइस की स्क्रीन देखना';

  @override
  String get virtualAudioAttachFailed =>
      'होस्ट पर वर्चुअल ऑडियो डिवाइस नहीं जुड़ा। फिर कोशिश करें।';

  @override
  String get virtualDisplayCreationFailed =>
      'होस्ट पर वर्चुअल एक्सटेंडेड डिसप्ले नहीं बना। फिर कोशिश करें।';

  @override
  String virtualDisplayDetails(
    Object width,
    Object height,
    Object refreshRate,
    Object index,
    Object suffix,
  ) {
    return '$width × $height - $refreshRate Hz - वर्चुअल स्क्रीन #$index$suffix';
  }

  @override
  String get virtualDisplayRequirements =>
      'होस्ट पर वर्चुअल एक्सटेंडेड डिसप्ले ड्राइवर नहीं है या स्क्रीन रिकॉर्डिंग की अनुमति नहीं मिली।';

  @override
  String get virtualDisplaysRequireMacos123OrLater =>
      'इस macOS वर्शन पर वर्चुअल एक्सटेंडेड डिसप्ले समर्थित नहीं है। macOS 12.3 या नया वर्शन चाहिए।';

  @override
  String get visualControllerMapperLiveTester =>
      'बटन की विज़ुअल मैपिंग और लाइव जाँच';

  @override
  String waitSeconds(Object seconds) {
    return '$seconds सेकंड इंतज़ार करें';
  }

  @override
  String get waitingForBrowserAuthorization =>
      'ब्राउज़र की अनुमति का इंतज़ार है';

  @override
  String get waitingForRelayPeer => 'रिले पर दूसरे डिवाइस का इंतज़ार है';

  @override
  String get waitingForSystemPermission => 'सिस्टम की अनुमति का इंतज़ार है…';

  @override
  String get waitingForTheOtherDeviceToPaste =>
      'दूसरे डिवाइस पर फ़ाइलें पेस्ट होने का इंतज़ार है';

  @override
  String wakeAlreadyOnline(Object device) {
    return '“$device” पहले से ऑनलाइन है। जगाने की ज़रूरत नहीं है।';
  }

  @override
  String get wakeOnLanRequirements =>
      'नेटवर्क से जगाने के लिए वायर्ड कनेक्शन चाहिए। macOS सिस्टम सेटिंग में “Wake for network access” चालू करें।';

  @override
  String get wakeUpWol => 'दूर से चालू करें';

  @override
  String wakeViaLan(Object device) {
    return '“$device” को इस लोकल नेटवर्क से जगाने का संकेत भेजा गया। अगर वह दूसरे Wi-Fi या लोकल नेटवर्क पर है तो वहाँ इसी खाते का कंप्यूटर ऑनलाइन होना चाहिए।';
  }

  @override
  String wakeViaPeers(Object device, Object count) {
    return '“$device” को इस लोकल नेटवर्क और $count ऑनलाइन डिवाइस के ज़रिए जगाने का संकेत भेजा गया। 15-60 सेकंड इंतज़ार करें।';
  }

  @override
  String get waylandPortalHint =>
      'Wayland स्क्रीन शेयरिंग चालू नहीं हुई। मौजूदा डेस्कटॉप का रिमोट कंट्रोल पोर्टल जाँचकर फिर कोशिश करें।';

  @override
  String get dismissForSession => 'इस सत्र में फिर न दिखाएँ';

  @override
  String get showNetworkQualityWarnings =>
      'नेटवर्क की गुणवत्ता की चेतावनी दिखाएँ';

  @override
  String get weakNetworkNotice =>
      'नेटवर्क अस्थिर है। वीडियो और कंट्रोल में देरी हो सकती है।';

  @override
  String get wechat => ' - WeChat';

  @override
  String get wechatLabel => 'WeChat';

  @override
  String get window => 'विंडो';

  @override
  String windowsFrameRateLimit(Object requested, Object limit) {
    return 'स्ट्रीम की दर $requested FPS सेट है। Windows होस्ट पर सीमा $limit FPS है।';
  }

  @override
  String get wirelessDisplayEligibility =>
      'इसी खाते के फ़ोन, टैबलेट या macOS डिवाइस को ही वायरलेस एक्सटेंडेड डिसप्ले बना सकते हैं।';

  @override
  String get wirelessDisplayInvitation =>
      'वायरलेस अतिरिक्त स्क्रीन का आमंत्रण मिला';

  @override
  String wirelessDisplayInvite(Object device, Object deviceId) {
    return 'इसी खाते का डिवाइस “$device” ($deviceId) इस Mac को वायरलेस एक्सटेंडेड डिसप्ले बनाना चाहता है।\n\nस्वीकार करने पर उस डिवाइस का विस्तारित डेस्कटॉप फ़ुल स्क्रीन या विंडो में दिखेगा। अनुमति दें?';
  }

  @override
  String wirelessDisplayLimit(Object limit) {
    return 'वायरलेस अतिरिक्त स्क्रीन की सीमा पूरी हो गई (अधिकतम $limit)';
  }

  @override
  String get wirelessDisplayLimitHint =>
      'इसी खाते के फ़ोन या टैबलेट इस कंप्यूटर की वायरलेस अतिरिक्त स्क्रीन बनाएँ (अधिकतम 8)।';

  @override
  String get wirelessExtendedDisplayConnected =>
      'वायरलेस एक्सटेंडेड डिसप्ले कनेक्ट हो गया';

  @override
  String get wirelessExtendedDisplays => 'वायरलेस एक्सटेंडेड डिसप्ले';

  @override
  String get working => 'प्रोसेस हो रहा है…';

  @override
  String get youAcceptedThisLayout => 'आपने यह लेआउट स्वीकार कर लिया है।';

  @override
  String get youCanTStartARemoteSessionOnThisDevice =>
      'मौजूदा डिवाइस का रिमोट कंट्रोल शुरू नहीं कर सकते';

  @override
  String get yourSignInCredentialsExpired => 'साइन इन जानकारी अमान्य हो गई';

  @override
  String get hostDisplaySettings => 'होस्ट की Windows डिसप्ले सेटिंग';

  @override
  String get hostDisplayScale => 'सिस्टम स्केलिंग';

  @override
  String get hostDisplayRefreshRate => 'मॉनिटर की रीफ़्रेश दर';

  @override
  String get hostDisplayOrientation => 'होस्ट स्क्रीन की दिशा';

  @override
  String get hostDisplayHdr => 'सिस्टम HDR';

  @override
  String get hostDisplayUpdated => 'होस्ट की डिसप्ले सेटिंग अपडेट हुई';

  @override
  String get hostDisplayFailed => 'होस्ट की डिसप्ले सेटिंग नहीं बदल सकी';

  @override
  String get rotateDefault => 'डिफ़ॉल्ट दिशा';

  @override
  String get rotateClockwise => 'घड़ी की दिशा में 90°';

  @override
  String get rotateHalfTurn => '180° घुमाएँ';

  @override
  String get rotateCounterclockwise => 'घड़ी की उलटी दिशा में 90°';

  @override
  String get sessionVirtualDisplay => 'वर्चुअल स्क्रीन';

  @override
  String get createVirtualDisplay => 'वर्चुअल स्क्रीन बनाएँ';

  @override
  String get configureVirtualDisplay => 'वर्चुअल स्क्रीन बदलें';

  @override
  String get removeVirtualDisplay => 'वर्चुअल स्क्रीन बंद करें';

  @override
  String get virtualDisplayWidth => 'चौड़ाई (पिक्सल)';

  @override
  String get virtualDisplayHeight => 'ऊँचाई (पिक्सल)';

  @override
  String get virtualDisplayRefresh => 'रीफ़्रेश दर (Hz)';

  @override
  String get virtualDisplayLimits =>
      'अधिकतम 3840×2160 और 240 Hz। असल स्ट्रीम होस्ट की क्षमता और कनेक्शन पर निर्भर है।';

  @override
  String get virtualDisplayAdjustHint =>
      'सेटिंग बदलने पर वर्चुअल स्क्रीन दोबारा कनेक्ट होगी। Windows खुले ऐप दूसरी स्क्रीन पर ले जा सकता है।';

  @override
  String get virtualDisplayInvalidMode =>
      'चौड़ाई और ऊँचाई कम से कम 320 पिक्सल और सम संख्या में हों। लंबी भुजा अधिकतम 3840 और छोटी 2160 पिक्सल हो। रीफ़्रेश दर 30 से 240 Hz तक पूर्णांक हो।';

  @override
  String get virtualDisplayDriverRequired =>
      'Windows होस्ट की सेटिंग में वर्चुअल एक्सटेंडेड डिसप्ले ड्राइवर इंस्टॉल करके फिर कोशिश करें।';

  @override
  String get virtualDisplayApplying => 'वर्चुअल स्क्रीन सेट हो रही है…';

  @override
  String get virtualDisplayRemoving => 'वर्चुअल स्क्रीन बंद हो रही है…';

  @override
  String virtualDisplayReady(Object width, Object height, Object refreshRate) {
    return 'वर्चुअल स्क्रीन तैयार है: $width×$height, $refreshRate Hz';
  }

  @override
  String get virtualDisplayRemoved => 'वर्चुअल स्क्रीन बंद हो गई';

  @override
  String get virtualDisplayFailed =>
      'होस्ट वर्चुअल स्क्रीन के बदलाव लागू नहीं कर सका';

  @override
  String get virtualDisplayStreamFailed =>
      'वर्चुअल स्क्रीन की स्ट्रीम शुरू नहीं हुई। दूसरे मॉनिटर पर वापस आ गए हैं।';

  @override
  String get virtualDisplayRestricted =>
      'वर्चुअल स्क्रीन तभी बदल सकते हैं जब दोनों डिवाइस पर एक ही खाते से साइन इन हो और Windows होस्ट अनलॉक हो।';

  @override
  String get virtualDisplayTimedOut =>
      'होस्ट ने अभी वर्चुअल स्क्रीन के बदलावों की पुष्टि नहीं की है। मॉनिटर सूची देखकर फिर कोशिश करें।';

  @override
  String get mainBackground => 'मुख्य विंडो का बैकग्राउंड';

  @override
  String get chooseBackground => 'तस्वीर चुनें';

  @override
  String get changeBackground => 'तस्वीर बदलें';

  @override
  String get backgroundFile => 'डिवाइस से तस्वीर चुनें';

  @override
  String get backgroundUrl => 'तस्वीर का लिंक इस्तेमाल करें';

  @override
  String get backgroundUrlHint =>
      'तस्वीर का सीधा लिंक डालें जो https:// या http:// से शुरू हो';

  @override
  String get backgroundRemove => 'हटाएँ';

  @override
  String get backgroundError =>
      'बैकग्राउंड लोड नहीं हुआ। तस्वीर या लिंक जाँचें। फ़ाइल 64 MB से बड़ी न हो।';

  @override
  String get backgroundDeleteError =>
      'बैकग्राउंड की कॉपी नहीं हटी। फ़ाइल की अनुमतियाँ जाँचकर फिर कोशिश करें।';

  @override
  String get backgroundAccent => 'बैकग्राउंड से रंग अपने आप चुनें';

  @override
  String get backgroundAccentNeutral =>
      'प्रमुख रंग नहीं मिला। थीम का पुराना रंग बरकरार है।';

  @override
  String get accentColor => 'थीम का रंग';

  @override
  String get accentReset => 'डिफ़ॉल्ट पर रीसेट करें';

  @override
  String get accentPresets => 'पहले से तय रंग';

  @override
  String get accentHex => 'हेक्स रंग कोड';

  @override
  String get shellAssistance => 'शेल सहायता';

  @override
  String shellWindowTitle(Object device) {
    return 'रिमोट शेल - $device';
  }

  @override
  String get shellWaitingForApproval =>
      'होस्ट से रिमोट शेल की अनुमति का इंतज़ार है…';

  @override
  String shellConnected(Object device) {
    return 'रिमोट - $device';
  }

  @override
  String get shellDisconnected => 'रिमोट शेल डिसकनेक्ट हो गया';

  @override
  String get shellConnectionFailed => 'रिमोट शेल नहीं खुला';

  @override
  String get shellTerminalLabel => 'रिमोट टर्मिनल';

  @override
  String get shellErrorSessionEnded => 'रिमोट सत्र खत्म हो गया';

  @override
  String get shellErrorUnavailable =>
      'दूसरे डिवाइस पर शेल सहायता समर्थित नहीं है या ट्रांसफ़र चैनल उपलब्ध नहीं है';

  @override
  String get shellErrorDenied => 'होस्ट ने शेल सहायता अस्वीकार कर दी';

  @override
  String get shellErrorBusy => 'होस्ट अभी शेल सहायता स्वीकार नहीं कर सकता';

  @override
  String get shellErrorApprovalTimeout => 'होस्ट की पुष्टि का समय खत्म';

  @override
  String get shellCredentials => 'शेल साइन इन की जानकारी';

  @override
  String get shellManageCredentials => 'मैनेज करें';

  @override
  String get shellDeleteSelectedCredential => 'चुने गए रिकॉर्ड हटाएँ';

  @override
  String get shellSelectedCredentialDeleted => 'चुने रिकॉर्ड हट गए';

  @override
  String get shellCredentialDeleteFailed => 'मिटाया नहीं जा सका';

  @override
  String get shellCloudCredential => 'क्लाउड';

  @override
  String get shellLocalCredential => 'यह डिवाइस';

  @override
  String get shellCloudLoadFailed => 'क्लाउड के रिकॉर्ड लोड नहीं हुए';

  @override
  String get shellNoCredentials => 'कोई रिकॉर्ड सेव नहीं है';

  @override
  String get actionClose => 'बंद करें';

  @override
  String get layoutsTitle => 'कुंजी लेआउट टेंप्लेट';

  @override
  String get layoutsManage => 'टेंप्लेट मैनेज करें';

  @override
  String get layoutsMy => 'मेरे टेंप्लेट';

  @override
  String get layoutsInbox => 'इनबॉक्स';

  @override
  String get layoutsMarket => 'टेंप्लेट स्टोर';

  @override
  String get layoutsMine => 'प्रकाशन इतिहास';

  @override
  String get layoutsGame => 'गेम खोजें';

  @override
  String get layoutsAllGames => 'सभी गेम';

  @override
  String get layoutsSearch => 'नाम या आईडी से खोजें';

  @override
  String get layoutsSearchButton => 'खोजें';

  @override
  String get layoutsName => 'टेंप्लेट का नाम';

  @override
  String get layoutsSelectButton => 'कुंजी चुनें';

  @override
  String layoutsButtonChoice(Object index, Object label) {
    return '$index - $label';
  }

  @override
  String get layoutsButtonName => 'कुंजी का नाम';

  @override
  String get layoutsButtonNameInvalid =>
      'कुंजी का नाम 1 से 32 वर्ण का होना चाहिए।';

  @override
  String get layoutsButtonTextRejected =>
      'कुंजी का टेक्स्ट मंज़ूर नहीं हुआ। बदलकर फिर कोशिश करें।';

  @override
  String get layoutsBack => 'सूची पर लौटें';

  @override
  String get layoutsDelete => 'टेंप्लेट हटाएँ';

  @override
  String get layoutsDeletePrompt => 'यह टेंप्लेट खाते से हटाएँ?';

  @override
  String get layoutsPublished => 'प्रकाशित';

  @override
  String get layoutsRejected => 'समीक्षा में अस्वीकृत';

  @override
  String get layoutsIconPending =>
      'आइकन की समीक्षा हो रही है। मंज़ूरी के बाद अपने आप प्रकाशित होगा।';

  @override
  String get layoutsIconUnavailable =>
      'आइकन की समीक्षा अभी उपलब्ध नहीं है। बाद में फिर भेजें।';

  @override
  String get layoutsIconUpdateRejected =>
      'नया आइकन मंज़ूर नहीं हुआ। पुराना लेआउट बरकरार है।';

  @override
  String get layoutsDeleteListing => 'प्रकाशन हटाएँ';

  @override
  String get layoutsDeleteListingPrompt =>
      'सार्वजनिक करने के लिए भेजा गया लेआउट हटाएँ?';

  @override
  String get layoutsListingDeleted => 'सार्वजनिक लेआउट हटा दिया गया।';

  @override
  String get layoutsAccept => 'स्वीकार करने की पुष्टि करें';

  @override
  String get layoutsAcceptPrompt =>
      'यह कुंजी लेआउट टेंप्लेट स्वीकार करके “मेरे टेंप्लेट” में जोड़ें?';

  @override
  String get layoutsAdd => 'मेरे टेंप्लेट में जोड़ें';

  @override
  String get layoutsImported => '“मेरे टेंप्लेट” में जोड़ दिया गया।';

  @override
  String get layoutsEmpty => 'कोई मेल खाता टेंप्लेट नहीं मिला';

  @override
  String get layoutsConflict =>
      'टेंप्लेट बदल गया। रीफ़्रेश करके फिर कोशिश करें।';

  @override
  String layoutsIdentifier(Object id) {
    return 'टेंप्लेट आईडी - $id';
  }

  @override
  String layoutsEngagement(Object game, Object uses, Object shares) {
    return '$game - उपयोगकर्ता: $uses - शेयर से पाने वाले: $shares';
  }

  @override
  String zeroOrRange(Object min, Object max) {
    return '0 या $min से $max तक की संख्या डालें।';
  }

  @override
  String get lockPinMenu => 'लॉक स्क्रीन PIN…';

  @override
  String get lockPinTitle => 'Windows लॉक स्क्रीन PIN';

  @override
  String get lockPinPausedHint =>
      'पिछला ऑटो अनलॉक अधूरा रहा। अपने आप भरना रुका है। PIN फिर सेव करने पर चालू होगा।';

  @override
  String get lockPinSavedHint =>
      'इस डिवाइस का Windows लॉक स्क्रीन PIN एन्क्रिप्ट करके सेव हो गया। स्क्रीन लॉक होने पर अपने आप भरेगा।';

  @override
  String get lockPinEmptyHint =>
      'PIN सिर्फ़ इस डिवाइस की कीचेन में एन्क्रिप्ट करके रखा जाता है। उसी खाते के लॉक किए Windows डिवाइस से कनेक्ट होने पर इसे अपने आप अनलॉक करने के लिए इस्तेमाल किया जाता है।';

  @override
  String get lockPinPlaceholder => '4 से 127 अंकों का PIN डालें';

  @override
  String get lockPinInvalid => 'सिर्फ़ 4 से 127 अंकों वाला PIN डालें।';

  @override
  String get lockPinRemoved => 'इस डिवाइस का लॉक स्क्रीन PIN हटा दिया गया';

  @override
  String get lockPinSaved => 'इस डिवाइस का लॉक स्क्रीन PIN सेव हो गया';

  @override
  String get lockPinKeychainError =>
      'लॉक स्क्रीन PIN सेव करने के लिए स्थानीय कीचेन नहीं खुली।';

  @override
  String get lockPinOpenInputFailed =>
      'Windows लॉक स्क्रीन का PIN बॉक्स नहीं खुला। खुद अनलॉक करें।';

  @override
  String get lockPinAutofillFailed =>
      'लॉक स्क्रीन PIN अपने आप नहीं भरा। खुद डालें।';

  @override
  String get lockPinAutofillPausedNotice =>
      'पिछला ऑटो अनलॉक पूरा नहीं हुआ। PIN अपने आप भरना रुका है। इसे फिर सेव करने पर चालू होगा।';

  @override
  String get lockPinStateUpdateFailed =>
      'इस डिवाइस पर लॉक स्क्रीन PIN की स्थिति अपडेट नहीं हुई';

  @override
  String get yuv444FallbackSuffix => ' (4:2:0 पर वापस)';

  @override
  String get yuv444FallbackToast =>
      'मौजूदा डिकोडर YUV 4:4:4 का समर्थन नहीं करता। अपने आप YUV 4:2:0 पर लौट गया।';

  @override
  String get yuv444Hint =>
      'रंगों की पूरी बारीकी रखता है ताकि टेक्स्ट और कोड साफ़ दिखें। ज़्यादा बिटरेट चाहिए। डिकोडर पर समर्थित न हो तो अपने आप 4:2:0 इस्तेमाल होगा।';

  @override
  String get outputVolume => 'आउटपुट वॉल्यूम';

  @override
  String nativeResolutionOption(Object width, Object height) {
    return '$width × $height (मूल)';
  }

  @override
  String nativeFpsOption(Object fps) {
    return '$fps FPS (मूल)';
  }

  @override
  String confirmTargetAction(Object action, Object target) {
    return '$action “$target”?';
  }

  @override
  String get listSeparator => '、';

  @override
  String get loginLinkConfirm => 'ब्राउज़र के लिंक से साइन इन करें?';

  @override
  String get uiQrExternal => 'बाहरी QR कोड से साइन इन';

  @override
  String uiQrLocation(String location) {
    return 'स्थान: $location';
  }

  @override
  String uiQrDevice(String id) {
    return 'डिवाइस: $id';
  }

  @override
  String get uiTrayShow => 'Osmium दिखाएँ';

  @override
  String get uiTrayQuit => 'Osmium से बाहर निकलें';

  @override
  String get uiShareFolder => 'इसी खाते के डिवाइस को इस फ़ोल्डर का ऐक्सेस दें';

  @override
  String get uiFolderAllow => 'अनुमति दें';

  @override
  String get uiRemoteJoined => 'रिमोट कंट्रोल कनेक्शन मिला';

  @override
  String uiRemoteFrom(String peer) {
    return '$peer इस Mac से कनेक्ट हो गया।';
  }

  @override
  String get uiPasteChoose => 'पेस्ट करने की जगह चुनें';

  @override
  String get uiPasteHere => 'यहाँ पेस्ट करें';

  @override
  String get uiPasteCancel => 'रद्द करें';

  @override
  String get uiTextureFailure => 'वीडियो टेक्सचर नहीं बना';
}
