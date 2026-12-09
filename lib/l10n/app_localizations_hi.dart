// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'फ़ाइल नाम बदलाव पूर्वावलोकन';

  @override
  String get appDescription =>
      'फ़ाइलों को खोले बिना नाम बदलाव देखें और डुप्लिकेट परिणाम पहचानें।';

  @override
  String get languageMenuTooltip => 'भाषा चुनें';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get appearanceTooltip => 'रूप चुनें';

  @override
  String get appearanceMaterial => 'मटीरियल';

  @override
  String get appearanceFlat => 'समतल';

  @override
  String get appearanceSoft => 'कोमल';

  @override
  String get purpose =>
      'फ़ाइलों को खोले या नाम बदले बिना परिणाम देखें। हर गैर-खाली पंक्ति में एक फ़ाइल नाम लिखें।';

  @override
  String get currentFilenames => 'वर्तमान फ़ाइल नाम';

  @override
  String get filenamesHint => 'फ़ोटो 1.jpg\nफ़ोटो 2.jpg';

  @override
  String get findText => 'खोजने का पाठ';

  @override
  String get replaceWith => 'इससे बदलें';

  @override
  String get prefix => 'उपसर्ग';

  @override
  String get suffix => 'प्रत्यय';

  @override
  String get stemOnly => 'केवल एक्सटेंशन से पहले के नाम पर लागू करें';

  @override
  String get previewChanges => 'बदलाव देखें';

  @override
  String get clearInput => 'इनपुट मिटाएँ';

  @override
  String get previewResults => 'पूर्वावलोकन परिणाम';

  @override
  String changedCount(int count) {
    return 'बदले गए: $count';
  }

  @override
  String unchangedCount(int count) {
    return 'बिना बदलाव: $count';
  }

  @override
  String collisionsCount(int count) {
    return 'डुप्लिकेट: $count';
  }

  @override
  String rowNumber(int row) {
    return 'पंक्ति $row';
  }

  @override
  String duplicateRows(String rows) {
    return 'प्रस्तावित नाम पंक्तियों $rows में दोहराया गया है';
  }

  @override
  String get errorNoFilenames => 'कम से कम एक फ़ाइल नाम लिखें।';

  @override
  String get errorTooManyCharacters =>
      'इनपुट 50,000 वर्णों से अधिक नहीं हो सकता।';

  @override
  String get errorTooManyFilenames => 'अधिकतम 500 फ़ाइल नाम लिखें।';

  @override
  String get errorNoRule => 'कम से कम एक बदलाव नियम जोड़ें।';

  @override
  String get errorForbiddenCharacter =>
      'नाम और नियम में नियंत्रण वर्ण, / या \\ नहीं हो सकते।';

  @override
  String get errorEmptyProposedName => 'एक नियम से खाली फ़ाइल नाम बन रहा है।';

  @override
  String get errorProposedNameTooLong =>
      'प्रस्तावित फ़ाइल नाम 255 Unicode वर्णों से अधिक है।';

  @override
  String get helpTooltip => 'सहायता और मार्गदर्शिका';

  @override
  String get helpTitle => 'फ़ाइल नाम परिवर्तन पूर्वावलोकन मार्गदर्शिका';

  @override
  String get helpProblemSolvedTitle => 'समस्या का समाधान';

  @override
  String get helpProblemSolvedContent =>
      'दिखाता है कि खोजें-और-बदलें, उपसर्ग और प्रत्यय लगाने के बाद फ़ाइल नामों की सूची कैसी दिखेगी, और उन प्रस्तावित नामों को चिह्नित करता है जो एक जैसे हो जाएँगे; किसी फ़ाइल को खोले, नाम बदले या किसी तरह एक्सेस किए बिना।';

  @override
  String get helpHowToUseTitle => 'उपयोग कैसे करें';

  @override
  String get helpHowToUseContent =>
      '1. वर्तमान फ़ाइल नाम में हर पंक्ति में एक नाम लिखें या पेस्ट करें। खाली पंक्तियाँ अनदेखी होती हैं और आगे-पीछे की खाली जगह हटा दी जाती है।\n2. ज़रूरत के अनुसार खोजने का पाठ, इससे बदलें, उपसर्ग और प्रत्यय भरें। खोज बड़े-छोटे अक्षरों में अंतर करती है; इसे खाली छोड़ने पर केवल उपसर्ग या प्रत्यय जुड़ता है।\n3. केवल एक्सटेंशन से पहले के नाम पर लागू करें चालू रहने पर अंतिम बिंदु के बाद का एक्सटेंशन नहीं बदलता; पूरा नाम बदलने के लिए इसे बंद करें।\n4. बदलाव देखें पर टैप करें। इनपुट मिटाएँ सभी फ़ील्ड और पूर्वावलोकन हटा देता है।';

  @override
  String get helpReadingResultsTitle => 'परिणाम कैसे समझें';

  @override
  String get helpReadingResultsContent =>
      'बदले गए, बिना बदलाव और डुप्लिकेट पूरी सूची का सारांश देते हैं। हर पंक्ति में उसका क्रमांक, मूल नाम और तीर के बाद प्रस्तावित नाम दिखता है। नियम इस क्रम में लगते हैं: पहले खोजने के पाठ की हर आवृत्ति बदली जाती है, फिर उपसर्ग और उसके बाद प्रत्यय जुड़ता है। जब प्रस्तावित नाम बिल्कुल एक जैसे हों, तो हर ऐसे नाम पर पंक्ति क्रमांकों के साथ दोहराव की चेतावनी दिखती है।';

  @override
  String get helpExampleTitle => 'उदाहरण';

  @override
  String get helpExampleContent =>
      'वर्तमान फ़ाइल नाम: photo 1.jpg, photo 2.jpg, photo 3.jpg\nखोजने का पाठ: photo · इससे बदलें: trip · प्रत्यय: _web · केवल एक्सटेंशन से पहले के नाम पर लागू करें: चालू\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\nबदले गए: 3 · बिना बदलाव: 0 · डुप्लिकेट: 0';

  @override
  String get helpLimitsTitle => 'सत्यापन और सीमाएं';

  @override
  String get helpLimitsContent =>
      '1 से 500 फ़ाइल नाम और अधिकतम 50,000 वर्ण दर्ज करें, और कम से कम एक नियम दें: इससे बदलें से अलग खोजने का पाठ, उपसर्ग या प्रत्यय। नाम और नियम में नियंत्रण वर्ण, / या \\ नहीं हो सकते। नियम से खाली नाम या 255 Unicode वर्णों से लंबा नाम नहीं बनना चाहिए। केवल नाम वाले मोड में, पहले या अंतिम वर्ण वाला बिंदु एक्सटेंशन विभाजक नहीं माना जाता। डुप्लिकेट का मतलब बड़े-छोटे अक्षरों सहित बिल्कुल समान नाम है; ऐप किसी ऑपरेटिंग सिस्टम के फ़ाइल नाम नियम नहीं जाँचता। त्रुटि के बाद भी अंतिम मान्य पूर्वावलोकन स्क्रीन पर रहता है।';

  @override
  String get helpDataAndPrivacyTitle => 'स्थानीय डेटा और विज्ञापन';

  @override
  String get helpDataAndPrivacyContent =>
      'हाल के फ़ाइल नाम, नियम और पूर्वावलोकन केवल इसी डिवाइस पर सहेजे जाते हैं और अगली बार ऐप खोलने पर वापस आ जाते हैं; इनपुट मिटाएँ उन्हें हटा देता है। ऐप कभी फ़ाइलें नहीं पढ़ता, उनका नाम नहीं बदलता या उन्हें सहेजता नहीं, क्लिपबोर्ड अपने आप नहीं पढ़ता और उसे स्टोरेज अनुमति या खाते की ज़रूरत नहीं है; ऐप खुद किसी सर्वर पर कुछ नहीं भेजता। पूर्वावलोकन ऐप से बाहर तभी जाता है जब आप परिणाम कॉपी करें पर टैप करते हैं, जिससे उसका टेक्स्ट क्लिपबोर्ड पर चला जाता है, या परिणाम साझा करें पर, जिससे फ़ाइल नामों सहित उसका टेक्स्ट सिस्टम शेयर शीट में आपके चुने हुए ऐप को दिया जाता है; इसके बाद टेक्स्ट कहाँ जाएगा, यह वही ऐप तय करता है।आपकी चुनी हुई भाषा और रूप भी इसी डिवाइस पर सहेजे जाते हैं। स्क्रीन के नीचे का मानक AdMob बैनर ही ऐप का एकमात्र हिस्सा है जो नेटवर्क का उपयोग करता है।';

  @override
  String get adPrivacyOptions => 'विज्ञापन निजता विकल्प';

  @override
  String get adPrivacyError =>
      'निजता विकल्प उपलब्ध नहीं हैं। कृपया बाद में फिर कोशिश करें।';

  @override
  String get copyResultTooltip => 'परिणाम कॉपी करें';

  @override
  String get shareResultTooltip => 'परिणाम साझा करें';

  @override
  String get resultCopied => 'परिणाम कॉपी हो गया';

  @override
  String get tryExample => 'उदाहरण आज़माएँ';
}
