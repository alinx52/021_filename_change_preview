// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'معاينة تغيير أسماء الملفات';

  @override
  String get appDescription =>
      'عاين تغييرات الأسماء واكتشف النتائج المكررة من دون الوصول إلى ملفاتك.';

  @override
  String get languageMenuTooltip => 'اختيار اللغة';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get appearanceTooltip => 'اختيار المظهر';

  @override
  String get appearanceMaterial => 'مادي';

  @override
  String get appearanceFlat => 'مسطح';

  @override
  String get appearanceSoft => 'ناعم';

  @override
  String get purpose =>
      'عاين التغييرات من دون الوصول إلى الملفات أو إعادة تسميتها. أدخل اسم ملف واحدًا في كل سطر غير فارغ.';

  @override
  String get currentFilenames => 'أسماء الملفات الحالية';

  @override
  String get filenamesHint => 'صورة 1.jpg\nصورة 2.jpg';

  @override
  String get findText => 'النص المطلوب';

  @override
  String get replaceWith => 'الاستبدال بـ';

  @override
  String get prefix => 'بادئة';

  @override
  String get suffix => 'لاحقة';

  @override
  String get stemOnly => 'التطبيق على أصل الاسم فقط';

  @override
  String get previewChanges => 'معاينة التغييرات';

  @override
  String get clearInput => 'مسح الإدخال';

  @override
  String get previewResults => 'نتائج المعاينة';

  @override
  String changedCount(int count) {
    return 'تم التغيير: $count';
  }

  @override
  String unchangedCount(int count) {
    return 'بلا تغيير: $count';
  }

  @override
  String collisionsCount(int count) {
    return 'التكرارات: $count';
  }

  @override
  String rowNumber(int row) {
    return 'السطر $row';
  }

  @override
  String duplicateRows(String rows) {
    return 'الاسم المقترح مكرر في الأسطر $rows';
  }

  @override
  String get errorNoFilenames => 'أدخل اسم ملف واحدًا على الأقل.';

  @override
  String get errorTooManyCharacters => 'يجب ألا يتجاوز الإدخال 50,000 محرف.';

  @override
  String get errorTooManyFilenames => 'أدخل 500 اسم ملف كحد أقصى.';

  @override
  String get errorNoRule => 'أضف قاعدة تغيير واحدة على الأقل.';

  @override
  String get errorForbiddenCharacter =>
      'لا يجوز أن تتضمن الأسماء والقواعد محارف تحكم أو / أو \\.';

  @override
  String get errorEmptyProposedName => 'تنتج إحدى القواعد اسم ملف فارغًا.';

  @override
  String get errorProposedNameTooLong => 'يتجاوز اسم مقترح 255 محرف Unicode.';

  @override
  String get helpTooltip => 'المساعدة والدليل';

  @override
  String get helpTitle => 'دليل معاينة تغيير أسماء الملفات';

  @override
  String get helpProblemSolvedTitle => 'المشكلة التي يعالجها';

  @override
  String get helpProblemSolvedContent =>
      'يعرض كيف ستبدو قائمة أسماء الملفات بعد البحث والاستبدال وإضافة بادئة ولاحقة، ويُبرز الأسماء المقترحة التي ستصبح متطابقة، دون فتح أي ملف أو إعادة تسميته أو الوصول إليه بأي طريقة.';

  @override
  String get helpHowToUseTitle => 'طريقة الاستخدام';

  @override
  String get helpHowToUseContent =>
      '1. اكتب الأسماء أو الصقها في أسماء الملفات الحالية، اسمًا في كل سطر. تُتجاهل الأسطر الفارغة وتُزال المسافات من الطرفين.\n2. املأ ما تحتاجه من النص المطلوب والاستبدال بـ والبادئة واللاحقة. البحث يميّز بين الأحرف الكبيرة والصغيرة؛ اتركه فارغًا لإضافة بادئة أو لاحقة فقط.\n3. عند تفعيل التطبيق على أصل الاسم فقط يبقى الامتداد بعد آخر نقطة كما هو، وعند إيقافه يتغير الاسم كاملًا.\n4. اضغط على معاينة التغييرات. يؤدي مسح الإدخال إلى تفريغ كل الحقول وإزالة المعاينة.';

  @override
  String get helpReadingResultsTitle => 'قراءة النتائج';

  @override
  String get helpReadingResultsContent =>
      'تلخّص «تم التغيير» و«بلا تغيير» و«التكرارات» القائمة كلها. ويعرض كل صف رقمه والاسم الأصلي ثم الاسم المقترح بعد السهم. تُطبَّق القواعد بهذا الترتيب: يُستبدل كل ظهور للنص المطلوب، ثم تُضاف البادئة، ثم اللاحقة. وإذا تطابقت أسماء مقترحة تمامًا، يُعلَّم كل منها برسالة «الاسم المقترح مكرر في الأسطر» مع أرقام الأسطر.';

  @override
  String get helpExampleTitle => 'مثال توضيحي';

  @override
  String get helpExampleContent =>
      'أسماء الملفات الحالية: photo 1.jpg، photo 2.jpg، photo 3.jpg\nالنص المطلوب: photo · الاستبدال بـ: trip · اللاحقة: _web · التطبيق على أصل الاسم فقط: مفعّل\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\nتم التغيير: 3 · بلا تغيير: 0 · التكرارات: 0';

  @override
  String get helpLimitsTitle => 'التحقق والقيود';

  @override
  String get helpLimitsContent =>
      'أدخل من 1 إلى 500 اسم ملف وبما لا يتجاوز 50,000 محرف، وحدّد قاعدة واحدة على الأقل: نصًا مطلوبًا يختلف عن نص الاستبدال، أو بادئة، أو لاحقة. لا يجوز أن تتضمن الأسماء والقواعد محارف تحكم أو / أو \\. ولا يجوز أن تنتج القاعدة اسمًا فارغًا أو اسمًا أطول من 255 محرف Unicode. في وضع أصل الاسم فقط، لا تُعد النقطة التي تكون أول محرف أو آخره فاصلًا للامتداد. التكرارات هي تطابقات تامة تميّز حالة الأحرف، ولا يتحقق التطبيق من قواعد أسماء الملفات في أي نظام تشغيل. بعد أي خطأ تبقى آخر معاينة صالحة على الشاشة.';

  @override
  String get helpDataAndPrivacyTitle => 'البيانات المحلية والإعلانات';

  @override
  String get helpDataAndPrivacyContent =>
      'تُحفظ أحدث أسماء الملفات والقواعد والمعاينة على هذا الجهاز فقط وتُستعاد عند فتح التطبيق في المرة التالية، ويؤدي «مسح الإدخال» إلى حذفها. لا يقرأ التطبيق الملفات ولا يعيد تسميتها ولا يحفظها، ولا يقرأ الحافظة من تلقاء نفسه، ولا يحتاج إلى إذن تخزين أو حساب، ولا يُرسل التطبيق نفسه أي شيء إلى خادم. لا تخرج المعاينة من التطبيق إلا عندما تنقر على «نسخ النتيجة» فيُوضع نصها في الحافظة، أو على «مشاركة النتيجة» فيُسلَّم نصها، بما فيه أسماء الملفات، إلى التطبيق الذي تختاره من قائمة المشاركة في النظام، ثم يتحكم ذلك التطبيق في وجهة النص.تُحفظ اللغة والمظهر اللذان تختارهما على هذا الجهاز أيضًا. الشريط الإعلاني القياسي من AdMob أسفل الشاشة هو الجزء الوحيد من التطبيق الذي يستخدم الشبكة.';

  @override
  String get adPrivacyOptions => 'خيارات خصوصية الإعلانات';

  @override
  String get adPrivacyError =>
      'خيارات الخصوصية غير متاحة. يُرجى المحاولة لاحقًا.';

  @override
  String get copyResultTooltip => 'نسخ النتيجة';

  @override
  String get shareResultTooltip => 'مشاركة النتيجة';

  @override
  String get resultCopied => 'تم نسخ النتيجة';

  @override
  String get tryExample => 'تجربة المثال';
}
