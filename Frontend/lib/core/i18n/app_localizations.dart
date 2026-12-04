import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'i18n/app_localizations.dart';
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
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appName.
  ///
  /// In fr, this message translates to:
  /// **'GonaTa'**
  String get appName;

  /// No description provided for @loginTitle.
  ///
  /// In fr, this message translates to:
  /// **'Connexion'**
  String get loginTitle;

  /// No description provided for @phoneLabel.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de téléphone'**
  String get phoneLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get passwordLabel;

  /// No description provided for @rememberMe.
  ///
  /// In fr, this message translates to:
  /// **'Se souvenir de moi'**
  String get rememberMe;

  /// No description provided for @forgotPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié'**
  String get forgotPassword;

  /// No description provided for @signIn.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get signIn;

  /// No description provided for @createAccount.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get createAccount;

  /// No description provided for @phoneInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez saisir un numéro de téléphone valide.'**
  String get phoneInvalid;

  /// No description provided for @passwordRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez saisir votre mot de passe.'**
  String get passwordRequired;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordInstructions.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez votre numéro de téléphone pour recevoir un code de vérification.'**
  String get forgotPasswordInstructions;

  /// No description provided for @sendCode.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le code'**
  String get sendCode;

  /// No description provided for @otpCodeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code de vérification'**
  String get otpCodeLabel;

  /// No description provided for @otpCodeHint.
  ///
  /// In fr, this message translates to:
  /// **'Code à 6 chiffres'**
  String get otpCodeHint;

  /// No description provided for @newPasswordLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau mot de passe'**
  String get newPasswordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In fr, this message translates to:
  /// **'Confirmation du mot de passe'**
  String get confirmPasswordLabel;

  /// No description provided for @changePassword.
  ///
  /// In fr, this message translates to:
  /// **'Changer le mot de passe'**
  String get changePassword;

  /// No description provided for @resendCode.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer le code'**
  String get resendCode;

  /// No description provided for @codeRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez saisir le code reçu.'**
  String get codeRequired;

  /// No description provided for @codeInvalidLength.
  ///
  /// In fr, this message translates to:
  /// **'Le code doit contenir 6 chiffres.'**
  String get codeInvalidLength;

  /// No description provided for @passwordMinLength.
  ///
  /// In fr, this message translates to:
  /// **'Le mot de passe doit contenir au moins 8 caractères.'**
  String get passwordMinLength;

  /// No description provided for @passwordMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Les mots de passe ne correspondent pas.'**
  String get passwordMismatch;

  /// No description provided for @resetSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Votre mot de passe a été modifié. Vous pouvez vous connecter.'**
  String get resetSuccess;

  /// No description provided for @codeSent.
  ///
  /// In fr, this message translates to:
  /// **'Un code de vérification a été envoyé.'**
  String get codeSent;

  /// No description provided for @backToLogin.
  ///
  /// In fr, this message translates to:
  /// **'Retour à la connexion'**
  String get backToLogin;

  /// No description provided for @authErrorInvalidCredentials.
  ///
  /// In fr, this message translates to:
  /// **'Identifiants incorrects.'**
  String get authErrorInvalidCredentials;

  /// No description provided for @authErrorPhoneNotVerified.
  ///
  /// In fr, this message translates to:
  /// **'Votre numéro de téléphone n\'est pas encore vérifié.'**
  String get authErrorPhoneNotVerified;

  /// No description provided for @authErrorOtpInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Le code de vérification est invalide ou expiré.'**
  String get authErrorOtpInvalid;

  /// No description provided for @authErrorRateLimited.
  ///
  /// In fr, this message translates to:
  /// **'Trop de tentatives. Veuillez patienter avant de réessayer.'**
  String get authErrorRateLimited;

  /// No description provided for @authErrorPhoneAlreadyUsed.
  ///
  /// In fr, this message translates to:
  /// **'Ce numéro de téléphone est déjà utilisé.'**
  String get authErrorPhoneAlreadyUsed;

  /// No description provided for @authErrorNetwork.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de joindre le serveur. Vérifiez votre connexion internet.'**
  String get authErrorNetwork;

  /// No description provided for @authErrorTimeout.
  ///
  /// In fr, this message translates to:
  /// **'Le serveur met trop de temps à répondre. Réessayez.'**
  String get authErrorTimeout;

  /// No description provided for @authErrorGeneric.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur est survenue. Veuillez réessayer.'**
  String get authErrorGeneric;

  /// No description provided for @authErrorInvalidPhone.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez saisir un numéro de téléphone valide.'**
  String get authErrorInvalidPhone;

  /// No description provided for @authErrorAccountDisabled.
  ///
  /// In fr, this message translates to:
  /// **'Votre compte est désactivé. Contactez le support.'**
  String get authErrorAccountDisabled;

  /// No description provided for @errorNetwork.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de joindre le serveur. Vérifiez votre connexion internet.'**
  String get errorNetwork;

  /// No description provided for @errorServiceUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Le serveur est momentanément indisponible. Réessayez dans quelques minutes.'**
  String get errorServiceUnavailable;

  /// No description provided for @errorGeneric.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur est survenue. Veuillez réessayer.'**
  String get errorGeneric;

  /// No description provided for @retry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get retry;

  /// No description provided for @navHome.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get navHome;

  /// No description provided for @navFarms.
  ///
  /// In fr, this message translates to:
  /// **'Champs'**
  String get navFarms;

  /// No description provided for @navScan.
  ///
  /// In fr, this message translates to:
  /// **'Scanner'**
  String get navScan;

  /// No description provided for @navTips.
  ///
  /// In fr, this message translates to:
  /// **'Conseils'**
  String get navTips;

  /// No description provided for @navMore.
  ///
  /// In fr, this message translates to:
  /// **'Plus'**
  String get navMore;

  /// No description provided for @navProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @homeGreeting.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour'**
  String get homeGreeting;

  /// No description provided for @homeGreetingSemantic.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour, {name}'**
  String homeGreetingSemantic(String name);

  /// No description provided for @homeNameFallback.
  ///
  /// In fr, this message translates to:
  /// **'Agriculteur'**
  String get homeNameFallback;

  /// No description provided for @homeProfileSemantic.
  ///
  /// In fr, this message translates to:
  /// **'Mon profil'**
  String get homeProfileSemantic;

  /// No description provided for @homeSyncUpToDate.
  ///
  /// In fr, this message translates to:
  /// **'À jour · {lastSync}'**
  String homeSyncUpToDate(String lastSync);

  /// No description provided for @homeSyncSyncing.
  ///
  /// In fr, this message translates to:
  /// **'Synchronisation…'**
  String get homeSyncSyncing;

  /// No description provided for @homeWeatherCondition.
  ///
  /// In fr, this message translates to:
  /// **'Pluie probable : {percent} %'**
  String homeWeatherCondition(String percent);

  /// No description provided for @homeWeatherWind.
  ///
  /// In fr, this message translates to:
  /// **'Vent {speed} km/h'**
  String homeWeatherWind(String speed);

  /// No description provided for @homeWeatherSoilGood.
  ///
  /// In fr, this message translates to:
  /// **'Sol propice'**
  String get homeWeatherSoilGood;

  /// No description provided for @homeWeatherSoilDry.
  ///
  /// In fr, this message translates to:
  /// **'Sol sec'**
  String get homeWeatherSoilDry;

  /// No description provided for @homeWeatherSoilWet.
  ///
  /// In fr, this message translates to:
  /// **'Sol humide'**
  String get homeWeatherSoilWet;

  /// No description provided for @homeDemoData.
  ///
  /// In fr, this message translates to:
  /// **'Données de démonstration'**
  String get homeDemoData;

  /// No description provided for @homeDiagnosticCardTitle.
  ///
  /// In fr, this message translates to:
  /// **'Diagnostic santé des plantes'**
  String get homeDiagnosticCardTitle;

  /// No description provided for @homeDiagnosticCardBody.
  ///
  /// In fr, this message translates to:
  /// **'Identifiez maladies et ravageurs à partir d\'une photo.'**
  String get homeDiagnosticCardBody;

  /// No description provided for @homeDiagnosticAction.
  ///
  /// In fr, this message translates to:
  /// **'Analyser une plante'**
  String get homeDiagnosticAction;

  /// No description provided for @homeDiagnosticRemaining.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Il ne vous reste aucun diagnostic ce mois-ci} =1{Il vous reste 1 diagnostic ce mois-ci} other{Il vous reste {count} diagnostics ce mois-ci}}'**
  String homeDiagnosticRemaining(int count);

  /// No description provided for @homeDiagnosticRemainingPrefix.
  ///
  /// In fr, this message translates to:
  /// **'Il vous reste'**
  String get homeDiagnosticRemainingPrefix;

  /// No description provided for @homeDiagnosticRemainingSuffix.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{diagnostic ce mois-ci} other{diagnostics ce mois-ci}}'**
  String homeDiagnosticRemainingSuffix(int count);

  /// No description provided for @homeDiagnosticUnlimited.
  ///
  /// In fr, this message translates to:
  /// **'Diagnostics illimités ce mois-ci'**
  String get homeDiagnosticUnlimited;

  /// No description provided for @homeActiveCyclesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes cultures en cours'**
  String get homeActiveCyclesTitle;

  /// No description provided for @homeActiveCyclesEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune culture en cours. Ajoutez un cycle dans une de vos parcelles.'**
  String get homeActiveCyclesEmpty;

  /// No description provided for @homeActiveCyclesSeeFarms.
  ///
  /// In fr, this message translates to:
  /// **'Voir mes champs'**
  String get homeActiveCyclesSeeFarms;

  /// No description provided for @homeCycleSownAgo.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Semé il y a 1 jour} other{Semé il y a {count} jours}}'**
  String homeCycleSownAgo(int count);

  /// No description provided for @homeCycleSownToday.
  ///
  /// In fr, this message translates to:
  /// **'Semé aujourd\'hui'**
  String get homeCycleSownToday;

  /// No description provided for @homeCycleSowingIn.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Semis prévu dans 1 jour} other{Semis prévu dans {count} jours}}'**
  String homeCycleSowingIn(int count);

  /// No description provided for @homeCycleSowingToday.
  ///
  /// In fr, this message translates to:
  /// **'Semis prévu aujourd\'hui'**
  String get homeCycleSowingToday;

  /// No description provided for @homeCycleHarvestIn.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Récolte dans 1 jour} other{Récolte dans {count} jours}}'**
  String homeCycleHarvestIn(int count);

  /// No description provided for @homeCycleHarvestToday.
  ///
  /// In fr, this message translates to:
  /// **'Récolte prévue aujourd\'hui'**
  String get homeCycleHarvestToday;

  /// No description provided for @homeCycleHarvestLate.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Récolte en retard de 1 jour} other{Récolte en retard de {count} jours}}'**
  String homeCycleHarvestLate(int count);

  /// No description provided for @homeCycleDatesMissing.
  ///
  /// In fr, this message translates to:
  /// **'Dates à renseigner'**
  String get homeCycleDatesMissing;

  /// No description provided for @homeShortcutsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Raccourcis'**
  String get homeShortcutsTitle;

  /// No description provided for @homeRecentActivitiesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Dernières activités'**
  String get homeRecentActivitiesTitle;

  /// No description provided for @homeActivityCropPlot.
  ///
  /// In fr, this message translates to:
  /// **'{crop} · {plot}'**
  String homeActivityCropPlot(String crop, String plot);

  /// No description provided for @homeStartTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue sur GonaTa'**
  String get homeStartTitle;

  /// No description provided for @homeStartBody.
  ///
  /// In fr, this message translates to:
  /// **'Commencez par créer votre première exploitation.'**
  String get homeStartBody;

  /// No description provided for @homeStartAction.
  ///
  /// In fr, this message translates to:
  /// **'Créer mon exploitation'**
  String get homeStartAction;

  /// No description provided for @homeShortcutAddActivity.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une activité'**
  String get homeShortcutAddActivity;

  /// No description provided for @homeShortcutAddHarvest.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer une récolte'**
  String get homeShortcutAddHarvest;

  /// No description provided for @homeShortcutNewFarm.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle exploitation'**
  String get homeShortcutNewFarm;

  /// No description provided for @homeShortcutNoCycleTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucun cycle en cours'**
  String get homeShortcutNoCycleTitle;

  /// No description provided for @homeShortcutNoCycleBody.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez un cycle dans une de vos parcelles pour enregistrer une activité ou une récolte.'**
  String get homeShortcutNoCycleBody;

  /// No description provided for @homeShortcutGoFarms.
  ///
  /// In fr, this message translates to:
  /// **'Voir mes champs'**
  String get homeShortcutGoFarms;

  /// No description provided for @homeShortcutChooseCycle.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un cycle'**
  String get homeShortcutChooseCycle;

  /// No description provided for @diagnosticComingSoon.
  ///
  /// In fr, this message translates to:
  /// **'Le diagnostic arrive à l\'étape suivante'**
  String get diagnosticComingSoon;

  /// No description provided for @profileLanguage.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get profileLanguage;

  /// No description provided for @profileUsage.
  ///
  /// In fr, this message translates to:
  /// **'Mon utilisation'**
  String get profileUsage;

  /// No description provided for @profileQuotaPlots.
  ///
  /// In fr, this message translates to:
  /// **'parcelles'**
  String get profileQuotaPlots;

  /// No description provided for @profileQuotaDiagnostics.
  ///
  /// In fr, this message translates to:
  /// **'diagnostics ce mois-ci'**
  String get profileQuotaDiagnostics;

  /// No description provided for @profileQuotaStorage.
  ///
  /// In fr, this message translates to:
  /// **'stockage en Mo'**
  String get profileQuotaStorage;

  /// No description provided for @profileQuotaLlm.
  ///
  /// In fr, this message translates to:
  /// **'messages de l\'assistant'**
  String get profileQuotaLlm;

  /// No description provided for @profileQuotaVideo.
  ///
  /// In fr, this message translates to:
  /// **'analyses vidéo'**
  String get profileQuotaVideo;

  /// No description provided for @profileQuotaUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Utilisation ({metric})'**
  String profileQuotaUnknown(String metric);

  /// No description provided for @profileUnlimited.
  ///
  /// In fr, this message translates to:
  /// **'Illimité'**
  String get profileUnlimited;

  /// No description provided for @profileLogout.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get profileLogout;

  /// No description provided for @profileLogoutMessage.
  ///
  /// In fr, this message translates to:
  /// **'Voulez-vous vraiment vous déconnecter ?'**
  String get profileLogoutMessage;

  /// No description provided for @profileLogoutCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get profileLogoutCancel;

  /// No description provided for @profileCachedData.
  ///
  /// In fr, this message translates to:
  /// **'Données en cache'**
  String get profileCachedData;

  /// No description provided for @farmsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes exploitations'**
  String get farmsTitle;

  /// No description provided for @farmsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune exploitation pour le moment.'**
  String get farmsEmpty;

  /// No description provided for @farmAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une exploitation'**
  String get farmAdd;

  /// No description provided for @farmCreateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle exploitation'**
  String get farmCreateTitle;

  /// No description provided for @farmEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier l\'exploitation'**
  String get farmEditTitle;

  /// No description provided for @farmNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom de l\'exploitation'**
  String get farmNameLabel;

  /// No description provided for @farmVillageLabel.
  ///
  /// In fr, this message translates to:
  /// **'Village'**
  String get farmVillageLabel;

  /// No description provided for @farmRegionLabel.
  ///
  /// In fr, this message translates to:
  /// **'Région'**
  String get farmRegionLabel;

  /// No description provided for @farmRegionNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune région'**
  String get farmRegionNone;

  /// No description provided for @farmNameLength.
  ///
  /// In fr, this message translates to:
  /// **'Le nom doit contenir entre 2 et 120 caractères.'**
  String get farmNameLength;

  /// No description provided for @farmSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get farmSave;

  /// No description provided for @farmEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get farmEdit;

  /// No description provided for @farmDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get farmDelete;

  /// No description provided for @farmDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer l\'exploitation ?'**
  String get farmDeleteTitle;

  /// No description provided for @farmDeleteMessage.
  ///
  /// In fr, this message translates to:
  /// **'Cette action supprimera aussi toutes les parcelles associées.'**
  String get farmDeleteMessage;

  /// No description provided for @farmDetailsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Exploitation'**
  String get farmDetailsTitle;

  /// No description provided for @farmNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Exploitation introuvable.'**
  String get farmNotFound;

  /// No description provided for @plotAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une parcelle'**
  String get plotAdd;

  /// No description provided for @plotsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Parcelles'**
  String get plotsTitle;

  /// No description provided for @plotsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune parcelle pour le moment.'**
  String get plotsEmpty;

  /// No description provided for @plotCreateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle parcelle'**
  String get plotCreateTitle;

  /// No description provided for @plotEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la parcelle'**
  String get plotEditTitle;

  /// No description provided for @plotNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la parcelle'**
  String get plotNameLabel;

  /// No description provided for @plotNameLength.
  ///
  /// In fr, this message translates to:
  /// **'Le nom doit contenir entre 2 et 120 caractères.'**
  String get plotNameLength;

  /// No description provided for @plotAreaLabel.
  ///
  /// In fr, this message translates to:
  /// **'Surface (hectares)'**
  String get plotAreaLabel;

  /// No description provided for @plotAreaHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. 2,5'**
  String get plotAreaHint;

  /// No description provided for @plotAreaInvalid.
  ///
  /// In fr, this message translates to:
  /// **'La surface doit être supérieure à 0 et au plus 10000.'**
  String get plotAreaInvalid;

  /// No description provided for @plotSoilLabel.
  ///
  /// In fr, this message translates to:
  /// **'Type de sol'**
  String get plotSoilLabel;

  /// No description provided for @plotIrrigationLabel.
  ///
  /// In fr, this message translates to:
  /// **'Irrigation'**
  String get plotIrrigationLabel;

  /// No description provided for @plotDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la parcelle ?'**
  String get plotDeleteTitle;

  /// No description provided for @plotDeleteMessage.
  ///
  /// In fr, this message translates to:
  /// **'Voulez-vous vraiment supprimer cette parcelle ?'**
  String get plotDeleteMessage;

  /// No description provided for @plotDetailsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Parcelle'**
  String get plotDetailsTitle;

  /// No description provided for @plotNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Parcelle introuvable.'**
  String get plotNotFound;

  /// No description provided for @plotCyclesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Cycles de culture'**
  String get plotCyclesTitle;

  /// No description provided for @plotDiagnosticsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Diagnostics'**
  String get plotDiagnosticsTitle;

  /// No description provided for @comingSoon.
  ///
  /// In fr, this message translates to:
  /// **'Disponible prochainement'**
  String get comingSoon;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @errorTimeout.
  ///
  /// In fr, this message translates to:
  /// **'Le serveur met trop de temps à répondre. Réessayez.'**
  String get errorTimeout;

  /// No description provided for @errorNotFound.
  ///
  /// In fr, this message translates to:
  /// **'L\'élément demandé est introuvable.'**
  String get errorNotFound;

  /// No description provided for @errorConflict.
  ///
  /// In fr, this message translates to:
  /// **'Cette action entre en conflit avec des données existantes.'**
  String get errorConflict;

  /// No description provided for @errorQuotaExceeded.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez atteint la limite de votre formule ({limit} parcelles).'**
  String errorQuotaExceeded(String limit);

  /// No description provided for @diagnosticNewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau diagnostic'**
  String get diagnosticNewTitle;

  /// No description provided for @diagnosticTipsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Conseils pour une bonne photo'**
  String get diagnosticTipsTitle;

  /// No description provided for @diagnosticTipClose.
  ///
  /// In fr, this message translates to:
  /// **'Photographiez de près une feuille ou un fruit touché'**
  String get diagnosticTipClose;

  /// No description provided for @diagnosticTipLight.
  ///
  /// In fr, this message translates to:
  /// **'Préférez la lumière du jour, sans ombre'**
  String get diagnosticTipLight;

  /// No description provided for @diagnosticTipOnePlant.
  ///
  /// In fr, this message translates to:
  /// **'Une seule plante par photo, jusqu\'à 3 photos'**
  String get diagnosticTipOnePlant;

  /// No description provided for @diagnosticCropPlaceholder.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une culture'**
  String get diagnosticCropPlaceholder;

  /// No description provided for @diagnosticPlotPlaceholder.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une parcelle'**
  String get diagnosticPlotPlaceholder;

  /// No description provided for @diagnosticNoPlots.
  ///
  /// In fr, this message translates to:
  /// **'Aucune parcelle'**
  String get diagnosticNoPlots;

  /// No description provided for @diagnosticAnalyzeHint.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez au moins une photo.'**
  String get diagnosticAnalyzeHint;

  /// No description provided for @diagnosticCropLabel.
  ///
  /// In fr, this message translates to:
  /// **'Culture (facultatif)'**
  String get diagnosticCropLabel;

  /// No description provided for @diagnosticPlotLabel.
  ///
  /// In fr, this message translates to:
  /// **'Parcelle (facultatif)'**
  String get diagnosticPlotLabel;

  /// No description provided for @diagnosticPlotNotSynced.
  ///
  /// In fr, this message translates to:
  /// **'Cette parcelle n\'est pas encore synchronisée. Connectez-vous à Internet puis réessayez.'**
  String get diagnosticPlotNotSynced;

  /// No description provided for @diagnosticPhotosTitle.
  ///
  /// In fr, this message translates to:
  /// **'Photos'**
  String get diagnosticPhotosTitle;

  /// No description provided for @diagnosticTakePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Prendre une photo'**
  String get diagnosticTakePhoto;

  /// No description provided for @diagnosticChooseGallery.
  ///
  /// In fr, this message translates to:
  /// **'Choisir dans la galerie'**
  String get diagnosticChooseGallery;

  /// No description provided for @diagnosticAnalyze.
  ///
  /// In fr, this message translates to:
  /// **'Analyser'**
  String get diagnosticAnalyze;

  /// No description provided for @diagnosticPhotoUnsupported.
  ///
  /// In fr, this message translates to:
  /// **'Format d\'image non pris en charge.'**
  String get diagnosticPhotoUnsupported;

  /// No description provided for @diagnosticPhotoError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de traiter cette photo.'**
  String get diagnosticPhotoError;

  /// No description provided for @diagnosticPhotoDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la photo'**
  String get diagnosticPhotoDelete;

  /// No description provided for @diagnosticPhotoAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une photo'**
  String get diagnosticPhotoAdd;

  /// No description provided for @diagnosticQuotaReached.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez atteint la limite de diagnostics de ce mois'**
  String get diagnosticQuotaReached;

  /// No description provided for @diagnosticUploading.
  ///
  /// In fr, this message translates to:
  /// **'Envoi des photos…'**
  String get diagnosticUploading;

  /// No description provided for @diagnosticExitTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quitter l\'envoi ?'**
  String get diagnosticExitTitle;

  /// No description provided for @diagnosticExitMessage.
  ///
  /// In fr, this message translates to:
  /// **'L\'envoi est en cours. Voulez-vous vraiment quitter ?'**
  String get diagnosticExitMessage;

  /// No description provided for @diagnosticExitConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Quitter'**
  String get diagnosticExitConfirm;

  /// No description provided for @diagnosticResultTitle.
  ///
  /// In fr, this message translates to:
  /// **'Résultat du diagnostic'**
  String get diagnosticResultTitle;

  /// No description provided for @diagnosticDemoBanner.
  ///
  /// In fr, this message translates to:
  /// **'Résultat de démonstration : l\'analyse est simulée.'**
  String get diagnosticDemoBanner;

  /// No description provided for @diagnosticAiBanner.
  ///
  /// In fr, this message translates to:
  /// **'Analyse automatique par IA : à confirmer par un technicien agricole avant tout traitement.'**
  String get diagnosticAiBanner;

  /// No description provided for @diagnosticProcessing.
  ///
  /// In fr, this message translates to:
  /// **'Analyse en cours…'**
  String get diagnosticProcessing;

  /// No description provided for @diagnosticProcessingHint.
  ///
  /// In fr, this message translates to:
  /// **'Cela prend quelques secondes'**
  String get diagnosticProcessingHint;

  /// No description provided for @diagnosticOtherPossibilities.
  ///
  /// In fr, this message translates to:
  /// **'Autres possibilités'**
  String get diagnosticOtherPossibilities;

  /// No description provided for @diagnosticAdvice.
  ///
  /// In fr, this message translates to:
  /// **'Conseils'**
  String get diagnosticAdvice;

  /// No description provided for @diagnosticTechnician.
  ///
  /// In fr, this message translates to:
  /// **'Consultez un technicien agricole avant tout traitement.'**
  String get diagnosticTechnician;

  /// No description provided for @diagnosticHealthy.
  ///
  /// In fr, this message translates to:
  /// **'Culture saine'**
  String get diagnosticHealthy;

  /// No description provided for @diagnosticExpertReview.
  ///
  /// In fr, this message translates to:
  /// **'Un expert vérifie ce résultat'**
  String get diagnosticExpertReview;

  /// No description provided for @diagnosticProvisional.
  ///
  /// In fr, this message translates to:
  /// **'Prédictions provisoires'**
  String get diagnosticProvisional;

  /// No description provided for @diagnosticFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'analyse a échoué.'**
  String get diagnosticFailed;

  /// No description provided for @diagnosticNewDiagnostic.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau diagnostic'**
  String get diagnosticNewDiagnostic;

  /// No description provided for @diagnosticTimeout.
  ///
  /// In fr, this message translates to:
  /// **'L\'analyse prend plus de temps que prévu'**
  String get diagnosticTimeout;

  /// No description provided for @diagnosticRefresh.
  ///
  /// In fr, this message translates to:
  /// **'Actualiser'**
  String get diagnosticRefresh;

  /// No description provided for @diagnosticFeedbackQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Ce conseil vous a-t-il été utile ?'**
  String get diagnosticFeedbackQuestion;

  /// No description provided for @diagnosticFeedbackYes.
  ///
  /// In fr, this message translates to:
  /// **'Oui'**
  String get diagnosticFeedbackYes;

  /// No description provided for @diagnosticFeedbackNo.
  ///
  /// In fr, this message translates to:
  /// **'Non'**
  String get diagnosticFeedbackNo;

  /// No description provided for @diagnosticFeedbackThanks.
  ///
  /// In fr, this message translates to:
  /// **'Merci pour votre retour.'**
  String get diagnosticFeedbackThanks;

  /// No description provided for @diagnosticDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer ce diagnostic'**
  String get diagnosticDelete;

  /// No description provided for @diagnosticDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le diagnostic ?'**
  String get diagnosticDeleteTitle;

  /// No description provided for @diagnosticDeleteMessage.
  ///
  /// In fr, this message translates to:
  /// **'Voulez-vous vraiment supprimer ce diagnostic ?'**
  String get diagnosticDeleteMessage;

  /// No description provided for @diagnosticSeverityLow.
  ///
  /// In fr, this message translates to:
  /// **'Faible'**
  String get diagnosticSeverityLow;

  /// No description provided for @diagnosticSeverityMedium.
  ///
  /// In fr, this message translates to:
  /// **'Moyenne'**
  String get diagnosticSeverityMedium;

  /// No description provided for @diagnosticSeverityHigh.
  ///
  /// In fr, this message translates to:
  /// **'Élevée'**
  String get diagnosticSeverityHigh;

  /// No description provided for @diagnosticConfidence.
  ///
  /// In fr, this message translates to:
  /// **'Confiance {percent} %'**
  String diagnosticConfidence(String percent);

  /// No description provided for @diagnosticStepCultural.
  ///
  /// In fr, this message translates to:
  /// **'Pratiques culturales'**
  String get diagnosticStepCultural;

  /// No description provided for @diagnosticStepBiological.
  ///
  /// In fr, this message translates to:
  /// **'Lutte biologique'**
  String get diagnosticStepBiological;

  /// No description provided for @diagnosticStepChemical.
  ///
  /// In fr, this message translates to:
  /// **'Traitement'**
  String get diagnosticStepChemical;

  /// No description provided for @diagnosticStepPrevention.
  ///
  /// In fr, this message translates to:
  /// **'Prévention'**
  String get diagnosticStepPrevention;

  /// No description provided for @diagnosticsHistoryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes diagnostics'**
  String get diagnosticsHistoryTitle;

  /// No description provided for @diagnosticsHistorySeeAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout voir'**
  String get diagnosticsHistorySeeAll;

  /// No description provided for @diagnosticsHistoryEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun diagnostic pour l\'instant'**
  String get diagnosticsHistoryEmpty;

  /// No description provided for @diagnosticsHistoryNew.
  ///
  /// In fr, this message translates to:
  /// **'Faire un diagnostic'**
  String get diagnosticsHistoryNew;

  /// No description provided for @diagnosticsHistoryUntitled.
  ///
  /// In fr, this message translates to:
  /// **'Analyse en cours…'**
  String get diagnosticsHistoryUntitled;

  /// No description provided for @diagnosticsOfflineHint.
  ///
  /// In fr, this message translates to:
  /// **'Disponible avec une connexion Internet.'**
  String get diagnosticsOfflineHint;

  /// No description provided for @diagnosticsLatestTitle.
  ///
  /// In fr, this message translates to:
  /// **'Derniers diagnostics'**
  String get diagnosticsLatestTitle;

  /// No description provided for @diagnosticsHistoryDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get diagnosticsHistoryDelete;

  /// No description provided for @diagnosticStatusDone.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get diagnosticStatusDone;

  /// No description provided for @diagnosticStatusNeedsReview.
  ///
  /// In fr, this message translates to:
  /// **'À vérifier'**
  String get diagnosticStatusNeedsReview;

  /// No description provided for @diagnosticStatusFailed.
  ///
  /// In fr, this message translates to:
  /// **'Échec'**
  String get diagnosticStatusFailed;

  /// No description provided for @diagnosticStatusInProgress.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get diagnosticStatusInProgress;

  /// No description provided for @profileDiagnostics.
  ///
  /// In fr, this message translates to:
  /// **'Mes diagnostics'**
  String get profileDiagnostics;

  /// No description provided for @adminNavOverview.
  ///
  /// In fr, this message translates to:
  /// **'Tableau de bord'**
  String get adminNavOverview;

  /// No description provided for @adminNavYields.
  ///
  /// In fr, this message translates to:
  /// **'Rendements'**
  String get adminNavYields;

  /// No description provided for @adminOverviewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tableau de bord'**
  String get adminOverviewTitle;

  /// No description provided for @adminActiveUsers.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateurs actifs (30 jours)'**
  String get adminActiveUsers;

  /// No description provided for @adminDiagnostics.
  ///
  /// In fr, this message translates to:
  /// **'Diagnostics (30 jours)'**
  String get adminDiagnostics;

  /// No description provided for @adminTrackedArea.
  ///
  /// In fr, this message translates to:
  /// **'Surface suivie'**
  String get adminTrackedArea;

  /// No description provided for @adminHectares.
  ///
  /// In fr, this message translates to:
  /// **'{value} ha'**
  String adminHectares(String value);

  /// No description provided for @adminAdoption.
  ///
  /// In fr, this message translates to:
  /// **'Adoption par région'**
  String get adminAdoption;

  /// No description provided for @adminUsersPlots.
  ///
  /// In fr, this message translates to:
  /// **'{users} utilisateurs · {plots} parcelles'**
  String adminUsersPlots(String users, String plots);

  /// No description provided for @adminMaskedRegion.
  ///
  /// In fr, this message translates to:
  /// **'Données masquées (moins de 5 utilisateurs)'**
  String get adminMaskedRegion;

  /// No description provided for @adminPrivacyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Protection des données'**
  String get adminPrivacyTitle;

  /// No description provided for @adminPrivacyBody.
  ///
  /// In fr, this message translates to:
  /// **'Les valeurs concernant moins de 5 cycles ou moins de 3 agriculteurs sont masquées automatiquement. Aucune donnée individuelle n\'est jamais affichée.'**
  String get adminPrivacyBody;

  /// No description provided for @adminAccessDenied.
  ///
  /// In fr, this message translates to:
  /// **'Accès réservé à l\'administration.'**
  String get adminAccessDenied;

  /// No description provided for @adminYieldsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rendements'**
  String get adminYieldsTitle;

  /// No description provided for @adminFilterCrop.
  ///
  /// In fr, this message translates to:
  /// **'Culture'**
  String get adminFilterCrop;

  /// No description provided for @adminFilterRegion.
  ///
  /// In fr, this message translates to:
  /// **'Région'**
  String get adminFilterRegion;

  /// No description provided for @adminFilterSeason.
  ///
  /// In fr, this message translates to:
  /// **'Saison'**
  String get adminFilterSeason;

  /// No description provided for @adminFilterYear.
  ///
  /// In fr, this message translates to:
  /// **'Année'**
  String get adminFilterYear;

  /// No description provided for @adminFilterAll.
  ///
  /// In fr, this message translates to:
  /// **'Toutes'**
  String get adminFilterAll;

  /// No description provided for @adminSeasonRainy.
  ///
  /// In fr, this message translates to:
  /// **'Saison des pluies'**
  String get adminSeasonRainy;

  /// No description provided for @adminSeasonDry.
  ///
  /// In fr, this message translates to:
  /// **'Saison sèche'**
  String get adminSeasonDry;

  /// No description provided for @adminYieldTitle.
  ///
  /// In fr, this message translates to:
  /// **'{crop} · {region}'**
  String adminYieldTitle(String crop, String region);

  /// No description provided for @adminYieldSeason.
  ///
  /// In fr, this message translates to:
  /// **'{season} {year}'**
  String adminYieldSeason(String season, String year);

  /// No description provided for @adminYieldUnit.
  ///
  /// In fr, this message translates to:
  /// **'{value} kg/ha'**
  String adminYieldUnit(String value);

  /// No description provided for @adminYieldMinMax.
  ///
  /// In fr, this message translates to:
  /// **'min {min} · max {max} kg/ha'**
  String adminYieldMinMax(String min, String max);

  /// No description provided for @adminYieldCyclesFarmers.
  ///
  /// In fr, this message translates to:
  /// **'{cycles} cycles · {farmers} agriculteurs'**
  String adminYieldCyclesFarmers(String cycles, String farmers);

  /// No description provided for @adminYieldMasked.
  ///
  /// In fr, this message translates to:
  /// **'Données masquées : échantillon trop petit pour protéger les agriculteurs'**
  String get adminYieldMasked;

  /// No description provided for @adminYieldEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune donnée pour ces filtres'**
  String get adminYieldEmpty;

  /// No description provided for @registerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Créer un compte'**
  String get registerTitle;

  /// No description provided for @fullNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom complet'**
  String get fullNameLabel;

  /// No description provided for @fullNameLength.
  ///
  /// In fr, this message translates to:
  /// **'Le nom complet doit contenir entre 2 et 120 caractères.'**
  String get fullNameLength;

  /// No description provided for @lastNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get lastNameLabel;

  /// No description provided for @firstNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Prénom'**
  String get firstNameLabel;

  /// No description provided for @lastNameLength.
  ///
  /// In fr, this message translates to:
  /// **'Le nom doit contenir entre 1 et 60 caractères.'**
  String get lastNameLength;

  /// No description provided for @firstNameLength.
  ///
  /// In fr, this message translates to:
  /// **'Le prénom doit contenir entre 1 et 60 caractères.'**
  String get firstNameLength;

  /// No description provided for @passwordLength.
  ///
  /// In fr, this message translates to:
  /// **'Le mot de passe doit contenir entre 8 et 128 caractères.'**
  String get passwordLength;

  /// No description provided for @passwordRules.
  ///
  /// In fr, this message translates to:
  /// **'Au moins 8 caractères et au plus 128.'**
  String get passwordRules;

  /// No description provided for @registerTermsConsent.
  ///
  /// In fr, this message translates to:
  /// **'J\'accepte les conditions d\'utilisation'**
  String get registerTermsConsent;

  /// No description provided for @registerPrivacyConsent.
  ///
  /// In fr, this message translates to:
  /// **'J\'accepte la politique de confidentialité'**
  String get registerPrivacyConsent;

  /// No description provided for @registerDataSharingConsent.
  ///
  /// In fr, this message translates to:
  /// **'J\'accepte de partager mes données agricoles anonymisées avec l\'administration pour orienter les politiques agricoles'**
  String get registerDataSharingConsent;

  /// No description provided for @registerResearchConsent.
  ///
  /// In fr, this message translates to:
  /// **'J\'autorise l\'utilisation de mes photos pour améliorer l\'intelligence artificielle'**
  String get registerResearchConsent;

  /// No description provided for @readAction.
  ///
  /// In fr, this message translates to:
  /// **'Lire'**
  String get readAction;

  /// No description provided for @registerSubmit.
  ///
  /// In fr, this message translates to:
  /// **'Créer mon compte'**
  String get registerSubmit;

  /// No description provided for @registerAlreadyAccount.
  ///
  /// In fr, this message translates to:
  /// **'Déjà un compte ?'**
  String get registerAlreadyAccount;

  /// No description provided for @legalTermsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Conditions d\'utilisation'**
  String get legalTermsTitle;

  /// No description provided for @legalPrivacyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Politique de confidentialité'**
  String get legalPrivacyTitle;

  /// No description provided for @legalProvisionalBanner.
  ///
  /// In fr, this message translates to:
  /// **'Texte provisoire : le document juridique définitif sera publié avant le lancement.'**
  String get legalProvisionalBanner;

  /// No description provided for @legalTermsParagraph1.
  ///
  /// In fr, this message translates to:
  /// **'Ces conditions décrivent les règles d\'utilisation de GonaTa. Le document définitif précisera les droits et les obligations de chaque utilisateur.'**
  String get legalTermsParagraph1;

  /// No description provided for @legalTermsParagraph2.
  ///
  /// In fr, this message translates to:
  /// **'En utilisant l\'application, vous vous engagez à fournir des informations exactes et à respecter les usages prévus du service.'**
  String get legalTermsParagraph2;

  /// No description provided for @legalPrivacyParagraph1.
  ///
  /// In fr, this message translates to:
  /// **'Cette politique explique quelles données sont collectées et comment elles sont protégées. Le document définitif détaillera les finalités et les durées de conservation.'**
  String get legalPrivacyParagraph1;

  /// No description provided for @legalPrivacyParagraph2.
  ///
  /// In fr, this message translates to:
  /// **'Vos données personnelles ne sont jamais vendues. Vous pourrez exercer vos droits d\'accès, de rectification et de suppression auprès du support.'**
  String get legalPrivacyParagraph2;

  /// No description provided for @otpVerifyPhoneTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérifiez votre numéro'**
  String get otpVerifyPhoneTitle;

  /// No description provided for @otpLoginTitle.
  ///
  /// In fr, this message translates to:
  /// **'Connexion par SMS'**
  String get otpLoginTitle;

  /// No description provided for @otpInstructions.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez le code à 6 chiffres envoyé au {phone}.'**
  String otpInstructions(String phone);

  /// No description provided for @otpValidate.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get otpValidate;

  /// No description provided for @otpChangePhone.
  ///
  /// In fr, this message translates to:
  /// **'Corriger le numéro'**
  String get otpChangePhone;

  /// No description provided for @noAccountYet.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de compte ?'**
  String get noAccountYet;

  /// No description provided for @back.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get back;

  /// No description provided for @loginVerifyPhone.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier mon numéro'**
  String get loginVerifyPhone;

  /// No description provided for @loginReceiveSmsCode.
  ///
  /// In fr, this message translates to:
  /// **'Recevoir un code par SMS'**
  String get loginReceiveSmsCode;

  /// No description provided for @loginPhoneNotVerifiedHint.
  ///
  /// In fr, this message translates to:
  /// **'Numéro pas encore vérifié ?'**
  String get loginPhoneNotVerifiedHint;

  /// No description provided for @profilePrivacyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Confidentialité et données'**
  String get profilePrivacyTitle;

  /// No description provided for @profilePrivacyConsents.
  ///
  /// In fr, this message translates to:
  /// **'Mes consentements'**
  String get profilePrivacyConsents;

  /// No description provided for @profilePrivacyExport.
  ///
  /// In fr, this message translates to:
  /// **'Exporter mes données'**
  String get profilePrivacyExport;

  /// No description provided for @profilePrivacyDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer mon compte'**
  String get profilePrivacyDelete;

  /// No description provided for @privacyExportSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Vos données ont été exportées.'**
  String get privacyExportSuccess;

  /// No description provided for @privacyExportError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'exporter vos données. Veuillez réessayer.'**
  String get privacyExportError;

  /// No description provided for @privacyConsentsLoadError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger vos consentements.'**
  String get privacyConsentsLoadError;

  /// No description provided for @privacyConsentUpdateError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de mettre à jour ce consentement.'**
  String get privacyConsentUpdateError;

  /// No description provided for @privacyAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Accepté'**
  String get privacyAccepted;

  /// No description provided for @privacyNotAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Non accepté'**
  String get privacyNotAccepted;

  /// No description provided for @privacyDataSharingLabel.
  ///
  /// In fr, this message translates to:
  /// **'Partage de données anonymisées avec l\'administration'**
  String get privacyDataSharingLabel;

  /// No description provided for @privacyResearchLabel.
  ///
  /// In fr, this message translates to:
  /// **'Utilisation de mes photos pour la recherche'**
  String get privacyResearchLabel;

  /// No description provided for @privacyDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer mon compte'**
  String get privacyDeleteTitle;

  /// No description provided for @privacyDeleteErasedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui sera effacé'**
  String get privacyDeleteErasedTitle;

  /// No description provided for @privacyDeleteErasedIdentity.
  ///
  /// In fr, this message translates to:
  /// **'Votre nom, votre téléphone et vos notes sont anonymisés'**
  String get privacyDeleteErasedIdentity;

  /// No description provided for @privacyDeleteErasedMedia.
  ///
  /// In fr, this message translates to:
  /// **'Vos photos et vidéos sont supprimées'**
  String get privacyDeleteErasedMedia;

  /// No description provided for @privacyDeleteErasedFinal.
  ///
  /// In fr, this message translates to:
  /// **'Cette action est définitive'**
  String get privacyDeleteErasedFinal;

  /// No description provided for @privacyDeleteKeptTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui est conservé de façon anonyme'**
  String get privacyDeleteKeptTitle;

  /// No description provided for @privacyDeleteKeptStats.
  ///
  /// In fr, this message translates to:
  /// **'Les statistiques de rendement agrégées, sans aucune donnée personnelle'**
  String get privacyDeleteKeptStats;

  /// No description provided for @privacyDeleteConfirmation.
  ///
  /// In fr, this message translates to:
  /// **'SUPPRIMER MON COMPTE'**
  String get privacyDeleteConfirmation;

  /// No description provided for @privacyDeleteFieldLabel.
  ///
  /// In fr, this message translates to:
  /// **'Tapez {confirmation} pour confirmer'**
  String privacyDeleteFieldLabel(String confirmation);

  /// No description provided for @privacyDeleteConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer définitivement'**
  String get privacyDeleteConfirm;

  /// No description provided for @privacyDeleteSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Votre compte a été supprimé'**
  String get privacyDeleteSuccess;

  /// No description provided for @privacyDeleteError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de supprimer votre compte. Veuillez réessayer.'**
  String get privacyDeleteError;

  /// No description provided for @privacyOwnerConflict.
  ///
  /// In fr, this message translates to:
  /// **'Vous êtes le seul propriétaire d\'une organisation qui compte d\'autres membres. Transférez ou supprimez-la avant de supprimer votre compte.'**
  String get privacyOwnerConflict;

  /// No description provided for @syncBannerFailed.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucune modification refusée par le serveur} =1{1 modification refusée par le serveur} other{{count} modifications refusées par le serveur}}'**
  String syncBannerFailed(int count);

  /// No description provided for @syncOffline.
  ///
  /// In fr, this message translates to:
  /// **'Hors connexion'**
  String get syncOffline;

  /// No description provided for @syncPendingBanner.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucune modification en attente d\'envoi} =1{1 modification en attente d\'envoi} other{{count} modifications en attente d\'envoi}}'**
  String syncPendingBanner(int count);

  /// No description provided for @syncErrorBanner.
  ///
  /// In fr, this message translates to:
  /// **'La synchronisation a rencontré une erreur.'**
  String get syncErrorBanner;

  /// No description provided for @syncInProgress.
  ///
  /// In fr, this message translates to:
  /// **'Synchronisation en cours…'**
  String get syncInProgress;

  /// No description provided for @syncSectionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Synchronisation'**
  String get syncSectionTitle;

  /// No description provided for @syncLastTitle.
  ///
  /// In fr, this message translates to:
  /// **'Dernière synchronisation'**
  String get syncLastTitle;

  /// No description provided for @syncNever.
  ///
  /// In fr, this message translates to:
  /// **'jamais'**
  String get syncNever;

  /// No description provided for @syncJustNow.
  ///
  /// In fr, this message translates to:
  /// **'à l\'instant'**
  String get syncJustNow;

  /// No description provided for @syncMinutesAgo.
  ///
  /// In fr, this message translates to:
  /// **'il y a {count} min'**
  String syncMinutesAgo(int count);

  /// No description provided for @syncHoursAgo.
  ///
  /// In fr, this message translates to:
  /// **'il y a {count} h'**
  String syncHoursAgo(int count);

  /// No description provided for @syncYesterday.
  ///
  /// In fr, this message translates to:
  /// **'hier'**
  String get syncYesterday;

  /// No description provided for @syncDaysAgo.
  ///
  /// In fr, this message translates to:
  /// **'il y a {count} jours'**
  String syncDaysAgo(int count);

  /// No description provided for @syncPendingCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucune modification en attente} =1{1 modification en attente} other{{count} modifications en attente}}'**
  String syncPendingCount(int count);

  /// No description provided for @syncFailedCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucune modification en échec} =1{1 modification en échec} other{{count} modifications en échec}}'**
  String syncFailedCount(int count);

  /// No description provided for @syncNowButton.
  ///
  /// In fr, this message translates to:
  /// **'Synchroniser maintenant'**
  String get syncNowButton;

  /// No description provided for @syncFailedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifications en échec'**
  String get syncFailedTitle;

  /// No description provided for @syncFailedEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune modification en échec.'**
  String get syncFailedEmpty;

  /// No description provided for @syncRetryAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout réessayer'**
  String get syncRetryAll;

  /// No description provided for @syncEntityFarm.
  ///
  /// In fr, this message translates to:
  /// **'Exploitation'**
  String get syncEntityFarm;

  /// No description provided for @syncEntityPlot.
  ///
  /// In fr, this message translates to:
  /// **'Parcelle'**
  String get syncEntityPlot;

  /// No description provided for @syncOperationUpsert.
  ///
  /// In fr, this message translates to:
  /// **'Modification'**
  String get syncOperationUpsert;

  /// No description provided for @syncOperationDelete.
  ///
  /// In fr, this message translates to:
  /// **'Suppression'**
  String get syncOperationDelete;

  /// No description provided for @syncDeletedItem.
  ///
  /// In fr, this message translates to:
  /// **'Élément supprimé'**
  String get syncDeletedItem;

  /// No description provided for @syncDiscard.
  ///
  /// In fr, this message translates to:
  /// **'Abandonner'**
  String get syncDiscard;

  /// No description provided for @syncDiscardTitle.
  ///
  /// In fr, this message translates to:
  /// **'Abandonner cette modification ?'**
  String get syncDiscardTitle;

  /// No description provided for @syncDiscardConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'La modification sera perdue et la version du serveur remplacera la version locale.'**
  String get syncDiscardConfirmed;

  /// No description provided for @syncDiscardUnconfirmed.
  ///
  /// In fr, this message translates to:
  /// **'L\'élément sera supprimé définitivement de cet appareil.'**
  String get syncDiscardUnconfirmed;

  /// No description provided for @syncDiscardDelete.
  ///
  /// In fr, this message translates to:
  /// **'L\'élément sera restauré depuis le serveur.'**
  String get syncDiscardDelete;

  /// No description provided for @syncDiscardConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Abandonner'**
  String get syncDiscardConfirm;

  /// No description provided for @syncUnknownError.
  ///
  /// In fr, this message translates to:
  /// **'Refusée par le serveur.'**
  String get syncUnknownError;

  /// No description provided for @cycleAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un cycle'**
  String get cycleAdd;

  /// No description provided for @plotCyclesEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun cycle pour cette parcelle. Ajoutez votre première culture.'**
  String get plotCyclesEmpty;

  /// No description provided for @plotTimelineLink.
  ///
  /// In fr, this message translates to:
  /// **'Voir l\'historique de la parcelle'**
  String get plotTimelineLink;

  /// No description provided for @cycleStatusPlanned.
  ///
  /// In fr, this message translates to:
  /// **'Prévu'**
  String get cycleStatusPlanned;

  /// No description provided for @cycleStatusGrowing.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get cycleStatusGrowing;

  /// No description provided for @cycleStatusHarvested.
  ///
  /// In fr, this message translates to:
  /// **'Récolté'**
  String get cycleStatusHarvested;

  /// No description provided for @cycleStatusFailed.
  ///
  /// In fr, this message translates to:
  /// **'Échec'**
  String get cycleStatusFailed;

  /// No description provided for @cycleSowingDate.
  ///
  /// In fr, this message translates to:
  /// **'Semis'**
  String get cycleSowingDate;

  /// No description provided for @cycleExpectedHarvestDate.
  ///
  /// In fr, this message translates to:
  /// **'Récolte prévue'**
  String get cycleExpectedHarvestDate;

  /// No description provided for @cycleHarvestDate.
  ///
  /// In fr, this message translates to:
  /// **'Récolte'**
  String get cycleHarvestDate;

  /// No description provided for @cycleVarietyLabel.
  ///
  /// In fr, this message translates to:
  /// **'Variété'**
  String get cycleVarietyLabel;

  /// No description provided for @cycleSeasonLabel.
  ///
  /// In fr, this message translates to:
  /// **'Saison'**
  String get cycleSeasonLabel;

  /// No description provided for @cycleNotesLabel.
  ///
  /// In fr, this message translates to:
  /// **'Notes'**
  String get cycleNotesLabel;

  /// No description provided for @cycleCreateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau cycle'**
  String get cycleCreateTitle;

  /// No description provided for @cycleEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le cycle'**
  String get cycleEditTitle;

  /// No description provided for @cycleCropLabel.
  ///
  /// In fr, this message translates to:
  /// **'Culture'**
  String get cycleCropLabel;

  /// No description provided for @cycleCropRequired.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez une culture.'**
  String get cycleCropRequired;

  /// No description provided for @cycleSowingDateLabel.
  ///
  /// In fr, this message translates to:
  /// **'Date de semis'**
  String get cycleSowingDateLabel;

  /// No description provided for @cycleExpectedHarvestDateLabel.
  ///
  /// In fr, this message translates to:
  /// **'Date de récolte prévue'**
  String get cycleExpectedHarvestDateLabel;

  /// No description provided for @cycleExpectedHarvestHelp.
  ///
  /// In fr, this message translates to:
  /// **'Laissez vide pour un calcul automatique selon la culture'**
  String get cycleExpectedHarvestHelp;

  /// No description provided for @cycleDateHint.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une date'**
  String get cycleDateHint;

  /// No description provided for @cycleDateClear.
  ///
  /// In fr, this message translates to:
  /// **'Effacer la date'**
  String get cycleDateClear;

  /// No description provided for @cycleDateInvalid.
  ///
  /// In fr, this message translates to:
  /// **'La date de récolte prévue ne peut pas précéder le semis.'**
  String get cycleDateInvalid;

  /// No description provided for @cycleDateImplausible.
  ///
  /// In fr, this message translates to:
  /// **'Cette date n\'est pas plausible.'**
  String get cycleDateImplausible;

  /// No description provided for @cycleInitialStatusLabel.
  ///
  /// In fr, this message translates to:
  /// **'Statut initial'**
  String get cycleInitialStatusLabel;

  /// No description provided for @cycleSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get cycleSave;

  /// No description provided for @cycleNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Cycle introuvable.'**
  String get cycleNotFound;

  /// No description provided for @cycleBack.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get cycleBack;

  /// No description provided for @cycleDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le cycle ?'**
  String get cycleDeleteTitle;

  /// No description provided for @cycleDeleteMessage.
  ///
  /// In fr, this message translates to:
  /// **'Les activités et récoltes de ce cycle seront aussi supprimées.'**
  String get cycleDeleteMessage;

  /// No description provided for @cycleStart.
  ///
  /// In fr, this message translates to:
  /// **'Démarrer le cycle'**
  String get cycleStart;

  /// No description provided for @cycleFail.
  ///
  /// In fr, this message translates to:
  /// **'Déclarer un échec'**
  String get cycleFail;

  /// No description provided for @cycleFailTitle.
  ///
  /// In fr, this message translates to:
  /// **'Déclarer un échec ?'**
  String get cycleFailTitle;

  /// No description provided for @cycleFailMessage.
  ///
  /// In fr, this message translates to:
  /// **'Le cycle sera marqué comme échoué. Cette action est définitive.'**
  String get cycleFailMessage;

  /// No description provided for @cycleAddHarvest.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer une récolte'**
  String get cycleAddHarvest;

  /// No description provided for @cycleAddActivity.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une activité'**
  String get cycleAddActivity;

  /// No description provided for @cycleJournalTitle.
  ///
  /// In fr, this message translates to:
  /// **'Journal du cycle'**
  String get cycleJournalTitle;

  /// No description provided for @cycleJournalEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune activité ni récolte pour ce cycle.'**
  String get cycleJournalEmpty;

  /// No description provided for @cycleJournalDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer cet élément ?'**
  String get cycleJournalDeleteTitle;

  /// No description provided for @cycleJournalDeleteMessage.
  ///
  /// In fr, this message translates to:
  /// **'Cet élément sera supprimé du journal du cycle.'**
  String get cycleJournalDeleteMessage;

  /// No description provided for @cycleSummaryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bilan'**
  String get cycleSummaryTitle;

  /// No description provided for @cycleSummaryArea.
  ///
  /// In fr, this message translates to:
  /// **'Surface'**
  String get cycleSummaryArea;

  /// No description provided for @cycleSummaryTotalHarvest.
  ///
  /// In fr, this message translates to:
  /// **'Récolte totale'**
  String get cycleSummaryTotalHarvest;

  /// No description provided for @cycleSummaryYield.
  ///
  /// In fr, this message translates to:
  /// **'Rendement'**
  String get cycleSummaryYield;

  /// No description provided for @cycleSummaryCosts.
  ///
  /// In fr, this message translates to:
  /// **'Coûts'**
  String get cycleSummaryCosts;

  /// No description provided for @cycleSummaryRevenue.
  ///
  /// In fr, this message translates to:
  /// **'Revenus'**
  String get cycleSummaryRevenue;

  /// No description provided for @cycleSummaryMargin.
  ///
  /// In fr, this message translates to:
  /// **'Marge'**
  String get cycleSummaryMargin;

  /// No description provided for @cycleSummaryLocal.
  ///
  /// In fr, this message translates to:
  /// **'Calculé sur votre téléphone'**
  String get cycleSummaryLocal;

  /// No description provided for @cycleSummaryNoValue.
  ///
  /// In fr, this message translates to:
  /// **'—'**
  String get cycleSummaryNoValue;

  /// No description provided for @cycleQuality.
  ///
  /// In fr, this message translates to:
  /// **'Qualité'**
  String get cycleQuality;

  /// No description provided for @cycleSold.
  ///
  /// In fr, this message translates to:
  /// **'Vendu'**
  String get cycleSold;

  /// No description provided for @cycleComparison.
  ///
  /// In fr, this message translates to:
  /// **'Moyenne des autres agriculteurs : {value} ({count} cycles)'**
  String cycleComparison(String value, int count);

  /// No description provided for @activityCreateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle activité'**
  String get activityCreateTitle;

  /// No description provided for @activityEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier l\'activité'**
  String get activityEditTitle;

  /// No description provided for @activityTypeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Type'**
  String get activityTypeLabel;

  /// No description provided for @activityDateLabel.
  ///
  /// In fr, this message translates to:
  /// **'Date'**
  String get activityDateLabel;

  /// No description provided for @activityProductLabel.
  ///
  /// In fr, this message translates to:
  /// **'Produit'**
  String get activityProductLabel;

  /// No description provided for @activityQuantityLabel.
  ///
  /// In fr, this message translates to:
  /// **'Quantité'**
  String get activityQuantityLabel;

  /// No description provided for @activityUnitLabel.
  ///
  /// In fr, this message translates to:
  /// **'Unité'**
  String get activityUnitLabel;

  /// No description provided for @activityCostLabel.
  ///
  /// In fr, this message translates to:
  /// **'Coût (FCFA)'**
  String get activityCostLabel;

  /// No description provided for @activityNotesLabel.
  ///
  /// In fr, this message translates to:
  /// **'Notes'**
  String get activityNotesLabel;

  /// No description provided for @activityQuantityInvalid.
  ///
  /// In fr, this message translates to:
  /// **'La quantité doit être positive ou nulle.'**
  String get activityQuantityInvalid;

  /// No description provided for @activityCostInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Le coût doit être positif ou nul.'**
  String get activityCostInvalid;

  /// No description provided for @activityNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Activité introuvable.'**
  String get activityNotFound;

  /// No description provided for @activitySave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get activitySave;

  /// No description provided for @activityTypeSowing.
  ///
  /// In fr, this message translates to:
  /// **'Semis'**
  String get activityTypeSowing;

  /// No description provided for @activityTypeFertilizing.
  ///
  /// In fr, this message translates to:
  /// **'Fertilisation'**
  String get activityTypeFertilizing;

  /// No description provided for @activityTypeIrrigation.
  ///
  /// In fr, this message translates to:
  /// **'Irrigation'**
  String get activityTypeIrrigation;

  /// No description provided for @activityTypeWeeding.
  ///
  /// In fr, this message translates to:
  /// **'Désherbage'**
  String get activityTypeWeeding;

  /// No description provided for @activityTypePesticide.
  ///
  /// In fr, this message translates to:
  /// **'Traitement'**
  String get activityTypePesticide;

  /// No description provided for @activityTypeHarvest.
  ///
  /// In fr, this message translates to:
  /// **'Récolte'**
  String get activityTypeHarvest;

  /// No description provided for @activityTypeOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get activityTypeOther;

  /// No description provided for @harvestCreateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle récolte'**
  String get harvestCreateTitle;

  /// No description provided for @harvestEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la récolte'**
  String get harvestEditTitle;

  /// No description provided for @harvestDateLabel.
  ///
  /// In fr, this message translates to:
  /// **'Date de récolte'**
  String get harvestDateLabel;

  /// No description provided for @harvestQuantityLabel.
  ///
  /// In fr, this message translates to:
  /// **'Quantité récoltée (kg)'**
  String get harvestQuantityLabel;

  /// No description provided for @harvestQualityLabel.
  ///
  /// In fr, this message translates to:
  /// **'Qualité'**
  String get harvestQualityLabel;

  /// No description provided for @harvestSoldLabel.
  ///
  /// In fr, this message translates to:
  /// **'Quantité vendue (kg)'**
  String get harvestSoldLabel;

  /// No description provided for @harvestPriceLabel.
  ///
  /// In fr, this message translates to:
  /// **'Prix moyen (FCFA/kg)'**
  String get harvestPriceLabel;

  /// No description provided for @harvestEstimatedRevenue.
  ///
  /// In fr, this message translates to:
  /// **'Revenu estimé : {amount}'**
  String harvestEstimatedRevenue(String amount);

  /// No description provided for @harvestCloseCycle.
  ///
  /// In fr, this message translates to:
  /// **'Clôturer le cycle (récolte terminée)'**
  String get harvestCloseCycle;

  /// No description provided for @harvestQuantityInvalid.
  ///
  /// In fr, this message translates to:
  /// **'La quantité récoltée doit être supérieure à 0.'**
  String get harvestQuantityInvalid;

  /// No description provided for @harvestSoldInvalid.
  ///
  /// In fr, this message translates to:
  /// **'La quantité vendue ne peut pas dépasser la quantité récoltée.'**
  String get harvestSoldInvalid;

  /// No description provided for @harvestPriceInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Le prix doit être positif ou nul.'**
  String get harvestPriceInvalid;

  /// No description provided for @harvestNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Récolte introuvable.'**
  String get harvestNotFound;

  /// No description provided for @harvestSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get harvestSave;

  /// No description provided for @plotTimelineTitle.
  ///
  /// In fr, this message translates to:
  /// **'Historique de la parcelle'**
  String get plotTimelineTitle;

  /// No description provided for @plotTimelineEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun événement pour cette parcelle.'**
  String get plotTimelineEmpty;

  /// No description provided for @plotTimelineDiagnosticsHint.
  ///
  /// In fr, this message translates to:
  /// **'Les diagnostics sont dans l\'onglet Diagnostics.'**
  String get plotTimelineDiagnosticsHint;

  /// No description provided for @plotBoundaryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tracer la parcelle'**
  String get plotBoundaryTitle;

  /// No description provided for @plotBoundaryEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le tracé'**
  String get plotBoundaryEditTitle;

  /// No description provided for @plotBoundaryHint.
  ///
  /// In fr, this message translates to:
  /// **'Appuyez sur la carte pour ajouter les sommets du contour.'**
  String get plotBoundaryHint;

  /// No description provided for @plotBoundaryAddPosition.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter ma position'**
  String get plotBoundaryAddPosition;

  /// No description provided for @plotBoundaryCenterPosition.
  ///
  /// In fr, this message translates to:
  /// **'Centrer sur ma position'**
  String get plotBoundaryCenterPosition;

  /// No description provided for @plotBoundaryFinish.
  ///
  /// In fr, this message translates to:
  /// **'Terminer'**
  String get plotBoundaryFinish;

  /// No description provided for @plotBoundaryDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le tracé'**
  String get plotBoundaryDelete;

  /// No description provided for @plotBoundaryUndo.
  ///
  /// In fr, this message translates to:
  /// **'Annuler le dernier sommet'**
  String get plotBoundaryUndo;

  /// No description provided for @plotBoundaryClear.
  ///
  /// In fr, this message translates to:
  /// **'Tout effacer'**
  String get plotBoundaryClear;

  /// No description provided for @plotBoundaryVertexCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun sommet} =1{1 sommet} other{{count} sommets}}'**
  String plotBoundaryVertexCount(int count);

  /// No description provided for @plotBoundaryArea.
  ///
  /// In fr, this message translates to:
  /// **'≈ {area} ha'**
  String plotBoundaryArea(String area);

  /// No description provided for @plotBoundaryValid.
  ///
  /// In fr, this message translates to:
  /// **'Tracé valide.'**
  String get plotBoundaryValid;

  /// No description provided for @plotBoundaryTooFew.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez au moins 3 sommets distincts.'**
  String get plotBoundaryTooFew;

  /// No description provided for @plotBoundarySelfIntersection.
  ///
  /// In fr, this message translates to:
  /// **'Le contour se croise. Corrigez le tracé.'**
  String get plotBoundarySelfIntersection;

  /// No description provided for @plotBoundaryTooMany.
  ///
  /// In fr, this message translates to:
  /// **'Le tracé ne doit pas dépasser 500 sommets.'**
  String get plotBoundaryTooMany;

  /// No description provided for @plotBoundaryZeroArea.
  ///
  /// In fr, this message translates to:
  /// **'La surface du tracé est nulle.'**
  String get plotBoundaryZeroArea;

  /// No description provided for @plotBoundaryAreaTooLarge.
  ///
  /// In fr, this message translates to:
  /// **'La surface ne doit pas dépasser 10 000 ha.'**
  String get plotBoundaryAreaTooLarge;

  /// No description provided for @plotBoundaryOutOfBounds.
  ///
  /// In fr, this message translates to:
  /// **'Le tracé contient des coordonnées hors limites.'**
  String get plotBoundaryOutOfBounds;

  /// No description provided for @plotBoundaryComplexLimit.
  ///
  /// In fr, this message translates to:
  /// **'Cette limite est complexe : elle ne peut pas être modifiée dans l\'application.'**
  String get plotBoundaryComplexLimit;

  /// No description provided for @plotBoundaryOpen.
  ///
  /// In fr, this message translates to:
  /// **'Tracer la parcelle'**
  String get plotBoundaryOpen;

  /// No description provided for @plotBoundaryModify.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le tracé'**
  String get plotBoundaryModify;

  /// No description provided for @plotAreaCalculated.
  ///
  /// In fr, this message translates to:
  /// **'Superficie calculée : {area} (estimation, confirmée après synchronisation)'**
  String plotAreaCalculated(String area);

  /// No description provided for @mapAttribution.
  ///
  /// In fr, this message translates to:
  /// **'© OpenStreetMap contributors'**
  String get mapAttribution;

  /// No description provided for @mapOffline.
  ///
  /// In fr, this message translates to:
  /// **'Fond de carte indisponible hors connexion'**
  String get mapOffline;

  /// No description provided for @locationExplanation.
  ///
  /// In fr, this message translates to:
  /// **'GonaTa utilise votre position uniquement pour enregistrer les limites de votre parcelle.'**
  String get locationExplanation;

  /// No description provided for @locationContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get locationContinue;

  /// No description provided for @locationDenied.
  ///
  /// In fr, this message translates to:
  /// **'L\'accès à votre position a été refusé.'**
  String get locationDenied;

  /// No description provided for @locationDeniedForever.
  ///
  /// In fr, this message translates to:
  /// **'L\'accès à votre position est refusé définitivement. Ouvrez les réglages de l\'application pour l\'autoriser.'**
  String get locationDeniedForever;

  /// No description provided for @locationServiceDisabled.
  ///
  /// In fr, this message translates to:
  /// **'Le service de localisation est désactivé. Activez-le pour utiliser votre position.'**
  String get locationServiceDisabled;

  /// No description provided for @locationUnsupported.
  ///
  /// In fr, this message translates to:
  /// **'La géolocalisation n\'est pas prise en charge sur cet appareil.'**
  String get locationUnsupported;

  /// No description provided for @locationTimeout.
  ///
  /// In fr, this message translates to:
  /// **'La position n\'a pas pu être obtenue à temps. Réessayez.'**
  String get locationTimeout;

  /// No description provided for @locationError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'obtenir votre position. Réessayez.'**
  String get locationError;

  /// No description provided for @locationAccuracy.
  ///
  /// In fr, this message translates to:
  /// **'Précision : {meters} m'**
  String locationAccuracy(String meters);

  /// No description provided for @locationAccuracyWarning.
  ///
  /// In fr, this message translates to:
  /// **'La précision est faible (plus de 30 m). Déplacez-vous vers un endroit dégagé.'**
  String get locationAccuracyWarning;

  /// No description provided for @locationOpenSettings.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir les réglages'**
  String get locationOpenSettings;

  /// No description provided for @locationSettingsUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ouvrir les réglages de l\'application.'**
  String get locationSettingsUnavailable;

  /// No description provided for @farmLocationLabel.
  ///
  /// In fr, this message translates to:
  /// **'Position de l\'exploitation'**
  String get farmLocationLabel;

  /// No description provided for @farmLocationUseCurrent.
  ///
  /// In fr, this message translates to:
  /// **'Utiliser ma position actuelle'**
  String get farmLocationUseCurrent;

  /// No description provided for @farmLocationClear.
  ///
  /// In fr, this message translates to:
  /// **'Effacer la position'**
  String get farmLocationClear;

  /// No description provided for @farmLocationRegistered.
  ///
  /// In fr, this message translates to:
  /// **'Position enregistrée'**
  String get farmLocationRegistered;

  /// No description provided for @farmLocationHelp.
  ///
  /// In fr, this message translates to:
  /// **'Position facultative, utilisée pour situer l\'exploitation.'**
  String get farmLocationHelp;

  /// No description provided for @appearanceTitle.
  ///
  /// In fr, this message translates to:
  /// **'Apparence'**
  String get appearanceTitle;

  /// No description provided for @appearanceSystem.
  ///
  /// In fr, this message translates to:
  /// **'Automatique'**
  String get appearanceSystem;

  /// No description provided for @appearanceLight.
  ///
  /// In fr, this message translates to:
  /// **'Clair'**
  String get appearanceLight;

  /// No description provided for @appearanceDark.
  ///
  /// In fr, this message translates to:
  /// **'Sombre'**
  String get appearanceDark;

  /// No description provided for @hapticsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vibrations'**
  String get hapticsTitle;

  /// No description provided for @hapticsDescription.
  ///
  /// In fr, this message translates to:
  /// **'Retour haptique lors des actions'**
  String get hapticsDescription;

  /// No description provided for @moreAccountNotLoaded.
  ///
  /// In fr, this message translates to:
  /// **'Compte non chargé'**
  String get moreAccountNotLoaded;

  /// No description provided for @moreTitle.
  ///
  /// In fr, this message translates to:
  /// **'Plus'**
  String get moreTitle;

  /// No description provided for @moreDiagnostics.
  ///
  /// In fr, this message translates to:
  /// **'Historique des diagnostics'**
  String get moreDiagnostics;

  /// No description provided for @moreSync.
  ///
  /// In fr, this message translates to:
  /// **'Synchronisation'**
  String get moreSync;

  /// No description provided for @moreSyncUpToDate.
  ///
  /// In fr, this message translates to:
  /// **'À jour'**
  String get moreSyncUpToDate;

  /// No description provided for @moreSyncOffline.
  ///
  /// In fr, this message translates to:
  /// **'Hors connexion'**
  String get moreSyncOffline;

  /// No description provided for @moreSyncPending.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucune modification en attente} =1{1 modification en attente} other{{count} modifications en attente}}'**
  String moreSyncPending(int count);

  /// No description provided for @moreSyncFailed.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucune refusée} =1{1 refusée} other{{count} refusées}}'**
  String moreSyncFailed(int count);

  /// No description provided for @morePrivacy.
  ///
  /// In fr, this message translates to:
  /// **'Confidentialité et données'**
  String get morePrivacy;

  /// No description provided for @moreTerms.
  ///
  /// In fr, this message translates to:
  /// **'Conditions d\'utilisation'**
  String get moreTerms;

  /// No description provided for @morePrivacyPolicy.
  ///
  /// In fr, this message translates to:
  /// **'Politique de confidentialité'**
  String get morePrivacyPolicy;

  /// No description provided for @tipsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Conseils'**
  String get tipsTitle;

  /// No description provided for @tipsSoonTitle.
  ///
  /// In fr, this message translates to:
  /// **'Conseiller IA GonaTa'**
  String get tipsSoonTitle;

  /// No description provided for @tipsSoonBadge.
  ///
  /// In fr, this message translates to:
  /// **'Bientôt'**
  String get tipsSoonBadge;

  /// No description provided for @tipsSoonBody.
  ///
  /// In fr, this message translates to:
  /// **'Bientôt, posez vos questions agricoles à un assistant.'**
  String get tipsSoonBody;

  /// No description provided for @tipsRecommendationsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vos recommandations'**
  String get tipsRecommendationsTitle;

  /// No description provided for @tipsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun conseil pour le moment. Analysez une plante pour recevoir des recommandations.'**
  String get tipsEmpty;

  /// No description provided for @tipsAnalyze.
  ///
  /// In fr, this message translates to:
  /// **'Analyser une plante'**
  String get tipsAnalyze;

  /// No description provided for @tipsOffline.
  ///
  /// In fr, this message translates to:
  /// **'Les conseils nécessitent une connexion Internet.'**
  String get tipsOffline;

  /// No description provided for @tipsLoadMore.
  ///
  /// In fr, this message translates to:
  /// **'Charger plus'**
  String get tipsLoadMore;

  /// No description provided for @tipsDetailTitle.
  ///
  /// In fr, this message translates to:
  /// **'Conseil'**
  String get tipsDetailTitle;

  /// No description provided for @tipsSeeDiagnostic.
  ///
  /// In fr, this message translates to:
  /// **'Voir le diagnostic'**
  String get tipsSeeDiagnostic;

  /// No description provided for @feedbackApplied.
  ///
  /// In fr, this message translates to:
  /// **'Appliqué'**
  String get feedbackApplied;

  /// No description provided for @selectEmptyLabel.
  ///
  /// In fr, this message translates to:
  /// **'Aucune'**
  String get selectEmptyLabel;

  /// No description provided for @searchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get searchHint;

  /// No description provided for @errorUnauthorized.
  ///
  /// In fr, this message translates to:
  /// **'Authentification requise. Veuillez vous reconnecter.'**
  String get errorUnauthorized;

  /// No description provided for @errorForbidden.
  ///
  /// In fr, this message translates to:
  /// **'Accès refusé.'**
  String get errorForbidden;

  /// No description provided for @errorValidation.
  ///
  /// In fr, this message translates to:
  /// **'Les données saisies sont invalides.'**
  String get errorValidation;

  /// No description provided for @errorRateLimited.
  ///
  /// In fr, this message translates to:
  /// **'Trop de requêtes. Veuillez patienter avant de réessayer.'**
  String get errorRateLimited;

  /// No description provided for @errorUploadInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Le fichier envoyé est invalide.'**
  String get errorUploadInvalid;

  /// No description provided for @errorPaymentFailed.
  ///
  /// In fr, this message translates to:
  /// **'Le paiement a échoué. Veuillez réessayer.'**
  String get errorPaymentFailed;

  /// No description provided for @errorInvalidSignature.
  ///
  /// In fr, this message translates to:
  /// **'La signature de la requête est invalide.'**
  String get errorInvalidSignature;

  /// No description provided for @errorInternal.
  ///
  /// In fr, this message translates to:
  /// **'Le serveur a rencontré une erreur. Veuillez réessayer.'**
  String get errorInternal;

  /// No description provided for @splashLoading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement'**
  String get splashLoading;

  /// No description provided for @homeCropFallback.
  ///
  /// In fr, this message translates to:
  /// **'Culture {cropId}'**
  String homeCropFallback(String cropId);

  /// No description provided for @cycleInvalidTransition.
  ///
  /// In fr, this message translates to:
  /// **'Transition de statut non autorisée.'**
  String get cycleInvalidTransition;

  /// No description provided for @farmPositionInvalid.
  ///
  /// In fr, this message translates to:
  /// **'La position de l\'exploitation est invalide.'**
  String get farmPositionInvalid;

  /// No description provided for @plotGeometryInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Le tracé de la parcelle est invalide.'**
  String get plotGeometryInvalid;

  /// No description provided for @soilSandy.
  ///
  /// In fr, this message translates to:
  /// **'Sableux'**
  String get soilSandy;

  /// No description provided for @soilLoam.
  ///
  /// In fr, this message translates to:
  /// **'Limoneux'**
  String get soilLoam;

  /// No description provided for @soilClay.
  ///
  /// In fr, this message translates to:
  /// **'Argileux'**
  String get soilClay;

  /// No description provided for @soilLaterite.
  ///
  /// In fr, this message translates to:
  /// **'Latéritique'**
  String get soilLaterite;

  /// No description provided for @soilOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get soilOther;

  /// No description provided for @irrigationRainfed.
  ///
  /// In fr, this message translates to:
  /// **'Pluvial'**
  String get irrigationRainfed;

  /// No description provided for @irrigationDrip.
  ///
  /// In fr, this message translates to:
  /// **'Goutte-à-goutte'**
  String get irrigationDrip;

  /// No description provided for @irrigationGravity.
  ///
  /// In fr, this message translates to:
  /// **'Gravitaire'**
  String get irrigationGravity;

  /// No description provided for @irrigationWell.
  ///
  /// In fr, this message translates to:
  /// **'Puits'**
  String get irrigationWell;

  /// No description provided for @irrigationOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get irrigationOther;

  /// No description provided for @mediaUploadMultipartUnsupported.
  ///
  /// In fr, this message translates to:
  /// **'L\'envoi multipart n\'est pas pris en charge pour les photos.'**
  String get mediaUploadMultipartUnsupported;

  /// No description provided for @mediaUploadMethodUnsupported.
  ///
  /// In fr, this message translates to:
  /// **'Méthode d\'envoi non prise en charge.'**
  String get mediaUploadMethodUnsupported;

  /// No description provided for @mediaUploadUrlMissing.
  ///
  /// In fr, this message translates to:
  /// **'L\'URL d\'envoi est manquante.'**
  String get mediaUploadUrlMissing;

  /// No description provided for @diagnosticPhotoProcessingFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de traiter cette photo.'**
  String get diagnosticPhotoProcessingFailed;

  /// No description provided for @diagnosticPhotoUploadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'envoyer cette photo.'**
  String get diagnosticPhotoUploadFailed;

  /// No description provided for @month01.
  ///
  /// In fr, this message translates to:
  /// **'janvier'**
  String get month01;

  /// No description provided for @month02.
  ///
  /// In fr, this message translates to:
  /// **'février'**
  String get month02;

  /// No description provided for @month03.
  ///
  /// In fr, this message translates to:
  /// **'mars'**
  String get month03;

  /// No description provided for @month04.
  ///
  /// In fr, this message translates to:
  /// **'avril'**
  String get month04;

  /// No description provided for @month05.
  ///
  /// In fr, this message translates to:
  /// **'mai'**
  String get month05;

  /// No description provided for @month06.
  ///
  /// In fr, this message translates to:
  /// **'juin'**
  String get month06;

  /// No description provided for @month07.
  ///
  /// In fr, this message translates to:
  /// **'juillet'**
  String get month07;

  /// No description provided for @month08.
  ///
  /// In fr, this message translates to:
  /// **'août'**
  String get month08;

  /// No description provided for @month09.
  ///
  /// In fr, this message translates to:
  /// **'septembre'**
  String get month09;

  /// No description provided for @month10.
  ///
  /// In fr, this message translates to:
  /// **'octobre'**
  String get month10;

  /// No description provided for @month11.
  ///
  /// In fr, this message translates to:
  /// **'novembre'**
  String get month11;

  /// No description provided for @month12.
  ///
  /// In fr, this message translates to:
  /// **'décembre'**
  String get month12;

  /// No description provided for @errorQuotaExceededNoLimit.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez atteint la limite de votre formule.'**
  String get errorQuotaExceededNoLimit;

  /// No description provided for @errorInferenceUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Le service d\'analyse est momentanément indisponible. Réessayez plus tard.'**
  String get errorInferenceUnavailable;

  /// No description provided for @errorInferenceRateLimited.
  ///
  /// In fr, this message translates to:
  /// **'Le service d\'analyse est momentanément saturé. Réessayez plus tard.'**
  String get errorInferenceRateLimited;

  /// No description provided for @errorInferenceInvalidResponse.
  ///
  /// In fr, this message translates to:
  /// **'L\'analyse n\'a pas pu être interprétée. Réessayez plus tard.'**
  String get errorInferenceInvalidResponse;

  /// No description provided for @errorInferenceNotAPlant.
  ///
  /// In fr, this message translates to:
  /// **'Photo non exploitable : prenez une photo nette d\'une feuille.'**
  String get errorInferenceNotAPlant;

  /// No description provided for @errorInferenceDailyLimit.
  ///
  /// In fr, this message translates to:
  /// **'Le nombre maximal d\'analyses automatiques pour aujourd\'hui est atteint. Réessayez demain.'**
  String get errorInferenceDailyLimit;

  /// No description provided for @errorSlowLoading.
  ///
  /// In fr, this message translates to:
  /// **'Ça prend plus de temps que prévu'**
  String get errorSlowLoading;

  /// No description provided for @diagnosticPhotoCompressionTimeout.
  ///
  /// In fr, this message translates to:
  /// **'Le traitement de cette photo prend trop de temps. Veuillez réessayer.'**
  String get diagnosticPhotoCompressionTimeout;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
