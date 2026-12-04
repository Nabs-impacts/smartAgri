// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'GonaTa';

  @override
  String get loginTitle => 'Log in';

  @override
  String get phoneLabel => 'Phone number';

  @override
  String get passwordLabel => 'Password';

  @override
  String get rememberMe => 'Remember me';

  @override
  String get forgotPassword => 'Forgot password';

  @override
  String get signIn => 'Log in';

  @override
  String get createAccount => 'Create an account';

  @override
  String get phoneInvalid => 'Please enter a valid phone number.';

  @override
  String get passwordRequired => 'Please enter your password.';

  @override
  String get forgotPasswordTitle => 'Forgot password';

  @override
  String get forgotPasswordInstructions =>
      'Enter your phone number to receive a verification code.';

  @override
  String get sendCode => 'Send code';

  @override
  String get otpCodeLabel => 'Verification code';

  @override
  String get otpCodeHint => '6-digit code';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get changePassword => 'Change password';

  @override
  String get resendCode => 'Resend code';

  @override
  String get codeRequired => 'Please enter the code you received.';

  @override
  String get codeInvalidLength => 'The code must contain 6 digits.';

  @override
  String get passwordMinLength =>
      'The password must contain at least 8 characters.';

  @override
  String get passwordMismatch => 'Passwords do not match.';

  @override
  String get resetSuccess =>
      'Your password has been changed. You can now log in.';

  @override
  String get codeSent => 'A verification code has been sent.';

  @override
  String get backToLogin => 'Back to login';

  @override
  String get authErrorInvalidCredentials => 'Incorrect credentials.';

  @override
  String get authErrorPhoneNotVerified =>
      'Your phone number is not verified yet.';

  @override
  String get authErrorOtpInvalid =>
      'The verification code is invalid or expired.';

  @override
  String get authErrorRateLimited =>
      'Too many attempts. Please wait before trying again.';

  @override
  String get authErrorPhoneAlreadyUsed =>
      'This phone number is already in use.';

  @override
  String get authErrorNetwork =>
      'Unable to reach the server. Check your internet connection.';

  @override
  String get authErrorTimeout =>
      'The server is taking too long to respond. Try again.';

  @override
  String get authErrorGeneric => 'Something went wrong. Please try again.';

  @override
  String get authErrorInvalidPhone => 'Please enter a valid phone number.';

  @override
  String get authErrorAccountDisabled =>
      'Your account is disabled. Contact support.';

  @override
  String get errorNetwork =>
      'Unable to reach the server. Check your internet connection.';

  @override
  String get errorServiceUnavailable =>
      'The server is temporarily unavailable. Try again in a few minutes.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get retry => 'Try again';

  @override
  String get navHome => 'Home';

  @override
  String get navFarms => 'Fields';

  @override
  String get navScan => 'Scan';

  @override
  String get navTips => 'Tips';

  @override
  String get navMore => 'More';

  @override
  String get navProfile => 'Profile';

  @override
  String get homeGreeting => 'Hello';

  @override
  String homeGreetingSemantic(String name) {
    return 'Hello, $name';
  }

  @override
  String get homeNameFallback => 'Farmer';

  @override
  String get homeProfileSemantic => 'My profile';

  @override
  String homeSyncUpToDate(String lastSync) {
    return 'Up to date · $lastSync';
  }

  @override
  String get homeSyncSyncing => 'Syncing…';

  @override
  String homeWeatherCondition(String percent) {
    return 'Rain likely: $percent%';
  }

  @override
  String homeWeatherWind(String speed) {
    return 'Wind $speed km/h';
  }

  @override
  String get homeWeatherSoilGood => 'Good soil';

  @override
  String get homeWeatherSoilDry => 'Dry soil';

  @override
  String get homeWeatherSoilWet => 'Wet soil';

  @override
  String get homeDemoData => 'Demo data';

  @override
  String get homeDiagnosticCardTitle => 'Plant health diagnosis';

  @override
  String get homeDiagnosticCardBody =>
      'Identify diseases and pests from a photo.';

  @override
  String get homeDiagnosticAction => 'Analyze a plant';

  @override
  String homeDiagnosticRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You have $count diagnoses left this month',
      one: 'You have 1 diagnosis left this month',
      zero: 'You have no diagnoses left this month',
    );
    return '$_temp0';
  }

  @override
  String get homeDiagnosticRemainingPrefix => 'You have';

  @override
  String homeDiagnosticRemainingSuffix(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'diagnoses left this month',
      one: 'diagnosis left this month',
    );
    return '$_temp0';
  }

  @override
  String get homeDiagnosticUnlimited => 'Unlimited diagnoses this month';

  @override
  String get homeActiveCyclesTitle => 'My current crops';

  @override
  String get homeActiveCyclesEmpty =>
      'No crops in progress. Add a cycle to one of your plots.';

  @override
  String get homeActiveCyclesSeeFarms => 'See my fields';

  @override
  String homeCycleSownAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sown $count days ago',
      one: 'Sown 1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get homeCycleSownToday => 'Sown today';

  @override
  String homeCycleSowingIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sowing planned in $count days',
      one: 'Sowing planned in 1 day',
    );
    return '$_temp0';
  }

  @override
  String get homeCycleSowingToday => 'Sowing planned today';

  @override
  String homeCycleHarvestIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Harvest in $count days',
      one: 'Harvest in 1 day',
    );
    return '$_temp0';
  }

  @override
  String get homeCycleHarvestToday => 'Harvest planned today';

  @override
  String homeCycleHarvestLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Harvest $count days late',
      one: 'Harvest 1 day late',
    );
    return '$_temp0';
  }

  @override
  String get homeCycleDatesMissing => 'Dates to fill in';

  @override
  String get homeShortcutsTitle => 'Shortcuts';

  @override
  String get homeRecentActivitiesTitle => 'Recent activities';

  @override
  String homeActivityCropPlot(String crop, String plot) {
    return '$crop · $plot';
  }

  @override
  String get homeStartTitle => 'Welcome to GonaTa';

  @override
  String get homeStartBody => 'Start by creating your first farm.';

  @override
  String get homeStartAction => 'Create my farm';

  @override
  String get homeShortcutAddActivity => 'Add an activity';

  @override
  String get homeShortcutAddHarvest => 'Record a harvest';

  @override
  String get homeShortcutNewFarm => 'New farm';

  @override
  String get homeShortcutNoCycleTitle => 'No cycle in progress';

  @override
  String get homeShortcutNoCycleBody =>
      'Add a cycle to one of your plots to record an activity or a harvest.';

  @override
  String get homeShortcutGoFarms => 'See my fields';

  @override
  String get homeShortcutChooseCycle => 'Choose a cycle';

  @override
  String get diagnosticComingSoon => 'Diagnosis is coming in the next step';

  @override
  String get profileLanguage => 'Language';

  @override
  String get profileUsage => 'My usage';

  @override
  String get profileQuotaPlots => 'plots';

  @override
  String get profileQuotaDiagnostics => 'diagnoses this month';

  @override
  String get profileQuotaStorage => 'storage in MB';

  @override
  String get profileQuotaLlm => 'assistant messages';

  @override
  String get profileQuotaVideo => 'video analyses';

  @override
  String profileQuotaUnknown(String metric) {
    return 'Usage ($metric)';
  }

  @override
  String get profileUnlimited => 'Unlimited';

  @override
  String get profileLogout => 'Log out';

  @override
  String get profileLogoutMessage => 'Do you really want to log out?';

  @override
  String get profileLogoutCancel => 'Cancel';

  @override
  String get profileCachedData => 'Cached data';

  @override
  String get farmsTitle => 'My farms';

  @override
  String get farmsEmpty => 'No farms yet.';

  @override
  String get farmAdd => 'Add a farm';

  @override
  String get farmCreateTitle => 'New farm';

  @override
  String get farmEditTitle => 'Edit farm';

  @override
  String get farmNameLabel => 'Farm name';

  @override
  String get farmVillageLabel => 'Village';

  @override
  String get farmRegionLabel => 'Region';

  @override
  String get farmRegionNone => 'No region';

  @override
  String get farmNameLength =>
      'The name must contain between 2 and 120 characters.';

  @override
  String get farmSave => 'Save';

  @override
  String get farmEdit => 'Edit';

  @override
  String get farmDelete => 'Delete';

  @override
  String get farmDeleteTitle => 'Delete this farm?';

  @override
  String get farmDeleteMessage =>
      'This action will also delete all related plots.';

  @override
  String get farmDetailsTitle => 'Farm';

  @override
  String get farmNotFound => 'Farm not found.';

  @override
  String get plotAdd => 'Add a plot';

  @override
  String get plotsTitle => 'Plots';

  @override
  String get plotsEmpty => 'No plots yet.';

  @override
  String get plotCreateTitle => 'New plot';

  @override
  String get plotEditTitle => 'Edit plot';

  @override
  String get plotNameLabel => 'Plot name';

  @override
  String get plotNameLength =>
      'The name must contain between 2 and 120 characters.';

  @override
  String get plotAreaLabel => 'Area (hectares)';

  @override
  String get plotAreaHint => 'E.g. 2.5';

  @override
  String get plotAreaInvalid =>
      'The area must be greater than 0 and at most 10000.';

  @override
  String get plotSoilLabel => 'Soil type';

  @override
  String get plotIrrigationLabel => 'Irrigation';

  @override
  String get plotDeleteTitle => 'Delete this plot?';

  @override
  String get plotDeleteMessage => 'Do you really want to delete this plot?';

  @override
  String get plotDetailsTitle => 'Plot';

  @override
  String get plotNotFound => 'Plot not found.';

  @override
  String get plotCyclesTitle => 'Crop cycles';

  @override
  String get plotDiagnosticsTitle => 'Diagnoses';

  @override
  String get comingSoon => 'Available soon';

  @override
  String get cancel => 'Cancel';

  @override
  String get errorTimeout =>
      'The server is taking too long to respond. Try again.';

  @override
  String get errorNotFound => 'The requested item was not found.';

  @override
  String get errorConflict => 'This action conflicts with existing data.';

  @override
  String errorQuotaExceeded(String limit) {
    return 'You have reached your plan limit ($limit plots).';
  }

  @override
  String get diagnosticNewTitle => 'New diagnosis';

  @override
  String get diagnosticTipsTitle => 'Tips for a good photo';

  @override
  String get diagnosticTipClose =>
      'Take a close-up photo of an affected leaf or fruit';

  @override
  String get diagnosticTipLight => 'Use daylight, without shadows';

  @override
  String get diagnosticTipOnePlant => 'One plant per photo, up to 3 photos';

  @override
  String get diagnosticCropPlaceholder => 'Choose a crop';

  @override
  String get diagnosticPlotPlaceholder => 'Choose a plot';

  @override
  String get diagnosticNoPlots => 'No plot';

  @override
  String get diagnosticAnalyzeHint => 'Add at least one photo.';

  @override
  String get diagnosticCropLabel => 'Crop (optional)';

  @override
  String get diagnosticPlotLabel => 'Plot (optional)';

  @override
  String get diagnosticPlotNotSynced =>
      'This plot is not synced yet. Connect to the internet and try again.';

  @override
  String get diagnosticPhotosTitle => 'Photos';

  @override
  String get diagnosticTakePhoto => 'Take a photo';

  @override
  String get diagnosticChooseGallery => 'Choose from gallery';

  @override
  String get diagnosticAnalyze => 'Analyze';

  @override
  String get diagnosticPhotoUnsupported => 'Image format not supported.';

  @override
  String get diagnosticPhotoError => 'Unable to process this photo.';

  @override
  String get diagnosticPhotoDelete => 'Delete photo';

  @override
  String get diagnosticPhotoAdd => 'Add a photo';

  @override
  String get diagnosticQuotaReached =>
      'You have reached this month\'s diagnosis limit';

  @override
  String get diagnosticUploading => 'Uploading photos…';

  @override
  String get diagnosticExitTitle => 'Leave upload?';

  @override
  String get diagnosticExitMessage =>
      'Upload is in progress. Do you really want to leave?';

  @override
  String get diagnosticExitConfirm => 'Leave';

  @override
  String get diagnosticResultTitle => 'Diagnosis result';

  @override
  String get diagnosticDemoBanner => 'Demo result: the analysis is simulated.';

  @override
  String get diagnosticAiBanner =>
      'Automatic AI analysis: confirm with an agricultural technician before any treatment.';

  @override
  String get diagnosticProcessing => 'Analyzing…';

  @override
  String get diagnosticProcessingHint => 'This takes a few seconds';

  @override
  String get diagnosticOtherPossibilities => 'Other possibilities';

  @override
  String get diagnosticAdvice => 'Advice';

  @override
  String get diagnosticTechnician =>
      'Consult an agricultural technician before any treatment.';

  @override
  String get diagnosticHealthy => 'Healthy crop';

  @override
  String get diagnosticExpertReview => 'An expert is reviewing this result';

  @override
  String get diagnosticProvisional => 'Provisional predictions';

  @override
  String get diagnosticFailed => 'The analysis failed.';

  @override
  String get diagnosticNewDiagnostic => 'New diagnosis';

  @override
  String get diagnosticTimeout => 'The analysis is taking longer than expected';

  @override
  String get diagnosticRefresh => 'Refresh';

  @override
  String get diagnosticFeedbackQuestion => 'Was this advice helpful?';

  @override
  String get diagnosticFeedbackYes => 'Yes';

  @override
  String get diagnosticFeedbackNo => 'No';

  @override
  String get diagnosticFeedbackThanks => 'Thank you for your feedback.';

  @override
  String get diagnosticDelete => 'Delete this diagnosis';

  @override
  String get diagnosticDeleteTitle => 'Delete this diagnosis?';

  @override
  String get diagnosticDeleteMessage =>
      'Do you really want to delete this diagnosis?';

  @override
  String get diagnosticSeverityLow => 'Low';

  @override
  String get diagnosticSeverityMedium => 'Medium';

  @override
  String get diagnosticSeverityHigh => 'High';

  @override
  String diagnosticConfidence(String percent) {
    return 'Confidence $percent%';
  }

  @override
  String get diagnosticStepCultural => 'Farming practices';

  @override
  String get diagnosticStepBiological => 'Biological control';

  @override
  String get diagnosticStepChemical => 'Treatment';

  @override
  String get diagnosticStepPrevention => 'Prevention';

  @override
  String get diagnosticsHistoryTitle => 'My diagnoses';

  @override
  String get diagnosticsHistorySeeAll => 'See all';

  @override
  String get diagnosticsHistoryEmpty => 'No diagnoses yet';

  @override
  String get diagnosticsHistoryNew => 'Do a diagnosis';

  @override
  String get diagnosticsHistoryUntitled => 'Analyzing…';

  @override
  String get diagnosticsOfflineHint => 'Available with an internet connection.';

  @override
  String get diagnosticsLatestTitle => 'Latest diagnoses';

  @override
  String get diagnosticsHistoryDelete => 'Delete';

  @override
  String get diagnosticStatusDone => 'Done';

  @override
  String get diagnosticStatusNeedsReview => 'To check';

  @override
  String get diagnosticStatusFailed => 'Failed';

  @override
  String get diagnosticStatusInProgress => 'In progress';

  @override
  String get profileDiagnostics => 'My diagnoses';

  @override
  String get adminNavOverview => 'Dashboard';

  @override
  String get adminNavYields => 'Yields';

  @override
  String get adminOverviewTitle => 'Dashboard';

  @override
  String get adminActiveUsers => 'Active users (30 days)';

  @override
  String get adminDiagnostics => 'Diagnoses (30 days)';

  @override
  String get adminTrackedArea => 'Tracked area';

  @override
  String adminHectares(String value) {
    return '$value ha';
  }

  @override
  String get adminAdoption => 'Adoption by region';

  @override
  String adminUsersPlots(String users, String plots) {
    return '$users users · $plots plots';
  }

  @override
  String get adminMaskedRegion => 'Data hidden (fewer than 5 users)';

  @override
  String get adminPrivacyTitle => 'Data protection';

  @override
  String get adminPrivacyBody =>
      'Values covering fewer than 5 cycles or fewer than 3 farmers are hidden automatically. No individual data is ever shown.';

  @override
  String get adminAccessDenied => 'Admin access only.';

  @override
  String get adminYieldsTitle => 'Yields';

  @override
  String get adminFilterCrop => 'Crop';

  @override
  String get adminFilterRegion => 'Region';

  @override
  String get adminFilterSeason => 'Season';

  @override
  String get adminFilterYear => 'Year';

  @override
  String get adminFilterAll => 'All';

  @override
  String get adminSeasonRainy => 'Rainy season';

  @override
  String get adminSeasonDry => 'Dry season';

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
    return '$cycles cycles · $farmers farmers';
  }

  @override
  String get adminYieldMasked =>
      'Data hidden: sample too small to protect farmers';

  @override
  String get adminYieldEmpty => 'No data for these filters';

  @override
  String get registerTitle => 'Create an account';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get fullNameLength =>
      'The full name must contain between 2 and 120 characters.';

  @override
  String get lastNameLabel => 'Last name';

  @override
  String get firstNameLabel => 'First name';

  @override
  String get lastNameLength =>
      'The last name must contain between 1 and 60 characters.';

  @override
  String get firstNameLength =>
      'The first name must contain between 1 and 60 characters.';

  @override
  String get passwordLength =>
      'The password must contain between 8 and 128 characters.';

  @override
  String get passwordRules => 'At least 8 characters and at most 128.';

  @override
  String get registerTermsConsent => 'I accept the terms of use';

  @override
  String get registerPrivacyConsent => 'I accept the privacy policy';

  @override
  String get registerDataSharingConsent =>
      'I agree to share my anonymized agricultural data with the administration to guide agricultural policies';

  @override
  String get registerResearchConsent =>
      'I allow the use of my photos to improve artificial intelligence';

  @override
  String get readAction => 'Read';

  @override
  String get registerSubmit => 'Create my account';

  @override
  String get registerAlreadyAccount => 'Already have an account?';

  @override
  String get legalTermsTitle => 'Terms of use';

  @override
  String get legalPrivacyTitle => 'Privacy policy';

  @override
  String get legalProvisionalBanner =>
      'Provisional text: the final legal document will be published before launch.';

  @override
  String get legalTermsParagraph1 =>
      'These terms describe the rules for using GonaTa. The final document will specify the rights and obligations of each user.';

  @override
  String get legalTermsParagraph2 =>
      'By using the application, you agree to provide accurate information and to respect the intended uses of the service.';

  @override
  String get legalPrivacyParagraph1 =>
      'This policy explains what data is collected and how it is protected. The final document will detail the purposes and retention periods.';

  @override
  String get legalPrivacyParagraph2 =>
      'Your personal data is never sold. You can exercise your rights of access, correction and deletion with support.';

  @override
  String get otpVerifyPhoneTitle => 'Verify your number';

  @override
  String get otpLoginTitle => 'Log in by SMS';

  @override
  String otpInstructions(String phone) {
    return 'Enter the 6-digit code sent to $phone.';
  }

  @override
  String get otpValidate => 'Validate';

  @override
  String get otpChangePhone => 'Correct the number';

  @override
  String get noAccountYet => 'No account yet?';

  @override
  String get back => 'Back';

  @override
  String get loginVerifyPhone => 'Verify my number';

  @override
  String get loginReceiveSmsCode => 'Receive a code by SMS';

  @override
  String get loginPhoneNotVerifiedHint => 'Phone number not verified yet?';

  @override
  String get profilePrivacyTitle => 'Privacy and data';

  @override
  String get profilePrivacyConsents => 'My consents';

  @override
  String get profilePrivacyExport => 'Export my data';

  @override
  String get profilePrivacyDelete => 'Delete my account';

  @override
  String get privacyExportSuccess => 'Your data has been exported.';

  @override
  String get privacyExportError =>
      'Unable to export your data. Please try again.';

  @override
  String get privacyConsentsLoadError => 'Unable to load your consents.';

  @override
  String get privacyConsentUpdateError => 'Unable to update this consent.';

  @override
  String get privacyAccepted => 'Accepted';

  @override
  String get privacyNotAccepted => 'Not accepted';

  @override
  String get privacyDataSharingLabel =>
      'Sharing anonymized data with the administration';

  @override
  String get privacyResearchLabel => 'Use of my photos for research';

  @override
  String get privacyDeleteTitle => 'Delete my account';

  @override
  String get privacyDeleteErasedTitle => 'What will be erased';

  @override
  String get privacyDeleteErasedIdentity =>
      'Your name, phone number and notes are anonymized';

  @override
  String get privacyDeleteErasedMedia => 'Your photos and videos are deleted';

  @override
  String get privacyDeleteErasedFinal => 'This action is permanent';

  @override
  String get privacyDeleteKeptTitle => 'What is kept anonymously';

  @override
  String get privacyDeleteKeptStats =>
      'Aggregated yield statistics, without any personal data';

  @override
  String get privacyDeleteConfirmation => 'DELETE MY ACCOUNT';

  @override
  String privacyDeleteFieldLabel(String confirmation) {
    return 'Type $confirmation to confirm';
  }

  @override
  String get privacyDeleteConfirm => 'Delete permanently';

  @override
  String get privacyDeleteSuccess => 'Your account has been deleted';

  @override
  String get privacyDeleteError =>
      'Unable to delete your account. Please try again.';

  @override
  String get privacyOwnerConflict =>
      'You are the sole owner of an organization that has other members. Transfer or delete it before deleting your account.';

  @override
  String syncBannerFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes rejected by the server',
      one: '1 change rejected by the server',
      zero: 'No change rejected by the server',
    );
    return '$_temp0';
  }

  @override
  String get syncOffline => 'Offline';

  @override
  String syncPendingBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes waiting to be sent',
      one: '1 change waiting to be sent',
      zero: 'No change waiting to be sent',
    );
    return '$_temp0';
  }

  @override
  String get syncErrorBanner => 'Sync encountered an error.';

  @override
  String get syncInProgress => 'Syncing…';

  @override
  String get syncSectionTitle => 'Sync';

  @override
  String get syncLastTitle => 'Last sync';

  @override
  String get syncNever => 'never';

  @override
  String get syncJustNow => 'just now';

  @override
  String syncMinutesAgo(int count) {
    return '$count min ago';
  }

  @override
  String syncHoursAgo(int count) {
    return '$count h ago';
  }

  @override
  String get syncYesterday => 'yesterday';

  @override
  String syncDaysAgo(int count) {
    return '$count days ago';
  }

  @override
  String syncPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes pending',
      one: '1 change pending',
      zero: 'No changes pending',
    );
    return '$_temp0';
  }

  @override
  String syncFailedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count failed changes',
      one: '1 failed change',
      zero: 'No failed changes',
    );
    return '$_temp0';
  }

  @override
  String get syncNowButton => 'Sync now';

  @override
  String get syncFailedTitle => 'Failed changes';

  @override
  String get syncFailedEmpty => 'No failed changes.';

  @override
  String get syncRetryAll => 'Retry all';

  @override
  String get syncEntityFarm => 'Farm';

  @override
  String get syncEntityPlot => 'Plot';

  @override
  String get syncOperationUpsert => 'Change';

  @override
  String get syncOperationDelete => 'Deletion';

  @override
  String get syncDeletedItem => 'Deleted item';

  @override
  String get syncDiscard => 'Discard';

  @override
  String get syncDiscardTitle => 'Discard this change?';

  @override
  String get syncDiscardConfirmed =>
      'The change will be lost and the server version will replace the local version.';

  @override
  String get syncDiscardUnconfirmed =>
      'The item will be permanently deleted from this device.';

  @override
  String get syncDiscardDelete => 'The item will be restored from the server.';

  @override
  String get syncDiscardConfirm => 'Discard';

  @override
  String get syncUnknownError => 'Rejected by the server.';

  @override
  String get cycleAdd => 'Add a cycle';

  @override
  String get plotCyclesEmpty => 'No cycle for this plot. Add your first crop.';

  @override
  String get plotTimelineLink => 'View plot history';

  @override
  String get cycleStatusPlanned => 'Planned';

  @override
  String get cycleStatusGrowing => 'In progress';

  @override
  String get cycleStatusHarvested => 'Harvested';

  @override
  String get cycleStatusFailed => 'Failed';

  @override
  String get cycleSowingDate => 'Sowing';

  @override
  String get cycleExpectedHarvestDate => 'Expected harvest';

  @override
  String get cycleHarvestDate => 'Harvest';

  @override
  String get cycleVarietyLabel => 'Variety';

  @override
  String get cycleSeasonLabel => 'Season';

  @override
  String get cycleNotesLabel => 'Notes';

  @override
  String get cycleCreateTitle => 'New cycle';

  @override
  String get cycleEditTitle => 'Edit cycle';

  @override
  String get cycleCropLabel => 'Crop';

  @override
  String get cycleCropRequired => 'Choose a crop.';

  @override
  String get cycleSowingDateLabel => 'Sowing date';

  @override
  String get cycleExpectedHarvestDateLabel => 'Expected harvest date';

  @override
  String get cycleExpectedHarvestHelp =>
      'Leave empty for an automatic calculation based on the crop';

  @override
  String get cycleDateHint => 'Choose a date';

  @override
  String get cycleDateClear => 'Clear date';

  @override
  String get cycleDateInvalid =>
      'The expected harvest date cannot be before sowing.';

  @override
  String get cycleDateImplausible => 'This date is not plausible.';

  @override
  String get cycleInitialStatusLabel => 'Initial status';

  @override
  String get cycleSave => 'Save';

  @override
  String get cycleNotFound => 'Cycle not found.';

  @override
  String get cycleBack => 'Back';

  @override
  String get cycleDeleteTitle => 'Delete this cycle?';

  @override
  String get cycleDeleteMessage =>
      'The activities and harvests of this cycle will also be deleted.';

  @override
  String get cycleStart => 'Start cycle';

  @override
  String get cycleFail => 'Report a failure';

  @override
  String get cycleFailTitle => 'Report a failure?';

  @override
  String get cycleFailMessage =>
      'The cycle will be marked as failed. This action is permanent.';

  @override
  String get cycleAddHarvest => 'Record a harvest';

  @override
  String get cycleAddActivity => 'Add an activity';

  @override
  String get cycleJournalTitle => 'Cycle journal';

  @override
  String get cycleJournalEmpty => 'No activity or harvest for this cycle.';

  @override
  String get cycleJournalDeleteTitle => 'Delete this item?';

  @override
  String get cycleJournalDeleteMessage =>
      'This item will be deleted from the cycle journal.';

  @override
  String get cycleSummaryTitle => 'Summary';

  @override
  String get cycleSummaryArea => 'Area';

  @override
  String get cycleSummaryTotalHarvest => 'Total harvest';

  @override
  String get cycleSummaryYield => 'Yield';

  @override
  String get cycleSummaryCosts => 'Costs';

  @override
  String get cycleSummaryRevenue => 'Revenue';

  @override
  String get cycleSummaryMargin => 'Margin';

  @override
  String get cycleSummaryLocal => 'Calculated on your phone';

  @override
  String get cycleSummaryNoValue => '—';

  @override
  String get cycleQuality => 'Quality';

  @override
  String get cycleSold => 'Sold';

  @override
  String cycleComparison(String value, int count) {
    return 'Average of other farmers: $value ($count cycles)';
  }

  @override
  String get activityCreateTitle => 'New activity';

  @override
  String get activityEditTitle => 'Edit activity';

  @override
  String get activityTypeLabel => 'Type';

  @override
  String get activityDateLabel => 'Date';

  @override
  String get activityProductLabel => 'Product';

  @override
  String get activityQuantityLabel => 'Quantity';

  @override
  String get activityUnitLabel => 'Unit';

  @override
  String get activityCostLabel => 'Cost (FCFA)';

  @override
  String get activityNotesLabel => 'Notes';

  @override
  String get activityQuantityInvalid =>
      'The quantity must be positive or zero.';

  @override
  String get activityCostInvalid => 'The cost must be positive or zero.';

  @override
  String get activityNotFound => 'Activity not found.';

  @override
  String get activitySave => 'Save';

  @override
  String get activityTypeSowing => 'Sowing';

  @override
  String get activityTypeFertilizing => 'Fertilizing';

  @override
  String get activityTypeIrrigation => 'Irrigation';

  @override
  String get activityTypeWeeding => 'Weeding';

  @override
  String get activityTypePesticide => 'Treatment';

  @override
  String get activityTypeHarvest => 'Harvest';

  @override
  String get activityTypeOther => 'Other';

  @override
  String get harvestCreateTitle => 'New harvest';

  @override
  String get harvestEditTitle => 'Edit harvest';

  @override
  String get harvestDateLabel => 'Harvest date';

  @override
  String get harvestQuantityLabel => 'Harvested quantity (kg)';

  @override
  String get harvestQualityLabel => 'Quality';

  @override
  String get harvestSoldLabel => 'Sold quantity (kg)';

  @override
  String get harvestPriceLabel => 'Average price (FCFA/kg)';

  @override
  String harvestEstimatedRevenue(String amount) {
    return 'Estimated revenue: $amount';
  }

  @override
  String get harvestCloseCycle => 'Close cycle (harvest finished)';

  @override
  String get harvestQuantityInvalid =>
      'The harvested quantity must be greater than 0.';

  @override
  String get harvestSoldInvalid =>
      'The sold quantity cannot exceed the harvested quantity.';

  @override
  String get harvestPriceInvalid => 'The price must be positive or zero.';

  @override
  String get harvestNotFound => 'Harvest not found.';

  @override
  String get harvestSave => 'Save';

  @override
  String get plotTimelineTitle => 'Plot history';

  @override
  String get plotTimelineEmpty => 'No event for this plot.';

  @override
  String get plotTimelineDiagnosticsHint =>
      'Diagnoses are in the Diagnoses tab.';

  @override
  String get plotBoundaryTitle => 'Draw the plot';

  @override
  String get plotBoundaryEditTitle => 'Edit boundary';

  @override
  String get plotBoundaryHint => 'Tap the map to add the boundary vertices.';

  @override
  String get plotBoundaryAddPosition => 'Add my location';

  @override
  String get plotBoundaryCenterPosition => 'Center on my location';

  @override
  String get plotBoundaryFinish => 'Finish';

  @override
  String get plotBoundaryDelete => 'Delete boundary';

  @override
  String get plotBoundaryUndo => 'Undo last vertex';

  @override
  String get plotBoundaryClear => 'Clear all';

  @override
  String plotBoundaryVertexCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vertices',
      one: '1 vertex',
      zero: 'No vertex',
    );
    return '$_temp0';
  }

  @override
  String plotBoundaryArea(String area) {
    return '≈ $area ha';
  }

  @override
  String get plotBoundaryValid => 'Valid boundary.';

  @override
  String get plotBoundaryTooFew => 'Add at least 3 distinct vertices.';

  @override
  String get plotBoundarySelfIntersection =>
      'The boundary crosses itself. Fix the boundary.';

  @override
  String get plotBoundaryTooMany =>
      'The boundary must not exceed 500 vertices.';

  @override
  String get plotBoundaryZeroArea => 'The boundary area is zero.';

  @override
  String get plotBoundaryAreaTooLarge => 'The area must not exceed 10,000 ha.';

  @override
  String get plotBoundaryOutOfBounds =>
      'The boundary contains out-of-range coordinates.';

  @override
  String get plotBoundaryComplexLimit =>
      'This boundary is complex: it cannot be edited in the application.';

  @override
  String get plotBoundaryOpen => 'Draw the plot';

  @override
  String get plotBoundaryModify => 'Edit boundary';

  @override
  String plotAreaCalculated(String area) {
    return 'Calculated area: $area (estimate, confirmed after sync)';
  }

  @override
  String get mapAttribution => '© OpenStreetMap contributors';

  @override
  String get mapOffline => 'Map background unavailable offline';

  @override
  String get locationExplanation =>
      'GonaTa uses your location only to record the boundaries of your plot.';

  @override
  String get locationContinue => 'Continue';

  @override
  String get locationDenied => 'Access to your location was denied.';

  @override
  String get locationDeniedForever =>
      'Access to your location is permanently denied. Open the application settings to allow it.';

  @override
  String get locationServiceDisabled =>
      'Location service is disabled. Enable it to use your location.';

  @override
  String get locationUnsupported =>
      'Geolocation is not supported on this device.';

  @override
  String get locationTimeout =>
      'Your location could not be obtained in time. Try again.';

  @override
  String get locationError => 'Unable to get your location. Try again.';

  @override
  String locationAccuracy(String meters) {
    return 'Accuracy: $meters m';
  }

  @override
  String get locationAccuracyWarning =>
      'Accuracy is low (more than 30 m). Move to an open area.';

  @override
  String get locationOpenSettings => 'Open settings';

  @override
  String get locationSettingsUnavailable =>
      'Unable to open application settings.';

  @override
  String get farmLocationLabel => 'Farm location';

  @override
  String get farmLocationUseCurrent => 'Use my current location';

  @override
  String get farmLocationClear => 'Clear location';

  @override
  String get farmLocationRegistered => 'Location saved';

  @override
  String get farmLocationHelp => 'Optional location, used to locate the farm.';

  @override
  String get appearanceTitle => 'Appearance';

  @override
  String get appearanceSystem => 'Automatic';

  @override
  String get appearanceLight => 'Light';

  @override
  String get appearanceDark => 'Dark';

  @override
  String get hapticsTitle => 'Vibration';

  @override
  String get hapticsDescription => 'Haptic feedback on actions';

  @override
  String get moreAccountNotLoaded => 'Account not loaded';

  @override
  String get moreTitle => 'More';

  @override
  String get moreDiagnostics => 'Diagnosis history';

  @override
  String get moreSync => 'Sync';

  @override
  String get moreSyncUpToDate => 'Up to date';

  @override
  String get moreSyncOffline => 'Offline';

  @override
  String moreSyncPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes waiting',
      one: '1 change waiting',
      zero: 'No change waiting',
    );
    return '$_temp0';
  }

  @override
  String moreSyncFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rejected',
      one: '1 rejected',
      zero: 'None rejected',
    );
    return '$_temp0';
  }

  @override
  String get morePrivacy => 'Privacy and data';

  @override
  String get moreTerms => 'Terms of use';

  @override
  String get morePrivacyPolicy => 'Privacy policy';

  @override
  String get tipsTitle => 'Tips';

  @override
  String get tipsSoonTitle => 'GonaTa AI Advisor';

  @override
  String get tipsSoonBadge => 'Soon';

  @override
  String get tipsSoonBody => 'Soon, ask an assistant your farming questions.';

  @override
  String get tipsRecommendationsTitle => 'Your recommendations';

  @override
  String get tipsEmpty =>
      'No tips yet. Analyze a plant to receive recommendations.';

  @override
  String get tipsAnalyze => 'Analyze a plant';

  @override
  String get tipsOffline => 'Tips require an internet connection.';

  @override
  String get tipsLoadMore => 'Load more';

  @override
  String get tipsDetailTitle => 'Tip';

  @override
  String get tipsSeeDiagnostic => 'View diagnosis';

  @override
  String get feedbackApplied => 'Applied';

  @override
  String get selectEmptyLabel => 'None';

  @override
  String get searchHint => 'Search';

  @override
  String get errorUnauthorized =>
      'Authentication required. Please sign in again.';

  @override
  String get errorForbidden => 'Access denied.';

  @override
  String get errorValidation => 'The information entered is invalid.';

  @override
  String get errorRateLimited =>
      'Too many requests. Please wait before trying again.';

  @override
  String get errorUploadInvalid => 'The uploaded file is invalid.';

  @override
  String get errorPaymentFailed => 'The payment failed. Please try again.';

  @override
  String get errorInvalidSignature => 'The request signature is invalid.';

  @override
  String get errorInternal =>
      'The server encountered an error. Please try again.';

  @override
  String get splashLoading => 'Loading';

  @override
  String homeCropFallback(String cropId) {
    return 'Crop $cropId';
  }

  @override
  String get cycleInvalidTransition => 'This status change is not allowed.';

  @override
  String get farmPositionInvalid => 'The farm location is invalid.';

  @override
  String get plotGeometryInvalid => 'The plot boundary is invalid.';

  @override
  String get soilSandy => 'Sandy';

  @override
  String get soilLoam => 'Loamy';

  @override
  String get soilClay => 'Clay';

  @override
  String get soilLaterite => 'Lateritic';

  @override
  String get soilOther => 'Other';

  @override
  String get irrigationRainfed => 'Rainfed';

  @override
  String get irrigationDrip => 'Drip';

  @override
  String get irrigationGravity => 'Gravity';

  @override
  String get irrigationWell => 'Well';

  @override
  String get irrigationOther => 'Other';

  @override
  String get mediaUploadMultipartUnsupported =>
      'Multipart upload is not supported for photos.';

  @override
  String get mediaUploadMethodUnsupported => 'Upload method not supported.';

  @override
  String get mediaUploadUrlMissing => 'The upload URL is missing.';

  @override
  String get diagnosticPhotoProcessingFailed => 'Unable to process this photo.';

  @override
  String get diagnosticPhotoUploadFailed => 'Unable to send this photo.';

  @override
  String get month01 => 'January';

  @override
  String get month02 => 'February';

  @override
  String get month03 => 'March';

  @override
  String get month04 => 'April';

  @override
  String get month05 => 'May';

  @override
  String get month06 => 'June';

  @override
  String get month07 => 'July';

  @override
  String get month08 => 'August';

  @override
  String get month09 => 'September';

  @override
  String get month10 => 'October';

  @override
  String get month11 => 'November';

  @override
  String get month12 => 'December';

  @override
  String get errorQuotaExceededNoLimit => 'You have reached your plan limit.';

  @override
  String get errorInferenceUnavailable =>
      'The analysis service is temporarily unavailable. Please try again later.';

  @override
  String get errorInferenceRateLimited =>
      'The analysis service is temporarily overloaded. Please try again later.';

  @override
  String get errorInferenceInvalidResponse =>
      'The analysis could not be interpreted. Please try again later.';

  @override
  String get errorInferenceNotAPlant =>
      'Unusable photo: take a clear photo of a leaf.';

  @override
  String get errorInferenceDailyLimit =>
      'The maximum number of automatic analyses for today has been reached. Please try again tomorrow.';

  @override
  String get errorSlowLoading => 'Taking longer than expected';

  @override
  String get diagnosticPhotoCompressionTimeout =>
      'Processing this photo is taking too long. Please try again.';
}
