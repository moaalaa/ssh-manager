// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'مدير SSH';

  @override
  String get navServers => 'الخوادم';

  @override
  String get navSessions => 'الجلسات';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get toggleThemeTooltip => 'التبديل بين المظهر الفاتح والداكن';

  @override
  String get serversEmptyTitle => 'لا توجد خوادم مضافة بعد';

  @override
  String get serversEmptyDescription =>
      'ستظهر خوادم SSH المباشرة ومشاريعك والطرفيات هنا في المراحل القادمة.';

  @override
  String get serversFlowCaption => 'الخوادم ← المشاريع ← طرفية المشروع';

  @override
  String get sessionsEmptyTitle => 'لا توجد جلسات SSH نشطة';

  @override
  String get sessionsEmptyDescription =>
      'ستُتابع هنا جلسات الطرفية المفتوحة عبر الخوادم والمشاريع.';

  @override
  String activeSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جلسة نشطة',
      many: '$count جلسة نشطة',
      few: '$count جلسات نشطة',
      two: 'جلستان نشطتان',
      one: 'جلسة نشطة واحدة',
      zero: 'لا توجد جلسات نشطة',
    );
    return '$_temp0';
  }

  @override
  String get settingsLanguageTitle => 'لغة التطبيق';

  @override
  String get settingsLanguageSubtitle =>
      'اختر لغة التطبيق بشكل مستقل عن لغة الجهاز.';

  @override
  String get languageSystem => 'النظام';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get settingsAppThemeTitle => 'مظهر التطبيق';

  @override
  String get settingsAppThemeSubtitle =>
      'تُطبّق التغييرات فورًا وتُحفظ على هذا الجهاز.';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get settingsTerminalThemeTitle => 'مظهر الطرفية';

  @override
  String get settingsTerminalThemeSubtitle =>
      'مستقل عن مظهر التطبيق. يبقى محتوى الطرفية دائمًا من اليسار إلى اليمين (LTR).';

  @override
  String get terminalThemeDark => 'داكن';

  @override
  String get terminalThemeLight => 'فاتح';

  @override
  String get terminalThemeDracula => 'Dracula';

  @override
  String get terminalThemeNord => 'Nord';

  @override
  String get terminalThemeOneDark => 'One Dark';

  @override
  String get terminalPreviewLabel => 'معاينة LTR';

  @override
  String get routeErrorTitle => 'الصفحة غير موجودة';

  @override
  String get routeErrorDescription => 'تعذر فتح المسار المطلوب.';

  @override
  String get backToServers => 'العودة إلى الخوادم';

  @override
  String get appLockSetupTitle => 'إعداد قفل التطبيق';

  @override
  String get appLockSetupHeading => 'احمِ تطبيق SSH Manager';

  @override
  String get appLockSetupSubtitle =>
      'أنشئ رمز PIN احتياطيًا من 4 إلى 8 أرقام قبل استخدام التطبيق. لقطات الشاشة محظورة في هذه الشاشة.';

  @override
  String get appLockUnlockTitle => 'التطبيق مقفل';

  @override
  String get appLockUnlockHeading => 'افتح قفل SSH Manager';

  @override
  String get appLockUnlockSubtitle =>
      'تحقق من هويتك للوصول إلى الخوادم وإعدادات الطرفية.';

  @override
  String get appLockPinLabel => 'رمز PIN';

  @override
  String get appLockPinHint => 'من 4 إلى 8 أرقام';

  @override
  String get appLockConfirmPinLabel => 'تأكيد رمز PIN';

  @override
  String get secretRevealTooltip => 'إظهار القيمة مؤقتًا';

  @override
  String get secretHideTooltip => 'إخفاء القيمة';

  @override
  String get appLockBiometricsToggleTitle => 'تفعيل الفتح بالبصمة';

  @override
  String get appLockBiometricsToggleSubtitle =>
      'استخدم البصمة أو الوجه إلى جانب رمز PIN.';

  @override
  String get appLockTimeoutTitle => 'القفل التلقائي بعد عدم النشاط';

  @override
  String get lockTimeoutImmediately => 'فورًا';

  @override
  String get lockTimeout30Seconds => '30 ثانية';

  @override
  String get lockTimeout1Minute => 'دقيقة واحدة';

  @override
  String get lockTimeout5Minutes => '5 دقائق';

  @override
  String get lockTimeout15Minutes => '15 دقيقة';

  @override
  String get appLockSetupSubmit => 'تفعيل قفل التطبيق';

  @override
  String get appLockUnlockAction => 'فتح القفل';

  @override
  String get appLockBiometricAction => 'استخدام البصمة';

  @override
  String get appLockBiometricReason => 'تحقق من هويتك لفتح SSH Manager';

  @override
  String get appLockNowAction => 'قفل الآن';

  @override
  String get appLockErrorInvalidPin => 'يجب أن يتكون رمز PIN من 4 إلى 8 أرقام.';

  @override
  String get appLockErrorPinMismatch => 'رمزا PIN غير متطابقين.';

  @override
  String get appLockErrorIncorrectPin => 'رمز PIN غير صحيح. حاول مرة أخرى.';

  @override
  String appLockErrorLockedOut(int seconds) {
    return 'محاولات فاشلة كثيرة. حاول مرة أخرى بعد $seconds ثانية.';
  }

  @override
  String get appLockErrorBiometricFailed =>
      'فشلت المصادقة بالبصمة. استخدم رمز PIN بدلًا من ذلك.';

  @override
  String get appLockErrorBiometricUnavailable =>
      'المصادقة الحيوية غير متاحة على هذا الجهاز. استخدم رمز PIN.';

  @override
  String get settingsAppLockTitle => 'قفل التطبيق';

  @override
  String get settingsAppLockSubtitle =>
      'تحكم في مهلة القفل التلقائي والمصادقة الحيوية.';

  @override
  String get actionCancel => 'إلغاء';

  @override
  String get actionSave => 'حفظ';

  @override
  String get actionDelete => 'حذف';

  @override
  String get actionEdit => 'تعديل';

  @override
  String get actionAdd => 'إضافة';

  @override
  String get actionClose => 'إغلاق';

  @override
  String get actionRetry => 'إعادة المحاولة';

  @override
  String get actionClearFilters => 'مسح التصفية';

  @override
  String get settingsKeysTitle => 'مكتبة مفاتيح SSH';

  @override
  String get settingsKeysSubtitle =>
      'استيراد المفاتيح الخاصة واستبدالها وعرض استخدامها وحذفها بأمان.';

  @override
  String get settingsKeysAction => 'إدارة المفاتيح';

  @override
  String get serversAddAction => 'إضافة خادم';

  @override
  String get serversImportConfigAction => 'استيراد إعدادات';

  @override
  String get serversManageGroupsTagsAction => 'المجموعات والوسوم';

  @override
  String get serversSearchHint => 'ابحث بالاسم أو المضيف أو المستخدم أو الوسم';

  @override
  String get serversEmptyTitleV2 => 'لا توجد خوادم بعد';

  @override
  String get serversEmptyDescriptionV2 =>
      'أضف خادم SSH مباشر أو استورد ملف إعدادات OpenSSH للبدء.';

  @override
  String get serversFilteredEmptyTitle => 'لا توجد خوادم مطابقة';

  @override
  String get serversFilteredEmptyDescription =>
      'عدّل البحث أو امسح عوامل تصفية المجموعات والوسوم.';

  @override
  String get serverStatusDisconnected => 'غير متصل';

  @override
  String get serverStatusConnecting => 'جارٍ الاتصال';

  @override
  String get serverStatusConnected => 'متصل';

  @override
  String get serverStatusReconnecting => 'إعادة الاتصال';

  @override
  String get serverStatusFailed => 'فشل';

  @override
  String projectCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مشروع',
      many: '$count مشروعًا',
      few: '$count مشاريع',
      two: 'مشروعان',
      one: 'مشروع واحد',
      zero: 'لا توجد مشاريع',
    );
    return '$_temp0';
  }

  @override
  String get serverFormAddTitle => 'إضافة خادم';

  @override
  String get serverFormEditTitle => 'تعديل خادم';

  @override
  String get serverFieldNameLabel => 'اسم الخادم';

  @override
  String get serverFieldHostLabel => 'المضيف أو عنوان IP';

  @override
  String get serverFieldPortLabel => 'المنفذ';

  @override
  String get serverFieldUsernameLabel => 'اسم المستخدم';

  @override
  String get serverFieldAuthMethodLabel => 'طريقة المصادقة';

  @override
  String get authMethodPassword => 'كلمة المرور';

  @override
  String get authMethodPrivateKey => 'مفتاح خاص';

  @override
  String get serverFieldPasswordLabel => 'كلمة مرور SSH';

  @override
  String get serverFieldPasswordSavedHint =>
      'توجد كلمة مرور محفوظة. اترك الحقل فارغًا للإبقاء عليها.';

  @override
  String get serverFieldKeyLabel => 'مفتاح SSH الخاص';

  @override
  String get serverFieldKeyNoneOption => 'اختر مفتاحًا من المكتبة';

  @override
  String get serverFieldNoKeysHint => 'لم يتم استيراد أي مفاتيح SSH بعد.';

  @override
  String get serverFieldGroupLabel => 'المجموعة (اختياري)';

  @override
  String get serverFieldNoGroupOption => 'بدون مجموعة';

  @override
  String get serverFieldTagsLabel => 'الوسوم';

  @override
  String get serverFieldNoTagsHint => 'لم يتم إنشاء وسوم بعد.';

  @override
  String get serverTestConnectionAction => 'اختبار الاتصال';

  @override
  String get serverTestingConnection => 'جارٍ اختبار اتصال SSH المباشر...';

  @override
  String get serverTestSucceeded => 'نجح الاتصال والمصادقة.';

  @override
  String get serverTestFailedPrefix => 'فشل اختبار الاتصال';

  @override
  String get serverTestFailedAuth => 'رفض الخادم بيانات المصادقة.';

  @override
  String get serverTestFailedPassphrase =>
      'مطلوب عبارة مرور لفك تشفير المفتاح المحدد.';

  @override
  String get serverTestFailedInvalidKey => 'تعذرت قراءة المفتاح الخاص المحدد.';

  @override
  String get serverTestFailedRefused => 'رفض الخادم الاتصال.';

  @override
  String get serverTestFailedUnreachable =>
      'تعذر الوصول إلى المضيف من هذا الجهاز.';

  @override
  String get serverTestFailedTimeout => 'انتهت مهلة الاتصال.';

  @override
  String get serverTestFailedProtocol => 'حدث خطأ في بروتوكول SSH.';

  @override
  String get serverTestFailedUntrusted =>
      'تم إلغاء الاتصال لأن مفتاح المضيف غير موثوق.';

  @override
  String get serverTestFailedChanged =>
      'تم حظر الاتصال لأن بصمة المضيف قد تغيرت.';

  @override
  String get serverTestFailedUnknown => 'تعذر إكمال اختبار الاتصال.';

  @override
  String get serverTestUnsavedNote =>
      'الاختبار لا يحفظ تفاصيل الخادم غير المحفوظة.';

  @override
  String get serverErrorNameRequired => 'أدخل اسم الخادم.';

  @override
  String get serverErrorNameTooLong => 'يجب ألا يزيد اسم الخادم عن 100 حرف.';

  @override
  String get serverErrorHostRequired => 'أدخل المضيف أو عنوان IP.';

  @override
  String get serverErrorHostInvalid =>
      'لا يمكن أن يحتوي المضيف على مسافات أو أحرف تحكم.';

  @override
  String get serverErrorPortInvalid => 'أدخل منفذًا بين 1 و65535.';

  @override
  String get serverErrorUsernameRequired => 'أدخل اسم المستخدم.';

  @override
  String get serverErrorUsernameInvalid =>
      'لا يمكن أن يحتوي اسم المستخدم على مسافات أو أحرف تحكم.';

  @override
  String get serverErrorPasswordRequired => 'أدخل كلمة مرور SSH.';

  @override
  String get serverErrorSshKeyRequired => 'اختر مفتاح SSH خاصًا.';

  @override
  String get serverDetailsTitle => 'تفاصيل الخادم';

  @override
  String get serverDetailsNotFound => 'الخادم غير موجود.';

  @override
  String get serverDetailsEndpointLabel => 'نقطة الاتصال';

  @override
  String get serverDetailsAuthLabel => 'المصادقة';

  @override
  String get serverDetailsGroupLabel => 'المجموعة';

  @override
  String get serverDetailsTagsLabel => 'الوسوم';

  @override
  String get serverDetailsTrustedHostTitle => 'بصمة المضيف الموثوقة';

  @override
  String get serverDetailsNoTrustedHost =>
      'لا توجد بصمة موثوقة بعد. اختبر الاتصال للتحقق من مفتاح المضيف.';

  @override
  String get serverDetailsRevokeTrustAction => 'إلغاء الثقة';

  @override
  String get serverDetailsRevokeTrustConfirmTitle =>
      'إلغاء الثقة بمفتاح المضيف؟';

  @override
  String get serverDetailsRevokeTrustConfirmBody =>
      'سيتطلب الاتصال القادم التحقق من بصمة الخادم مجددًا.';

  @override
  String get serverDetailsProjectsTitle => 'المشاريع';

  @override
  String get serverDetailsProjectsPlaceholder =>
      'لا توجد مشاريع بعد. ستُضاف إدارة المشاريع في المرحلة الرابعة.';

  @override
  String get serverDeleteConfirmTitle => 'حذف الخادم؟';

  @override
  String serverDeleteConfirmBody(String name) {
    return 'سيؤدي هذا إلى حذف \"$name\" وكلمة المرور المحفوظة له. تبقى مفاتيح SSH المشتركة محفوظة.';
  }

  @override
  String get groupsTagsSheetTitle => 'إدارة المجموعات والوسوم';

  @override
  String get groupsSectionTitle => 'مجموعات الخوادم';

  @override
  String get tagsSectionTitle => 'وسوم الخوادم';

  @override
  String get groupNameHint => 'اسم مجموعة جديدة';

  @override
  String get tagNameHint => 'اسم وسم جديد';

  @override
  String get groupDeleteConfirmNote => 'حذف المجموعة يبقي خوادمها بدون مجموعة.';

  @override
  String get hostTrustFirstTitle => 'التحقق من مفتاح مضيف SSH';

  @override
  String get hostTrustFirstBadge => 'أول اتصال';

  @override
  String get hostTrustFirstDescription =>
      'تحقق من هذه البصمة مع مسؤول الخادم قبل الوثوق بها.';

  @override
  String get hostTrustChangedTitle => 'تغيرت بصمة المضيف!';

  @override
  String get hostTrustChangedBadge => 'تم حظر الاتصال';

  @override
  String get hostTrustChangedDescription =>
      'قدّم الخادم مفتاح مضيف مختلفًا عن المفتاح الموثوق سابقًا. قد يشير ذلك إلى هجوم وسيط أو إعادة بناء الخادم.';

  @override
  String get hostTrustEndpointLabel => 'المضيف ونوع المفتاح';

  @override
  String get hostTrustFingerprintLabel => 'بصمة SHA-256';

  @override
  String get hostTrustPreviousFingerprintLabel => 'البصمة الموثوقة سابقًا';

  @override
  String get hostTrustNewFingerprintLabel => 'البصمة الجديدة المقدّمة';

  @override
  String get hostTrustAcceptAction => 'الوثوق والمتابعة';

  @override
  String get hostTrustReplaceAction => 'استبدال الثقة';

  @override
  String get sshKeysTitle => 'مكتبة مفاتيح SSH';

  @override
  String get sshKeysImportAction => 'استيراد مفتاح';

  @override
  String get sshKeysEmptyTitle => 'لا توجد مفاتيح SSH مستوردة';

  @override
  String get sshKeysEmptyDescription =>
      'استورد ملف مفتاح خاص لإنشاء نسخة داخلية آمنة دون تعديل الملف الأصلي.';

  @override
  String get sshKeysPassphraseSaved => 'عبارة المرور محفوظة';

  @override
  String get sshKeysPassphrasePrompt => 'تُطلب عند الاتصال';

  @override
  String get sshKeysPassphraseNone => 'بدون عبارة مرور';

  @override
  String get sshKeysReplaceAction => 'استبدال';

  @override
  String get sshKeysImportDialogTitle => 'استيراد مفتاح خاص';

  @override
  String get sshKeysReplaceDialogTitle => 'استبدال مفتاح خاص';

  @override
  String get sshKeysNameLabel => 'اسم المفتاح';

  @override
  String get sshKeysPassphraseLabel => 'عبارة مرور المفتاح';

  @override
  String get sshKeysSavePassphraseLabel =>
      'حفظ عبارة المرور بأمان على هذا الجهاز';

  @override
  String get sshKeysPassphrasePromptTitle => 'أدخل عبارة مرور المفتاح';

  @override
  String get sshKeysPassphrasePromptDescription =>
      'هذا المفتاح الخاص مشفر. أدخل عبارة المرور للمتابعة.';

  @override
  String get sshKeysInvalidKeyError =>
      'تعذر استيراد المفتاح. تأكد أنه مفتاح OpenSSH أو RSA أو ECDSA صالح.';

  @override
  String get sshKeysDeleteConfirmTitle => 'حذف مفتاح SSH؟';

  @override
  String sshKeysDeleteUnusedBody(String name) {
    return 'هل تريد حذف \"$name\" ونسخته المشفرة نهائيًا؟';
  }

  @override
  String sshKeysDeleteInUseBody(String name) {
    return 'المفتاح \"$name\" مستخدم حاليًا بواسطة:';
  }

  @override
  String get sshKeysUsageServerLabel => 'خادم';

  @override
  String get sshKeysUsageProjectLabel => 'مشروع';

  @override
  String get sshConfigImportTitle => 'استيراد إعدادات SSH';

  @override
  String get sshConfigPickFileAction => 'اختيار ملف';

  @override
  String get sshConfigEmptyTitle => 'اختر ملف إعدادات OpenSSH';

  @override
  String get sshConfigEmptyDescription =>
      'الحقول المدعومة: Host وHostName وPort وUser وIdentityFile. يتم الإبلاغ صراحةً عن التوجيهات غير المدعومة مثل ProxyJump.';

  @override
  String get sshConfigNoEntries =>
      'لم يتم العثور على إدخالات مضيف قابلة للاستيراد في هذا الملف.';

  @override
  String get sshConfigWarningsTitle => 'تحذيرات الاستيراد';

  @override
  String get sshConfigProxyJumpWarning =>
      'توجيه ProxyJump غير مدعوم. يتطلب SSH Manager اتصالًا مباشرًا بين الجهاز والخادم.';

  @override
  String get sshConfigIncludeWarning =>
      'لا يتم توسيع توجيهات Include تلقائيًا على Android.';

  @override
  String sshConfigWildcardWarning(String detail) {
    return 'تم تخطي إدخال Host عام: $detail';
  }

  @override
  String sshConfigInvalidPortWarning(String detail) {
    return 'تم تجاهل قيمة منفذ غير صالحة: $detail';
  }

  @override
  String sshConfigUnsupportedDirectiveWarning(String directive) {
    return 'تم تجاهل توجيه غير مدعوم: $directive';
  }

  @override
  String get sshConfigIdentityHintLabel => 'IdentityFile';

  @override
  String get sshConfigImportKeyFileAction => 'استيراد ملف المفتاح';

  @override
  String get sshConfigKeyLinkedLabel => 'تم ربط المفتاح';

  @override
  String sshConfigSaveSelectedAction(int count) {
    return 'حفظ المحدد ($count)';
  }

  @override
  String sshConfigSavedMessage(int count) {
    return 'تم حفظ $count خادم/خوادم.';
  }

  @override
  String get sshConfigValidationError =>
      'راجع الإدخالات المحددة: الاسم والمضيف ومنفذ صالح واسم المستخدم ومفتاح SSH مطلوبة.';

  @override
  String get settingsTemplatesTitle => 'قوالب المشاريع';

  @override
  String get settingsTemplatesSubtitle =>
      'تصفّح القوالب المدمجة وأدر قوالب الاختصارات المخصصة.';

  @override
  String get settingsTemplatesAction => 'إدارة القوالب';

  @override
  String get serverOpenProjectsAction => 'فتح المشاريع';

  @override
  String get serverDetailsActionTooltip => 'تفاصيل الخادم';

  @override
  String get projectsAddAction => 'إضافة مشروع';

  @override
  String get projectsSearchHint => 'ابحث باسم المشروع أو المسار أو النوع';

  @override
  String get projectsEmptyTitle => 'لا توجد مشاريع على هذا الخادم';

  @override
  String get projectsEmptyDescription =>
      'أنشئ مشروعًا لحفظ المسار البعيد واختصارات القالب والملاحظات وسلوك الاتصال.';

  @override
  String get projectsFilteredEmptyTitle => 'لا توجد مشاريع مطابقة';

  @override
  String get projectsFilteredEmptyDescription => 'عدّل البحث أو امسح النص.';

  @override
  String get projectTypeLaravel => 'Laravel';

  @override
  String get projectTypeNode => 'Node.js';

  @override
  String get projectTypeFlutter => 'Flutter';

  @override
  String get projectTypeCustom => 'مخصص';

  @override
  String get connectionBehaviorManual => 'يدوي';

  @override
  String get connectionBehaviorAutoConnect => 'اتصال تلقائي';

  @override
  String get projectFormAddTitle => 'إضافة مشروع';

  @override
  String get projectFormEditTitle => 'تعديل مشروع';

  @override
  String get projectFieldTemplateLabel => 'البدء من قالب (اختياري)';

  @override
  String get projectFieldTemplateNone => 'اختر قالبًا لتطبيق الاختصارات';

  @override
  String get projectFieldNameLabel => 'اسم المشروع';

  @override
  String get projectFieldRemotePathLabel => 'المسار البعيد';

  @override
  String get projectFieldTypeLabel => 'نوع المشروع';

  @override
  String get projectFieldKeyLabel => 'مرجع مفتاح SSH (اختياري)';

  @override
  String get projectFieldKeyNone => 'استخدام مصادقة الخادم';

  @override
  String get projectFieldConnectionBehaviorLabel => 'سلوك الاتصال';

  @override
  String get projectFieldNotifyLabel => 'إشعارات الأوامر في الخلفية';

  @override
  String get projectFieldNotifySubtitle =>
      'إرسال إشعار عند انتهاء الأمر أثناء وجود التطبيق في الخلفية.';

  @override
  String get projectErrorNameRequired => 'أدخل اسم المشروع.';

  @override
  String get projectErrorNameTooLong => 'يجب ألا يزيد اسم المشروع عن 100 حرف.';

  @override
  String get projectErrorRemotePathRequired => 'أدخل مسار المشروع البعيد.';

  @override
  String get projectErrorRemotePathInvalid =>
      'يجب أن يكون المسار سطرًا واحدًا بدون أحرف فارغة.';

  @override
  String get projectErrorShortcutsInvalid =>
      'كل مجموعة اختصارات تحتاج اسمًا، وكل اختصار يحتاج اسمًا وأمرًا من سطر واحد.';

  @override
  String get shortcutsEditorTitle => 'مجموعات الاختصارات والأوامر';

  @override
  String get shortcutsEditorHint =>
      'اختيار أي اختصار يُدرجه في حقل الأوامر للمراجعة فقط ولا ينفّذه تلقائيًا.';

  @override
  String get shortcutAddGroupAction => 'إضافة مجموعة';

  @override
  String get shortcutAddItemAction => 'إضافة اختصار';

  @override
  String get shortcutGroupNameLabel => 'اسم المجموعة';

  @override
  String get shortcutNameLabel => 'اسم الاختصار';

  @override
  String get shortcutCommandLabel => 'أمر واحد';

  @override
  String get shortcutFavoriteTooltip => 'تبديل المفضلة';

  @override
  String get shortcutMoveUpTooltip => 'تحريك لأعلى';

  @override
  String get shortcutMoveDownTooltip => 'تحريك لأسفل';

  @override
  String get projectDetailsTitle => 'تفاصيل المشروع';

  @override
  String get projectDetailsNotFound => 'المشروع غير موجود.';

  @override
  String get projectDetailsTerminalTitle => 'الطرفية التفاعلية';

  @override
  String get projectDetailsTerminalPlaceholder =>
      'ستتوفر طرفية SSH PTY التفاعلية والتبويبات في المرحلتين الخامسة والسادسة.';

  @override
  String get projectDetailsNotesTitle => 'ملاحظات المشروع';

  @override
  String get projectDetailsNotesHint =>
      'ملاحظات نصية تُحفظ بشكل منفصل عن مخرجات الطرفية والسجل.';

  @override
  String get projectDetailsSaveNotesAction => 'حفظ الملاحظات';

  @override
  String get projectDetailsNotesSaved => 'تم حفظ ملاحظات المشروع.';

  @override
  String get projectDetailsDuplicateAction => 'تكرار المشروع';

  @override
  String get projectDetailsSaveTemplateAction => 'حفظ كقالب';

  @override
  String get projectDeleteConfirmTitle => 'حذف المشروع؟';

  @override
  String projectDeleteConfirmBody(String name) {
    return 'سيؤدي هذا إلى حذف \"$name\" وملاحظاته واختصاراته. لن يتم حذف الخادم التابع له.';
  }

  @override
  String get projectDuplicateDialogTitle => 'تكرار المشروع';

  @override
  String get projectDuplicateDialogNote =>
      'يتم نسخ الإعدادات والاختصارات ومرجع مفتاح SSH الصالح فقط، دون الجلسات أو سجل الأوامر.';

  @override
  String get projectDuplicateDestinationServerLabel => 'الخادم الهدف';

  @override
  String get projectDuplicateAction => 'تكرار';

  @override
  String get projectDuplicateSuccess => 'تم تكرار المشروع.';

  @override
  String get templatesTitle => 'قوالب المشاريع';

  @override
  String get templatesBuiltInSection => 'القوالب المدمجة';

  @override
  String get templatesCustomSection => 'القوالب المخصصة';

  @override
  String get templatesCustomEmpty =>
      'لا توجد قوالب مخصصة بعد. أنشئ قالبًا أو احفظه من مشروع حالي.';

  @override
  String get templatesBuiltInBadge => 'مدمج';

  @override
  String get templatesCustomBadge => 'مخصص';

  @override
  String get templatesAddAction => 'قالب جديد';

  @override
  String get templateFormAddTitle => 'قالب جديد';

  @override
  String get templateFormEditTitle => 'تعديل قالب';

  @override
  String get templateFieldNameLabel => 'اسم القالب';

  @override
  String get templateFieldDescriptionLabel => 'الوصف (اختياري)';

  @override
  String get templateNoSecretsNote =>
      'تحتوي القوالب على مجموعات الاختصارات والأوامر فقط — ولا تتضمن أي بيانات اعتماد أو أسرار.';

  @override
  String get templateDeleteConfirmTitle => 'حذف القالب؟';

  @override
  String templateDeleteConfirmBody(String name) {
    return 'هل تريد حذف القالب المخصص \"$name\" نهائيًا؟';
  }

  @override
  String get templateSavedMessage => 'تم حفظ القالب.';

  @override
  String get terminalTitle => 'الطرفية';

  @override
  String get terminalOpenAction => 'فتح الطرفية';

  @override
  String get terminalConnectAction => 'اتصال';

  @override
  String get terminalReconnectAction => 'إعادة الاتصال';

  @override
  String get terminalDisconnectAction => 'قطع الاتصال';

  @override
  String get terminalStatusRunning => 'قيد التنفيذ';

  @override
  String get terminalStatusSucceeded => 'مكتمل';

  @override
  String get terminalStatusTimedOut => 'انتهت المهلة';

  @override
  String get terminalStatusConnectionLost => 'انقطع الاتصال';

  @override
  String get terminalInterruptedRunningCommand =>
      'انقطع الاتصال أثناء تنفيذ أمر. انتهت جلسة الصدفة السابقة ولم تتم استعادة عمليتها. أعد الاتصال لبدء جلسة جديدة.';

  @override
  String get terminalConnectionLostMessage =>
      'انقطع اتصال SSH. أعد الاتصال لبدء جلسة جديدة.';

  @override
  String get terminalCommandInputHint => 'أدخل الأمر (Shift+Enter لسطر جديد)';

  @override
  String get terminalSendCommandTooltip => 'تنفيذ الأمر';

  @override
  String get terminalFontDecreaseTooltip => 'تصغير خط الطرفية';

  @override
  String get terminalFontIncreaseTooltip => 'تكبير خط الطرفية';

  @override
  String get terminalNewTabAction => 'تبويب جديد';

  @override
  String get terminalNewTabDialogTitle => 'تبويب طرفية جديد';

  @override
  String get terminalNewTabPathLastUsed => 'آخر مسار مستخدم';

  @override
  String get terminalNewTabPathProject => 'مسار المشروع';

  @override
  String get terminalTabRenameAction => 'إعادة تسمية';

  @override
  String get terminalTabMoveLeftAction => 'تحريك لليسار';

  @override
  String get terminalTabMoveRightAction => 'تحريك لليمين';

  @override
  String get terminalTabCloseAction => 'إغلاق التبويب';

  @override
  String get terminalTabRenameTitle => 'إعادة تسمية تبويب الطرفية';

  @override
  String get terminalTabNameLabel => 'اسم التبويب';

  @override
  String get terminalCloseRunningTitle => 'إغلاق التبويب أثناء التنفيذ؟';

  @override
  String terminalCloseRunningBody(String name) {
    return 'يبدو أن هناك أمرًا قيد التنفيذ في \"$name\". إغلاق التبويب سينهي جلسة SSH الخاصة به.';
  }

  @override
  String get sessionLimitReachedTitle => 'تم الوصول إلى حد الجلسات';

  @override
  String sessionLimitReachedBody(int active, int max) {
    return 'لديك حاليًا $active من أصل $max جلسات SSH نشطة. لا يتم قطع أي جلسة تلقائيًا. أغلق جلسة أولًا لفتح جلسة جديدة.';
  }

  @override
  String get sessionLimitOpenSessionsAction => 'فتح الجلسات';

  @override
  String get settingsSessionLimitTitle => 'حد الجلسات النشطة';

  @override
  String get settingsSessionLimitSubtitle =>
      'الحد الأقصى لجلسات SSH المتزامنة (1–15). لن يتم قطع الجلسات الحالية تلقائيًا أبدًا.';

  @override
  String get backgroundLimitationNote =>
      'تستخدم الجلسات النشطة خدمة أمامية في Android، لكن النظام أو موفر البطارية قد ينهي العمليات في الخلفية.';

  @override
  String get exitWarningTitle => 'جلسات SSH نشطة';

  @override
  String exitWarningBody(int count) {
    return 'إغلاق التطبيق قد ينهي $count جلسة/جلسات SSH نشطة وأي أوامر قيد التنفيذ.';
  }

  @override
  String get exitWarningStayAction => 'البقاء في التطبيق';

  @override
  String get exitWarningConfirmAction => 'إغلاق والخروج';

  @override
  String get settingsGlobalShortcutsTitle => 'الاختصارات العامة';

  @override
  String get settingsGlobalShortcutsSubtitle =>
      'أوامر مفردة قابلة لإعادة الاستخدام عبر جميع المشاريع.';

  @override
  String get settingsGlobalShortcutsAction => 'إدارة الاختصارات';

  @override
  String get settingsHapticsTitle => 'الاستجابة اللمسية';

  @override
  String get settingsHapticsSubtitle =>
      'اهتزاز خفيف عند اختيار اختصار أو تنفيذ أمر أو تبديل التبويبات أو الاتصال.';

  @override
  String get settingsHapticsToggleLabel => 'تفعيل الاستجابة اللمسية';

  @override
  String get settingsRiskLevelTitle => 'الحماية من الأوامر الخطرة';

  @override
  String get settingsRiskLevelSubtitle =>
      'تحذير قبل تنفيذ الأوامر الخطرة. لا يتم حظر أي أمر بصمت.';

  @override
  String get riskLevelOff => 'إيقاف';

  @override
  String get riskLevelHighOnly => 'العالية فقط';

  @override
  String get riskLevelStandard => 'قياسي';

  @override
  String get riskLevelStrict => 'صارم';

  @override
  String get shortcutsTitle => 'الاختصارات';

  @override
  String get globalShortcutsTitle => 'الاختصارات العامة';

  @override
  String get shortcutsManageGlobalAction => 'إدارة العامة';

  @override
  String get shortcutsAddGroupAction => 'مجموعة جديدة';

  @override
  String get shortcutsAddShortcutAction => 'إضافة اختصار';

  @override
  String get shortcutsGroupNameLabel => 'اسم المجموعة';

  @override
  String get shortcutsNameLabel => 'اسم الاختصار';

  @override
  String get shortcutsCommandLabel => 'أمر واحد';

  @override
  String shortcutsCommandHint(Object project_path) {
    return 'مثال: cd $project_path && ls -la';
  }

  @override
  String get shortcutsEmptyTitle => 'لا توجد اختصارات بعد';

  @override
  String get shortcutsEmptyDescription =>
      'أنشئ مجموعة لحفظ أوامر مفردة متكررة. الاختصارات تُدرج النص فقط ولا تُنفّذ تلقائيًا.';

  @override
  String get shortcutsFavoritesSection => 'المفضلة';

  @override
  String get shortcutsProjectSection => 'اختصارات المشروع';

  @override
  String get shortcutsGlobalSection => 'الاختصارات العامة';

  @override
  String get shortcutsErrorCommandEmpty => 'أدخل أمرًا.';

  @override
  String get shortcutsErrorCommandMultiline =>
      'يجب أن يكون كل اختصار أمرًا واحدًا بدون أسطر متعددة.';

  @override
  String get shortcutsErrorGroupRequired => 'أدخل اسم المجموعة.';

  @override
  String get shortcutsErrorNameRequired => 'أدخل اسم الاختصار.';

  @override
  String get shortcutsDeleteGroupTitle => 'حذف مجموعة الاختصارات؟';

  @override
  String shortcutsDeleteGroupBody(String name) {
    return 'إزالة \"$name\" وجميع الاختصارات بداخلها؟';
  }

  @override
  String get shortcutsDeleteShortcutTitle => 'حذف الاختصار؟';

  @override
  String shortcutsDeleteShortcutBody(String name) {
    return 'إزالة \"$name\" نهائيًا؟';
  }

  @override
  String get shortcutsCustomVarsTitle => 'متغيرات الاختصار';

  @override
  String get shortcutsCustomVarsDescription =>
      'أدخل القيم لإدراج الأمر للمراجعة. لن يتم تنفيذه تلقائيًا.';

  @override
  String get shortcutsCustomVarRequired => 'أدخل قيمة بدون أسطر جديدة.';

  @override
  String get shortcutsInsertAction => 'إدراج';

  @override
  String get terminalShortcutsTooltip => 'الاختصارات';

  @override
  String get terminalHistoryTooltip => 'سجل الأوامر';

  @override
  String get terminalSearchTooltip => 'البحث في المخرجات';

  @override
  String get terminalSearchHint => 'ابحث في مخرجات التبويب الحالي...';

  @override
  String get terminalSearchPrevTooltip => 'النتيجة السابقة';

  @override
  String get terminalSearchNextTooltip => 'النتيجة التالية';

  @override
  String get terminalCopyTooltip => 'نسخ';

  @override
  String get terminalPasteTooltip => 'لصق';

  @override
  String get terminalCopiedMessage => 'تم النسخ إلى الحافظة.';

  @override
  String get terminalHistoryTitle => 'سجل أوامر المشروع';

  @override
  String get terminalHistoryEmpty => 'لم يتم تسجيل أي أوامر لهذا المشروع بعد.';

  @override
  String get terminalHistoryClearAction => 'مسح السجل';

  @override
  String get terminalHistoryClearTitle => 'مسح سجل الأوامر؟';

  @override
  String get terminalHistoryClearBody =>
      'حذف كل سجل الأوامر المحفوظ لهذا المشروع؟';

  @override
  String get terminalHistoryInsertHint =>
      'اضغط على أي أمر لإدراجه للمراجعة. لا يتم تنفيذه تلقائيًا.';

  @override
  String get commandRiskTitle => 'تأكيد أمر خطر';

  @override
  String get commandRiskHighTitle => 'تحذير: أمر عالي الخطورة';

  @override
  String get commandRiskServerLabel => 'الخادم';

  @override
  String get commandRiskProjectLabel => 'المشروع';

  @override
  String get commandRiskPatternLabel => 'النمط المطابق';

  @override
  String get commandRiskAckLabel =>
      'أدرك خطورة تنفيذ هذا الأمر على الخادم والمشروع.';

  @override
  String get commandRiskRunAction => 'تنفيذ الأمر';

  @override
  String get terminalGlobalBadge => 'عام';
}
