// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'GonaTa';

  @override
  String get loginTitle => 'Connexion';

  @override
  String get phoneLabel => 'Numéro de téléphone';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get rememberMe => 'Se souvenir de moi';

  @override
  String get forgotPassword => 'Mot de passe oublié';

  @override
  String get signIn => 'Se connecter';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get phoneInvalid => 'Veuillez saisir un numéro de téléphone valide.';

  @override
  String get passwordRequired => 'Veuillez saisir votre mot de passe.';

  @override
  String get forgotPasswordTitle => 'Mot de passe oublié';

  @override
  String get forgotPasswordInstructions =>
      'Saisissez votre numéro de téléphone pour recevoir un code de vérification.';

  @override
  String get sendCode => 'Envoyer le code';

  @override
  String get otpCodeLabel => 'Code de vérification';

  @override
  String get otpCodeHint => 'Code à 6 chiffres';

  @override
  String get newPasswordLabel => 'Nouveau mot de passe';

  @override
  String get confirmPasswordLabel => 'Confirmation du mot de passe';

  @override
  String get changePassword => 'Changer le mot de passe';

  @override
  String get resendCode => 'Renvoyer le code';

  @override
  String get codeRequired => 'Veuillez saisir le code reçu.';

  @override
  String get codeInvalidLength => 'Le code doit contenir 6 chiffres.';

  @override
  String get passwordMinLength =>
      'Le mot de passe doit contenir au moins 8 caractères.';

  @override
  String get passwordMismatch => 'Les mots de passe ne correspondent pas.';

  @override
  String get resetSuccess =>
      'Votre mot de passe a été modifié. Vous pouvez vous connecter.';

  @override
  String get codeSent => 'Un code de vérification a été envoyé.';

  @override
  String get backToLogin => 'Retour à la connexion';

  @override
  String get authErrorInvalidCredentials => 'Identifiants incorrects.';

  @override
  String get authErrorPhoneNotVerified =>
      'Votre numéro de téléphone n\'est pas encore vérifié.';

  @override
  String get authErrorOtpInvalid =>
      'Le code de vérification est invalide ou expiré.';

  @override
  String get authErrorRateLimited =>
      'Trop de tentatives. Veuillez patienter avant de réessayer.';

  @override
  String get authErrorPhoneAlreadyUsed =>
      'Ce numéro de téléphone est déjà utilisé.';

  @override
  String get authErrorNetwork =>
      'Impossible de joindre le serveur. Vérifiez votre connexion internet.';

  @override
  String get authErrorTimeout =>
      'Le serveur met trop de temps à répondre. Réessayez.';

  @override
  String get authErrorGeneric => 'Une erreur est survenue. Veuillez réessayer.';

  @override
  String get authErrorInvalidPhone =>
      'Veuillez saisir un numéro de téléphone valide.';

  @override
  String get authErrorAccountDisabled =>
      'Votre compte est désactivé. Contactez le support.';

  @override
  String get errorNetwork =>
      'Impossible de joindre le serveur. Vérifiez votre connexion internet.';

  @override
  String get errorServiceUnavailable =>
      'Le serveur est momentanément indisponible. Réessayez dans quelques minutes.';

  @override
  String get errorGeneric => 'Une erreur est survenue. Veuillez réessayer.';

  @override
  String get retry => 'Réessayer';

  @override
  String get navHome => 'Accueil';

  @override
  String get navFarms => 'Champs';

  @override
  String get navScan => 'Scanner';

  @override
  String get navTips => 'Conseils';

  @override
  String get navMore => 'Plus';

  @override
  String get navProfile => 'Profil';

  @override
  String get homeGreeting => 'Bonjour';

  @override
  String homeGreetingSemantic(String name) {
    return 'Bonjour, $name';
  }

  @override
  String get homeNameFallback => 'Agriculteur';

  @override
  String get homeProfileSemantic => 'Mon profil';

  @override
  String homeSyncUpToDate(String lastSync) {
    return 'À jour · $lastSync';
  }

  @override
  String get homeSyncSyncing => 'Synchronisation…';

  @override
  String homeWeatherCondition(String percent) {
    return 'Pluie probable : $percent %';
  }

  @override
  String homeWeatherWind(String speed) {
    return 'Vent $speed km/h';
  }

  @override
  String get homeWeatherSoilGood => 'Sol propice';

  @override
  String get homeWeatherSoilDry => 'Sol sec';

  @override
  String get homeWeatherSoilWet => 'Sol humide';

  @override
  String get homeDemoData => 'Données de démonstration';

  @override
  String get homeDiagnosticCardTitle => 'Diagnostic santé des plantes';

  @override
  String get homeDiagnosticCardBody =>
      'Identifiez maladies et ravageurs à partir d\'une photo.';

  @override
  String get homeDiagnosticAction => 'Analyser une plante';

  @override
  String homeDiagnosticRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il vous reste $count diagnostics ce mois-ci',
      one: 'Il vous reste 1 diagnostic ce mois-ci',
      zero: 'Il ne vous reste aucun diagnostic ce mois-ci',
    );
    return '$_temp0';
  }

  @override
  String get homeDiagnosticRemainingPrefix => 'Il vous reste';

  @override
  String homeDiagnosticRemainingSuffix(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'diagnostics ce mois-ci',
      one: 'diagnostic ce mois-ci',
    );
    return '$_temp0';
  }

  @override
  String get homeDiagnosticUnlimited => 'Diagnostics illimités ce mois-ci';

  @override
  String get homeActiveCyclesTitle => 'Mes cultures en cours';

  @override
  String get homeActiveCyclesEmpty =>
      'Aucune culture en cours. Ajoutez un cycle dans une de vos parcelles.';

  @override
  String get homeActiveCyclesSeeFarms => 'Voir mes champs';

  @override
  String homeCycleSownAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Semé il y a $count jours',
      one: 'Semé il y a 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get homeCycleSownToday => 'Semé aujourd\'hui';

  @override
  String homeCycleSowingIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Semis prévu dans $count jours',
      one: 'Semis prévu dans 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get homeCycleSowingToday => 'Semis prévu aujourd\'hui';

  @override
  String homeCycleHarvestIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Récolte dans $count jours',
      one: 'Récolte dans 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get homeCycleHarvestToday => 'Récolte prévue aujourd\'hui';

  @override
  String homeCycleHarvestLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Récolte en retard de $count jours',
      one: 'Récolte en retard de 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get homeCycleDatesMissing => 'Dates à renseigner';

  @override
  String get homeShortcutsTitle => 'Raccourcis';

  @override
  String get homeRecentActivitiesTitle => 'Dernières activités';

  @override
  String homeActivityCropPlot(String crop, String plot) {
    return '$crop · $plot';
  }

  @override
  String get homeStartTitle => 'Bienvenue sur GonaTa';

  @override
  String get homeStartBody =>
      'Commencez par créer votre première exploitation.';

  @override
  String get homeStartAction => 'Créer mon exploitation';

  @override
  String get homeShortcutAddActivity => 'Ajouter une activité';

  @override
  String get homeShortcutAddHarvest => 'Enregistrer une récolte';

  @override
  String get homeShortcutNewFarm => 'Nouvelle exploitation';

  @override
  String get homeShortcutNoCycleTitle => 'Aucun cycle en cours';

  @override
  String get homeShortcutNoCycleBody =>
      'Ajoutez un cycle dans une de vos parcelles pour enregistrer une activité ou une récolte.';

  @override
  String get homeShortcutGoFarms => 'Voir mes champs';

  @override
  String get homeShortcutChooseCycle => 'Choisir un cycle';

  @override
  String get diagnosticComingSoon => 'Le diagnostic arrive à l\'étape suivante';

  @override
  String get profileLanguage => 'Langue';

  @override
  String get profileUsage => 'Mon utilisation';

  @override
  String get profileQuotaPlots => 'parcelles';

  @override
  String get profileQuotaDiagnostics => 'diagnostics ce mois-ci';

  @override
  String get profileQuotaStorage => 'stockage en Mo';

  @override
  String get profileQuotaLlm => 'messages de l\'assistant';

  @override
  String get profileQuotaVideo => 'analyses vidéo';

  @override
  String profileQuotaUnknown(String metric) {
    return 'Utilisation ($metric)';
  }

  @override
  String get profileUnlimited => 'Illimité';

  @override
  String get profileLogout => 'Se déconnecter';

  @override
  String get profileLogoutMessage => 'Voulez-vous vraiment vous déconnecter ?';

  @override
  String get profileLogoutCancel => 'Annuler';

  @override
  String get profileCachedData => 'Données en cache';

  @override
  String get farmsTitle => 'Mes exploitations';

  @override
  String get farmsEmpty => 'Aucune exploitation pour le moment.';

  @override
  String get farmAdd => 'Ajouter une exploitation';

  @override
  String get farmCreateTitle => 'Nouvelle exploitation';

  @override
  String get farmEditTitle => 'Modifier l\'exploitation';

  @override
  String get farmNameLabel => 'Nom de l\'exploitation';

  @override
  String get farmVillageLabel => 'Village';

  @override
  String get farmRegionLabel => 'Région';

  @override
  String get farmRegionNone => 'Aucune région';

  @override
  String get farmNameLength =>
      'Le nom doit contenir entre 2 et 120 caractères.';

  @override
  String get farmSave => 'Enregistrer';

  @override
  String get farmEdit => 'Modifier';

  @override
  String get farmDelete => 'Supprimer';

  @override
  String get farmDeleteTitle => 'Supprimer l\'exploitation ?';

  @override
  String get farmDeleteMessage =>
      'Cette action supprimera aussi toutes les parcelles associées.';

  @override
  String get farmDetailsTitle => 'Exploitation';

  @override
  String get farmNotFound => 'Exploitation introuvable.';

  @override
  String get plotAdd => 'Ajouter une parcelle';

  @override
  String get plotsTitle => 'Parcelles';

  @override
  String get plotsEmpty => 'Aucune parcelle pour le moment.';

  @override
  String get plotCreateTitle => 'Nouvelle parcelle';

  @override
  String get plotEditTitle => 'Modifier la parcelle';

  @override
  String get plotNameLabel => 'Nom de la parcelle';

  @override
  String get plotNameLength =>
      'Le nom doit contenir entre 2 et 120 caractères.';

  @override
  String get plotAreaLabel => 'Surface (hectares)';

  @override
  String get plotAreaHint => 'Ex. 2,5';

  @override
  String get plotAreaInvalid =>
      'La surface doit être supérieure à 0 et au plus 10000.';

  @override
  String get plotSoilLabel => 'Type de sol';

  @override
  String get plotIrrigationLabel => 'Irrigation';

  @override
  String get plotDeleteTitle => 'Supprimer la parcelle ?';

  @override
  String get plotDeleteMessage =>
      'Voulez-vous vraiment supprimer cette parcelle ?';

  @override
  String get plotDetailsTitle => 'Parcelle';

  @override
  String get plotNotFound => 'Parcelle introuvable.';

  @override
  String get plotCyclesTitle => 'Cycles de culture';

  @override
  String get plotDiagnosticsTitle => 'Diagnostics';

  @override
  String get comingSoon => 'Disponible prochainement';

  @override
  String get cancel => 'Annuler';

  @override
  String get errorTimeout =>
      'Le serveur met trop de temps à répondre. Réessayez.';

  @override
  String get errorNotFound => 'L\'élément demandé est introuvable.';

  @override
  String get errorConflict =>
      'Cette action entre en conflit avec des données existantes.';

  @override
  String errorQuotaExceeded(String limit) {
    return 'Vous avez atteint la limite de votre formule ($limit parcelles).';
  }

  @override
  String get diagnosticNewTitle => 'Nouveau diagnostic';

  @override
  String get diagnosticTipsTitle => 'Conseils pour une bonne photo';

  @override
  String get diagnosticTipClose =>
      'Photographiez de près une feuille ou un fruit touché';

  @override
  String get diagnosticTipLight => 'Préférez la lumière du jour, sans ombre';

  @override
  String get diagnosticTipOnePlant =>
      'Une seule plante par photo, jusqu\'à 3 photos';

  @override
  String get diagnosticCropPlaceholder => 'Choisir une culture';

  @override
  String get diagnosticPlotPlaceholder => 'Choisir une parcelle';

  @override
  String get diagnosticNoPlots => 'Aucune parcelle';

  @override
  String get diagnosticAnalyzeHint => 'Ajoutez au moins une photo.';

  @override
  String get diagnosticCropLabel => 'Culture (facultatif)';

  @override
  String get diagnosticPlotLabel => 'Parcelle (facultatif)';

  @override
  String get diagnosticPlotNotSynced =>
      'Cette parcelle n\'est pas encore synchronisée. Connectez-vous à Internet puis réessayez.';

  @override
  String get diagnosticPhotosTitle => 'Photos';

  @override
  String get diagnosticTakePhoto => 'Prendre une photo';

  @override
  String get diagnosticChooseGallery => 'Choisir dans la galerie';

  @override
  String get diagnosticAnalyze => 'Analyser';

  @override
  String get diagnosticPhotoUnsupported =>
      'Format d\'image non pris en charge.';

  @override
  String get diagnosticPhotoError => 'Impossible de traiter cette photo.';

  @override
  String get diagnosticPhotoDelete => 'Supprimer la photo';

  @override
  String get diagnosticPhotoAdd => 'Ajouter une photo';

  @override
  String get diagnosticQuotaReached =>
      'Vous avez atteint la limite de diagnostics de ce mois';

  @override
  String get diagnosticUploading => 'Envoi des photos…';

  @override
  String get diagnosticExitTitle => 'Quitter l\'envoi ?';

  @override
  String get diagnosticExitMessage =>
      'L\'envoi est en cours. Voulez-vous vraiment quitter ?';

  @override
  String get diagnosticExitConfirm => 'Quitter';

  @override
  String get diagnosticResultTitle => 'Résultat du diagnostic';

  @override
  String get diagnosticDemoBanner =>
      'Résultat de démonstration : l\'analyse est simulée.';

  @override
  String get diagnosticAiBanner =>
      'Analyse automatique par IA : à confirmer par un technicien agricole avant tout traitement.';

  @override
  String get diagnosticProcessing => 'Analyse en cours…';

  @override
  String get diagnosticProcessingHint => 'Cela prend quelques secondes';

  @override
  String get diagnosticOtherPossibilities => 'Autres possibilités';

  @override
  String get diagnosticAdvice => 'Conseils';

  @override
  String get diagnosticTechnician =>
      'Consultez un technicien agricole avant tout traitement.';

  @override
  String get diagnosticHealthy => 'Culture saine';

  @override
  String get diagnosticExpertReview => 'Un expert vérifie ce résultat';

  @override
  String get diagnosticProvisional => 'Prédictions provisoires';

  @override
  String get diagnosticFailed => 'L\'analyse a échoué.';

  @override
  String get diagnosticNewDiagnostic => 'Nouveau diagnostic';

  @override
  String get diagnosticTimeout => 'L\'analyse prend plus de temps que prévu';

  @override
  String get diagnosticRefresh => 'Actualiser';

  @override
  String get diagnosticFeedbackQuestion => 'Ce conseil vous a-t-il été utile ?';

  @override
  String get diagnosticFeedbackYes => 'Oui';

  @override
  String get diagnosticFeedbackNo => 'Non';

  @override
  String get diagnosticFeedbackThanks => 'Merci pour votre retour.';

  @override
  String get diagnosticDelete => 'Supprimer ce diagnostic';

  @override
  String get diagnosticDeleteTitle => 'Supprimer le diagnostic ?';

  @override
  String get diagnosticDeleteMessage =>
      'Voulez-vous vraiment supprimer ce diagnostic ?';

  @override
  String get diagnosticSeverityLow => 'Faible';

  @override
  String get diagnosticSeverityMedium => 'Moyenne';

  @override
  String get diagnosticSeverityHigh => 'Élevée';

  @override
  String diagnosticConfidence(String percent) {
    return 'Confiance $percent %';
  }

  @override
  String get diagnosticStepCultural => 'Pratiques culturales';

  @override
  String get diagnosticStepBiological => 'Lutte biologique';

  @override
  String get diagnosticStepChemical => 'Traitement';

  @override
  String get diagnosticStepPrevention => 'Prévention';

  @override
  String get diagnosticsHistoryTitle => 'Mes diagnostics';

  @override
  String get diagnosticsHistorySeeAll => 'Tout voir';

  @override
  String get diagnosticsHistoryEmpty => 'Aucun diagnostic pour l\'instant';

  @override
  String get diagnosticsHistoryNew => 'Faire un diagnostic';

  @override
  String get diagnosticsHistoryUntitled => 'Analyse en cours…';

  @override
  String get diagnosticsOfflineHint =>
      'Disponible avec une connexion Internet.';

  @override
  String get diagnosticsLatestTitle => 'Derniers diagnostics';

  @override
  String get diagnosticsHistoryDelete => 'Supprimer';

  @override
  String get diagnosticStatusDone => 'Terminé';

  @override
  String get diagnosticStatusNeedsReview => 'À vérifier';

  @override
  String get diagnosticStatusFailed => 'Échec';

  @override
  String get diagnosticStatusInProgress => 'En cours';

  @override
  String get profileDiagnostics => 'Mes diagnostics';

  @override
  String get adminNavOverview => 'Tableau de bord';

  @override
  String get adminNavYields => 'Rendements';

  @override
  String get adminOverviewTitle => 'Tableau de bord';

  @override
  String get adminActiveUsers => 'Utilisateurs actifs (30 jours)';

  @override
  String get adminDiagnostics => 'Diagnostics (30 jours)';

  @override
  String get adminTrackedArea => 'Surface suivie';

  @override
  String adminHectares(String value) {
    return '$value ha';
  }

  @override
  String get adminAdoption => 'Adoption par région';

  @override
  String adminUsersPlots(String users, String plots) {
    return '$users utilisateurs · $plots parcelles';
  }

  @override
  String get adminMaskedRegion => 'Données masquées (moins de 5 utilisateurs)';

  @override
  String get adminPrivacyTitle => 'Protection des données';

  @override
  String get adminPrivacyBody =>
      'Les valeurs concernant moins de 5 cycles ou moins de 3 agriculteurs sont masquées automatiquement. Aucune donnée individuelle n\'est jamais affichée.';

  @override
  String get adminAccessDenied => 'Accès réservé à l\'administration.';

  @override
  String get adminYieldsTitle => 'Rendements';

  @override
  String get adminFilterCrop => 'Culture';

  @override
  String get adminFilterRegion => 'Région';

  @override
  String get adminFilterSeason => 'Saison';

  @override
  String get adminFilterYear => 'Année';

  @override
  String get adminFilterAll => 'Toutes';

  @override
  String get adminSeasonRainy => 'Saison des pluies';

  @override
  String get adminSeasonDry => 'Saison sèche';

  @override
  String adminYieldTitle(String crop, String region) {
    return '$crop · $region';
  }

  @override
  String adminYieldSeason(String season, String year) {
    return '$season $year';
  }

  @override
  String adminYieldUnit(String value) {
    return '$value kg/ha';
  }

  @override
  String adminYieldMinMax(String min, String max) {
    return 'min $min · max $max kg/ha';
  }

  @override
  String adminYieldCyclesFarmers(String cycles, String farmers) {
    return '$cycles cycles · $farmers agriculteurs';
  }

  @override
  String get adminYieldMasked =>
      'Données masquées : échantillon trop petit pour protéger les agriculteurs';

  @override
  String get adminYieldEmpty => 'Aucune donnée pour ces filtres';

  @override
  String get registerTitle => 'Créer un compte';

  @override
  String get fullNameLabel => 'Nom complet';

  @override
  String get fullNameLength =>
      'Le nom complet doit contenir entre 2 et 120 caractères.';

  @override
  String get lastNameLabel => 'Nom';

  @override
  String get firstNameLabel => 'Prénom';

  @override
  String get lastNameLength => 'Le nom doit contenir entre 1 et 60 caractères.';

  @override
  String get firstNameLength =>
      'Le prénom doit contenir entre 1 et 60 caractères.';

  @override
  String get passwordLength =>
      'Le mot de passe doit contenir entre 8 et 128 caractères.';

  @override
  String get passwordRules => 'Au moins 8 caractères et au plus 128.';

  @override
  String get registerTermsConsent => 'J\'accepte les conditions d\'utilisation';

  @override
  String get registerPrivacyConsent =>
      'J\'accepte la politique de confidentialité';

  @override
  String get registerDataSharingConsent =>
      'J\'accepte de partager mes données agricoles anonymisées avec l\'administration pour orienter les politiques agricoles';

  @override
  String get registerResearchConsent =>
      'J\'autorise l\'utilisation de mes photos pour améliorer l\'intelligence artificielle';

  @override
  String get readAction => 'Lire';

  @override
  String get registerSubmit => 'Créer mon compte';

  @override
  String get registerAlreadyAccount => 'Déjà un compte ?';

  @override
  String get legalTermsTitle => 'Conditions d\'utilisation';

  @override
  String get legalPrivacyTitle => 'Politique de confidentialité';

  @override
  String get legalProvisionalBanner =>
      'Texte provisoire : le document juridique définitif sera publié avant le lancement.';

  @override
  String get legalTermsParagraph1 =>
      'Ces conditions décrivent les règles d\'utilisation de GonaTa. Le document définitif précisera les droits et les obligations de chaque utilisateur.';

  @override
  String get legalTermsParagraph2 =>
      'En utilisant l\'application, vous vous engagez à fournir des informations exactes et à respecter les usages prévus du service.';

  @override
  String get legalPrivacyParagraph1 =>
      'Cette politique explique quelles données sont collectées et comment elles sont protégées. Le document définitif détaillera les finalités et les durées de conservation.';

  @override
  String get legalPrivacyParagraph2 =>
      'Vos données personnelles ne sont jamais vendues. Vous pourrez exercer vos droits d\'accès, de rectification et de suppression auprès du support.';

  @override
  String get otpVerifyPhoneTitle => 'Vérifiez votre numéro';

  @override
  String get otpLoginTitle => 'Connexion par SMS';

  @override
  String otpInstructions(String phone) {
    return 'Saisissez le code à 6 chiffres envoyé au $phone.';
  }

  @override
  String get otpValidate => 'Valider';

  @override
  String get otpChangePhone => 'Corriger le numéro';

  @override
  String get noAccountYet => 'Pas encore de compte ?';

  @override
  String get back => 'Retour';

  @override
  String get loginVerifyPhone => 'Vérifier mon numéro';

  @override
  String get loginReceiveSmsCode => 'Recevoir un code par SMS';

  @override
  String get loginPhoneNotVerifiedHint => 'Numéro pas encore vérifié ?';

  @override
  String get profilePrivacyTitle => 'Confidentialité et données';

  @override
  String get profilePrivacyConsents => 'Mes consentements';

  @override
  String get profilePrivacyExport => 'Exporter mes données';

  @override
  String get profilePrivacyDelete => 'Supprimer mon compte';

  @override
  String get privacyExportSuccess => 'Vos données ont été exportées.';

  @override
  String get privacyExportError =>
      'Impossible d\'exporter vos données. Veuillez réessayer.';

  @override
  String get privacyConsentsLoadError =>
      'Impossible de charger vos consentements.';

  @override
  String get privacyConsentUpdateError =>
      'Impossible de mettre à jour ce consentement.';

  @override
  String get privacyAccepted => 'Accepté';

  @override
  String get privacyNotAccepted => 'Non accepté';

  @override
  String get privacyDataSharingLabel =>
      'Partage de données anonymisées avec l\'administration';

  @override
  String get privacyResearchLabel =>
      'Utilisation de mes photos pour la recherche';

  @override
  String get privacyDeleteTitle => 'Supprimer mon compte';

  @override
  String get privacyDeleteErasedTitle => 'Ce qui sera effacé';

  @override
  String get privacyDeleteErasedIdentity =>
      'Votre nom, votre téléphone et vos notes sont anonymisés';

  @override
  String get privacyDeleteErasedMedia => 'Vos photos et vidéos sont supprimées';

  @override
  String get privacyDeleteErasedFinal => 'Cette action est définitive';

  @override
  String get privacyDeleteKeptTitle => 'Ce qui est conservé de façon anonyme';

  @override
  String get privacyDeleteKeptStats =>
      'Les statistiques de rendement agrégées, sans aucune donnée personnelle';

  @override
  String get privacyDeleteConfirmation => 'SUPPRIMER MON COMPTE';

  @override
  String privacyDeleteFieldLabel(String confirmation) {
    return 'Tapez $confirmation pour confirmer';
  }

  @override
  String get privacyDeleteConfirm => 'Supprimer définitivement';

  @override
  String get privacyDeleteSuccess => 'Votre compte a été supprimé';

  @override
  String get privacyDeleteError =>
      'Impossible de supprimer votre compte. Veuillez réessayer.';

  @override
  String get privacyOwnerConflict =>
      'Vous êtes le seul propriétaire d\'une organisation qui compte d\'autres membres. Transférez ou supprimez-la avant de supprimer votre compte.';

  @override
  String syncBannerFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifications refusées par le serveur',
      one: '1 modification refusée par le serveur',
      zero: 'Aucune modification refusée par le serveur',
    );
    return '$_temp0';
  }

  @override
  String get syncOffline => 'Hors connexion';

  @override
  String syncPendingBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifications en attente d\'envoi',
      one: '1 modification en attente d\'envoi',
      zero: 'Aucune modification en attente d\'envoi',
    );
    return '$_temp0';
  }

  @override
  String get syncErrorBanner => 'La synchronisation a rencontré une erreur.';

  @override
  String get syncInProgress => 'Synchronisation en cours…';

  @override
  String get syncSectionTitle => 'Synchronisation';

  @override
  String get syncLastTitle => 'Dernière synchronisation';

  @override
  String get syncNever => 'jamais';

  @override
  String get syncJustNow => 'à l\'instant';

  @override
  String syncMinutesAgo(int count) {
    return 'il y a $count min';
  }

  @override
  String syncHoursAgo(int count) {
    return 'il y a $count h';
  }

  @override
  String get syncYesterday => 'hier';

  @override
  String syncDaysAgo(int count) {
    return 'il y a $count jours';
  }

  @override
  String syncPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifications en attente',
      one: '1 modification en attente',
      zero: 'Aucune modification en attente',
    );
    return '$_temp0';
  }

  @override
  String syncFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifications en échec',
      one: '1 modification en échec',
      zero: 'Aucune modification en échec',
    );
    return '$_temp0';
  }

  @override
  String get syncNowButton => 'Synchroniser maintenant';

  @override
  String get syncFailedTitle => 'Modifications en échec';

  @override
  String get syncFailedEmpty => 'Aucune modification en échec.';

  @override
  String get syncRetryAll => 'Tout réessayer';

  @override
  String get syncEntityFarm => 'Exploitation';

  @override
  String get syncEntityPlot => 'Parcelle';

  @override
  String get syncOperationUpsert => 'Modification';

  @override
  String get syncOperationDelete => 'Suppression';

  @override
  String get syncDeletedItem => 'Élément supprimé';

  @override
  String get syncDiscard => 'Abandonner';

  @override
  String get syncDiscardTitle => 'Abandonner cette modification ?';

  @override
  String get syncDiscardConfirmed =>
      'La modification sera perdue et la version du serveur remplacera la version locale.';

  @override
  String get syncDiscardUnconfirmed =>
      'L\'élément sera supprimé définitivement de cet appareil.';

  @override
  String get syncDiscardDelete => 'L\'élément sera restauré depuis le serveur.';

  @override
  String get syncDiscardConfirm => 'Abandonner';

  @override
  String get syncUnknownError => 'Refusée par le serveur.';

  @override
  String get cycleAdd => 'Ajouter un cycle';

  @override
  String get plotCyclesEmpty =>
      'Aucun cycle pour cette parcelle. Ajoutez votre première culture.';

  @override
  String get plotTimelineLink => 'Voir l\'historique de la parcelle';

  @override
  String get cycleStatusPlanned => 'Prévu';

  @override
  String get cycleStatusGrowing => 'En cours';

  @override
  String get cycleStatusHarvested => 'Récolté';

  @override
  String get cycleStatusFailed => 'Échec';

  @override
  String get cycleSowingDate => 'Semis';

  @override
  String get cycleExpectedHarvestDate => 'Récolte prévue';

  @override
  String get cycleHarvestDate => 'Récolte';

  @override
  String get cycleVarietyLabel => 'Variété';

  @override
  String get cycleSeasonLabel => 'Saison';

  @override
  String get cycleNotesLabel => 'Notes';

  @override
  String get cycleCreateTitle => 'Nouveau cycle';

  @override
  String get cycleEditTitle => 'Modifier le cycle';

  @override
  String get cycleCropLabel => 'Culture';

  @override
  String get cycleCropRequired => 'Choisissez une culture.';

  @override
  String get cycleSowingDateLabel => 'Date de semis';

  @override
  String get cycleExpectedHarvestDateLabel => 'Date de récolte prévue';

  @override
  String get cycleExpectedHarvestHelp =>
      'Laissez vide pour un calcul automatique selon la culture';

  @override
  String get cycleDateHint => 'Choisir une date';

  @override
  String get cycleDateClear => 'Effacer la date';

  @override
  String get cycleDateInvalid =>
      'La date de récolte prévue ne peut pas précéder le semis.';

  @override
  String get cycleDateImplausible => 'Cette date n\'est pas plausible.';

  @override
  String get cycleInitialStatusLabel => 'Statut initial';

  @override
  String get cycleSave => 'Enregistrer';

  @override
  String get cycleNotFound => 'Cycle introuvable.';

  @override
  String get cycleBack => 'Retour';

  @override
  String get cycleDeleteTitle => 'Supprimer le cycle ?';

  @override
  String get cycleDeleteMessage =>
      'Les activités et récoltes de ce cycle seront aussi supprimées.';

  @override
  String get cycleStart => 'Démarrer le cycle';

  @override
  String get cycleFail => 'Déclarer un échec';

  @override
  String get cycleFailTitle => 'Déclarer un échec ?';

  @override
  String get cycleFailMessage =>
      'Le cycle sera marqué comme échoué. Cette action est définitive.';

  @override
  String get cycleAddHarvest => 'Enregistrer une récolte';

  @override
  String get cycleAddActivity => 'Ajouter une activité';

  @override
  String get cycleJournalTitle => 'Journal du cycle';

  @override
  String get cycleJournalEmpty => 'Aucune activité ni récolte pour ce cycle.';

  @override
  String get cycleJournalDeleteTitle => 'Supprimer cet élément ?';

  @override
  String get cycleJournalDeleteMessage =>
      'Cet élément sera supprimé du journal du cycle.';

  @override
  String get cycleSummaryTitle => 'Bilan';

  @override
  String get cycleSummaryArea => 'Surface';

  @override
  String get cycleSummaryTotalHarvest => 'Récolte totale';

  @override
  String get cycleSummaryYield => 'Rendement';

  @override
  String get cycleSummaryCosts => 'Coûts';

  @override
  String get cycleSummaryRevenue => 'Revenus';

  @override
  String get cycleSummaryMargin => 'Marge';

  @override
  String get cycleSummaryLocal => 'Calculé sur votre téléphone';

  @override
  String get cycleSummaryNoValue => '—';

  @override
  String get cycleQuality => 'Qualité';

  @override
  String get cycleSold => 'Vendu';

  @override
  String cycleComparison(String value, int count) {
    return 'Moyenne des autres agriculteurs : $value ($count cycles)';
  }

  @override
  String get activityCreateTitle => 'Nouvelle activité';

  @override
  String get activityEditTitle => 'Modifier l\'activité';

  @override
  String get activityTypeLabel => 'Type';

  @override
  String get activityDateLabel => 'Date';

  @override
  String get activityProductLabel => 'Produit';

  @override
  String get activityQuantityLabel => 'Quantité';

  @override
  String get activityUnitLabel => 'Unité';

  @override
  String get activityCostLabel => 'Coût (FCFA)';

  @override
  String get activityNotesLabel => 'Notes';

  @override
  String get activityQuantityInvalid =>
      'La quantité doit être positive ou nulle.';

  @override
  String get activityCostInvalid => 'Le coût doit être positif ou nul.';

  @override
  String get activityNotFound => 'Activité introuvable.';

  @override
  String get activitySave => 'Enregistrer';

  @override
  String get activityTypeSowing => 'Semis';

  @override
  String get activityTypeFertilizing => 'Fertilisation';

  @override
  String get activityTypeIrrigation => 'Irrigation';

  @override
  String get activityTypeWeeding => 'Désherbage';

  @override
  String get activityTypePesticide => 'Traitement';

  @override
  String get activityTypeHarvest => 'Récolte';

  @override
  String get activityTypeOther => 'Autre';

  @override
  String get harvestCreateTitle => 'Nouvelle récolte';

  @override
  String get harvestEditTitle => 'Modifier la récolte';

  @override
  String get harvestDateLabel => 'Date de récolte';

  @override
  String get harvestQuantityLabel => 'Quantité récoltée (kg)';

  @override
  String get harvestQualityLabel => 'Qualité';

  @override
  String get harvestSoldLabel => 'Quantité vendue (kg)';

  @override
  String get harvestPriceLabel => 'Prix moyen (FCFA/kg)';

  @override
  String harvestEstimatedRevenue(String amount) {
    return 'Revenu estimé : $amount';
  }

  @override
  String get harvestCloseCycle => 'Clôturer le cycle (récolte terminée)';

  @override
  String get harvestQuantityInvalid =>
      'La quantité récoltée doit être supérieure à 0.';

  @override
  String get harvestSoldInvalid =>
      'La quantité vendue ne peut pas dépasser la quantité récoltée.';

  @override
  String get harvestPriceInvalid => 'Le prix doit être positif ou nul.';

  @override
  String get harvestNotFound => 'Récolte introuvable.';

  @override
  String get harvestSave => 'Enregistrer';

  @override
  String get plotTimelineTitle => 'Historique de la parcelle';

  @override
  String get plotTimelineEmpty => 'Aucun événement pour cette parcelle.';

  @override
  String get plotTimelineDiagnosticsHint =>
      'Les diagnostics sont dans l\'onglet Diagnostics.';

  @override
  String get plotBoundaryTitle => 'Tracer la parcelle';

  @override
  String get plotBoundaryEditTitle => 'Modifier le tracé';

  @override
  String get plotBoundaryHint =>
      'Appuyez sur la carte pour ajouter les sommets du contour.';

  @override
  String get plotBoundaryAddPosition => 'Ajouter ma position';

  @override
  String get plotBoundaryCenterPosition => 'Centrer sur ma position';

  @override
  String get plotBoundaryFinish => 'Terminer';

  @override
  String get plotBoundaryDelete => 'Supprimer le tracé';

  @override
  String get plotBoundaryUndo => 'Annuler le dernier sommet';

  @override
  String get plotBoundaryClear => 'Tout effacer';

  @override
  String plotBoundaryVertexCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sommets',
      one: '1 sommet',
      zero: 'Aucun sommet',
    );
    return '$_temp0';
  }

  @override
  String plotBoundaryArea(String area) {
    return '≈ $area ha';
  }

  @override
  String get plotBoundaryValid => 'Tracé valide.';

  @override
  String get plotBoundaryTooFew => 'Ajoutez au moins 3 sommets distincts.';

  @override
  String get plotBoundarySelfIntersection =>
      'Le contour se croise. Corrigez le tracé.';

  @override
  String get plotBoundaryTooMany =>
      'Le tracé ne doit pas dépasser 500 sommets.';

  @override
  String get plotBoundaryZeroArea => 'La surface du tracé est nulle.';

  @override
  String get plotBoundaryAreaTooLarge =>
      'La surface ne doit pas dépasser 10 000 ha.';

  @override
  String get plotBoundaryOutOfBounds =>
      'Le tracé contient des coordonnées hors limites.';

  @override
  String get plotBoundaryComplexLimit =>
      'Cette limite est complexe : elle ne peut pas être modifiée dans l\'application.';

  @override
  String get plotBoundaryOpen => 'Tracer la parcelle';

  @override
  String get plotBoundaryModify => 'Modifier le tracé';

  @override
  String plotAreaCalculated(String area) {
    return 'Superficie calculée : $area (estimation, confirmée après synchronisation)';
  }

  @override
  String get mapAttribution => '© OpenStreetMap contributors';

  @override
  String get mapOffline => 'Fond de carte indisponible hors connexion';

  @override
  String get locationExplanation =>
      'GonaTa utilise votre position uniquement pour enregistrer les limites de votre parcelle.';

  @override
  String get locationContinue => 'Continuer';

  @override
  String get locationDenied => 'L\'accès à votre position a été refusé.';

  @override
  String get locationDeniedForever =>
      'L\'accès à votre position est refusé définitivement. Ouvrez les réglages de l\'application pour l\'autoriser.';

  @override
  String get locationServiceDisabled =>
      'Le service de localisation est désactivé. Activez-le pour utiliser votre position.';

  @override
  String get locationUnsupported =>
      'La géolocalisation n\'est pas prise en charge sur cet appareil.';

  @override
  String get locationTimeout =>
      'La position n\'a pas pu être obtenue à temps. Réessayez.';

  @override
  String get locationError =>
      'Impossible d\'obtenir votre position. Réessayez.';

  @override
  String locationAccuracy(String meters) {
    return 'Précision : $meters m';
  }

  @override
  String get locationAccuracyWarning =>
      'La précision est faible (plus de 30 m). Déplacez-vous vers un endroit dégagé.';

  @override
  String get locationOpenSettings => 'Ouvrir les réglages';

  @override
  String get locationSettingsUnavailable =>
      'Impossible d\'ouvrir les réglages de l\'application.';

  @override
  String get farmLocationLabel => 'Position de l\'exploitation';

  @override
  String get farmLocationUseCurrent => 'Utiliser ma position actuelle';

  @override
  String get farmLocationClear => 'Effacer la position';

  @override
  String get farmLocationRegistered => 'Position enregistrée';

  @override
  String get farmLocationHelp =>
      'Position facultative, utilisée pour situer l\'exploitation.';

  @override
  String get appearanceTitle => 'Apparence';

  @override
  String get appearanceSystem => 'Automatique';

  @override
  String get appearanceLight => 'Clair';

  @override
  String get appearanceDark => 'Sombre';

  @override
  String get hapticsTitle => 'Vibrations';

  @override
  String get hapticsDescription => 'Retour haptique lors des actions';

  @override
  String get moreAccountNotLoaded => 'Compte non chargé';

  @override
  String get moreTitle => 'Plus';

  @override
  String get moreDiagnostics => 'Historique des diagnostics';

  @override
  String get moreSync => 'Synchronisation';

  @override
  String get moreSyncUpToDate => 'À jour';

  @override
  String get moreSyncOffline => 'Hors connexion';

  @override
  String moreSyncPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifications en attente',
      one: '1 modification en attente',
      zero: 'Aucune modification en attente',
    );
    return '$_temp0';
  }

  @override
  String moreSyncFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count refusées',
      one: '1 refusée',
      zero: 'Aucune refusée',
    );
    return '$_temp0';
  }

  @override
  String get morePrivacy => 'Confidentialité et données';

  @override
  String get moreTerms => 'Conditions d\'utilisation';

  @override
  String get morePrivacyPolicy => 'Politique de confidentialité';

  @override
  String get tipsTitle => 'Conseils';

  @override
  String get tipsSoonTitle => 'Conseiller IA GonaTa';

  @override
  String get tipsSoonBadge => 'Bientôt';

  @override
  String get tipsSoonBody =>
      'Bientôt, posez vos questions agricoles à un assistant.';

  @override
  String get tipsRecommendationsTitle => 'Vos recommandations';

  @override
  String get tipsEmpty =>
      'Aucun conseil pour le moment. Analysez une plante pour recevoir des recommandations.';

  @override
  String get tipsAnalyze => 'Analyser une plante';

  @override
  String get tipsOffline => 'Les conseils nécessitent une connexion Internet.';

  @override
  String get tipsLoadMore => 'Charger plus';

  @override
  String get tipsDetailTitle => 'Conseil';

  @override
  String get tipsSeeDiagnostic => 'Voir le diagnostic';

  @override
  String get feedbackApplied => 'Appliqué';

  @override
  String get selectEmptyLabel => 'Aucune';

  @override
  String get searchHint => 'Rechercher';

  @override
  String get errorUnauthorized =>
      'Authentification requise. Veuillez vous reconnecter.';

  @override
  String get errorForbidden => 'Accès refusé.';

  @override
  String get errorValidation => 'Les données saisies sont invalides.';

  @override
  String get errorRateLimited =>
      'Trop de requêtes. Veuillez patienter avant de réessayer.';

  @override
  String get errorUploadInvalid => 'Le fichier envoyé est invalide.';

  @override
  String get errorPaymentFailed => 'Le paiement a échoué. Veuillez réessayer.';

  @override
  String get errorInvalidSignature =>
      'La signature de la requête est invalide.';

  @override
  String get errorInternal =>
      'Le serveur a rencontré une erreur. Veuillez réessayer.';

  @override
  String get splashLoading => 'Chargement';

  @override
  String homeCropFallback(String cropId) {
    return 'Culture $cropId';
  }

  @override
  String get cycleInvalidTransition => 'Transition de statut non autorisée.';

  @override
  String get farmPositionInvalid =>
      'La position de l\'exploitation est invalide.';

  @override
  String get plotGeometryInvalid => 'Le tracé de la parcelle est invalide.';

  @override
  String get soilSandy => 'Sableux';

  @override
  String get soilLoam => 'Limoneux';

  @override
  String get soilClay => 'Argileux';

  @override
  String get soilLaterite => 'Latéritique';

  @override
  String get soilOther => 'Autre';

  @override
  String get irrigationRainfed => 'Pluvial';

  @override
  String get irrigationDrip => 'Goutte-à-goutte';

  @override
  String get irrigationGravity => 'Gravitaire';

  @override
  String get irrigationWell => 'Puits';

  @override
  String get irrigationOther => 'Autre';

  @override
  String get mediaUploadMultipartUnsupported =>
      'L\'envoi multipart n\'est pas pris en charge pour les photos.';

  @override
  String get mediaUploadMethodUnsupported =>
      'Méthode d\'envoi non prise en charge.';

  @override
  String get mediaUploadUrlMissing => 'L\'URL d\'envoi est manquante.';

  @override
  String get diagnosticPhotoProcessingFailed =>
      'Impossible de traiter cette photo.';

  @override
  String get diagnosticPhotoUploadFailed =>
      'Impossible d\'envoyer cette photo.';

  @override
  String get month01 => 'janvier';

  @override
  String get month02 => 'février';

  @override
  String get month03 => 'mars';

  @override
  String get month04 => 'avril';

  @override
  String get month05 => 'mai';

  @override
  String get month06 => 'juin';

  @override
  String get month07 => 'juillet';

  @override
  String get month08 => 'août';

  @override
  String get month09 => 'septembre';

  @override
  String get month10 => 'octobre';

  @override
  String get month11 => 'novembre';

  @override
  String get month12 => 'décembre';

  @override
  String get errorQuotaExceededNoLimit =>
      'Vous avez atteint la limite de votre formule.';

  @override
  String get errorInferenceUnavailable =>
      'Le service d\'analyse est momentanément indisponible. Réessayez plus tard.';

  @override
  String get errorInferenceRateLimited =>
      'Le service d\'analyse est momentanément saturé. Réessayez plus tard.';

  @override
  String get errorInferenceInvalidResponse =>
      'L\'analyse n\'a pas pu être interprétée. Réessayez plus tard.';

  @override
  String get errorInferenceNotAPlant =>
      'Photo non exploitable : prenez une photo nette d\'une feuille.';

  @override
  String get errorInferenceDailyLimit =>
      'Le nombre maximal d\'analyses automatiques pour aujourd\'hui est atteint. Réessayez demain.';

  @override
  String get errorSlowLoading => 'Ça prend plus de temps que prévu';

  @override
  String get diagnosticPhotoCompressionTimeout =>
      'Le traitement de cette photo prend trop de temps. Veuillez réessayer.';
}
