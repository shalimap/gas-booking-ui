// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'حجز الغاز';

  @override
  String get loginTitle => 'مرحباً بك';

  @override
  String get loginSubtitle => 'أدخل رقم هاتفك للمتابعة';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get continueText => 'متابعة';

  @override
  String get continueAsGuest => 'المتابعة كضيف';

  @override
  String get otpTitle => 'تحقق من الهاتف';

  @override
  String get otpSubtitle => 'أدخل الرمز المكون من 4 أرقام المرسل إلى';

  @override
  String get resendCode => 'إعادة إرسال الرمز';

  @override
  String get didntReceiveCode => 'لم تتلق الرمز؟';

  @override
  String get verify => 'تحقق';
}
