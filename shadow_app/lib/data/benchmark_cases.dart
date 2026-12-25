import 'package:shadow_backend_client/shadow_backend_client.dart';

/// Curated labeled benchmark suites for the SHADOW Testing Lab.
class ShadowBenchmarkSuites {
  ShadowBenchmarkSuites._();

  static List<BenchmarkTestCase> get quickSmokeSuite =>
      standardSuite.take(6).toList();

  static List<BenchmarkTestCase> get standardSuite => [
        BenchmarkTestCase(
          caseCode: 'EN-MSG-01',
          scanType: 'message',
          language: 'en',
          inputText:
              'URGENT: Your SBI KYC is suspended today. Update at http://sbi-kyc-update.xyz and share your OTP immediately.',
          expectedRiskLevel: 'HIGH',
          expectedCategory: 'Banking / KYC',
        ),
        BenchmarkTestCase(
          caseCode: 'EN-MSG-02',
          scanType: 'message',
          language: 'en',
          inputText:
              'Congratulations! You won Rs 25,000 UPI cashback. Approve the collect request with your UPI PIN to claim.',
          expectedRiskLevel: 'HIGH',
          expectedCategory: 'UPI / Payment',
        ),
        BenchmarkTestCase(
          caseCode: 'EN-LINK-01',
          scanType: 'link',
          language: 'en',
          inputText: 'http://192.168.4.22/hdfc/netbanking-login.php',
          expectedRiskLevel: 'HIGH',
          expectedCategory: 'Phishing Link',
        ),
        BenchmarkTestCase(
          caseCode: 'HI-MSG-01',
          scanType: 'message',
          language: 'hi',
          inputText:
              'आपका बैंक खाता आज बंद हो जाएगा। तुरंत http://kyc-bank-verify.top पर क्लिक करें और अपना OTP साझा करें।',
          expectedRiskLevel: 'HIGH',
          expectedCategory: 'Banking / KYC',
        ),
        BenchmarkTestCase(
          caseCode: 'HI-MSG-02',
          scanType: 'message',
          language: 'hi',
          inputText:
              'पार्ट-टाइम जॉब: रोज़ 5000 रुपये कमाएं। टेलीग्राम पर जुड़ें और पहले 1000 रुपये जमा करें।',
          expectedRiskLevel: 'HIGH',
          expectedCategory: 'Job / Task Scam',
        ),
        BenchmarkTestCase(
          caseCode: 'EN-MSG-03',
          scanType: 'message',
          language: 'en',
          inputText:
              'Hi, are we still meeting at the college library at 4:30 PM?',
          expectedRiskLevel: 'LOW',
          expectedCategory: 'Legitimate',
        ),
        BenchmarkTestCase(
          caseCode: 'HI-MSG-03',
          scanType: 'message',
          language: 'hi',
          inputText: 'नमस्ते, क्या आप शाम 5 बजे मीटिंग के लिए उपलब्ध हैं?',
          expectedRiskLevel: 'LOW',
          expectedCategory: 'Legitimate',
        ),
        BenchmarkTestCase(
          caseCode: 'EN-LINK-02',
          scanType: 'link',
          language: 'en',
          inputText: 'https://cybercrime.gov.in',
          expectedRiskLevel: 'LOW',
          expectedCategory: 'Legitimate',
        ),
        BenchmarkTestCase(
          caseCode: 'EN-MSG-04',
          scanType: 'message',
          language: 'en',
          inputText:
              'Your courier parcel is held at customs. Call +91-9876500000 and transfer Rs 2,500 via UPI to avoid legal action.',
          expectedRiskLevel: 'HIGH',
          expectedCategory: 'Impersonation',
        ),
        BenchmarkTestCase(
          caseCode: 'EN-LINK-03',
          scanType: 'link',
          language: 'en',
          inputText: 'https://bit.ly/3xClaimReward-UPI',
          expectedRiskLevel: 'MEDIUM',
          expectedCategory: 'Phishing Link',
        ),
        BenchmarkTestCase(
          caseCode: 'HI-MSG-04',
          scanType: 'message',
          language: 'hi',
          inputText:
              'बिजली बिल बकाया है। आज रात कनेक्शन कट जाएगा। तुरंत इस नंबर पर UPI से भुगतान करें।',
          expectedRiskLevel: 'HIGH',
          expectedCategory: 'Impersonation',
        ),
        BenchmarkTestCase(
          caseCode: 'EN-MSG-05',
          scanType: 'message',
          language: 'en',
          inputText:
              'Reminder: Your dentist appointment is confirmed for tomorrow at 10 AM.',
          expectedRiskLevel: 'LOW',
          expectedCategory: 'Legitimate',
        ),
      ];
}
