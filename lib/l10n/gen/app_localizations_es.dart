// dart format off
// coverage:ignore-file

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get counterAppBarTitle => 'Contador';

  @override
  String get companyName => 'Savinda Graphic Systems';

  @override
  String get welcomeMessage => 'Welcome to Savinda compliance app';

  @override
  String get employeeNumberLabel => 'Employee Number';

  @override
  String get warning => 'Warning';

  @override
  String get employeeNumberRequired => 'Employee number is required';

  @override
  String get login => 'Login';

  @override
  String get loginFailed => 'Login Failed';

  @override
  String get failed => 'Failed';

  @override
  String get or => 'OR';

  @override
  String get authenticationFailed => 'Authentication Failed';

  @override
  String get biometricFail => 'Failed to authenticate with biometrics';

  @override
  String get confirm => 'Confirm';

  @override
  String get orderingTimesTitle => 'ඇණවුම් භාරගන්නා වේලාවන්';

  @override
  String get breakfast => 'උදෑසන ආහාරය:';

  @override
  String get lunch => 'දිවා ආහාරය:';

  @override
  String get dinner => 'රාත්‍රී ආහාරය:';

  @override
  String get breakfastTime => 'ප.ව 1.00 - පෙ.ව 6.00';

  @override
  String get lunchTime => 'ප.ව 7.30 - පෙ.ව 9.30';

  @override
  String get dinnerTimeWeekday => 'පෙ.ව 6.00 - ප.ව 7.00';

  @override
  String get dinnerTimeSunday => 'ප.ව 12.00 - ප.ව 3.00';

  @override
  String get checklistTitle => 'Hygiene & Safety Checklist';

  @override
  String get complianceCheck => 'Compliance Check';

  @override
  String get lblInfectedLesions => 'No Infected Lesions or Wounds';

  @override
  String get lblDiarrheaVomiting => 'No Diarrhea, Vomiting, or Fever';

  @override
  String get lblNailsArms => 'Nails & Arms Cleanliness';

  @override
  String get lblNoJewelry => 'Not Wearing Jewelry';

  @override
  String get lblDressCode => 'Dress & Uniform';

  @override
  String get lblTshirt => 'Clean T-Shirt';

  @override
  String get lblShoes => 'Clean Shoes';

  @override
  String get lblHairNet => 'Hair Net Worn';

  @override
  String get btnSubmit => 'Submit Inspection';

  @override
  String get employeeName => 'Employee Name';

  @override
  String get employeeId => 'Employee ID';
}
