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
}
