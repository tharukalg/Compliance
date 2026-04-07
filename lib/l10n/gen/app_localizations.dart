// dart format off
// coverage:ignore-file
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_si.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('si')
  ];

  /// Text shown in the AppBar of the Counter Page
  ///
  /// In en, this message translates to:
  /// **'Counter'**
  String get counterAppBarTitle;

  /// No description provided for @companyName.
  ///
  /// In en, this message translates to:
  /// **'Savinda Graphic Systems'**
  String get companyName;

  /// No description provided for @welcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Savinda compliance app'**
  String get welcomeMessage;

  /// No description provided for @employeeNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Employee Number'**
  String get employeeNumberLabel;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @employeeNumberRequired.
  ///
  /// In en, this message translates to:
  /// **'Employee number is required'**
  String get employeeNumberRequired;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login Failed'**
  String get loginFailed;

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get failed;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get or;

  /// No description provided for @authenticationFailed.
  ///
  /// In en, this message translates to:
  /// **'Authentication Failed'**
  String get authenticationFailed;

  /// No description provided for @biometricFail.
  ///
  /// In en, this message translates to:
  /// **'Failed to authenticate with biometrics'**
  String get biometricFail;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @orderingTimesTitle.
  ///
  /// In en, this message translates to:
  /// **'ඇණවුම් භාරගන්නා වේලාවන්'**
  String get orderingTimesTitle;

  /// No description provided for @breakfast.
  ///
  /// In en, this message translates to:
  /// **'උදෑසන ආහාරය:'**
  String get breakfast;

  /// No description provided for @lunch.
  ///
  /// In en, this message translates to:
  /// **'දිවා ආහාරය:'**
  String get lunch;

  /// No description provided for @dinner.
  ///
  /// In en, this message translates to:
  /// **'රාත්‍රී ආහාරය:'**
  String get dinner;

  /// No description provided for @breakfastTime.
  ///
  /// In en, this message translates to:
  /// **'ප.ව 1.00 - පෙ.ව 6.00'**
  String get breakfastTime;

  /// No description provided for @lunchTime.
  ///
  /// In en, this message translates to:
  /// **'ප.ව 7.30 - පෙ.ව 9.30'**
  String get lunchTime;

  /// No description provided for @dinnerTimeWeekday.
  ///
  /// In en, this message translates to:
  /// **'පෙ.ව 6.00 - ප.ව 7.00'**
  String get dinnerTimeWeekday;

  /// No description provided for @dinnerTimeSunday.
  ///
  /// In en, this message translates to:
  /// **'ප.ව 12.00 - ප.ව 3.00'**
  String get dinnerTimeSunday;

  /// No description provided for @checklistTitle.
  ///
  /// In en, this message translates to:
  /// **'Hygiene & Safety Checklist'**
  String get checklistTitle;

  /// No description provided for @complianceCheck.
  ///
  /// In en, this message translates to:
  /// **'Compliance Check'**
  String get complianceCheck;

  /// No description provided for @lblInfectedLesions.
  ///
  /// In en, this message translates to:
  /// **'No Infected Lesions or Wounds'**
  String get lblInfectedLesions;

  /// No description provided for @lblDiarrheaVomiting.
  ///
  /// In en, this message translates to:
  /// **'No Diarrhea, Vomiting, or Fever'**
  String get lblDiarrheaVomiting;

  /// No description provided for @lblNailsArms.
  ///
  /// In en, this message translates to:
  /// **'Nails & Arms Cleanliness'**
  String get lblNailsArms;

  /// No description provided for @lblNoJewelry.
  ///
  /// In en, this message translates to:
  /// **'Not Wearing Jewelry'**
  String get lblNoJewelry;

  /// No description provided for @lblDressCode.
  ///
  /// In en, this message translates to:
  /// **'Dress & Uniform'**
  String get lblDressCode;

  /// No description provided for @lblTshirt.
  ///
  /// In en, this message translates to:
  /// **'Clean T-Shirt'**
  String get lblTshirt;

  /// No description provided for @lblShoes.
  ///
  /// In en, this message translates to:
  /// **'Clean Shoes'**
  String get lblShoes;

  /// No description provided for @lblHairNet.
  ///
  /// In en, this message translates to:
  /// **'Hair Net Worn'**
  String get lblHairNet;

  /// No description provided for @btnSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit Inspection'**
  String get btnSubmit;

  /// No description provided for @employeeName.
  ///
  /// In en, this message translates to:
  /// **'Employee Name'**
  String get employeeName;

  /// No description provided for @employeeId.
  ///
  /// In en, this message translates to:
  /// **'Employee ID'**
  String get employeeId;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'es', 'si'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'es': return AppLocalizationsEs();
    case 'si': return AppLocalizationsSi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
