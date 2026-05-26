// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Gas Booking';

  @override
  String get loginTitle => 'Welcome Back';

  @override
  String get loginSubtitle => 'Enter your phone number to continue';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get continueText => 'Continue';

  @override
  String get continueAsGuest => 'Continue as Guest';

  @override
  String get otpTitle => 'Verify Phone';

  @override
  String get otpSubtitle => 'Enter the 4-digit code sent to';

  @override
  String get resendCode => 'Resend Code';

  @override
  String get didntReceiveCode => 'Didn\'t receive code?';

  @override
  String get verify => 'Verify';
}
