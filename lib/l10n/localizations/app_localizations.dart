import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'localizations/app_localizations.dart';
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
  static const List<Locale> supportedLocales = <Locale>[Locale('ar'), Locale('en')];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'طلبك هون'**
  String get appName;

  /// No description provided for @governorate.
  ///
  /// In en, this message translates to:
  /// **'Governorate'**
  String get governorate;

  /// No description provided for @area.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get area;

  /// No description provided for @pleaseEnterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your e-mail'**
  String get pleaseEnterYourEmail;

  /// No description provided for @weSentASixDigitCodeToYourEmail.
  ///
  /// In en, this message translates to:
  /// **'We sent you a 6-digit verification code to your e-mail'**
  String get weSentASixDigitCodeToYourEmail;

  /// No description provided for @pleaseCheckSpam.
  ///
  /// In en, this message translates to:
  /// **'If you don\'t find the message in your inbox, please make sure to check your spam/unwanted folder as messages sometimes get miscategorized by e-mail service providers like Gmail'**
  String get pleaseCheckSpam;

  /// No description provided for @pinCode.
  ///
  /// In en, this message translates to:
  /// **'PIN code'**
  String get pinCode;

  /// No description provided for @pinCodeDoesNotMatch.
  ///
  /// In en, this message translates to:
  /// **'PIN code doesn\'t match'**
  String get pinCodeDoesNotMatch;

  /// No description provided for @step.
  ///
  /// In en, this message translates to:
  /// **'Step'**
  String get step;

  /// No description provided for @pinCodeIsValidFor.
  ///
  /// In en, this message translates to:
  /// **'PIN code is valid for'**
  String get pinCodeIsValidFor;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @adDetails.
  ///
  /// In en, this message translates to:
  /// **'Ad Details'**
  String get adDetails;

  /// No description provided for @userDetails.
  ///
  /// In en, this message translates to:
  /// **'User Details'**
  String get userDetails;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @audio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get audio;

  /// No description provided for @recorder.
  ///
  /// In en, this message translates to:
  /// **'Recorder'**
  String get recorder;

  /// No description provided for @files.
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get files;

  /// No description provided for @photo.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get photo;

  /// No description provided for @video.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get video;

  /// No description provided for @loginToYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Login to your account'**
  String get loginToYourAccount;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to login'**
  String get backToLogin;

  /// No description provided for @browseAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Browse as guest'**
  String get browseAsGuest;

  /// No description provided for @phoneNumberAfterCountryCodeOrEmail.
  ///
  /// In en, this message translates to:
  /// **'Phone number (after country code) or email'**
  String get phoneNumberAfterCountryCodeOrEmail;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @itsADesertHere.
  ///
  /// In en, this message translates to:
  /// **'It\'s a desert here...'**
  String get itsADesertHere;

  /// No description provided for @youDontHaveAnyFavoritedAdsYet.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any favorited ads yet'**
  String get youDontHaveAnyFavoritedAdsYet;

  /// No description provided for @youDontHaveAnyFollowedUsersYet.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any followed users yet'**
  String get youDontHaveAnyFollowedUsersYet;

  /// No description provided for @youDontHaveAnyActiveAdsYet.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any active ads yet'**
  String get youDontHaveAnyActiveAdsYet;

  /// No description provided for @youDontHaveAnyExpiredAdsYet.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any expired ads yet'**
  String get youDontHaveAnyExpiredAdsYet;

  /// No description provided for @youDontHaveFollowedUsers.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have followed users'**
  String get youDontHaveFollowedUsers;

  /// No description provided for @pressTheFollowButtonInAUsersProfileToNeverMissTheirAds.
  ///
  /// In en, this message translates to:
  /// **'Press the follow button in a user\'s profile to never miss their ads!'**
  String get pressTheFollowButtonInAUsersProfileToNeverMissTheirAds;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @enterANewAndSecurePasswordMakeSureItsNotUsedOnAnotherPlatform.
  ///
  /// In en, this message translates to:
  /// **'Enter a new and secure password, make sure it\'s not used on another platform'**
  String get enterANewAndSecurePasswordMakeSureItsNotUsedOnAnotherPlatform;

  /// No description provided for @lastUpdatedSince.
  ///
  /// In en, this message translates to:
  /// **'Last updated since'**
  String get lastUpdatedSince;

  /// No description provided for @twoFactorAuthentication.
  ///
  /// In en, this message translates to:
  /// **'Two-factor authentication'**
  String get twoFactorAuthentication;

  /// No description provided for @logInByTwoFactorAuthentication.
  ///
  /// In en, this message translates to:
  /// **'Log in using two-factor authentication'**
  String get logInByTwoFactorAuthentication;

  /// No description provided for @verificationCodeWillBeSentViaSmsOrEmailEachTimeYouTryToLogIn.
  ///
  /// In en, this message translates to:
  /// **'A verification code will be sent to you via SMS or e-mail each time you try to log in to your account from a new device, which enhances your account protection'**
  String get verificationCodeWillBeSentViaSmsOrEmailEachTimeYouTryToLogIn;

  /// No description provided for @sendVerificationCodeViaEmailToEnableOrDisable.
  ///
  /// In en, this message translates to:
  /// **'Send verification code via e-mail to enable or disable'**
  String get sendVerificationCodeViaEmailToEnableOrDisable;

  /// No description provided for @yourAccountProtectionIsWeakBecauseThisFeatureIsDisabled.
  ///
  /// In en, this message translates to:
  /// **'Your account protection is weak because this feature is disabled'**
  String get yourAccountProtectionIsWeakBecauseThisFeatureIsDisabled;

  /// No description provided for @yourAccountHasAnEnhancedProtectionLevel.
  ///
  /// In en, this message translates to:
  /// **'Your account has an enhanced protection level'**
  String get yourAccountHasAnEnhancedProtectionLevel;

  /// No description provided for @connectedDevices.
  ///
  /// In en, this message translates to:
  /// **'Connected devices'**
  String get connectedDevices;

  /// No description provided for @currentDevice.
  ///
  /// In en, this message translates to:
  /// **'Current device'**
  String get currentDevice;

  /// No description provided for @publishAd.
  ///
  /// In en, this message translates to:
  /// **'Publish ad'**
  String get publishAd;

  /// No description provided for @publish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get publish;

  /// No description provided for @profilePicture.
  ///
  /// In en, this message translates to:
  /// **'Profile picture'**
  String get profilePicture;

  /// No description provided for @addImage.
  ///
  /// In en, this message translates to:
  /// **'Add image'**
  String get addImage;

  /// No description provided for @crop.
  ///
  /// In en, this message translates to:
  /// **'crop'**
  String get crop;

  /// No description provided for @addingAProfilePictureHelpsEnhancingTrustWhenDealingWithOtherUsers.
  ///
  /// In en, this message translates to:
  /// **'Adding a profile picture helps enhancing trust when dealing with other users'**
  String get addingAProfilePictureHelpsEnhancingTrustWhenDealingWithOtherUsers;

  /// No description provided for @acceptedFormats.
  ///
  /// In en, this message translates to:
  /// **'Accepted formats'**
  String get acceptedFormats;

  /// No description provided for @yourProfilePictureNeedsToFollowTheCommonCommunityRules.
  ///
  /// In en, this message translates to:
  /// **'Your profile picture needs to follow the common community rules'**
  String get yourProfilePictureNeedsToFollowTheCommonCommunityRules;

  /// No description provided for @profilePictureMaxSize.
  ///
  /// In en, this message translates to:
  /// **'Profile picture max size'**
  String get profilePictureMaxSize;

  /// No description provided for @megaBytes.
  ///
  /// In en, this message translates to:
  /// **'Mega bytes'**
  String get megaBytes;

  /// No description provided for @publishAnAd.
  ///
  /// In en, this message translates to:
  /// **'Publish an ad'**
  String get publishAnAd;

  /// No description provided for @adPublishedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Ad published successfully'**
  String get adPublishedSuccessfully;

  /// No description provided for @adEditedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Ad edited successfully'**
  String get adEditedSuccessfully;

  /// No description provided for @draft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get draft;

  /// No description provided for @finishAd.
  ///
  /// In en, this message translates to:
  /// **'Finish ad'**
  String get finishAd;

  /// No description provided for @doYouReallyWishToCancelPublishing.
  ///
  /// In en, this message translates to:
  /// **'Do you really wish to cancel publishing?'**
  String get doYouReallyWishToCancelPublishing;

  /// No description provided for @youCanSaveYourClassifiedAdAsADraftAndFinishItLaterThroughMyAdsPageWheneverYouWantDoYouWishToDoSo.
  ///
  /// In en, this message translates to:
  /// **'You can save your classified ad as a draft and finish it later through my ads page whenever you want; do you wish to do so?'**
  String get youCanSaveYourClassifiedAdAsADraftAndFinishItLaterThroughMyAdsPageWheneverYouWantDoYouWishToDoSo;

  /// No description provided for @saveAsDraft.
  ///
  /// In en, this message translates to:
  /// **'Save as draft'**
  String get saveAsDraft;

  /// No description provided for @exitWithoutSaving.
  ///
  /// In en, this message translates to:
  /// **'Exit without saving'**
  String get exitWithoutSaving;

  /// No description provided for @adSavedAsDraftSavedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Ad saved as draft saved successfully'**
  String get adSavedAsDraftSavedSuccessfully;

  /// No description provided for @timeForSales.
  ///
  /// In en, this message translates to:
  /// **'Time for sales!'**
  String get timeForSales;

  /// No description provided for @changeImage.
  ///
  /// In en, this message translates to:
  /// **'Change image'**
  String get changeImage;

  /// No description provided for @removeImage.
  ///
  /// In en, this message translates to:
  /// **'Remove image'**
  String get removeImage;

  /// No description provided for @gettingStarted.
  ///
  /// In en, this message translates to:
  /// **'Getting started'**
  String get gettingStarted;

  /// No description provided for @tarbooshPlatformForClassifiedAds.
  ///
  /// In en, this message translates to:
  /// **'Tarboosh Platform For Classified Ads'**
  String get tarbooshPlatformForClassifiedAds;

  /// No description provided for @tellUsMore.
  ///
  /// In en, this message translates to:
  /// **'Tell us more'**
  String get tellUsMore;

  /// No description provided for @addImages.
  ///
  /// In en, this message translates to:
  /// **'Add images'**
  String get addImages;

  /// No description provided for @addRelevantImagesForYourClassifiedAd.
  ///
  /// In en, this message translates to:
  /// **'Add relevant images for your classified ad'**
  String get addRelevantImagesForYourClassifiedAd;

  /// No description provided for @primaryImage.
  ///
  /// In en, this message translates to:
  /// **'Primary image'**
  String get primaryImage;

  /// No description provided for @setYourPrice.
  ///
  /// In en, this message translates to:
  /// **'Set your price'**
  String get setYourPrice;

  /// No description provided for @nameYourPrice.
  ///
  /// In en, this message translates to:
  /// **'Name your price'**
  String get nameYourPrice;

  /// No description provided for @donationGiveAway.
  ///
  /// In en, this message translates to:
  /// **'I want to donate it (Give away)'**
  String get donationGiveAway;

  /// No description provided for @freeGiveAway.
  ///
  /// In en, this message translates to:
  /// **'Free (Give away)'**
  String get freeGiveAway;

  /// No description provided for @describeYourAdAccurately.
  ///
  /// In en, this message translates to:
  /// **'Describe your ad accurately'**
  String get describeYourAdAccurately;

  /// No description provided for @whatIsYourAdTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your classified ad\'s title?'**
  String get whatIsYourAdTitle;

  /// No description provided for @invalidTitle.
  ///
  /// In en, this message translates to:
  /// **'Invalid title'**
  String get invalidTitle;

  /// No description provided for @invalidDescription.
  ///
  /// In en, this message translates to:
  /// **'Invalid description'**
  String get invalidDescription;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @loginAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Login as guest'**
  String get loginAsGuest;

  /// No description provided for @iDontHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'I don\'t have an account'**
  String get iDontHaveAnAccount;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get contactUs;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @automaticReviewsHelpWithBuildingBetterTrustBetweenUsersByLeavingAPositiveReviewForTheUserAfter15DaysOnceTheyHaveSubmittedAReviewForTheOtherPartyInATransactionEvenIfOnePartyDoesntLeaveAReviewInReturn.
  ///
  /// In en, this message translates to:
  /// **'Automatic reviews help with building better trust between users by leaving a positive review for the user after 15 days once they have submitted a review for the other party in a transaction, even if one party doesn\'t leave a review in return'**
  String
      get automaticReviewsHelpWithBuildingBetterTrustBetweenUsersByLeavingAPositiveReviewForTheUserAfter15DaysOnceTheyHaveSubmittedAReviewForTheOtherPartyInATransactionEvenIfOnePartyDoesntLeaveAReviewInReturn;

  /// No description provided for @createANewAccount.
  ///
  /// In en, this message translates to:
  /// **'Create a new account'**
  String get createANewAccount;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @youWillBeLoggedOutOfAllOtherLoggedInDevices.
  ///
  /// In en, this message translates to:
  /// **'You will be logged out of all previously logged in devices that used the old password'**
  String get youWillBeLoggedOutOfAllOtherLoggedInDevices;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @phoneNumberAfterCountryCode.
  ///
  /// In en, this message translates to:
  /// **'Phone number (after country code)'**
  String get phoneNumberAfterCountryCode;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'E-mail'**
  String get email;

  /// No description provided for @newEmail.
  ///
  /// In en, this message translates to:
  /// **'New e-mail'**
  String get newEmail;

  /// No description provided for @oldEmail.
  ///
  /// In en, this message translates to:
  /// **'Old e-mail'**
  String get oldEmail;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @haveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Have an account? Login'**
  String get haveAnAccount;

  /// No description provided for @dontHaveAnAccountRegister.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Register now!'**
  String get dontHaveAnAccountRegister;

  /// No description provided for @confirmAccount.
  ///
  /// In en, this message translates to:
  /// **'Confirm account'**
  String get confirmAccount;

  /// No description provided for @verificationCode.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get verificationCode;

  /// No description provided for @setANewPassword.
  ///
  /// In en, this message translates to:
  /// **'Set a new password'**
  String get setANewPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @currentPasswordIsWrong.
  ///
  /// In en, this message translates to:
  /// **'Current password is wrong'**
  String get currentPasswordIsWrong;

  /// No description provided for @passwordChangedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully'**
  String get passwordChangedSuccessfully;

  /// No description provided for @twoFactorAuthenticationEnabledSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Two-factor authentication enabled successfully'**
  String get twoFactorAuthenticationEnabledSuccessfully;

  /// No description provided for @twoFactorAuthenticationDisabledSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Two-factor authentication disabled successfully'**
  String get twoFactorAuthenticationDisabledSuccessfully;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get myProfile;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @bio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bio;

  /// No description provided for @personalTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal title'**
  String get personalTitle;

  /// No description provided for @mister.
  ///
  /// In en, this message translates to:
  /// **'Mister'**
  String get mister;

  /// No description provided for @misses.
  ///
  /// In en, this message translates to:
  /// **'Misses'**
  String get misses;

  /// No description provided for @locationOfResidenceHelpsShowingRelativeAds.
  ///
  /// In en, this message translates to:
  /// **'Location of residence helps showing you relative ads'**
  String get locationOfResidenceHelpsShowingRelativeAds;

  /// No description provided for @locationOfResidence.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locationOfResidence;

  /// No description provided for @youUploadedAnImageThatIsAboveTheMaxSizeConstraintWhichIs.
  ///
  /// In en, this message translates to:
  /// **'You uploaded an image that is above the max size constraint which is'**
  String get youUploadedAnImageThatIsAboveTheMaxSizeConstraintWhichIs;

  /// No description provided for @improvingContentRelativityOptional.
  ///
  /// In en, this message translates to:
  /// **'Improving content relativity (Optional)'**
  String get improvingContentRelativityOptional;

  /// No description provided for @pleaseEnterYourAddressForBetterContent.
  ///
  /// In en, this message translates to:
  /// **'Please enter your address for better content.'**
  String get pleaseEnterYourAddressForBetterContent;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get lastName;

  /// No description provided for @subscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get subscriptions;

  /// No description provided for @subscribeMore.
  ///
  /// In en, this message translates to:
  /// **'Subscribe more'**
  String get subscribeMore;

  /// No description provided for @subscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscription;

  /// No description provided for @cards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get cards;

  /// No description provided for @reports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reports;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @appSettings.
  ///
  /// In en, this message translates to:
  /// **'App Settings'**
  String get appSettings;

  /// No description provided for @checkThisPageRegularlyToAlwaysStayUpToDate.
  ///
  /// In en, this message translates to:
  /// **'Check this page regularly to always stay up to date!'**
  String get checkThisPageRegularlyToAlwaysStayUpToDate;

  /// No description provided for @completeAndEditYourSettingsAndPreferences.
  ///
  /// In en, this message translates to:
  /// **'Complete and edit your settings and preferences'**
  String get completeAndEditYourSettingsAndPreferences;

  /// No description provided for @classifiedAds.
  ///
  /// In en, this message translates to:
  /// **'Classified ads'**
  String get classifiedAds;

  /// No description provided for @classifiedAdsWithoutThe.
  ///
  /// In en, this message translates to:
  /// **'Classified ads'**
  String get classifiedAdsWithoutThe;

  /// No description provided for @classifiedAdsFor.
  ///
  /// In en, this message translates to:
  /// **'Classified ads for'**
  String get classifiedAdsFor;

  /// No description provided for @classifiedAdsCount.
  ///
  /// In en, this message translates to:
  /// **'Classified ads'**
  String get classifiedAdsCount;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get allCategories;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @manageYourClassifiedAds.
  ///
  /// In en, this message translates to:
  /// **'Manage your classified ads'**
  String get manageYourClassifiedAds;

  /// No description provided for @connectionAndSecurity.
  ///
  /// In en, this message translates to:
  /// **'Connection and Security'**
  String get connectionAndSecurity;

  /// No description provided for @protectYourAccountAndReviewSecurityLevel.
  ///
  /// In en, this message translates to:
  /// **'Protect your account and review security level'**
  String get protectYourAccountAndReviewSecurityLevel;

  /// No description provided for @accountProtectionLevel.
  ///
  /// In en, this message translates to:
  /// **'Account protection level'**
  String get accountProtectionLevel;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @subjects.
  ///
  /// In en, this message translates to:
  /// **'Subjects'**
  String get subjects;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @scanQrCode.
  ///
  /// In en, this message translates to:
  /// **'Scan QR code'**
  String get scanQrCode;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'Or'**
  String get or;

  /// No description provided for @chooseToSubscribe.
  ///
  /// In en, this message translates to:
  /// **'Choose to subscribe'**
  String get chooseToSubscribe;

  /// No description provided for @chooseTeam.
  ///
  /// In en, this message translates to:
  /// **'Choose team'**
  String get chooseTeam;

  /// No description provided for @chooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get chooseFile;

  /// No description provided for @college.
  ///
  /// In en, this message translates to:
  /// **'College'**
  String get college;

  /// No description provided for @department.
  ///
  /// In en, this message translates to:
  /// **'Department'**
  String get department;

  /// No description provided for @departments.
  ///
  /// In en, this message translates to:
  /// **'Departments'**
  String get departments;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @sendingPincodeToEmail.
  ///
  /// In en, this message translates to:
  /// **'Sending PIN code to e-mail ...'**
  String get sendingPincodeToEmail;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @term.
  ///
  /// In en, this message translates to:
  /// **'Term'**
  String get term;

  /// No description provided for @team.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get team;

  /// No description provided for @university.
  ///
  /// In en, this message translates to:
  /// **'University'**
  String get university;

  /// No description provided for @paymentCenters.
  ///
  /// In en, this message translates to:
  /// **'Payment centers'**
  String get paymentCenters;

  /// No description provided for @pointOfSales.
  ///
  /// In en, this message translates to:
  /// **'Point of sales'**
  String get pointOfSales;

  /// No description provided for @pointOfSale.
  ///
  /// In en, this message translates to:
  /// **'Point of sale'**
  String get pointOfSale;

  /// No description provided for @locationOnMap.
  ///
  /// In en, this message translates to:
  /// **'Location on map'**
  String get locationOnMap;

  /// No description provided for @aleppo.
  ///
  /// In en, this message translates to:
  /// **'Aleppo'**
  String get aleppo;

  /// No description provided for @facultyOfMedicinePaymentCenter.
  ///
  /// In en, this message translates to:
  /// **'Faculty of medicine payment center'**
  String get facultyOfMedicinePaymentCenter;

  /// No description provided for @damascus.
  ///
  /// In en, this message translates to:
  /// **'Damascus'**
  String get damascus;

  /// No description provided for @alkamalLibrary.
  ///
  /// In en, this message translates to:
  /// **'Alkamal library'**
  String get alkamalLibrary;

  /// No description provided for @tartous.
  ///
  /// In en, this message translates to:
  /// **'Tartous'**
  String get tartous;

  /// No description provided for @universityLibrary.
  ///
  /// In en, this message translates to:
  /// **'University library'**
  String get universityLibrary;

  /// No description provided for @latakia.
  ///
  /// In en, this message translates to:
  /// **'Latakia'**
  String get latakia;

  /// No description provided for @sokratLibrary.
  ///
  /// In en, this message translates to:
  /// **'Sokrat library'**
  String get sokratLibrary;

  /// No description provided for @hamah.
  ///
  /// In en, this message translates to:
  /// **'Hamah'**
  String get hamah;

  /// No description provided for @osamaLibrary.
  ///
  /// In en, this message translates to:
  /// **'Osama library'**
  String get osamaLibrary;

  /// No description provided for @homs.
  ///
  /// In en, this message translates to:
  /// **'Homs'**
  String get homs;

  /// No description provided for @tharifLibrary.
  ///
  /// In en, this message translates to:
  /// **'Tharif library'**
  String get tharifLibrary;

  /// No description provided for @pleasePayTheAmountDueWithinAPeriodNotExceedingOneWeek.
  ///
  /// In en, this message translates to:
  /// **'Please pay the amount due within a period not exceeding one week'**
  String get pleasePayTheAmountDueWithinAPeriodNotExceedingOneWeek;

  /// No description provided for @universities.
  ///
  /// In en, this message translates to:
  /// **'Universities'**
  String get universities;

  /// No description provided for @faculties.
  ///
  /// In en, this message translates to:
  /// **'Faculties'**
  String get faculties;

  /// No description provided for @dept.
  ///
  /// In en, this message translates to:
  /// **'Dept'**
  String get dept;

  /// No description provided for @studyYear.
  ///
  /// In en, this message translates to:
  /// **'Study year'**
  String get studyYear;

  /// No description provided for @semester.
  ///
  /// In en, this message translates to:
  /// **'Semester'**
  String get semester;

  /// No description provided for @questionGroups.
  ///
  /// In en, this message translates to:
  /// **'Question groups'**
  String get questionGroups;

  /// No description provided for @videos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get videos;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @corrects.
  ///
  /// In en, this message translates to:
  /// **'Corrects'**
  String get corrects;

  /// No description provided for @question.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get question;

  /// No description provided for @aldawrat.
  ///
  /// In en, this message translates to:
  /// **'Aldawrat'**
  String get aldawrat;

  /// No description provided for @banks.
  ///
  /// In en, this message translates to:
  /// **'Banks'**
  String get banks;

  /// No description provided for @tagsColors.
  ///
  /// In en, this message translates to:
  /// **'Tags colors'**
  String get tagsColors;

  /// No description provided for @lectures.
  ///
  /// In en, this message translates to:
  /// **'Lectures'**
  String get lectures;

  /// No description provided for @subject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get subject;

  /// No description provided for @important.
  ///
  /// In en, this message translates to:
  /// **'Important'**
  String get important;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @questions.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get questions;

  /// No description provided for @references.
  ///
  /// In en, this message translates to:
  /// **'References'**
  String get references;

  /// No description provided for @htmls.
  ///
  /// In en, this message translates to:
  /// **'Htmls'**
  String get htmls;

  /// No description provided for @paragraphs.
  ///
  /// In en, this message translates to:
  /// **'Paragraphs'**
  String get paragraphs;

  /// No description provided for @exams.
  ///
  /// In en, this message translates to:
  /// **'Exams'**
  String get exams;

  /// No description provided for @thereAre.
  ///
  /// In en, this message translates to:
  /// **'There are'**
  String get thereAre;

  /// No description provided for @devicesConnectedToYourAccount.
  ///
  /// In en, this message translates to:
  /// **'device(s) connected to your account'**
  String get devicesConnectedToYourAccount;

  /// No description provided for @thisIsAListOfYourDevices.
  ///
  /// In en, this message translates to:
  /// **'This is a list of devices logged into your account, if there\'s any unknown device, we strongly recommend to disconnect it and change your password immediately to ensure your account security'**
  String get thisIsAListOfYourDevices;

  /// No description provided for @disconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnect;

  /// No description provided for @deviceDisconnectedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Device disconnected successfully'**
  String get deviceDisconnectedSuccessfully;

  /// No description provided for @questionsWithTags.
  ///
  /// In en, this message translates to:
  /// **'Questions with tags'**
  String get questionsWithTags;

  /// No description provided for @questionsWithParagraphs.
  ///
  /// In en, this message translates to:
  /// **'Questions with paragraphs'**
  String get questionsWithParagraphs;

  /// No description provided for @questionsWithNotes.
  ///
  /// In en, this message translates to:
  /// **'Questions with notes'**
  String get questionsWithNotes;

  /// No description provided for @advancedSearch.
  ///
  /// In en, this message translates to:
  /// **'Advanced search'**
  String get advancedSearch;

  /// No description provided for @tagsOfSubject.
  ///
  /// In en, this message translates to:
  /// **'Tags of subject'**
  String get tagsOfSubject;

  /// No description provided for @descriptionOfSubject.
  ///
  /// In en, this message translates to:
  /// **'Description of subject'**
  String get descriptionOfSubject;

  /// No description provided for @advancedSearchText.
  ///
  /// In en, this message translates to:
  /// **'Advanced search offers you several features, including collecting frequently asked questions and displaying the number of repetitions for each question. Several options for filtering, either by doctors, topics, and important tags, as well as by exams and banks.'**
  String get advancedSearchText;

  /// No description provided for @tagsOfSubjectText.
  ///
  /// In en, this message translates to:
  /// **'Important divisions of the subject: It is divided into several sections, including: Doctor - Names of lectures - Names of topics. Its goal is to facilitate the process of self-testing after each academic achievement.'**
  String get tagsOfSubjectText;

  /// No description provided for @thereIsNoDescription.
  ///
  /// In en, this message translates to:
  /// **'There is no description'**
  String get thereIsNoDescription;

  /// No description provided for @exam.
  ///
  /// In en, this message translates to:
  /// **'Exam'**
  String get exam;

  /// No description provided for @bank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get bank;

  /// No description provided for @showCorrectAnswers.
  ///
  /// In en, this message translates to:
  /// **'Show correct answers'**
  String get showCorrectAnswers;

  /// No description provided for @examsRelatedToQuestion.
  ///
  /// In en, this message translates to:
  /// **'Exams related to question'**
  String get examsRelatedToQuestion;

  /// No description provided for @banksRelatedToQuestion.
  ///
  /// In en, this message translates to:
  /// **'Banks related to question'**
  String get banksRelatedToQuestion;

  /// No description provided for @showImageExplainTranslate.
  ///
  /// In en, this message translates to:
  /// **'Show image explain translate'**
  String get showImageExplainTranslate;

  /// No description provided for @doYouWantToBackAllDataWillBeRemoved.
  ///
  /// In en, this message translates to:
  /// **'Do you want to back? all your data will be removed'**
  String get doYouWantToBackAllDataWillBeRemoved;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @showRating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get showRating;

  /// No description provided for @resetAnswers.
  ///
  /// In en, this message translates to:
  /// **'Reset answers'**
  String get resetAnswers;

  /// No description provided for @searchByNumOrTextOfQuestion.
  ///
  /// In en, this message translates to:
  /// **'Search by number or text of a question'**
  String get searchByNumOrTextOfQuestion;

  /// No description provided for @result.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get result;

  /// No description provided for @correctAnswers.
  ///
  /// In en, this message translates to:
  /// **'Correct answers'**
  String get correctAnswers;

  /// No description provided for @wrongAnswers.
  ///
  /// In en, this message translates to:
  /// **'Wrong answers'**
  String get wrongAnswers;

  /// No description provided for @answeredQuestions.
  ///
  /// In en, this message translates to:
  /// **'Answered questions'**
  String get answeredQuestions;

  /// No description provided for @withoutClassify.
  ///
  /// In en, this message translates to:
  /// **'Without classify'**
  String get withoutClassify;

  /// No description provided for @tagDetails.
  ///
  /// In en, this message translates to:
  /// **'Tag details'**
  String get tagDetails;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @theSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get theSearch;

  /// No description provided for @tagsOfFile.
  ///
  /// In en, this message translates to:
  /// **'Tags of file'**
  String get tagsOfFile;

  /// No description provided for @tagName.
  ///
  /// In en, this message translates to:
  /// **'Tag name'**
  String get tagName;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @tagsSortMode.
  ///
  /// In en, this message translates to:
  /// **'Tags sort mode'**
  String get tagsSortMode;

  /// No description provided for @aToZ.
  ///
  /// In en, this message translates to:
  /// **'A-Z'**
  String get aToZ;

  /// No description provided for @sortByPage.
  ///
  /// In en, this message translates to:
  /// **'Sort by page'**
  String get sortByPage;

  /// No description provided for @sortByExamsCount.
  ///
  /// In en, this message translates to:
  /// **'Sort by exams count'**
  String get sortByExamsCount;

  /// No description provided for @sortByBanksCount.
  ///
  /// In en, this message translates to:
  /// **'Sort by banks count'**
  String get sortByBanksCount;

  /// No description provided for @tagsSortType.
  ///
  /// In en, this message translates to:
  /// **'Tags sort type'**
  String get tagsSortType;

  /// No description provided for @asc.
  ///
  /// In en, this message translates to:
  /// **'Asc'**
  String get asc;

  /// No description provided for @desc.
  ///
  /// In en, this message translates to:
  /// **'Desc'**
  String get desc;

  /// No description provided for @quality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get quality;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// No description provided for @ratings.
  ///
  /// In en, this message translates to:
  /// **'Ratings'**
  String get ratings;

  /// No description provided for @reviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviews;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @noteDetails.
  ///
  /// In en, this message translates to:
  /// **'Note details'**
  String get noteDetails;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @answers.
  ///
  /// In en, this message translates to:
  /// **'Answers'**
  String get answers;

  /// No description provided for @updateNote.
  ///
  /// In en, this message translates to:
  /// **'Update note'**
  String get updateNote;

  /// No description provided for @addRating.
  ///
  /// In en, this message translates to:
  /// **'Add rating'**
  String get addRating;

  /// No description provided for @addNote.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get addNote;

  /// No description provided for @orderNote.
  ///
  /// In en, this message translates to:
  /// **'Order note'**
  String get orderNote;

  /// No description provided for @updateRating.
  ///
  /// In en, this message translates to:
  /// **'Update rating'**
  String get updateRating;

  /// No description provided for @comment.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get comment;

  /// No description provided for @sendRating.
  ///
  /// In en, this message translates to:
  /// **'Send rating'**
  String get sendRating;

  /// No description provided for @writeComment.
  ///
  /// In en, this message translates to:
  /// **'Write a comment'**
  String get writeComment;

  /// No description provided for @writeNote.
  ///
  /// In en, this message translates to:
  /// **'Write a note'**
  String get writeNote;

  /// No description provided for @writeQuestion.
  ///
  /// In en, this message translates to:
  /// **'Write a question'**
  String get writeQuestion;

  /// No description provided for @writeAnswer.
  ///
  /// In en, this message translates to:
  /// **'Write a answer'**
  String get writeAnswer;

  /// No description provided for @writeReply.
  ///
  /// In en, this message translates to:
  /// **'Write a reply'**
  String get writeReply;

  /// No description provided for @sendNote.
  ///
  /// In en, this message translates to:
  /// **'Send note'**
  String get sendNote;

  /// No description provided for @addQuestion.
  ///
  /// In en, this message translates to:
  /// **'Add a question'**
  String get addQuestion;

  /// No description provided for @updateQuestion.
  ///
  /// In en, this message translates to:
  /// **'Update question'**
  String get updateQuestion;

  /// No description provided for @addAnswer.
  ///
  /// In en, this message translates to:
  /// **'Add an answer'**
  String get addAnswer;

  /// No description provided for @updateAnswer.
  ///
  /// In en, this message translates to:
  /// **'Update answer'**
  String get updateAnswer;

  /// No description provided for @addComment.
  ///
  /// In en, this message translates to:
  /// **'Add an comment'**
  String get addComment;

  /// No description provided for @updateComment.
  ///
  /// In en, this message translates to:
  /// **'Update comment'**
  String get updateComment;

  /// No description provided for @addReply.
  ///
  /// In en, this message translates to:
  /// **'Add an reply'**
  String get addReply;

  /// No description provided for @updateReply.
  ///
  /// In en, this message translates to:
  /// **'Update reply'**
  String get updateReply;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteMyAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get deleteMyAccount;

  /// No description provided for @blockUser.
  ///
  /// In en, this message translates to:
  /// **'Block this user'**
  String get blockUser;

  /// No description provided for @unblockUser.
  ///
  /// In en, this message translates to:
  /// **'Unblock this user'**
  String get unblockUser;

  /// No description provided for @reportUser.
  ///
  /// In en, this message translates to:
  /// **'Report this user'**
  String get reportUser;

  /// No description provided for @complaintReceivedReviewPending.
  ///
  /// In en, this message translates to:
  /// **'Your complaint has been received; we will take necessary actions after reviewing the complaint against this user.'**
  String get complaintReceivedReviewPending;

  /// No description provided for @complaintReceivedReviewPendingAd.
  ///
  /// In en, this message translates to:
  /// **'Your complaint has been received; We will take the necessary action after reviewing the complaint about this advertisement'**
  String get complaintReceivedReviewPendingAd;

  /// No description provided for @deleteChat.
  ///
  /// In en, this message translates to:
  /// **'Delete conversation'**
  String get deleteChat;

  /// No description provided for @userBlockedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'User blocked successfully'**
  String get userBlockedSuccessfully;

  /// No description provided for @userUnblockedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'User unblocked successfully'**
  String get userUnblockedSuccessfully;

  /// No description provided for @chatDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Chat deleted successfully'**
  String get chatDeletedSuccessfully;

  /// No description provided for @mutualBlock.
  ///
  /// In en, this message translates to:
  /// **'Mutual Block'**
  String get mutualBlock;

  /// No description provided for @youBlockedUser.
  ///
  /// In en, this message translates to:
  /// **'You blocked this user'**
  String get youBlockedUser;

  /// No description provided for @userBlockedYou.
  ///
  /// In en, this message translates to:
  /// **'You have been blocked by this user'**
  String get userBlockedYou;

  /// No description provided for @cannotSendMessages.
  ///
  /// In en, this message translates to:
  /// **'Cannot send or receive any messages'**
  String get cannotSendMessages;

  /// No description provided for @comments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get comments;

  /// No description provided for @replies.
  ///
  /// In en, this message translates to:
  /// **'Replies'**
  String get replies;

  /// No description provided for @speed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get speed;

  /// No description provided for @repeatVideo.
  ///
  /// In en, this message translates to:
  /// **'Repeat video'**
  String get repeatVideo;

  /// No description provided for @on.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get on;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @searchOptions.
  ///
  /// In en, this message translates to:
  /// **'Search options'**
  String get searchOptions;

  /// No description provided for @repeatedQuestions.
  ///
  /// In en, this message translates to:
  /// **'Repeated questions'**
  String get repeatedQuestions;

  /// No description provided for @collectingRepeatedQuestions.
  ///
  /// In en, this message translates to:
  /// **'Collecting search options'**
  String get collectingRepeatedQuestions;

  /// No description provided for @withoutCollecting.
  ///
  /// In en, this message translates to:
  /// **'Without collecting'**
  String get withoutCollecting;

  /// No description provided for @timesRepeatedQuestionInExams.
  ///
  /// In en, this message translates to:
  /// **'Times repeated question in exams'**
  String get timesRepeatedQuestionInExams;

  /// No description provided for @allTimes.
  ///
  /// In en, this message translates to:
  /// **'All times'**
  String get allTimes;

  /// No description provided for @moreThanTwo.
  ///
  /// In en, this message translates to:
  /// **'More than 2'**
  String get moreThanTwo;

  /// No description provided for @moreThanFive.
  ///
  /// In en, this message translates to:
  /// **'More than 5'**
  String get moreThanFive;

  /// No description provided for @allOptions.
  ///
  /// In en, this message translates to:
  /// **'All options'**
  String get allOptions;

  /// No description provided for @withoutOptions.
  ///
  /// In en, this message translates to:
  /// **'Without options'**
  String get withoutOptions;

  /// No description provided for @oneOptionAtLeast.
  ///
  /// In en, this message translates to:
  /// **'One option at least'**
  String get oneOptionAtLeast;

  /// No description provided for @oneAtLeast.
  ///
  /// In en, this message translates to:
  /// **'One at least'**
  String get oneAtLeast;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'_ Name required.'**
  String get nameRequired;

  /// No description provided for @phoneNumberRequired.
  ///
  /// In en, this message translates to:
  /// **'_ Phone number required.'**
  String get phoneNumberRequired;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'_ Email required.'**
  String get emailRequired;

  /// No description provided for @emailAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'This e-mail is already used before'**
  String get emailAlreadyExists;

  /// No description provided for @phoneNumberOrEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'_ Phone number or email required.'**
  String get phoneNumberOrEmailRequired;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'_ Password required.'**
  String get passwordRequired;

  /// No description provided for @passwordStrength.
  ///
  /// In en, this message translates to:
  /// **'Password strength'**
  String get passwordStrength;

  /// No description provided for @weak.
  ///
  /// In en, this message translates to:
  /// **'weak'**
  String get weak;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'medium'**
  String get medium;

  /// No description provided for @strong.
  ///
  /// In en, this message translates to:
  /// **'strong'**
  String get strong;

  /// No description provided for @alertWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get alertWarning;

  /// No description provided for @alertError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get alertError;

  /// No description provided for @alertSuccess.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get alertSuccess;

  /// No description provided for @alertInfo.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get alertInfo;

  /// No description provided for @alertQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get alertQuestion;

  /// No description provided for @confirmCodeRequired.
  ///
  /// In en, this message translates to:
  /// **'_ Confirm code required.'**
  String get confirmCodeRequired;

  /// No description provided for @emailConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Email confirmation'**
  String get emailConfirmation;

  /// No description provided for @emailVerification.
  ///
  /// In en, this message translates to:
  /// **'Email verification.'**
  String get emailVerification;

  /// No description provided for @phoneNumberConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Phone number confirmation'**
  String get phoneNumberConfirmation;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCode;

  /// No description provided for @passwordFieldsDoNotEqual.
  ///
  /// In en, this message translates to:
  /// **'Password fields do not equal'**
  String get passwordFieldsDoNotEqual;

  /// No description provided for @codeSentToPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Code sent to phone number'**
  String get codeSentToPhoneNumber;

  /// No description provided for @codeSentToEmail.
  ///
  /// In en, this message translates to:
  /// **'Code sent to email'**
  String get codeSentToEmail;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPassword;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @confirmPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'- Sure password required.'**
  String get confirmPasswordRequired;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @gettingInfo.
  ///
  /// In en, this message translates to:
  /// **'Getting info'**
  String get gettingInfo;

  /// No description provided for @operationIsDone.
  ///
  /// In en, this message translates to:
  /// **'Operation is done'**
  String get operationIsDone;

  /// No description provided for @pleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait'**
  String get pleaseWait;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @notAll.
  ///
  /// In en, this message translates to:
  /// **'Not all'**
  String get notAll;

  /// No description provided for @mine.
  ///
  /// In en, this message translates to:
  /// **'Mine'**
  String get mine;

  /// No description provided for @app.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get app;

  /// No description provided for @student.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get student;

  /// No description provided for @notificationDetails.
  ///
  /// In en, this message translates to:
  /// **'Notification details'**
  String get notificationDetails;

  /// No description provided for @noDataFound.
  ///
  /// In en, this message translates to:
  /// **'No Data found'**
  String get noDataFound;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @doNotHesitateToContactUsOnSocialMediaPlatforms.
  ///
  /// In en, this message translates to:
  /// **'Do not hesitate to contact us on social media platforms'**
  String get doNotHesitateToContactUsOnSocialMediaPlatforms;

  /// No description provided for @whyAreWeHereQuestion.
  ///
  /// In en, this message translates to:
  /// **'Why are we here?'**
  String get whyAreWeHereQuestion;

  /// No description provided for @rightsProperty.
  ///
  /// In en, this message translates to:
  /// **'Rights property © '**
  String get rightsProperty;

  /// No description provided for @allRightsSaved.
  ///
  /// In en, this message translates to:
  /// **'All rights saved'**
  String get allRightsSaved;

  /// No description provided for @noThing.
  ///
  /// In en, this message translates to:
  /// **'No thing'**
  String get noThing;

  /// No description provided for @paidActive.
  ///
  /// In en, this message translates to:
  /// **'Paid active'**
  String get paidActive;

  /// No description provided for @paidExpired.
  ///
  /// In en, this message translates to:
  /// **'Paid expired'**
  String get paidExpired;

  /// No description provided for @notPaidActive.
  ///
  /// In en, this message translates to:
  /// **'Not paid active'**
  String get notPaidActive;

  /// No description provided for @notPaidExpired.
  ///
  /// In en, this message translates to:
  /// **'Not paid expired'**
  String get notPaidExpired;

  /// No description provided for @subscribed.
  ///
  /// In en, this message translates to:
  /// **'Subscribed'**
  String get subscribed;

  /// No description provided for @locked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get locked;

  /// No description provided for @blockedActive.
  ///
  /// In en, this message translates to:
  /// **'Blocked active'**
  String get blockedActive;

  /// No description provided for @blockedExpired.
  ///
  /// In en, this message translates to:
  /// **'Blocked expired'**
  String get blockedExpired;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @notPaid.
  ///
  /// In en, this message translates to:
  /// **'Not paid'**
  String get notPaid;

  /// No description provided for @block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get block;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @expired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get expired;

  /// No description provided for @activeAds.
  ///
  /// In en, this message translates to:
  /// **'Active ads'**
  String get activeAds;

  /// No description provided for @expiredAds.
  ///
  /// In en, this message translates to:
  /// **'Expired ads'**
  String get expiredAds;

  /// No description provided for @myAds.
  ///
  /// In en, this message translates to:
  /// **'My ads'**
  String get myAds;

  /// No description provided for @sellFaster.
  ///
  /// In en, this message translates to:
  /// **'Sell faster'**
  String get sellFaster;

  /// No description provided for @subscribing.
  ///
  /// In en, this message translates to:
  /// **'Subscribing'**
  String get subscribing;

  /// No description provided for @pleaseChooseOneSubjectAtLeast.
  ///
  /// In en, this message translates to:
  /// **'Please choose one subject at least'**
  String get pleaseChooseOneSubjectAtLeast;

  /// No description provided for @noMoreData.
  ///
  /// In en, this message translates to:
  /// **'No more data'**
  String get noMoreData;

  /// No description provided for @subjectIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Subject is required'**
  String get subjectIsRequired;

  /// No description provided for @subjectEdittedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Subject updated successfully'**
  String get subjectEdittedSuccessfully;

  /// No description provided for @accountInformationEdittedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Account information edited successfully'**
  String get accountInformationEdittedSuccessfully;

  /// No description provided for @emailEdittedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'E-mail edited successfully'**
  String get emailEdittedSuccessfully;

  /// No description provided for @residenceLocationEdittedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Residence location edited successfully'**
  String get residenceLocationEdittedSuccessfully;

  /// No description provided for @onlineStatusVisibilityEdittedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Online status visibility edited successfully'**
  String get onlineStatusVisibilityEdittedSuccessfully;

  /// No description provided for @accountDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Account deleted successfully'**
  String get accountDeletedSuccessfully;

  /// No description provided for @profilePictureUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Profile picture updated successfully'**
  String get profilePictureUpdatedSuccessfully;

  /// No description provided for @profilePictureRemovedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Profile picture removed successfully'**
  String get profilePictureRemovedSuccessfully;

  /// No description provided for @thereIsNoBanks.
  ///
  /// In en, this message translates to:
  /// **'There is no banks'**
  String get thereIsNoBanks;

  /// No description provided for @thereIsNoExams.
  ///
  /// In en, this message translates to:
  /// **'There is no exams'**
  String get thereIsNoExams;

  /// No description provided for @correctedQuestions.
  ///
  /// In en, this message translates to:
  /// **'Corrected questions'**
  String get correctedQuestions;

  /// No description provided for @questionsGroups.
  ///
  /// In en, this message translates to:
  /// **'Question groups'**
  String get questionsGroups;

  /// No description provided for @chooseAnOperation.
  ///
  /// In en, this message translates to:
  /// **'Choose ann operation:'**
  String get chooseAnOperation;

  /// No description provided for @cut.
  ///
  /// In en, this message translates to:
  /// **'Cut'**
  String get cut;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @paste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get paste;

  /// No description provided for @areYouSureToDelete.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to delete this item? This action cannot be undone.'**
  String get areYouSureToDelete;

  /// No description provided for @areYouSureYouWantToDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account? this action can\'t be undone'**
  String get areYouSureYouWantToDeleteAccount;

  /// No description provided for @didNotGetTheCodeResend.
  ///
  /// In en, this message translates to:
  /// **'Did not get the code?'**
  String get didNotGetTheCodeResend;

  /// No description provided for @yourAccountIsNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Your account is not confirmed'**
  String get yourAccountIsNotConfirmed;

  /// No description provided for @sendingConfirmationCode.
  ///
  /// In en, this message translates to:
  /// **'Sending confirmation code'**
  String get sendingConfirmationCode;

  /// No description provided for @choose.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get choose;

  /// No description provided for @savedAds.
  ///
  /// In en, this message translates to:
  /// **'Saved ads'**
  String get savedAds;

  /// No description provided for @followedUsersAds.
  ///
  /// In en, this message translates to:
  /// **'Followed users ads'**
  String get followedUsersAds;

  /// No description provided for @youCanSeeAllYourFavoritedClassifiedAdsAcrossAllConnectedDevices.
  ///
  /// In en, this message translates to:
  /// **'You can see all your favorited classified ads across all your connected devices'**
  String get youCanSeeAllYourFavoritedClassifiedAdsAcrossAllConnectedDevices;

  /// No description provided for @ifAnAdIsNoLongerActiveItWillAutomaticallyDisappearFromYourFavorites.
  ///
  /// In en, this message translates to:
  /// **'If an ad is no longer active, it will automatically disappear from your favorites'**
  String get ifAnAdIsNoLongerActiveItWillAutomaticallyDisappearFromYourFavorites;

  /// No description provided for @classifiedAdsByUsersIFollow.
  ///
  /// In en, this message translates to:
  /// **'Classified ads by users I follow'**
  String get classifiedAdsByUsersIFollow;

  /// No description provided for @showFollowedUsers.
  ///
  /// In en, this message translates to:
  /// **'Show followed users'**
  String get showFollowedUsers;

  /// No description provided for @followedUsers.
  ///
  /// In en, this message translates to:
  /// **'Followed users'**
  String get followedUsers;

  /// No description provided for @usersThatIFollow.
  ///
  /// In en, this message translates to:
  /// **'Followed users'**
  String get usersThatIFollow;

  /// No description provided for @filterBy.
  ///
  /// In en, this message translates to:
  /// **'Filter by'**
  String get filterBy;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @categorySpec.
  ///
  /// In en, this message translates to:
  /// **'Category spec'**
  String get categorySpec;

  /// No description provided for @specs.
  ///
  /// In en, this message translates to:
  /// **'Specs'**
  String get specs;

  /// No description provided for @mapIsUnderDevelopment.
  ///
  /// In en, this message translates to:
  /// **'Map is under development'**
  String get mapIsUnderDevelopment;

  /// No description provided for @chooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose category'**
  String get chooseCategory;

  /// No description provided for @follow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get follow;

  /// No description provided for @followed.
  ///
  /// In en, this message translates to:
  /// **'Followed'**
  String get followed;

  /// No description provided for @youAreFollowingThisUser.
  ///
  /// In en, this message translates to:
  /// **'You are following this user now, you will be notified whenever they publish a new classified ad, you can also view their ads on favorites page'**
  String get youAreFollowingThisUser;

  /// No description provided for @memberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since'**
  String get memberSince;

  /// No description provided for @chooseAReason.
  ///
  /// In en, this message translates to:
  /// **'Choose a reason'**
  String get chooseAReason;

  /// No description provided for @chooseAMoreSpecificReason.
  ///
  /// In en, this message translates to:
  /// **'Choose a more specific reason'**
  String get chooseAMoreSpecificReason;

  /// No description provided for @illegalProduct.
  ///
  /// In en, this message translates to:
  /// **'Illegal product'**
  String get illegalProduct;

  /// No description provided for @thisAdViolatesTheCountrysLaw.
  ///
  /// In en, this message translates to:
  /// **'This ad violates the country\'s law'**
  String get thisAdViolatesTheCountrysLaw;

  /// No description provided for @lastStep.
  ///
  /// In en, this message translates to:
  /// **'Last step'**
  String get lastStep;

  /// No description provided for @additionalInfo.
  ///
  /// In en, this message translates to:
  /// **'Additional info'**
  String get additionalInfo;

  /// No description provided for @provideUsWithMoreDetailsToHelpUsSolveTheProblemTheBestWay.
  ///
  /// In en, this message translates to:
  /// **'Provide us with more details to help us solve the problem the best way'**
  String get provideUsWithMoreDetailsToHelpUsSolveTheProblemTheBestWay;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reason;

  /// No description provided for @mistakeInThisAd.
  ///
  /// In en, this message translates to:
  /// **'Mistake in this ad'**
  String get mistakeInThisAd;

  /// No description provided for @lastSeenAt.
  ///
  /// In en, this message translates to:
  /// **'Last seen at'**
  String get lastSeenAt;

  /// No description provided for @lastSeenSince.
  ///
  /// In en, this message translates to:
  /// **'Last seen since'**
  String get lastSeenSince;

  /// No description provided for @secondSingular.
  ///
  /// In en, this message translates to:
  /// **'a second'**
  String get secondSingular;

  /// No description provided for @secondsPlural.
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get secondsPlural;

  /// No description provided for @secondsArabicFixPlural.
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get secondsArabicFixPlural;

  /// No description provided for @secondsTwoPlural.
  ///
  /// In en, this message translates to:
  /// **'a couple seconds'**
  String get secondsTwoPlural;

  /// No description provided for @minuteSingular.
  ///
  /// In en, this message translates to:
  /// **'a minute'**
  String get minuteSingular;

  /// No description provided for @minutesPlural.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get minutesPlural;

  /// No description provided for @minutesArabicFixPlural.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get minutesArabicFixPlural;

  /// No description provided for @minutesTwoPlural.
  ///
  /// In en, this message translates to:
  /// **'a couple minutes'**
  String get minutesTwoPlural;

  /// No description provided for @hourSingular.
  ///
  /// In en, this message translates to:
  /// **'an hour'**
  String get hourSingular;

  /// No description provided for @hoursPlural.
  ///
  /// In en, this message translates to:
  /// **'hours'**
  String get hoursPlural;

  /// No description provided for @hoursArabicFixPlural.
  ///
  /// In en, this message translates to:
  /// **'hours'**
  String get hoursArabicFixPlural;

  /// No description provided for @hoursTwoPlural.
  ///
  /// In en, this message translates to:
  /// **'a couple hours'**
  String get hoursTwoPlural;

  /// No description provided for @daySingular.
  ///
  /// In en, this message translates to:
  /// **'a day'**
  String get daySingular;

  /// No description provided for @daysPlural.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get daysPlural;

  /// No description provided for @daysArabicFixPlural.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get daysArabicFixPlural;

  /// No description provided for @daysTwoPlural.
  ///
  /// In en, this message translates to:
  /// **'a couple days'**
  String get daysTwoPlural;

  /// No description provided for @weekSingular.
  ///
  /// In en, this message translates to:
  /// **'a week'**
  String get weekSingular;

  /// No description provided for @weeksPlural.
  ///
  /// In en, this message translates to:
  /// **'weeks'**
  String get weeksPlural;

  /// No description provided for @weeksArabicFixPlural.
  ///
  /// In en, this message translates to:
  /// **'weeks'**
  String get weeksArabicFixPlural;

  /// No description provided for @weeksTwoPlural.
  ///
  /// In en, this message translates to:
  /// **'a couple weeks'**
  String get weeksTwoPlural;

  /// No description provided for @monthSingular.
  ///
  /// In en, this message translates to:
  /// **'a month'**
  String get monthSingular;

  /// No description provided for @monthsPlural.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get monthsPlural;

  /// No description provided for @monthsArabicFixPlural.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get monthsArabicFixPlural;

  /// No description provided for @monthsTwoPlural.
  ///
  /// In en, this message translates to:
  /// **'a couple months'**
  String get monthsTwoPlural;

  /// No description provided for @yearSingular.
  ///
  /// In en, this message translates to:
  /// **'a year'**
  String get yearSingular;

  /// No description provided for @yearsPlural.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get yearsPlural;

  /// No description provided for @yearsArabicFixPlural.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get yearsArabicFixPlural;

  /// No description provided for @yearsTwoPlural.
  ///
  /// In en, this message translates to:
  /// **'a couple years'**
  String get yearsTwoPlural;

  /// No description provided for @second.
  ///
  /// In en, this message translates to:
  /// **'second'**
  String get second;

  /// No description provided for @hour.
  ///
  /// In en, this message translates to:
  /// **'hour'**
  String get hour;

  /// No description provided for @seconds.
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get seconds;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get minutes;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @months.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get months;

  /// No description provided for @years.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get years;

  /// No description provided for @invalidInfo.
  ///
  /// In en, this message translates to:
  /// **'Invalid info'**
  String get invalidInfo;

  /// No description provided for @complaintSentSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Complaint sent successfully'**
  String get complaintSentSuccessfully;

  /// No description provided for @someErrorHappened.
  ///
  /// In en, this message translates to:
  /// **'Some error happened'**
  String get someErrorHappened;

  /// No description provided for @publishedAds.
  ///
  /// In en, this message translates to:
  /// **'Published ads'**
  String get publishedAds;

  /// No description provided for @whatAreYouLookingFor.
  ///
  /// In en, this message translates to:
  /// **'What are you looking for?'**
  String get whatAreYouLookingFor;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @filterOptions.
  ///
  /// In en, this message translates to:
  /// **'Filter options'**
  String get filterOptions;

  /// No description provided for @popular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get popular;

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @latest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get latest;

  /// No description provided for @oldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get oldest;

  /// No description provided for @ratingsArePublishedAfter.
  ///
  /// In en, this message translates to:
  /// **'Ratings are published after 15 days of transaction, and are sorted by date from oldest to latest'**
  String get ratingsArePublishedAfter;

  /// No description provided for @membersRatings.
  ///
  /// In en, this message translates to:
  /// **'Members ratings'**
  String get membersRatings;

  /// No description provided for @automaticRatings.
  ///
  /// In en, this message translates to:
  /// **'Automatic ratings'**
  String get automaticRatings;

  /// No description provided for @automaticReview.
  ///
  /// In en, this message translates to:
  /// **'Automatic review'**
  String get automaticReview;

  /// No description provided for @whatDoAutomaticRatingsMean.
  ///
  /// In en, this message translates to:
  /// **'What do automatic ratings mean?'**
  String get whatDoAutomaticRatingsMean;

  /// No description provided for @membersOnly.
  ///
  /// In en, this message translates to:
  /// **'Members only'**
  String get membersOnly;

  /// No description provided for @ratingWithComment.
  ///
  /// In en, this message translates to:
  /// **'Rating with comment'**
  String get ratingWithComment;

  /// No description provided for @priceAscending.
  ///
  /// In en, this message translates to:
  /// **'Price ascending'**
  String get priceAscending;

  /// No description provided for @latestSaved.
  ///
  /// In en, this message translates to:
  /// **'Latest saved'**
  String get latestSaved;

  /// No description provided for @oldestSaved.
  ///
  /// In en, this message translates to:
  /// **'Oldest saved'**
  String get oldestSaved;

  /// No description provided for @priceDescending.
  ///
  /// In en, this message translates to:
  /// **'Price descending'**
  String get priceDescending;

  /// No description provided for @reportThisAd.
  ///
  /// In en, this message translates to:
  /// **'Report this ad'**
  String get reportThisAd;

  /// No description provided for @adsThatMightCatchYourInterest.
  ///
  /// In en, this message translates to:
  /// **'Ads that might catch your interest'**
  String get adsThatMightCatchYourInterest;

  /// No description provided for @manageMyClassifiedAd.
  ///
  /// In en, this message translates to:
  /// **'Manage my classified ad'**
  String get manageMyClassifiedAd;

  /// No description provided for @temporarilyPauseAdPublication.
  ///
  /// In en, this message translates to:
  /// **'Temporarily pause ad publication'**
  String get temporarilyPauseAdPublication;

  /// No description provided for @resumeAdPublication.
  ///
  /// In en, this message translates to:
  /// **'Resume ad publication'**
  String get resumeAdPublication;

  /// No description provided for @temporarilyPausePublication.
  ///
  /// In en, this message translates to:
  /// **'Temporarily pause publication'**
  String get temporarilyPausePublication;

  /// No description provided for @resumePublication.
  ///
  /// In en, this message translates to:
  /// **'Resume publication'**
  String get resumePublication;

  /// No description provided for @accountCreatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Account created successfully'**
  String get accountCreatedSuccessfully;

  /// No description provided for @thisProcessIsIrreversibleAreYouSureYouWantToProceed.
  ///
  /// In en, this message translates to:
  /// **'This process is irreversible, are you sure you want to proceed?'**
  String get thisProcessIsIrreversibleAreYouSureYouWantToProceed;

  /// No description provided for @selectedAds.
  ///
  /// In en, this message translates to:
  /// **'Selected ads'**
  String get selectedAds;

  /// No description provided for @editAd.
  ///
  /// In en, this message translates to:
  /// **'Edit ad'**
  String get editAd;

  /// No description provided for @deleteAd.
  ///
  /// In en, this message translates to:
  /// **'Delete ad'**
  String get deleteAd;

  /// No description provided for @manage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get manage;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messages;

  /// No description provided for @pressHereToManageYourAdsAndAccount.
  ///
  /// In en, this message translates to:
  /// **'Press here to manage your ads and account'**
  String get pressHereToManageYourAdsAndAccount;

  /// No description provided for @valueIsOutOfAllowedRange.
  ///
  /// In en, this message translates to:
  /// **'Value is out of allowed range'**
  String get valueIsOutOfAllowedRange;

  /// No description provided for @allowedRange.
  ///
  /// In en, this message translates to:
  /// **'Allowed range'**
  String get allowedRange;

  /// No description provided for @moreThanOrEquals.
  ///
  /// In en, this message translates to:
  /// **'More than or equals'**
  String get moreThanOrEquals;

  /// No description provided for @lessThanOrEquals.
  ///
  /// In en, this message translates to:
  /// **'Less than or equals'**
  String get lessThanOrEquals;

  /// No description provided for @unconstrained.
  ///
  /// In en, this message translates to:
  /// **'Unconstrained'**
  String get unconstrained;

  /// No description provided for @multiple.
  ///
  /// In en, this message translates to:
  /// **'Multiple'**
  String get multiple;

  /// No description provided for @adType.
  ///
  /// In en, this message translates to:
  /// **'Ad type'**
  String get adType;

  /// No description provided for @adTitle.
  ///
  /// In en, this message translates to:
  /// **'Ad title'**
  String get adTitle;

  /// No description provided for @classifiedAdTitle.
  ///
  /// In en, this message translates to:
  /// **'Classified ad title'**
  String get classifiedAdTitle;

  /// No description provided for @adDescription.
  ///
  /// In en, this message translates to:
  /// **'Ad description'**
  String get adDescription;

  /// No description provided for @classifiedAdDescription.
  ///
  /// In en, this message translates to:
  /// **'Classified ad description'**
  String get classifiedAdDescription;

  /// No description provided for @supply.
  ///
  /// In en, this message translates to:
  /// **'Supply'**
  String get supply;

  /// No description provided for @youHave.
  ///
  /// In en, this message translates to:
  /// **'You have'**
  String get youHave;

  /// No description provided for @forSaleOrRent.
  ///
  /// In en, this message translates to:
  /// **'for sale or rent'**
  String get forSaleOrRent;

  /// No description provided for @youAreLookingFor.
  ///
  /// In en, this message translates to:
  /// **'You are looking for'**
  String get youAreLookingFor;

  /// No description provided for @demand.
  ///
  /// In en, this message translates to:
  /// **'Demand'**
  String get demand;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @classify.
  ///
  /// In en, this message translates to:
  /// **'Classify'**
  String get classify;

  /// No description provided for @file.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get file;

  /// No description provided for @reference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get reference;

  /// No description provided for @html.
  ///
  /// In en, this message translates to:
  /// **'Html'**
  String get html;

  /// No description provided for @paragraph.
  ///
  /// In en, this message translates to:
  /// **'Paragraph'**
  String get paragraph;

  /// No description provided for @subjectKey.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get subjectKey;

  /// No description provided for @subscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get subscribe;

  /// No description provided for @pleaseChooseOneAtLeast.
  ///
  /// In en, this message translates to:
  /// **'Please choose one at least'**
  String get pleaseChooseOneAtLeast;

  /// No description provided for @cardContent.
  ///
  /// In en, this message translates to:
  /// **'Card content'**
  String get cardContent;

  /// No description provided for @discountCode.
  ///
  /// In en, this message translates to:
  /// **'Discount code'**
  String get discountCode;

  /// No description provided for @enterDiscountCode.
  ///
  /// In en, this message translates to:
  /// **'Enter discount code'**
  String get enterDiscountCode;

  /// No description provided for @appliedDiscountCode.
  ///
  /// In en, this message translates to:
  /// **'Applied discount code'**
  String get appliedDiscountCode;

  /// No description provided for @correct.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get correct;

  /// No description provided for @showAllSubjects.
  ///
  /// In en, this message translates to:
  /// **'Show all subjects'**
  String get showAllSubjects;

  /// No description provided for @contentLinkings.
  ///
  /// In en, this message translates to:
  /// **'Content linkings'**
  String get contentLinkings;

  /// No description provided for @tags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tags;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @residenceAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get residenceAddress;

  /// No description provided for @addressInfo.
  ///
  /// In en, this message translates to:
  /// **'Address info'**
  String get addressInfo;

  /// No description provided for @contactInformation.
  ///
  /// In en, this message translates to:
  /// **'Contact information'**
  String get contactInformation;

  /// No description provided for @floorNumber.
  ///
  /// In en, this message translates to:
  /// **'Floor number'**
  String get floorNumber;

  /// No description provided for @apartment.
  ///
  /// In en, this message translates to:
  /// **'Apartment'**
  String get apartment;

  /// No description provided for @buildingName.
  ///
  /// In en, this message translates to:
  /// **'Building name'**
  String get buildingName;

  /// No description provided for @building.
  ///
  /// In en, this message translates to:
  /// **'Building'**
  String get building;

  /// No description provided for @region.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get region;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @addressLine1.
  ///
  /// In en, this message translates to:
  /// **'First address'**
  String get addressLine1;

  /// No description provided for @addressLine2.
  ///
  /// In en, this message translates to:
  /// **'Second address'**
  String get addressLine2;

  /// No description provided for @neighborhood.
  ///
  /// In en, this message translates to:
  /// **'Neighborhood'**
  String get neighborhood;

  /// No description provided for @postalCode.
  ///
  /// In en, this message translates to:
  /// **'Postal code'**
  String get postalCode;

  /// No description provided for @poBox.
  ///
  /// In en, this message translates to:
  /// **'Pobox'**
  String get poBox;

  /// No description provided for @addressDetails.
  ///
  /// In en, this message translates to:
  /// **'Address details'**
  String get addressDetails;

  /// No description provided for @image.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get image;

  /// No description provided for @theImage.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get theImage;

  /// No description provided for @relatedQuestions.
  ///
  /// In en, this message translates to:
  /// **'Related questions'**
  String get relatedQuestions;

  /// No description provided for @appCanNotWorkOnEmulator.
  ///
  /// In en, this message translates to:
  /// **'App can not work on emulator.'**
  String get appCanNotWorkOnEmulator;

  /// No description provided for @appCanNotWorkOnRootedDevice.
  ///
  /// In en, this message translates to:
  /// **'App can not work on rooted device.'**
  String get appCanNotWorkOnRootedDevice;

  /// No description provided for @appCanNotWorkWhenDeveloperModeIsEnabled.
  ///
  /// In en, this message translates to:
  /// **'App can not work when developer mode is enabled.'**
  String get appCanNotWorkWhenDeveloperModeIsEnabled;

  /// No description provided for @areYouSureToLogoutAllYourDataWillBeDeleted.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to logout? all your data will be deleted.'**
  String get areYouSureToLogoutAllYourDataWillBeDeleted;

  /// No description provided for @areYouSureToExitTheApp.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to exit the app?'**
  String get areYouSureToExitTheApp;

  /// No description provided for @areYouSureToLogout.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to log out?'**
  String get areYouSureToLogout;

  /// No description provided for @defaultUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'Content is not available'**
  String get defaultUnavailableMessage;

  /// No description provided for @contentIsLocked.
  ///
  /// In en, this message translates to:
  /// **'Content is locked'**
  String get contentIsLocked;

  /// No description provided for @yourAccessIsBlocked.
  ///
  /// In en, this message translates to:
  /// **'Your access is blocked'**
  String get yourAccessIsBlocked;

  /// No description provided for @yourAccessHasExpired.
  ///
  /// In en, this message translates to:
  /// **'Your access has expired'**
  String get yourAccessHasExpired;

  /// No description provided for @contentIsScheduledForLater.
  ///
  /// In en, this message translates to:
  /// **'Content is scheduled for later'**
  String get contentIsScheduledForLater;

  /// No description provided for @supportChannelLink.
  ///
  /// In en, this message translates to:
  /// **'Support channel link'**
  String get supportChannelLink;

  /// No description provided for @teacherInfo.
  ///
  /// In en, this message translates to:
  /// **'Teacher info'**
  String get teacherInfo;

  /// No description provided for @isNotSafeDeviceMessage.
  ///
  /// In en, this message translates to:
  /// **'- Your device is not secure. Please use a safer device to access this app.'**
  String get isNotSafeDeviceMessage;

  /// No description provided for @isDeveloperModeEnabledMessage.
  ///
  /// In en, this message translates to:
  /// **'- Developer mode is enabled. Please disable developer mode to continue using this app.'**
  String get isDeveloperModeEnabledMessage;

  /// No description provided for @answerWhichIsHackrate.
  ///
  /// In en, this message translates to:
  /// **'Hackrate is a leading application in the field of engineering, specifically designed to provide you with a deep and comprehensive understanding of all your study courses. New courses will soon be added to cover most engineering subjects.'**
  String get answerWhichIsHackrate;

  /// No description provided for @whichIsHackrate.
  ///
  /// In en, this message translates to:
  /// **'Which is hackrate?'**
  String get whichIsHackrate;

  /// No description provided for @whatIsPurposeOfHackrate.
  ///
  /// In en, this message translates to:
  /// **'What is the purpose of Hackrate?'**
  String get whatIsPurposeOfHackrate;

  /// No description provided for @answerWhatIsPurposeOfHackrate.
  ///
  /// In en, this message translates to:
  /// **'Hackrate aims to offer simplified and reliable explanations that are relevant to engineers and students of electrical and electronic engineering. The application relies on an innovative and easy-to-understand approach, featuring up-to-date scientific materials that align with modern curricula and teaching methods.\nOur goal is to build a generation of scientifically distinguished engineers, focusing on understanding and practical application rather than mere memorization. The practical environment is the true test of an engineer\'s competence.'**
  String get answerWhatIsPurposeOfHackrate;

  /// No description provided for @answerWhichIsASAS.
  ///
  /// In en, this message translates to:
  /// **'It is an electronic application designed for scientific and literary baccalaureate students to be their companion in studying the Arabic language, strengthening their foundation in all that is required from them in the ministerial curriculum, including grammar, poems, and literary topics, aiming to help them achieve a perfect score.'**
  String get answerWhichIsASAS;

  /// No description provided for @whichIsASAS.
  ///
  /// In en, this message translates to:
  /// **'What is ASAS?'**
  String get whichIsASAS;

  /// No description provided for @whatIsPurposeOfASAS.
  ///
  /// In en, this message translates to:
  /// **'What is the purpose of ASAS?'**
  String get whatIsPurposeOfASAS;

  /// No description provided for @answerWhatIsPurposeOfASAS.
  ///
  /// In en, this message translates to:
  /// **'Its purpose is to make studying easy and enjoyable with less effort and at a low cost.'**
  String get answerWhatIsPurposeOfASAS;

  /// No description provided for @whyStudentShouldKnowASAS.
  ///
  /// In en, this message translates to:
  /// **'Why should the student get to know ASAS and make it their study companion?'**
  String get whyStudentShouldKnowASAS;

  /// No description provided for @answerWhyStudentShouldKnowASAS.
  ///
  /// In en, this message translates to:
  /// **'Baccalaureate students are well aware that the Arabic language has become the only subject that can cause failure among all subjects. Its abundance of ideas and details makes it difficult for students to study, not to mention its great importance in our lives in all fields and specialties. Therefore, ASAS came to make this subject easy and simple, and always with you wherever you are, reminding you of the ideas whenever you want, with a new, innovative, easy, and simple approach.'**
  String get answerWhyStudentShouldKnowASAS;

  /// No description provided for @shareAppVia.
  ///
  /// In en, this message translates to:
  /// **'Share app via:'**
  String get shareAppVia;

  /// No description provided for @contactUsVia.
  ///
  /// In en, this message translates to:
  /// **'Contact us via:'**
  String get contactUsVia;

  /// No description provided for @activateFree.
  ///
  /// In en, this message translates to:
  /// **'Activate free'**
  String get activateFree;

  /// No description provided for @activate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get activate;

  /// No description provided for @freeActive.
  ///
  /// In en, this message translates to:
  /// **'Free active'**
  String get freeActive;

  /// No description provided for @freeExpired.
  ///
  /// In en, this message translates to:
  /// **'Free expired'**
  String get freeExpired;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms and conditions'**
  String get termsAndConditions;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @continueWord.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueWord;

  /// No description provided for @yourPasswordHasBeenResetSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Your password has been reset successfully'**
  String get yourPasswordHasBeenResetSuccessfully;

  /// No description provided for @adUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Ad updated successfully'**
  String get adUpdatedSuccessfully;

  /// No description provided for @adsUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Ads updated successfully'**
  String get adsUpdatedSuccessfully;

  /// No description provided for @adDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Ad deleted successfully'**
  String get adDeletedSuccessfully;

  /// No description provided for @adsDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Ads deleted successfully'**
  String get adsDeletedSuccessfully;

  /// No description provided for @someAdsWereUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Some ads were updated successfully'**
  String get someAdsWereUpdatedSuccessfully;

  /// No description provided for @someAdsWereDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Some ads were deleted successfully'**
  String get someAdsWereDeletedSuccessfully;

  /// No description provided for @badRequest.
  ///
  /// In en, this message translates to:
  /// **'Bad request'**
  String get badRequest;

  /// No description provided for @unAuthorized.
  ///
  /// In en, this message translates to:
  /// **'Unauthorized'**
  String get unAuthorized;

  /// No description provided for @forbidden.
  ///
  /// In en, this message translates to:
  /// **'Forbidden'**
  String get forbidden;

  /// No description provided for @notFound.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get notFound;

  /// No description provided for @conflict.
  ///
  /// In en, this message translates to:
  /// **'Conflict'**
  String get conflict;

  /// No description provided for @workingCondition.
  ///
  /// In en, this message translates to:
  /// **'Working condition'**
  String get workingCondition;

  /// No description provided for @knowledgeBases.
  ///
  /// In en, this message translates to:
  /// **'Knowledge bases'**
  String get knowledgeBases;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @internalServerError.
  ///
  /// In en, this message translates to:
  /// **'Internal server error'**
  String get internalServerError;

  /// No description provided for @serverFailure.
  ///
  /// In en, this message translates to:
  /// **'Server failure'**
  String get serverFailure;

  /// No description provided for @localFailure.
  ///
  /// In en, this message translates to:
  /// **'Local failure'**
  String get localFailure;

  /// No description provided for @supportInformation.
  ///
  /// In en, this message translates to:
  /// **'Support information'**
  String get supportInformation;

  /// No description provided for @noInternetConnection.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get noInternetConnection;

  /// No description provided for @orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orders;

  /// No description provided for @theOrders.
  ///
  /// In en, this message translates to:
  /// **'The orders'**
  String get theOrders;

  /// No description provided for @attendances.
  ///
  /// In en, this message translates to:
  /// **'Attendances'**
  String get attendances;

  /// No description provided for @maintenances.
  ///
  /// In en, this message translates to:
  /// **'Maintenances'**
  String get maintenances;

  /// No description provided for @startWork.
  ///
  /// In en, this message translates to:
  /// **'Start work'**
  String get startWork;

  /// No description provided for @startTask.
  ///
  /// In en, this message translates to:
  /// **'Start task'**
  String get startTask;

  /// No description provided for @finishTask.
  ///
  /// In en, this message translates to:
  /// **'Finish task'**
  String get finishTask;

  /// No description provided for @startBreak.
  ///
  /// In en, this message translates to:
  /// **'Start break'**
  String get startBreak;

  /// No description provided for @finishBreak.
  ///
  /// In en, this message translates to:
  /// **'Finish break'**
  String get finishBreak;

  /// No description provided for @finishWork.
  ///
  /// In en, this message translates to:
  /// **'Finish work'**
  String get finishWork;

  /// No description provided for @dateTime.
  ///
  /// In en, this message translates to:
  /// **'Date and time'**
  String get dateTime;

  /// No description provided for @products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products;

  /// No description provided for @productsOrder.
  ///
  /// In en, this message translates to:
  /// **'Products orders'**
  String get productsOrder;

  /// No description provided for @productDetail.
  ///
  /// In en, this message translates to:
  /// **'Product detail'**
  String get productDetail;

  /// No description provided for @companies.
  ///
  /// In en, this message translates to:
  /// **'Companies'**
  String get companies;

  /// No description provided for @specializations.
  ///
  /// In en, this message translates to:
  /// **'Specializations'**
  String get specializations;

  /// No description provided for @productDetails.
  ///
  /// In en, this message translates to:
  /// **'Product details'**
  String get productDetails;

  /// No description provided for @addToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get addToCart;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @minimumPrice.
  ///
  /// In en, this message translates to:
  /// **'Minimum price'**
  String get minimumPrice;

  /// No description provided for @maximumPrice.
  ///
  /// In en, this message translates to:
  /// **'Maximum price'**
  String get maximumPrice;

  /// No description provided for @priceOverride.
  ///
  /// In en, this message translates to:
  /// **'Price Override'**
  String get priceOverride;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @availableQuantity.
  ///
  /// In en, this message translates to:
  /// **'Available Quantity'**
  String get availableQuantity;

  /// No description provided for @company.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get company;

  /// No description provided for @companyDetails.
  ///
  /// In en, this message translates to:
  /// **'Company details'**
  String get companyDetails;

  /// No description provided for @supplierCompanies.
  ///
  /// In en, this message translates to:
  /// **'Supplier companies'**
  String get supplierCompanies;

  /// No description provided for @productCode.
  ///
  /// In en, this message translates to:
  /// **'Product code'**
  String get productCode;

  /// No description provided for @attachments.
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get attachments;

  /// No description provided for @cart.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cart;

  /// No description provided for @labName.
  ///
  /// In en, this message translates to:
  /// **'Laboratory name'**
  String get labName;

  /// No description provided for @workType.
  ///
  /// In en, this message translates to:
  /// **'Work type'**
  String get workType;

  /// No description provided for @ownerOrInvestorName.
  ///
  /// In en, this message translates to:
  /// **'Owner or investor name'**
  String get ownerOrInvestorName;

  /// No description provided for @licenseNumber.
  ///
  /// In en, this message translates to:
  /// **'License number'**
  String get licenseNumber;

  /// No description provided for @taxNumber.
  ///
  /// In en, this message translates to:
  /// **'Tax number'**
  String get taxNumber;

  /// No description provided for @bankName.
  ///
  /// In en, this message translates to:
  /// **'Bank name'**
  String get bankName;

  /// No description provided for @accountName.
  ///
  /// In en, this message translates to:
  /// **'Account name'**
  String get accountName;

  /// No description provided for @accountNumber.
  ///
  /// In en, this message translates to:
  /// **'Account number'**
  String get accountNumber;

  /// No description provided for @technicalBulletin.
  ///
  /// In en, this message translates to:
  /// **'Technical Bulletin'**
  String get technicalBulletin;

  /// No description provided for @instructionManual.
  ///
  /// In en, this message translates to:
  /// **'Instruction Manual'**
  String get instructionManual;

  /// No description provided for @calibrationMethod.
  ///
  /// In en, this message translates to:
  /// **'Calibration Method'**
  String get calibrationMethod;

  /// No description provided for @materialSafetyDataSheet.
  ///
  /// In en, this message translates to:
  /// **'Material Safety Data Sheet'**
  String get materialSafetyDataSheet;

  /// No description provided for @technicalInformation.
  ///
  /// In en, this message translates to:
  /// **'Technical Information'**
  String get technicalInformation;

  /// No description provided for @productReports.
  ///
  /// In en, this message translates to:
  /// **'Product Reports'**
  String get productReports;

  /// No description provided for @maintenanceManual.
  ///
  /// In en, this message translates to:
  /// **'Maintenance Manual'**
  String get maintenanceManual;

  /// No description provided for @qualityCertificates.
  ///
  /// In en, this message translates to:
  /// **'Quality Certificates'**
  String get qualityCertificates;

  /// No description provided for @customsDeclaration.
  ///
  /// In en, this message translates to:
  /// **'Customs Declaration'**
  String get customsDeclaration;

  /// No description provided for @mContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get mContinue;

  /// No description provided for @checkout.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// No description provided for @streetName.
  ///
  /// In en, this message translates to:
  /// **'Street name'**
  String get streetName;

  /// No description provided for @street.
  ///
  /// In en, this message translates to:
  /// **'Street'**
  String get street;

  /// No description provided for @addresses.
  ///
  /// In en, this message translates to:
  /// **'Addresses'**
  String get addresses;

  /// No description provided for @myAddresses.
  ///
  /// In en, this message translates to:
  /// **'My addresses'**
  String get myAddresses;

  /// No description provided for @addAddress.
  ///
  /// In en, this message translates to:
  /// **'Add address'**
  String get addAddress;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @createdAt.
  ///
  /// In en, this message translates to:
  /// **'Created at'**
  String get createdAt;

  /// No description provided for @wasCreatedAt.
  ///
  /// In en, this message translates to:
  /// **'Created at'**
  String get wasCreatedAt;

  /// No description provided for @asap.
  ///
  /// In en, this message translates to:
  /// **'As soon as possible'**
  String get asap;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// No description provided for @submitOrder.
  ///
  /// In en, this message translates to:
  /// **'Submit order'**
  String get submitOrder;

  /// No description provided for @typeHere.
  ///
  /// In en, this message translates to:
  /// **'Type here'**
  String get typeHere;

  /// No description provided for @chooseTime.
  ///
  /// In en, this message translates to:
  /// **'Choose Time'**
  String get chooseTime;

  /// No description provided for @orderDetails.
  ///
  /// In en, this message translates to:
  /// **'Order details'**
  String get orderDetails;

  /// No description provided for @contentCart.
  ///
  /// In en, this message translates to:
  /// **'Content cart'**
  String get contentCart;

  /// No description provided for @chooseAddress.
  ///
  /// In en, this message translates to:
  /// **'Choose address'**
  String get chooseAddress;

  /// No description provided for @deliveryLocation.
  ///
  /// In en, this message translates to:
  /// **'Delivery location'**
  String get deliveryLocation;

  /// No description provided for @deliveryDetails.
  ///
  /// In en, this message translates to:
  /// **'Delivery details'**
  String get deliveryDetails;

  /// No description provided for @longitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get longitude;

  /// No description provided for @latitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get latitude;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @confirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get confirmed;

  /// No description provided for @notConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Not confirmed'**
  String get notConfirmed;

  /// No description provided for @personalInformation.
  ///
  /// In en, this message translates to:
  /// **'Personal information'**
  String get personalInformation;

  /// No description provided for @pleaseEnterYourPersonalInformation.
  ///
  /// In en, this message translates to:
  /// **'Please enter your personal information'**
  String get pleaseEnterYourPersonalInformation;

  /// No description provided for @pleaseEnterYourNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your new password'**
  String get pleaseEnterYourNewPassword;

  /// No description provided for @pleaseEnterYourNewPasswordInTheFields.
  ///
  /// In en, this message translates to:
  /// **'Please enter your new password in the fields'**
  String get pleaseEnterYourNewPasswordInTheFields;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get processing;

  /// No description provided for @boyAssigned.
  ///
  /// In en, this message translates to:
  /// **'Boy Assigned'**
  String get boyAssigned;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get accepted;

  /// No description provided for @onTheWay.
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get onTheWay;

  /// No description provided for @shipped.
  ///
  /// In en, this message translates to:
  /// **'Shipped'**
  String get shipped;

  /// No description provided for @onDeliveryLocation.
  ///
  /// In en, this message translates to:
  /// **'On delivery location'**
  String get onDeliveryLocation;

  /// No description provided for @delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get delivered;

  /// No description provided for @deliveredInOffice.
  ///
  /// In en, this message translates to:
  /// **'Delivered in office'**
  String get deliveredInOffice;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @orderStatus.
  ///
  /// In en, this message translates to:
  /// **'Order status'**
  String get orderStatus;

  /// No description provided for @orderNumber.
  ///
  /// In en, this message translates to:
  /// **'Order number'**
  String get orderNumber;

  /// No description provided for @whatsappNumber.
  ///
  /// In en, this message translates to:
  /// **'Whatsapp number'**
  String get whatsappNumber;

  /// No description provided for @website.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get website;

  /// No description provided for @saturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get saturday;

  /// No description provided for @sunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get sunday;

  /// No description provided for @monday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get monday;

  /// No description provided for @tuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get tuesday;

  /// No description provided for @wednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get wednesday;

  /// No description provided for @thursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get thursday;

  /// No description provided for @friday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get friday;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @suitableTimes.
  ///
  /// In en, this message translates to:
  /// **'Suitable times'**
  String get suitableTimes;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @ownerName.
  ///
  /// In en, this message translates to:
  /// **'Owner name'**
  String get ownerName;

  /// No description provided for @hospitalName.
  ///
  /// In en, this message translates to:
  /// **'Hospital name'**
  String get hospitalName;

  /// No description provided for @hospitalDirector.
  ///
  /// In en, this message translates to:
  /// **'Hospital director'**
  String get hospitalDirector;

  /// No description provided for @salesManager.
  ///
  /// In en, this message translates to:
  /// **'Sales manager'**
  String get salesManager;

  /// No description provided for @maintenanceSupervisor.
  ///
  /// In en, this message translates to:
  /// **'Maintenance supervisor'**
  String get maintenanceSupervisor;

  /// No description provided for @maintenanceEngineer.
  ///
  /// In en, this message translates to:
  /// **'Maintenance engineer'**
  String get maintenanceEngineer;

  /// No description provided for @contactMethod.
  ///
  /// In en, this message translates to:
  /// **'Contact method'**
  String get contactMethod;

  /// No description provided for @value.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get value;

  /// No description provided for @invalidData.
  ///
  /// In en, this message translates to:
  /// **'Invalid data'**
  String get invalidData;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid e-mail'**
  String get invalidEmail;

  /// No description provided for @invalidFirstName.
  ///
  /// In en, this message translates to:
  /// **'Invalid first name'**
  String get invalidFirstName;

  /// No description provided for @invalidLastName.
  ///
  /// In en, this message translates to:
  /// **'Invalid last name'**
  String get invalidLastName;

  /// No description provided for @invalidUsername.
  ///
  /// In en, this message translates to:
  /// **'Invalid username'**
  String get invalidUsername;

  /// No description provided for @invalidBio.
  ///
  /// In en, this message translates to:
  /// **'Invalid bio'**
  String get invalidBio;

  /// No description provided for @invalidResidenceLocation.
  ///
  /// In en, this message translates to:
  /// **'Invalid residence location'**
  String get invalidResidenceLocation;

  /// No description provided for @invalidPasswordItMustContainXCharactersAtLeast.
  ///
  /// In en, this message translates to:
  /// **'Invalid password, it must contain {characters} characters at least'**
  String invalidPasswordItMustContainXCharactersAtLeast(int characters);

  /// No description provided for @invalidPassword.
  ///
  /// In en, this message translates to:
  /// **'Invalid password'**
  String get invalidPassword;

  /// No description provided for @passwordDoesntMatch.
  ///
  /// In en, this message translates to:
  /// **'Password doesn\'t match'**
  String get passwordDoesntMatch;

  /// No description provided for @invalidPhoneNumberOrEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number or e-mail'**
  String get invalidPhoneNumberOrEmail;

  /// No description provided for @passwordDoesNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Password does not match'**
  String get passwordDoesNotMatch;

  /// No description provided for @invalidPrice.
  ///
  /// In en, this message translates to:
  /// **'Invalid price'**
  String get invalidPrice;

  /// No description provided for @invalidValue.
  ///
  /// In en, this message translates to:
  /// **'Invalid value'**
  String get invalidValue;

  /// No description provided for @invalidValues.
  ///
  /// In en, this message translates to:
  /// **'Invalid values'**
  String get invalidValues;

  /// No description provided for @commercialRegistrationNumber.
  ///
  /// In en, this message translates to:
  /// **'Commercial registration number'**
  String get commercialRegistrationNumber;

  /// No description provided for @nationalNumber.
  ///
  /// In en, this message translates to:
  /// **'National number'**
  String get nationalNumber;

  /// No description provided for @cash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cash;

  /// No description provided for @comma.
  ///
  /// In en, this message translates to:
  /// **','**
  String get comma;

  /// No description provided for @paymentMethods.
  ///
  /// In en, this message translates to:
  /// **'Payment methods'**
  String get paymentMethods;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment method'**
  String get paymentMethod;

  /// No description provided for @addedToCartSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Added to cart successfully'**
  String get addedToCartSuccessfully;

  /// No description provided for @doctorName.
  ///
  /// In en, this message translates to:
  /// **'Doctor name'**
  String get doctorName;

  /// No description provided for @otherStudies.
  ///
  /// In en, this message translates to:
  /// **'Other studies'**
  String get otherStudies;

  /// No description provided for @unionNumber.
  ///
  /// In en, this message translates to:
  /// **'Union number'**
  String get unionNumber;

  /// No description provided for @orderTime.
  ///
  /// In en, this message translates to:
  /// **'Order time'**
  String get orderTime;

  /// No description provided for @measurementUnit.
  ///
  /// In en, this message translates to:
  /// **'Measurement unit'**
  String get measurementUnit;

  /// No description provided for @estimatedDeliveryTime.
  ///
  /// In en, this message translates to:
  /// **'Estimated delivery time'**
  String get estimatedDeliveryTime;

  /// No description provided for @chosenTime.
  ///
  /// In en, this message translates to:
  /// **'Chosen time'**
  String get chosenTime;

  /// No description provided for @deliveryCost.
  ///
  /// In en, this message translates to:
  /// **'Delivery cost'**
  String get deliveryCost;

  /// No description provided for @deliveryCostAfterDiscount.
  ///
  /// In en, this message translates to:
  /// **'Delivery cost after discount'**
  String get deliveryCostAfterDiscount;

  /// No description provided for @deliveredAt.
  ///
  /// In en, this message translates to:
  /// **'Delivered At'**
  String get deliveredAt;

  /// No description provided for @productsCost.
  ///
  /// In en, this message translates to:
  /// **'Products cost'**
  String get productsCost;

  /// No description provided for @productsCostAfterDiscount.
  ///
  /// In en, this message translates to:
  /// **'Products cost after discount'**
  String get productsCostAfterDiscount;

  /// No description provided for @totalCost.
  ///
  /// In en, this message translates to:
  /// **'Total cost'**
  String get totalCost;

  /// No description provided for @totalCostAfterDiscount.
  ///
  /// In en, this message translates to:
  /// **'Total cost after discount'**
  String get totalCostAfterDiscount;

  /// No description provided for @cost.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get cost;

  /// No description provided for @deliveryUser.
  ///
  /// In en, this message translates to:
  /// **'Delivery user'**
  String get deliveryUser;

  /// No description provided for @deliveryNotes.
  ///
  /// In en, this message translates to:
  /// **'Delivery notes'**
  String get deliveryNotes;

  /// No description provided for @theApplicant.
  ///
  /// In en, this message translates to:
  /// **'The applicant'**
  String get theApplicant;

  /// No description provided for @deliveryInfo.
  ///
  /// In en, this message translates to:
  /// **'Delivery info'**
  String get deliveryInfo;

  /// No description provided for @specializationsInHospital.
  ///
  /// In en, this message translates to:
  /// **'Specializations in hospital'**
  String get specializationsInHospital;

  /// No description provided for @nameArabic.
  ///
  /// In en, this message translates to:
  /// **'Name arabic'**
  String get nameArabic;

  /// No description provided for @positionTitle.
  ///
  /// In en, this message translates to:
  /// **'Position title'**
  String get positionTitle;

  /// No description provided for @branch.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get branch;

  /// No description provided for @maintenanceOrders.
  ///
  /// In en, this message translates to:
  /// **'Maintenance orders'**
  String get maintenanceOrders;

  /// No description provided for @maintenanceOrderDetails.
  ///
  /// In en, this message translates to:
  /// **'Maintenance order details'**
  String get maintenanceOrderDetails;

  /// No description provided for @excellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get excellent;

  /// No description provided for @veryGood.
  ///
  /// In en, this message translates to:
  /// **'Very good'**
  String get veryGood;

  /// No description provided for @good.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get good;

  /// No description provided for @sent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get sent;

  /// No description provided for @onWay.
  ///
  /// In en, this message translates to:
  /// **'On way'**
  String get onWay;

  /// No description provided for @underMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Under maintenance'**
  String get underMaintenance;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @normal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normal;

  /// No description provided for @urgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get urgent;

  /// No description provided for @special.
  ///
  /// In en, this message translates to:
  /// **'Special'**
  String get special;

  /// No description provided for @prioritized.
  ///
  /// In en, this message translates to:
  /// **'Prioritized'**
  String get prioritized;

  /// No description provided for @device.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get device;

  /// No description provided for @material.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get material;

  /// No description provided for @orderType.
  ///
  /// In en, this message translates to:
  /// **'Order type'**
  String get orderType;

  /// No description provided for @deviceName.
  ///
  /// In en, this message translates to:
  /// **'Device name'**
  String get deviceName;

  /// No description provided for @deviceType.
  ///
  /// In en, this message translates to:
  /// **'Device type'**
  String get deviceType;

  /// No description provided for @manufacturer.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer'**
  String get manufacturer;

  /// No description provided for @serialNumber.
  ///
  /// In en, this message translates to:
  /// **'Serial number'**
  String get serialNumber;

  /// No description provided for @installationDate.
  ///
  /// In en, this message translates to:
  /// **'Installation date'**
  String get installationDate;

  /// No description provided for @materialName.
  ///
  /// In en, this message translates to:
  /// **'Material name'**
  String get materialName;

  /// No description provided for @materialType.
  ///
  /// In en, this message translates to:
  /// **'Material type'**
  String get materialType;

  /// No description provided for @codeNumber.
  ///
  /// In en, this message translates to:
  /// **'Code number'**
  String get codeNumber;

  /// No description provided for @materialDeliveredDate.
  ///
  /// In en, this message translates to:
  /// **'Material delivered date'**
  String get materialDeliveredDate;

  /// No description provided for @problemDescription.
  ///
  /// In en, this message translates to:
  /// **'Problem description'**
  String get problemDescription;

  /// No description provided for @userAttachments.
  ///
  /// In en, this message translates to:
  /// **'User attachments'**
  String get userAttachments;

  /// No description provided for @priority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get priority;

  /// No description provided for @user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// No description provided for @theUser.
  ///
  /// In en, this message translates to:
  /// **'The user'**
  String get theUser;

  /// No description provided for @users.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get users;

  /// No description provided for @theUsers.
  ///
  /// In en, this message translates to:
  /// **'The users'**
  String get theUsers;

  /// No description provided for @initialProblemDescription.
  ///
  /// In en, this message translates to:
  /// **'Initial problem description'**
  String get initialProblemDescription;

  /// No description provided for @employeeAttachments.
  ///
  /// In en, this message translates to:
  /// **'Employee attachments'**
  String get employeeAttachments;

  /// No description provided for @obstacles.
  ///
  /// In en, this message translates to:
  /// **'Obstacles'**
  String get obstacles;

  /// No description provided for @requirements.
  ///
  /// In en, this message translates to:
  /// **'Requirements'**
  String get requirements;

  /// No description provided for @sparePartName.
  ///
  /// In en, this message translates to:
  /// **'Spare part name'**
  String get sparePartName;

  /// No description provided for @sparePartNo.
  ///
  /// In en, this message translates to:
  /// **'spare part no'**
  String get sparePartNo;

  /// No description provided for @deviceStatus.
  ///
  /// In en, this message translates to:
  /// **'Device status'**
  String get deviceStatus;

  /// No description provided for @detailedExplanation.
  ///
  /// In en, this message translates to:
  /// **'Detailed explanation'**
  String get detailedExplanation;

  /// No description provided for @managerAttachments.
  ///
  /// In en, this message translates to:
  /// **'Manager attachments'**
  String get managerAttachments;

  /// No description provided for @maintenanceManager.
  ///
  /// In en, this message translates to:
  /// **'Maintenance manager'**
  String get maintenanceManager;

  /// No description provided for @bankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank Transfer'**
  String get bankTransfer;

  /// No description provided for @bankDevicePOS.
  ///
  /// In en, this message translates to:
  /// **'Bank Device POS'**
  String get bankDevicePOS;

  /// No description provided for @sippingProducts.
  ///
  /// In en, this message translates to:
  /// **'Shipping Products'**
  String get sippingProducts;

  /// No description provided for @clientCity.
  ///
  /// In en, this message translates to:
  /// **'Client city'**
  String get clientCity;

  /// No description provided for @clientFullName.
  ///
  /// In en, this message translates to:
  /// **'Client full name'**
  String get clientFullName;

  /// No description provided for @clientPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Client full number'**
  String get clientPhoneNumber;

  /// No description provided for @noticeNumber.
  ///
  /// In en, this message translates to:
  /// **'Notice number'**
  String get noticeNumber;

  /// No description provided for @placeToShip.
  ///
  /// In en, this message translates to:
  /// **'Place to ship'**
  String get placeToShip;

  /// No description provided for @owner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get owner;

  /// No description provided for @investor.
  ///
  /// In en, this message translates to:
  /// **'Investor'**
  String get investor;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOfBirth;

  /// No description provided for @mustBe18YearsOld.
  ///
  /// In en, this message translates to:
  /// **'You must be at least 18 years old'**
  String get mustBe18YearsOld;

  /// No description provided for @shippingInfo.
  ///
  /// In en, this message translates to:
  /// **'Shipping info'**
  String get shippingInfo;

  /// No description provided for @preview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get preview;

  /// No description provided for @noticeImage.
  ///
  /// In en, this message translates to:
  /// **'Notice image'**
  String get noticeImage;

  /// No description provided for @productsCount.
  ///
  /// In en, this message translates to:
  /// **'Products count'**
  String get productsCount;

  /// No description provided for @productRegistrationCertificate.
  ///
  /// In en, this message translates to:
  /// **'Product registration certificate'**
  String get productRegistrationCertificate;

  /// No description provided for @companyRegistrationCertificate.
  ///
  /// In en, this message translates to:
  /// **'Company registration certificate'**
  String get companyRegistrationCertificate;

  /// No description provided for @certificates.
  ///
  /// In en, this message translates to:
  /// **'ISO certificates'**
  String get certificates;

  /// No description provided for @distributorLocalCompanies.
  ///
  /// In en, this message translates to:
  /// **'Distributor local companies'**
  String get distributorLocalCompanies;

  /// No description provided for @distributorCompanies.
  ///
  /// In en, this message translates to:
  /// **'Distributor companies'**
  String get distributorCompanies;

  /// No description provided for @distributorCompany.
  ///
  /// In en, this message translates to:
  /// **'Distributor company'**
  String get distributorCompany;

  /// No description provided for @telegram.
  ///
  /// In en, this message translates to:
  /// **'Telegram'**
  String get telegram;

  /// No description provided for @whatsapp.
  ///
  /// In en, this message translates to:
  /// **'Whatsapp'**
  String get whatsapp;

  /// No description provided for @currentLocation.
  ///
  /// In en, this message translates to:
  /// **'Current location'**
  String get currentLocation;

  /// No description provided for @viewSite.
  ///
  /// In en, this message translates to:
  /// **'View site'**
  String get viewSite;

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @admin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get admin;

  /// No description provided for @supervisor.
  ///
  /// In en, this message translates to:
  /// **'Supervisor'**
  String get supervisor;

  /// No description provided for @developer.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get developer;

  /// No description provided for @exporter.
  ///
  /// In en, this message translates to:
  /// **'Exporter'**
  String get exporter;

  /// No description provided for @employee.
  ///
  /// In en, this message translates to:
  /// **'Employee'**
  String get employee;

  /// No description provided for @employees.
  ///
  /// In en, this message translates to:
  /// **'Employees'**
  String get employees;

  /// No description provided for @theEmployee.
  ///
  /// In en, this message translates to:
  /// **'The employee'**
  String get theEmployee;

  /// No description provided for @theEmployees.
  ///
  /// In en, this message translates to:
  /// **'The employees'**
  String get theEmployees;

  /// No description provided for @laboratory.
  ///
  /// In en, this message translates to:
  /// **'Laboratory'**
  String get laboratory;

  /// No description provided for @distributor.
  ///
  /// In en, this message translates to:
  /// **'Distributor'**
  String get distributor;

  /// No description provided for @doctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get doctor;

  /// No description provided for @hospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get hospital;

  /// No description provided for @accountType.
  ///
  /// In en, this message translates to:
  /// **'Account type'**
  String get accountType;

  /// No description provided for @accountInformation.
  ///
  /// In en, this message translates to:
  /// **'Account information'**
  String get accountInformation;

  /// No description provided for @onlineStatusVisibility.
  ///
  /// In en, this message translates to:
  /// **'Online status visibility'**
  String get onlineStatusVisibility;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Active now'**
  String get online;

  /// No description provided for @whoAreWe.
  ///
  /// In en, this message translates to:
  /// **'Who are we'**
  String get whoAreWe;

  /// No description provided for @onlineStatusVisibilityTip.
  ///
  /// In en, this message translates to:
  /// **'This setting allows other users to view if you\'re currently online depending on your last presence in the app, this information will be shown on your classified ads, chats, contact forms and your profile'**
  String get onlineStatusVisibilityTip;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @youCanNotOrderProducts.
  ///
  /// In en, this message translates to:
  /// **'You can not order products'**
  String get youCanNotOrderProducts;

  /// No description provided for @suitableTime.
  ///
  /// In en, this message translates to:
  /// **'Suitable time'**
  String get suitableTime;

  /// No description provided for @textCopiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Text copied to clipboard'**
  String get textCopiedToClipboard;

  /// No description provided for @problemSolvedWithoutMaterialReplacement.
  ///
  /// In en, this message translates to:
  /// **'Problem solved without material replacement'**
  String get problemSolvedWithoutMaterialReplacement;

  /// No description provided for @problemSolvedWithMaterialReplacement.
  ///
  /// In en, this message translates to:
  /// **'Problem solved with material replacement'**
  String get problemSolvedWithMaterialReplacement;

  /// No description provided for @youCanNotAccess.
  ///
  /// In en, this message translates to:
  /// **'You can not access'**
  String get youCanNotAccess;

  /// No description provided for @discountValue.
  ///
  /// In en, this message translates to:
  /// **'Discount value'**
  String get discountValue;

  /// No description provided for @discountPercentage.
  ///
  /// In en, this message translates to:
  /// **'Discount percentage'**
  String get discountPercentage;

  /// No description provided for @store.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get store;

  /// No description provided for @theStore.
  ///
  /// In en, this message translates to:
  /// **'The store'**
  String get theStore;

  /// No description provided for @stores.
  ///
  /// In en, this message translates to:
  /// **'Stores'**
  String get stores;

  /// No description provided for @storeDetails.
  ///
  /// In en, this message translates to:
  /// **'Stories details'**
  String get storeDetails;

  /// No description provided for @storeProducts.
  ///
  /// In en, this message translates to:
  /// **'Stories products'**
  String get storeProducts;

  /// No description provided for @storeMenu.
  ///
  /// In en, this message translates to:
  /// **'Store menu'**
  String get storeMenu;

  /// No description provided for @socialMedia.
  ///
  /// In en, this message translates to:
  /// **'Social media'**
  String get socialMedia;

  /// No description provided for @workTimes.
  ///
  /// In en, this message translates to:
  /// **'Work times'**
  String get workTimes;

  /// No description provided for @brief.
  ///
  /// In en, this message translates to:
  /// **'Brief'**
  String get brief;

  /// No description provided for @branches.
  ///
  /// In en, this message translates to:
  /// **'Branches'**
  String get branches;

  /// No description provided for @branchesNumber.
  ///
  /// In en, this message translates to:
  /// **'Branches number'**
  String get branchesNumber;

  /// No description provided for @supportLink.
  ///
  /// In en, this message translates to:
  /// **'Support link'**
  String get supportLink;

  /// No description provided for @taxId.
  ///
  /// In en, this message translates to:
  /// **'Tax id'**
  String get taxId;

  /// No description provided for @sku.
  ///
  /// In en, this message translates to:
  /// **'Sku'**
  String get sku;

  /// No description provided for @seoMetadata.
  ///
  /// In en, this message translates to:
  /// **'Seo metadata'**
  String get seoMetadata;

  /// No description provided for @tryQuickSelections.
  ///
  /// In en, this message translates to:
  /// **'Try quick selections'**
  String get tryQuickSelections;

  /// No description provided for @addOns.
  ///
  /// In en, this message translates to:
  /// **'AddOns'**
  String get addOns;

  /// No description provided for @theBundles.
  ///
  /// In en, this message translates to:
  /// **'The bundles'**
  String get theBundles;

  /// No description provided for @theAddons.
  ///
  /// In en, this message translates to:
  /// **'The addons'**
  String get theAddons;

  /// No description provided for @productBundles.
  ///
  /// In en, this message translates to:
  /// **'Product bundles'**
  String get productBundles;

  /// No description provided for @storeMenus.
  ///
  /// In en, this message translates to:
  /// **'Store menus'**
  String get storeMenus;

  /// No description provided for @doYouHaveAnyComments.
  ///
  /// In en, this message translates to:
  /// **'Do you have any comments?'**
  String get doYouHaveAnyComments;

  /// No description provided for @minimum.
  ///
  /// In en, this message translates to:
  /// **'Minimum'**
  String get minimum;

  /// No description provided for @maximum.
  ///
  /// In en, this message translates to:
  /// **'Maximum'**
  String get maximum;

  /// No description provided for @theDetails.
  ///
  /// In en, this message translates to:
  /// **'The details '**
  String get theDetails;

  /// No description provided for @orderAgain.
  ///
  /// In en, this message translates to:
  /// **'Order again'**
  String get orderAgain;

  /// No description provided for @areYouSureYouWantToReorder.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reorder'**
  String get areYouSureYouWantToReorder;

  /// No description provided for @minute.
  ///
  /// In en, this message translates to:
  /// **'Minute'**
  String get minute;

  /// No description provided for @sp.
  ///
  /// In en, this message translates to:
  /// **'S.P'**
  String get sp;

  /// No description provided for @freeDeliveryForTheFirstOrder.
  ///
  /// In en, this message translates to:
  /// **'Free delivery for the first order'**
  String get freeDeliveryForTheFirstOrder;

  /// No description provided for @areYouSureYouNoLongerWantThisOrderItWillBeDeleted.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you no longer want this order? It will be deleted'**
  String get areYouSureYouNoLongerWantThisOrderItWillBeDeleted;

  /// No description provided for @sure.
  ///
  /// In en, this message translates to:
  /// **'Sure'**
  String get sure;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @withinADay.
  ///
  /// In en, this message translates to:
  /// **'Within a day'**
  String get withinADay;

  /// No description provided for @withinAWeek.
  ///
  /// In en, this message translates to:
  /// **'Within a week'**
  String get withinAWeek;

  /// No description provided for @withinAMonth.
  ///
  /// In en, this message translates to:
  /// **'Within a month'**
  String get withinAMonth;

  /// No description provided for @chooseDate.
  ///
  /// In en, this message translates to:
  /// **'Choose date'**
  String get chooseDate;

  /// No description provided for @filterByDate.
  ///
  /// In en, this message translates to:
  /// **'Filter by Date'**
  String get filterByDate;

  /// No description provided for @minimumProducts.
  ///
  /// In en, this message translates to:
  /// **'Minimum Products'**
  String get minimumProducts;

  /// No description provided for @minimumDelivery.
  ///
  /// In en, this message translates to:
  /// **'Minimum delivery'**
  String get minimumDelivery;

  /// No description provided for @client.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get client;

  /// No description provided for @vendor.
  ///
  /// In en, this message translates to:
  /// **'Vendor'**
  String get vendor;

  /// No description provided for @deliveryBoy.
  ///
  /// In en, this message translates to:
  /// **'DeliveryBoy'**
  String get deliveryBoy;

  /// No description provided for @pendingDescription.
  ///
  /// In en, this message translates to:
  /// **'The order is awaiting store confirmation.'**
  String get pendingDescription;

  /// No description provided for @confirmedDescription.
  ///
  /// In en, this message translates to:
  /// **'The order has been accepted by the store and is being prepared.'**
  String get confirmedDescription;

  /// No description provided for @processingDescription.
  ///
  /// In en, this message translates to:
  /// **'The order is being processed.'**
  String get processingDescription;

  /// No description provided for @boyAssignedDescription.
  ///
  /// In en, this message translates to:
  /// **'A delivery boy has been assigned to the order. The order will be received soon.'**
  String get boyAssignedDescription;

  /// No description provided for @acceptedDescription.
  ///
  /// In en, this message translates to:
  /// **'The store has accepted the order and started processing it.'**
  String get acceptedDescription;

  /// No description provided for @onTheWayDescription.
  ///
  /// In en, this message translates to:
  /// **'The order is on its way to you with the delivery boy.'**
  String get onTheWayDescription;

  /// No description provided for @shippedDescription.
  ///
  /// In en, this message translates to:
  /// **'The product has been shipped and will arrive soon.'**
  String get shippedDescription;

  /// No description provided for @onDeliveryLocationDescription.
  ///
  /// In en, this message translates to:
  /// **'The delivery boy has arrived at the delivery location.'**
  String get onDeliveryLocationDescription;

  /// No description provided for @deliveredDescription.
  ///
  /// In en, this message translates to:
  /// **'The order has been successfully delivered. You can rate the service now.'**
  String get deliveredDescription;

  /// No description provided for @deliveredInOfficeDescription.
  ///
  /// In en, this message translates to:
  /// **'The order has been delivered to the pickup office. You can collect it from there.'**
  String get deliveredInOfficeDescription;

  /// No description provided for @cancelledDescription.
  ///
  /// In en, this message translates to:
  /// **'The order has been cancelled and cannot be completed.'**
  String get cancelledDescription;

  /// No description provided for @refundedDescription.
  ///
  /// In en, this message translates to:
  /// **'The amount has been refunded after cancellation or a complaint.'**
  String get refundedDescription;

  /// No description provided for @returnedDescription.
  ///
  /// In en, this message translates to:
  /// **'The customer has returned the product, and it will be inspected for a refund.'**
  String get returnedDescription;

  /// No description provided for @failedDescription.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during the order or payment.'**
  String get failedDescription;

  /// No description provided for @onHoldDescription.
  ///
  /// In en, this message translates to:
  /// **'The order is on hold due to a temporary issue.'**
  String get onHoldDescription;

  /// No description provided for @scheduledDescription.
  ///
  /// In en, this message translates to:
  /// **'The order has been scheduled for a later time.'**
  String get scheduledDescription;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @onSomeProducts.
  ///
  /// In en, this message translates to:
  /// **'On some products'**
  String get onSomeProducts;

  /// No description provided for @suggestions.
  ///
  /// In en, this message translates to:
  /// **'Suggestions'**
  String get suggestions;

  /// No description provided for @relatedProducts.
  ///
  /// In en, this message translates to:
  /// **'Related products'**
  String get relatedProducts;

  /// No description provided for @newToAppAndJoinUs.
  ///
  /// In en, this message translates to:
  /// **'New to our App? Join now for free'**
  String get newToAppAndJoinUs;

  /// No description provided for @havingTrouble.
  ///
  /// In en, this message translates to:
  /// **'Having trouble?'**
  String get havingTrouble;

  /// No description provided for @reachOutToUs.
  ///
  /// In en, this message translates to:
  /// **'Reach out to us'**
  String get reachOutToUs;

  /// No description provided for @nothing.
  ///
  /// In en, this message translates to:
  /// **'No thing'**
  String get nothing;

  /// No description provided for @latestAds.
  ///
  /// In en, this message translates to:
  /// **'Latest ads'**
  String get latestAds;

  /// No description provided for @bestCategories.
  ///
  /// In en, this message translates to:
  /// **'Best categories'**
  String get bestCategories;

  /// No description provided for @tellUsALittleMore.
  ///
  /// In en, this message translates to:
  /// **'Tell us a little more'**
  String get tellUsALittleMore;

  /// No description provided for @shareYourOpinion.
  ///
  /// In en, this message translates to:
  /// **'Share your opinion'**
  String get shareYourOpinion;

  /// No description provided for @orderQuestion.
  ///
  /// In en, this message translates to:
  /// **'How was your experience with this order?'**
  String get orderQuestion;

  /// No description provided for @storeQuestion.
  ///
  /// In en, this message translates to:
  /// **'How was your experience with this store?'**
  String get storeQuestion;

  /// No description provided for @productQuestion.
  ///
  /// In en, this message translates to:
  /// **'How was your experience with this product?'**
  String get productQuestion;

  /// No description provided for @productVariationQuestion.
  ///
  /// In en, this message translates to:
  /// **'How was your experience with this product?'**
  String get productVariationQuestion;

  /// No description provided for @deliveryUserQuestion.
  ///
  /// In en, this message translates to:
  /// **'How was the delivery service?'**
  String get deliveryUserQuestion;

  /// No description provided for @rateNow.
  ///
  /// In en, this message translates to:
  /// **'Rate now'**
  String get rateNow;

  /// No description provided for @thisReviewWillBePermanentlyDeletedAreYouSure.
  ///
  /// In en, this message translates to:
  /// **'This review will be permanently deleted. Are you sure?'**
  String get thisReviewWillBePermanentlyDeletedAreYouSure;

  /// No description provided for @theRatings.
  ///
  /// In en, this message translates to:
  /// **'The ratings'**
  String get theRatings;

  /// No description provided for @theRating.
  ///
  /// In en, this message translates to:
  /// **'The rating'**
  String get theRating;

  /// No description provided for @areYouSureToDeleteThisCart.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to delete this cart?'**
  String get areYouSureToDeleteThisCart;

  /// No description provided for @mWith.
  ///
  /// In en, this message translates to:
  /// **'With'**
  String get mWith;

  /// No description provided for @completeTheOrder.
  ///
  /// In en, this message translates to:
  /// **'Complete the order'**
  String get completeTheOrder;

  /// No description provided for @proceedToCompleteTheOrderAt.
  ///
  /// In en, this message translates to:
  /// **'Proceed to complete the order at'**
  String get proceedToCompleteTheOrderAt;

  /// No description provided for @sorryThisPageIsNotAvailableForGuests.
  ///
  /// In en, this message translates to:
  /// **'Sorry, this page is not available for guests.'**
  String get sorryThisPageIsNotAvailableForGuests;

  /// No description provided for @pleaseLogInOrCreateAnAccountToAccess.
  ///
  /// In en, this message translates to:
  /// **'Please log in or create an account to access.'**
  String get pleaseLogInOrCreateAnAccountToAccess;

  /// No description provided for @youDoNotHaveSufficientPermissionsToAccessTheApplication.
  ///
  /// In en, this message translates to:
  /// **'You do not have sufficient permissions to access the application.'**
  String get youDoNotHaveSufficientPermissionsToAccessTheApplication;

  /// No description provided for @noInternet.
  ///
  /// In en, this message translates to:
  /// **'Please check your internet connection and try again.'**
  String get noInternet;

  /// No description provided for @youMustLogin.
  ///
  /// In en, this message translates to:
  /// **'You must login.'**
  String get youMustLogin;

  /// No description provided for @agent.
  ///
  /// In en, this message translates to:
  /// **'Agent'**
  String get agent;

  /// No description provided for @buyer.
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get buyer;

  /// No description provided for @addNotification.
  ///
  /// In en, this message translates to:
  /// **'Add notification'**
  String get addNotification;

  /// No description provided for @content.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get content;

  /// No description provided for @noMessages.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get noMessages;

  /// No description provided for @typing.
  ///
  /// In en, this message translates to:
  /// **'Typing...'**
  String get typing;

  /// No description provided for @writeYourMessage.
  ///
  /// In en, this message translates to:
  /// **'Write your message...'**
  String get writeYourMessage;

  /// No description provided for @requestReview.
  ///
  /// In en, this message translates to:
  /// **'Request Review'**
  String get requestReview;

  /// No description provided for @reviewRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Review request sent'**
  String get reviewRequestSent;

  /// No description provided for @rateYourExperience.
  ///
  /// In en, this message translates to:
  /// **'Rate your experience'**
  String get rateYourExperience;

  /// No description provided for @writeYourReview.
  ///
  /// In en, this message translates to:
  /// **'Write your review (optional)'**
  String get writeYourReview;

  /// No description provided for @ignore.
  ///
  /// In en, this message translates to:
  /// **'Ignore'**
  String get ignore;

  /// No description provided for @pleaseSelectRating.
  ///
  /// In en, this message translates to:
  /// **'Please select a rating'**
  String get pleaseSelectRating;

  /// No description provided for @reviewSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Review submitted successfully'**
  String get reviewSubmitted;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @howAreYou.
  ///
  /// In en, this message translates to:
  /// **'How are you {userName}?'**
  String howAreYou(Object userName);

  /// No description provided for @iFoundYourAdInteresting.
  ///
  /// In en, this message translates to:
  /// **'I found your ad interesting'**
  String get iFoundYourAdInteresting;

  /// No description provided for @pleaseLoginFirst.
  ///
  /// In en, this message translates to:
  /// **'Please login first'**
  String get pleaseLoginFirst;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @redo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get redo;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @doneLoadingMsg.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get doneLoadingMsg;

  /// No description provided for @loadingDialogMsg.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loadingDialogMsg;

  /// No description provided for @closeEditorWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Close Editor?'**
  String get closeEditorWarningTitle;

  /// No description provided for @closeEditorWarningMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to close the editor? You will lose all changes.'**
  String get closeEditorWarningMessage;

  /// No description provided for @closeEditorWarningConfirmBtn.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get closeEditorWarningConfirmBtn;

  /// No description provided for @closeEditorWarningCancelBtn.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get closeEditorWarningCancelBtn;

  /// No description provided for @paint.
  ///
  /// In en, this message translates to:
  /// **'Paint'**
  String get paint;

  /// No description provided for @freestyle.
  ///
  /// In en, this message translates to:
  /// **'Freestyle'**
  String get freestyle;

  /// No description provided for @arrow.
  ///
  /// In en, this message translates to:
  /// **'Arrow'**
  String get arrow;

  /// No description provided for @line.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get line;

  /// No description provided for @rectangle.
  ///
  /// In en, this message translates to:
  /// **'Rectangle'**
  String get rectangle;

  /// No description provided for @circle.
  ///
  /// In en, this message translates to:
  /// **'Circle'**
  String get circle;

  /// No description provided for @dashLine.
  ///
  /// In en, this message translates to:
  /// **'Dash Line'**
  String get dashLine;

  /// No description provided for @lineWidth.
  ///
  /// In en, this message translates to:
  /// **'Line Width'**
  String get lineWidth;

  /// No description provided for @toggleFill.
  ///
  /// In en, this message translates to:
  /// **'Toggle Fill'**
  String get toggleFill;

  /// No description provided for @cropRotate.
  ///
  /// In en, this message translates to:
  /// **'Crop & Rotate'**
  String get cropRotate;

  /// No description provided for @rotate.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get rotate;

  /// No description provided for @ratio.
  ///
  /// In en, this message translates to:
  /// **'Ratio'**
  String get ratio;

  /// No description provided for @aspectRatioFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get aspectRatioFree;

  /// No description provided for @aspectRatioOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get aspectRatioOriginal;

  /// No description provided for @aspectRatioCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get aspectRatioCustom;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @blur.
  ///
  /// In en, this message translates to:
  /// **'Blur'**
  String get blur;

  /// No description provided for @stickers.
  ///
  /// In en, this message translates to:
  /// **'Stickers'**
  String get stickers;

  /// No description provided for @emojis.
  ///
  /// In en, this message translates to:
  /// **'Emojis'**
  String get emojis;

  /// No description provided for @reviewRequestMessage.
  ///
  /// In en, this message translates to:
  /// **'Review Request Message'**
  String get reviewRequestMessage;

  /// No description provided for @adBoostPrioritizedTitle.
  ///
  /// In en, this message translates to:
  /// **'Be Visible at the Top of Search Results'**
  String get adBoostPrioritizedTitle;

  /// No description provided for @adBoostPrioritizedDescription.
  ///
  /// In en, this message translates to:
  /// **'Your classified ad will appear first among the **top two ads** in the category your ad belongs to.'**
  String get adBoostPrioritizedDescription;

  /// No description provided for @adBoostPrioritizedPrice.
  ///
  /// In en, this message translates to:
  /// **'30,000 S.P'**
  String get adBoostPrioritizedPrice;

  /// No description provided for @adBoostPrioritizedDuration.
  ///
  /// In en, this message translates to:
  /// **'For 7 days'**
  String get adBoostPrioritizedDuration;

  /// No description provided for @adBoostSpecialTitle.
  ///
  /// In en, this message translates to:
  /// **'Boost Your Ad'**
  String get adBoostSpecialTitle;

  /// No description provided for @adBoostSpecialDescription.
  ///
  /// In en, this message translates to:
  /// **'Automatically **boost your classified ad again** in the search results related to the category it belongs to.'**
  String get adBoostSpecialDescription;

  /// No description provided for @adBoostSpecialPrice.
  ///
  /// In en, this message translates to:
  /// **'15,000 S.P'**
  String get adBoostSpecialPrice;

  /// No description provided for @adBoostSpecialDuration.
  ///
  /// In en, this message translates to:
  /// **'For 7 days'**
  String get adBoostSpecialDuration;

  /// No description provided for @adBoostUrgentTitle.
  ///
  /// In en, this message translates to:
  /// **'Urgent Ad'**
  String get adBoostUrgentTitle;

  /// No description provided for @adBoostUrgentDescription.
  ///
  /// In en, this message translates to:
  /// **'Take advantage of the \"Urgent\" tag next to **your classified ad** to make it easier to find and stand out in search results.'**
  String get adBoostUrgentDescription;

  /// No description provided for @adBoostUrgentPrice.
  ///
  /// In en, this message translates to:
  /// **'15,000 S.P'**
  String get adBoostUrgentPrice;

  /// No description provided for @adBoostUrgentDuration.
  ///
  /// In en, this message translates to:
  /// **'Throughout your classified ad\'s publication period'**
  String get adBoostUrgentDuration;

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// No description provided for @boostYourClassifiedAd.
  ///
  /// In en, this message translates to:
  /// **'Boost the effectiveness of publishing your classified ad!'**
  String get boostYourClassifiedAd;

  /// No description provided for @adBoostBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get adBoostBuy;

  /// No description provided for @adBoostTotal.
  ///
  /// In en, this message translates to:
  /// **'{total} S.P'**
  String adBoostTotal(String total);

  /// No description provided for @adBoostSuccess.
  ///
  /// In en, this message translates to:
  /// **'A request to activate the selected effective boosts for your classified ad has been successfully sent; the boosts will be activated upon approval by the platform administration.'**
  String get adBoostSuccess;

  /// No description provided for @reviewRequestedAlready.
  ///
  /// In en, this message translates to:
  /// **'You have already requested a review for this user'**
  String get reviewRequestedAlready;

  /// No description provided for @accountDisabled.
  ///
  /// In en, this message translates to:
  /// **'Your account has been disabled'**
  String get accountDisabled;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError('AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
