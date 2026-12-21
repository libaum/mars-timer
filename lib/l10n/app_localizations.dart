import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('fi'),
    Locale('fr'),
    Locale('hi'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sv'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// Main screen, between '−' and '+' buttons: the pause in seconds before the starting bell rings, so the user can settle in. Lowercase, calm. Use the usual short form for seconds in your language. Max ~14 chars.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s delay'**
  String prepDelay(int seconds);

  /// Main screen, lowercase text button: add a short pause before the starting bell. Keep the leading '+ '. Max ~14 chars.
  ///
  /// In en, this message translates to:
  /// **'+ delay'**
  String get addPrepDelay;

  /// Tiny round chip (2–3 letters) next to the duration buttons, shown after the bell: 'overtime', the time the user keeps sitting after the session ended. Use a 1–3 character abbreviation that people in your language would understand, or keep 'OT'.
  ///
  /// In en, this message translates to:
  /// **'OT'**
  String get overtimeShort;

  /// Unit after the number field where the user types a duration in minutes. The usual abbreviation for minutes, lowercase. Max ~4 chars.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minutesSuffix;

  /// Lowercase word button after a finished session: throw the session away, don't record it. Max ~12 chars.
  ///
  /// In en, this message translates to:
  /// **'discard'**
  String get discard;

  /// Lowercase word button: record the meditation session in the statistics. Max ~12 chars.
  ///
  /// In en, this message translates to:
  /// **'save'**
  String get save;

  /// Lowercase word button while the timer is paused: stop and reset the timer without recording. Max ~12 chars.
  ///
  /// In en, this message translates to:
  /// **'clear'**
  String get clear;

  /// Statistics screen before the first meditation. Lowercase, quiet. Max ~28 chars.
  ///
  /// In en, this message translates to:
  /// **'no sessions yet'**
  String get statsEmptyTitle;

  /// Small gray line under 'no sessions yet'. Lowercase, an invitation, not a command. Max ~36 chars.
  ///
  /// In en, this message translates to:
  /// **'start your first meditation'**
  String get statsEmptyHint;

  /// Statistics: small gray label under a big number = on how many different days the user meditated. Lowercase. Use the plural forms your language needs. Max ~18 chars.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{day meditated} other{days meditated}}'**
  String statsDaysMeditated(int count);

  /// Statistics: small gray label under a big number = total minutes meditated. Lowercase. Use the plural forms your language needs. Max ~18 chars.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{minute} other{minutes}}'**
  String statsMinutes(int count);

  /// Tiny gray caption under the bar chart of the last 30 days. Lowercase. Max ~20 chars.
  ///
  /// In en, this message translates to:
  /// **'last 30 days'**
  String get statsLast30Days;

  /// Text of the ongoing Android notification while the pause before the starting bell runs. Max ~30 chars.
  ///
  /// In en, this message translates to:
  /// **'Preparing…'**
  String get notificationPreparing;

  /// Ongoing Android notification during the meditation: time left, {time} is like 12:30 (minutes:seconds). Max ~30 chars.
  ///
  /// In en, this message translates to:
  /// **'{time} remaining'**
  String notificationRemaining(String time);

  /// Ongoing Android notification during the pause before the starting bell, with the time left. Keep the middle dot ' · '. Max ~40 chars.
  ///
  /// In en, this message translates to:
  /// **'Preparing · {time} remaining'**
  String notificationPreparingRemaining(String time);

  /// Ongoing Android notification after the end bell. Calm, no exclamation mark. Max ~30 chars.
  ///
  /// In en, this message translates to:
  /// **'Session complete'**
  String get notificationComplete;

  /// Ongoing Android notification while the timer is paused. Max ~30 chars.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get notificationPaused;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'cs',
    'da',
    'de',
    'el',
    'en',
    'es',
    'fi',
    'fr',
    'hi',
    'hu',
    'id',
    'it',
    'ja',
    'ko',
    'nb',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sv',
    'th',
    'tr',
    'uk',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sv':
      return AppLocalizationsSv();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
