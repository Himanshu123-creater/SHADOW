import 'package:material_ui/material_ui.dart';

class LocalizedText {
  final String en;
  final String hi;

  const LocalizedText({required this.en, required this.hi});

  String get(String lang) => lang == 'hi' ? hi : en;
}

class ScamScenarioData {
  final String id;
  final IconData icon;
  final LocalizedText title;
  final LocalizedText priorityAlert;
  final List<LocalizedText> immediateEmergency;
  final List<LocalizedText> accountProtection;
  final List<LocalizedText> evidencePreservation;
  final List<LocalizedText> officialReporting;
  final List<LocalizedText> longTermSecurity;

  const ScamScenarioData({
    required this.id,
    required this.icon,
    required this.title,
    required this.priorityAlert,
    required this.immediateEmergency,
    required this.accountProtection,
    required this.evidencePreservation,
    required this.officialReporting,
    required this.longTermSecurity,
  });
}

class EvidenceChecklistItem {
  final String id;
  final LocalizedText label;
  final LocalizedText hint;

  const EvidenceChecklistItem({
    required this.id,
    required this.label,
    required this.hint,
  });
}

class ResponseAssistantData {
  ResponseAssistantData._();

  static const List<EvidenceChecklistItem> evidenceItems = [
    EvidenceChecklistItem(
      id: 'utr',
      label: LocalizedText(
        en: 'Transaction / UTR ID',
        hi: 'ट्रांज़ैक्शन / UTR आईडी',
      ),
      hint: LocalizedText(
        en: '12-digit UTR or bank reference number from SMS/UPI app',
        hi: 'SMS या UPI ऐप से प्राप्त 12-अंकीय UTR या रेफरेंस नंबर',
      ),
    ),
    EvidenceChecklistItem(
      id: 'datetime',
      label: LocalizedText(
        en: 'Transaction date and time',
        hi: 'ट्रांज़ैक्शन की तारीख और समय',
      ),
      hint: LocalizedText(
        en: 'Exact date and timestamp of each unauthorized debit',
        hi: 'प्रत्येक अनधिकृत लेन-देन की सटीक तारीख और समय',
      ),
    ),
    EvidenceChecklistItem(
      id: 'amount',
      label: LocalizedText(
        en: 'Amount lost',
        hi: 'खोई गई राशि',
      ),
      hint: LocalizedText(
        en: 'Exact INR amount per transaction',
        hi: 'प्रत्येक लेन-देन में कटी हुई सटीक राशि (रुपये में)',
      ),
    ),
    EvidenceChecklistItem(
      id: 'bank_app',
      label: LocalizedText(
        en: 'Bank or UPI application',
        hi: 'बैंक या UPI एप्लिकेशन',
      ),
      hint: LocalizedText(
        en: 'Name of your bank and the UPI/payment app used',
        hi: 'आपके बैंक और उपयोग किए गए UPI/पेमेंट ऐप का नाम',
      ),
    ),
    EvidenceChecklistItem(
      id: 'suspect_phone',
      label: LocalizedText(
        en: 'Suspect phone number',
        hi: 'संदिग्ध फ़ोन नंबर',
      ),
      hint: LocalizedText(
        en: 'Caller ID, WhatsApp number, or SMS sender header',
        hi: 'कॉलर नंबर, WhatsApp नंबर या SMS सेंडर हेडर',
      ),
    ),
    EvidenceChecklistItem(
      id: 'suspect_upi',
      label: LocalizedText(
        en: 'Suspicious UPI ID',
        hi: 'संदिग्ध UPI आईडी',
      ),
      hint: LocalizedText(
        en: 'Beneficiary VPA / UPI handle where funds were sent',
        hi: 'वह UPI ID / हैंडल जिस पर पैसे भेजे गए',
      ),
    ),
    EvidenceChecklistItem(
      id: 'suspect_url',
      label: LocalizedText(
        en: 'Suspicious URL',
        hi: 'संदिग्ध URL / लिंक',
      ),
      hint: LocalizedText(
        en: 'Copy the link text without opening it again',
        hi: 'लिंक को दोबारा खोले बिना उसका पता कॉपी करके सुरक्षित रखें',
      ),
    ),
    EvidenceChecklistItem(
      id: 'screenshots',
      label: LocalizedText(
        en: 'Screenshots and messages',
        hi: 'स्क्रीनशॉट और संदेश',
      ),
      hint: LocalizedText(
        en: 'Save chat history, call logs, and bank SMS alerts',
        hi: 'चैट, कॉल लॉग और बैंक अलर्ट SMS के स्क्रीनशॉट सुरक्षित रखें',
      ),
    ),
  ];

  static const List<ScamScenarioData> scenarios = [
    ScamScenarioData(
      id: 'upi_collect_qr',
      icon: Icons.qr_code_scanner_rounded,
      title: LocalizedText(
        en: 'UPI Collect / QR Code Fraud',
        hi: 'UPI कलेक्ट / QR कोड धोखाधड़ी',
      ),
      priorityAlert: LocalizedText(
        en: 'Remember: You NEVER enter your UPI PIN or scan a QR code to receive money. Stop approving requests immediately, call 1930, and alert your bank.',
        hi: 'याद रखें: पैसे प्राप्त करने के लिए कभी भी UPI PIN नहीं डालना होता और न ही QR स्कैन करना होता है। तुरंत रिक्वेस्ट अस्वीकार करें, 1930 पर कॉल करें और बैंक को सूचित करें।',
      ),
      immediateEmergency: [
        LocalizedText(
          en: 'Decline any pending UPI collect requests and stop scanning QR codes.',
          hi: 'किसी भी लंबित UPI कलेक्ट रिक्वेस्ट को अस्वीकार करें और QR कोड स्कैन करना बंद करें।',
        ),
        LocalizedText(
          en: 'Call 1930 immediately if money was debited to request a freeze on the recipient trail.',
          hi: 'यदि पैसे कट गए हैं, तो तुरंत 1930 पर कॉल करें ताकि आगे की निकासी रोकी जा सके।',
        ),
      ],
      accountProtection: [
        LocalizedText(
          en: 'Contact your bank via its official helpline (on the back of your debit card) to temporarily disable UPI or freeze the account.',
          hi: 'अपने बैंक की आधिकारिक हेल्पलाइन (डेबिट कार्ड के पीछे दिए नंबर) पर कॉल करके UPI अस्थायी रूप से बंद करवाएं।',
        ),
        LocalizedText(
          en: 'Change your UPI PIN inside your official UPI app after securing your phone.',
          hi: 'फ़ोन सुरक्षित करने के बाद अपने आधिकारिक UPI ऐप में जाकर UPI PIN बदलें।',
        ),
      ],
      evidencePreservation: [
        LocalizedText(
          en: 'Copy the 12-digit UTR number, suspect UPI ID, and QR/payment screenshot.',
          hi: '12-अंकीय UTR नंबर, संदिग्ध UPI ID और पेमेंट स्क्रीनशॉट सुरक्षित रखें।',
        ),
      ],
      officialReporting: [
        LocalizedText(
          en: 'File a financial fraud complaint on cybercrime.gov.in and raise a dispute inside your UPI app.',
          hi: 'cybercrime.gov.in पर वित्तीय धोखाधड़ी की शिकायत दर्ज करें और UPI ऐप में भी विवाद (dispute) दर्ज करें।',
        ),
      ],
      longTermSecurity: [
        LocalizedText(
          en: 'Set a daily UPI transaction limit and never approve collect requests from unknown buyers or callers.',
          hi: 'दैनिक UPI लेन-देन सीमा सेट करें और अनजान खरीदारों या कॉलर्स के कलेक्ट रिक्वेस्ट कभी स्वीकार न करें।',
        ),
      ],
    ),
    ScamScenarioData(
      id: 'otp_money_lost',
      icon: Icons.account_balance_wallet_outlined,
      title: LocalizedText(
        en: 'OTP Sharing / Money Lost',
        hi: 'OTP साझा / पैसे कट गए',
      ),
      priorityAlert: LocalizedText(
        en: 'Act within minutes: Call 1930 right away and contact your bank\'s official fraud desk to block compromised cards, netbanking, and UPI.',
        hi: 'तुरंत कार्रवाई करें: बिना देरी किए 1930 पर कॉल करें और कार्ड, नेटबैंकिंग व UPI ब्लॉक करवाने के लिए बैंक के आधिकारिक फ्रॉड नंबर पर संपर्क करें।',
      ),
      immediateEmergency: [
        LocalizedText(
          en: 'Disconnect the call/chat with the scammer immediately—do not share any further OTPs.',
          hi: 'धोखेबाज़ से कॉल या चैट तुरंत काट दें—आगे कोई भी OTP साझा न करें।',
        ),
        LocalizedText(
          en: 'Dial 1930 (National Cyber Crime Helpline) immediately with your transaction details.',
          hi: 'लेन-देन के विवरण के साथ तुरंत 1930 (राष्ट्रीय साइबर अपराध हेल्पलाइन) पर कॉल करें।',
        ),
      ],
      accountProtection: [
        LocalizedText(
          en: 'Ask your bank to block compromised debit/credit cards, netbanking, and UPI IDs.',
          hi: 'अपने बैंक से प्रभावित डेबिट/क्रेडिट कार्ड, नेटबैंकिंग और UPI ID तुरंत ब्लॉक करने का अनुरोध करें।',
        ),
        LocalizedText(
          en: 'Check recent mini-statements to confirm whether additional unauthorized debits occurred.',
          hi: 'यह जांचने के लिए मिनी-स्टेटमेंट देखें कि कहीं और अनधिकृत लेन-देन तो नहीं हुआ।',
        ),
      ],
      evidencePreservation: [
        LocalizedText(
          en: 'Save bank debit SMS alerts, UTR/reference IDs, and caller/sender details.',
          hi: 'बैंक के डेबिट SMS, UTR/रेफरेंस आईडी और कॉलर/सेंडर विवरण सुरक्षित रखें।',
        ),
      ],
      officialReporting: [
        LocalizedText(
          en: 'Submit a detailed report on cybercrime.gov.in and note your acknowledgement number for bank follow-up.',
          hi: 'cybercrime.gov.in पर विस्तृत शिकायत दर्ज करें और बैंक फॉलो-अप के लिए पावती (acknowledgement) नंबर सुरक्षित रखें।',
        ),
      ],
      longTermSecurity: [
        LocalizedText(
          en: 'Enable transaction alerts for all amounts and never read OTPs aloud on phone calls.',
          hi: 'सभी लेन-देन के लिए SMS/ईमेल अलर्ट चालू रखें और फ़ोन पर कभी किसी को OTP न बताएं।',
        ),
      ],
    ),
    ScamScenarioData(
      id: 'fake_kyc_bank',
      icon: Icons.account_balance_outlined,
      title: LocalizedText(
        en: 'Fake KYC / Bank Impersonation',
        hi: 'नकली KYC / बैंक प्रतिरूपण',
      ),
      priorityAlert: LocalizedText(
        en: 'Banks do not suspend accounts via random SMS links or ask for KYC updates on WhatsApp. Ignore the threat and verify only inside your official bank app.',
        hi: 'बैंक अनजान SMS लिंक या WhatsApp के ज़रिए KYC अपडेट नहीं मांगते। धमकी पर ध्यान न दें और केवल अपने आधिकारिक बैंक ऐप में स्थिति जांचें।',
      ),
      immediateEmergency: [
        LocalizedText(
          en: 'If you already entered banking details or an OTP, call 1930 and your bank immediately.',
          hi: 'यदि आपने बैंकिंग विवरण या OTP दर्ज कर दिया है, तो तुरंत 1930 और अपने बैंक को कॉल करें।',
        ),
      ],
      accountProtection: [
        LocalizedText(
          en: 'Reset your netbanking password and MPIN from the official bank app or website.',
          hi: 'आधिकारिक बैंक ऐप या वेबसाइट से अपना नेटबैंकिंग पासवर्ड और MPIN बदलें।',
        ),
      ],
      evidencePreservation: [
        LocalizedText(
          en: 'Screenshot the fake KYC SMS/WhatsApp message and sender number.',
          hi: 'नकली KYC SMS/WhatsApp संदेश और भेजने वाले नंबर का स्क्रीनशॉट लें।',
        ),
      ],
      officialReporting: [
        LocalizedText(
          en: 'Report the fraudulent SMS/call on Sanchar Saathi Chakshu (sancharsaathi.gov.in).',
          hi: 'धोखाधड़ी वाले SMS/कॉल की रिपोर्ट संचार साथी चक्षु (sancharsaathi.gov.in) पर करें।',
        ),
      ],
      longTermSecurity: [
        LocalizedText(
          en: 'Always complete KYC only through your bank\'s official branch or verified mobile app.',
          hi: 'KYC हमेशा केवल बैंक की आधिकारिक शाखा या सत्यापित मोबाइल ऐप से ही पूरा करें।',
        ),
      ],
    ),
    ScamScenarioData(
      id: 'suspicious_link_phishing',
      icon: Icons.link_off_rounded,
      title: LocalizedText(
        en: 'Suspicious Link / Phishing',
        hi: 'संदिग्ध लिंक / फ़िशिंग',
      ),
      priorityAlert: LocalizedText(
        en: 'Close the browser tab immediately without entering passwords, OTPs, or card numbers. If an APK file was downloaded, do NOT install it.',
        hi: 'बिना कोई पासवर्ड, OTP या कार्ड विवरण डाले ब्राउज़र टैब तुरंत बंद करें। यदि कोई APK फ़ाइल डाउनलोड हुई है, तो उसे इंस्टॉल न करें।',
      ),
      immediateEmergency: [
        LocalizedText(
          en: 'Close the suspicious page and disconnect mobile data/Wi-Fi briefly if a file started downloading.',
          hi: 'संदिग्ध पेज बंद करें और यदि कोई फ़ाइल डाउनलोड होने लगी हो तो मोबाइल डेटा/Wi-Fi तुरंत बंद करें।',
        ),
      ],
      accountProtection: [
        LocalizedText(
          en: 'If you typed any password on that page, change that password immediately from a clean device and enable 2FA.',
          hi: 'यदि आपने उस पेज पर कोई पासवर्ड डाला है, तो किसी सुरक्षित डिवाइस से तुरंत पासवर्ड बदलें और 2FA चालू करें।',
        ),
        LocalizedText(
          en: 'Delete any downloaded APK or unknown file from your Downloads folder.',
          hi: 'अपने Downloads फ़ोल्डर से किसी भी अनजान या APK फ़ाइल को तुरंत डिलीट करें।',
        ),
      ],
      evidencePreservation: [
        LocalizedText(
          en: 'Copy the suspicious URL text (without reopening it) and screenshot the message containing it.',
          hi: 'संदिग्ध URL टेक्स्ट को दोबारा खोले बिना कॉपी करें और उस संदेश का स्क्रीनशॉट लें।',
        ),
      ],
      officialReporting: [
        LocalizedText(
          en: 'Report phishing links on cybercrime.gov.in and Chakshu (sancharsaathi.gov.in).',
          hi: 'फ़िशिंग लिंक की रिपोर्ट cybercrime.gov.in और चक्षु (sancharsaathi.gov.in) पर करें।',
        ),
      ],
      longTermSecurity: [
        LocalizedText(
          en: 'Use SHADOW Link Inspector before tapping unfamiliar URLs and bookmark official banking sites.',
          hi: 'अनजान लिंक खोलने से पहले SHADOW Link Inspector से जांचें और आधिकारिक बैंकिंग वेबसाइट को बुकमार्क करें।',
        ),
      ],
    ),
    ScamScenarioData(
      id: 'remote_access_app',
      icon: Icons.phonelink_erase_rounded,
      title: LocalizedText(
        en: 'Remote Access Application',
        hi: 'रिमोट एक्सेस ऐप',
      ),
      priorityAlert: LocalizedText(
        en: 'Turn off Wi-Fi and mobile data RIGHT NOW to cut the attacker\'s remote session, then uninstall the remote-access app (AnyDesk, TeamViewer, QuickSupport).',
        hi: 'हमलावर का रिमोट कनेक्शन तोड़ने के लिए अभी Wi-Fi और मोबाइल डेटा बंद करें, फिर रिमोट-एक्सेस ऐप (AnyDesk, TeamViewer, QuickSupport) अनइंस्टॉल करें।',
      ),
      immediateEmergency: [
        LocalizedText(
          en: 'Switch on Airplane Mode or turn off Wi-Fi & mobile data immediately.',
          hi: 'तुरंत Airplane Mode चालू करें या Wi-Fi और मोबाइल डेटा बंद करें।',
        ),
        LocalizedText(
          en: 'Call 1930 and your bank from another phone if any banking app was opened during screen sharing.',
          hi: 'यदि स्क्रीन शेयरिंग के दौरान कोई बैंकिंग ऐप खोला गया था, तो दूसरे फ़ोन से 1930 और बैंक को कॉल करें।',
        ),
      ],
      accountProtection: [
        LocalizedText(
          en: 'Uninstall the remote-access app and revoke Accessibility / Device Admin permissions in Settings.',
          hi: 'रिमोट-एक्सेस ऐप को अनइंस्टॉल करें और Settings में जाकर Accessibility / Device Admin अनुमतियां हटाएं।',
        ),
        LocalizedText(
          en: 'Change banking, UPI, and email passwords from a separate trusted device.',
          hi: 'किसी दूसरे सुरक्षित डिवाइस से बैंकिंग, UPI और ईमेल के पासवर्ड बदलें।',
        ),
      ],
      evidencePreservation: [
        LocalizedText(
          en: 'Note the app name, caller\'s phone number, and any 9-digit session code shared.',
          hi: 'ऐप का नाम, कॉलर का फ़ोन नंबर और साझा किया गया कोई भी सेशन कोड नोट करें।',
        ),
      ],
      officialReporting: [
        LocalizedText(
          en: 'Report the incident on cybercrime.gov.in and Chakshu (sancharsaathi.gov.in).',
          hi: 'इस घटना की रिपोर्ट cybercrime.gov.in और चक्षु (sancharsaathi.gov.in) पर करें।',
        ),
      ],
      longTermSecurity: [
        LocalizedText(
          en: 'Never install screen-sharing or APK apps on the instruction of customer support callers.',
          hi: 'कस्टमर सपोर्ट कॉलर के कहने पर कभी भी स्क्रीन-शेयरिंग या APK ऐप इंस्टॉल न करें।',
        ),
      ],
    ),
    ScamScenarioData(
      id: 'fake_job_telegram',
      icon: Icons.work_off_outlined,
      title: LocalizedText(
        en: 'Fake Job / Telegram Task Scam',
        hi: 'नकली नौकरी / टेलीग्राम टास्क स्कैम',
      ),
      priorityAlert: LocalizedText(
        en: 'Stop paying "prepaid task deposits" or "VIP upgrade fees" immediately—legitimate employers never ask you to deposit money to withdraw salary.',
        hi: '"प्रीपेड टास्क डिपॉज़िट" या "VIP अपग्रेड शुल्क" देना तुरंत बंद करें—असली कंपनियाँ सैलरी निकालने के लिए कभी पैसे जमा करने को नहीं कहतीं।',
      ),
      immediateEmergency: [
        LocalizedText(
          en: 'Cease all transfers immediately; do not pay "tax" or "unfreeze" fees to recover earlier deposits.',
          hi: 'सभी ट्रांसफर तुरंत रोक दें; पहले जमा किए गए पैसे वापस पाने के लिए कोई "टैक्स" या "अनफ्रीज़" शुल्क न दें।',
        ),
        LocalizedText(
          en: 'Call 1930 immediately if you transferred money via UPI or bank transfer.',
          hi: 'यदि आपने UPI या बैंक ट्रांसफर से पैसे भेजे हैं, तो तुरंत 1930 पर कॉल करें।',
        ),
      ],
      accountProtection: [
        LocalizedText(
          en: 'Leave the Telegram/WhatsApp group, block the handlers, and monitor your bank account.',
          hi: 'टेलीग्राम/WhatsApp ग्रुप छोड़ें, कॉन्टैक्ट्स को ब्लॉक करें और अपने बैंक खाते की निगरानी करें।',
        ),
      ],
      evidencePreservation: [
        LocalizedText(
          en: 'Export/screenshot Telegram handles, group invite links, bank/UPI receipts, and UTR numbers.',
          hi: 'टेलीग्राम हैंडल, ग्रुप लिंक, बैंक/UPI रसीदें और UTR नंबर के स्क्रीनशॉट सुरक्षित रखें।',
        ),
      ],
      officialReporting: [
        LocalizedText(
          en: 'File a financial cyber fraud report on cybercrime.gov.in with all UTR IDs.',
          hi: 'सभी UTR आईडी के साथ cybercrime.gov.in पर वित्तीय साइबर धोखाधड़ी की शिकायत दर्ज करें।',
        ),
      ],
      longTermSecurity: [
        LocalizedText(
          en: 'Verify job offers only on official company career portals; treat prepaid "like/review tasks" as high-risk scams.',
          hi: 'नौकरी के प्रस्ताव केवल कंपनी के आधिकारिक करियर पोर्टल पर सत्यापित करें; प्रीपेड टास्क ऑफ़र से दूर रहें।',
        ),
      ],
    ),
    ScamScenarioData(
      id: 'account_takeover_sim_swap',
      icon: Icons.sim_card_alert_outlined,
      title: LocalizedText(
        en: 'Account Takeover / SIM Swap',
        hi: 'अकाउंट हैक / सिम स्वैप',
      ),
      priorityAlert: LocalizedText(
        en: 'If your mobile signal suddenly drops to "No Service" or you receive unexpected SIM-change alerts, contact your telecom operator and bank immediately.',
        hi: 'यदि आपके फ़ोन का नेटवर्क अचानक "No Service" हो जाए या बिना कारण सिम-बदलने का अलर्ट आए, तो तुरंत टेलीकॉम ऑपरेटर और बैंक से संपर्क करें।',
      ),
      immediateEmergency: [
        LocalizedText(
          en: 'Call your telecom provider from another phone to block unauthorized SIM replacement.',
          hi: 'अनधिकृत सिम बदलाव को रोकने के लिए किसी दूसरे फ़ोन से अपने टेलीकॉम ऑपरेटर को तुरंत कॉल करें।',
        ),
        LocalizedText(
          en: 'Call 1930 and your bank to temporarily freeze outgoing transfers while SIM control is restored.',
          hi: 'जब तक सिम नियंत्रण वापस न मिले, तब तक आउटगोइंग ट्रांसफर रोकने के लिए 1930 और बैंक को कॉल करें।',
        ),
      ],
      accountProtection: [
        LocalizedText(
          en: 'Log out all active sessions on email, WhatsApp, and social accounts from a secure device and change passwords.',
          hi: 'सुरक्षित डिवाइस से ईमेल, WhatsApp और सोशल अकाउंट के सभी सक्रिय सेशन लॉग आउट करें और पासवर्ड बदलें।',
        ),
      ],
      evidencePreservation: [
        LocalizedText(
          en: 'Save timestamps of signal loss, SIM-swap SMS alerts, and any unauthorized transaction alerts.',
          hi: 'नेटवर्क जाने का समय, सिम-स्वैप SMS अलर्ट और अनधिकृत लेन-देन के विवरण सुरक्षित रखें।',
        ),
      ],
      officialReporting: [
        LocalizedText(
          en: 'Report at cybercrime.gov.in and check active SIMs linked to your ID on sancharsaathi.gov.in.',
          hi: 'cybercrime.gov.in पर रिपोर्ट करें और sancharsaathi.gov.in पर अपने नाम पर सक्रिय सिम नंबरों की जांच करें।',
        ),
      ],
      longTermSecurity: [
        LocalizedText(
          en: 'Enable SIM lock PIN and use app-based 2FA instead of SMS OTP where supported.',
          hi: 'सिम लॉक PIN चालू करें और जहां संभव हो SMS OTP के बजाय ऐप-आधारित 2FA का उपयोग करें।',
        ),
      ],
    ),
    ScamScenarioData(
      id: 'digital_arrest_threat',
      icon: Icons.phone_locked_outlined,
      title: LocalizedText(
        en: 'Digital Arrest / Threatening Calls',
        hi: 'डिजिटल अरेस्ट / धमकी भरे कॉल',
      ),
      priorityAlert: LocalizedText(
        en: '"Digital Arrest" does NOT exist in Indian law. Real Police, CBI, Customs, or RBI officials never conduct arrests over video calls or demand money transfers.',
        hi: 'भारतीय कानून में "डिजिटल अरेस्ट" जैसा कुछ नहीं होता। असली पुलिस, CBI, कस्टम्स या RBI अधिकारी कभी वीडियो कॉल पर गिरफ्तारी या पैसे की मांग नहीं करते।',
      ),
      immediateEmergency: [
        LocalizedText(
          en: 'Hang up the video/audio call immediately and do not stay on camera under intimidation.',
          hi: 'वीडियो या ऑडियो कॉल तुरंत काट दें और डर के कारण कैमरे के सामने न रुकें।',
        ),
        LocalizedText(
          en: 'If you feel in immediate physical danger, call 112 right away; if money was transferred, call 1930.',
          hi: 'यदि तत्काल शारीरिक खतरा महसूस हो तो 112 पर कॉल करें; यदि पैसे भेजे गए हैं तो तुरंत 1930 पर कॉल करें।',
        ),
      ],
      accountProtection: [
        LocalizedText(
          en: 'Do not share Aadhaar/PAN photos, bank statements, or transfer funds to "safe/escrow accounts".',
          hi: 'आधार/पैन की फ़ोटो, बैंक स्टेटमेंट साझा न करें और किसी "सरकारी/सुरक्षित खाते" में पैसे न भेजें।',
        ),
      ],
      evidencePreservation: [
        LocalizedText(
          en: 'Screenshot the caller ID, WhatsApp/Skype profile, fake warrant/letter PDF, and call duration.',
          hi: 'कॉलर नंबर, WhatsApp/Skype प्रोफ़ाइल, नकली वारंट/पत्र और कॉल लॉग का स्क्रीनशॉट लें।',
        ),
      ],
      officialReporting: [
        LocalizedText(
          en: 'Report the impersonation call on cybercrime.gov.in and Chakshu (sancharsaathi.gov.in).',
          hi: 'इस नकली अधिकारी कॉल की रिपोर्ट cybercrime.gov.in और चक्षु (sancharsaathi.gov.in) पर करें।',
        ),
      ],
      longTermSecurity: [
        LocalizedText(
          en: 'Inform family members—especially elders—that law enforcement never demands "verification deposits" over calls.',
          hi: 'परिवार के सदस्यों—विशेषकर बुजुर्गों—को बताएं कि पुलिस या सरकारी एजेंसी कभी कॉल पर पैसे नहीं मांगती।',
        ),
      ],
    ),
  ];
}
