part of 'app_storage.dart';

abstract class AppStorageKeys {
  static const securedKeys = <String>[
    authUserData,
    token,
    refreshToken,
    email,
    settings,
    support,
    deviceId,
    fcmTopics,
  ];

  ///region Keys

  static const isLoggedIn = 'isLoggedIn';
  static const isGuest = 'isGuest';
  static const isDarkMode = 'isDarkMode';
  static const themeName = 'themeName';
  static const isRTL = 'isRTL';
  static const localeKey = 'localeKey';

  // MediasPaths { id: 'path to local file', }
  static const mediasPaths = 'mediasPaths';
  static const mediasDownloadingInfo = 'mediasDownloadingInfo';

  // Settings
  static const settingsGeneral = 'settingsGeneral';
  static const tagsColors = 'tagsColors';
  static const isCorrectAnswersShown = 'isCorrectAnswersShown';
  static const isQuestionAndAnswersToolsShown = 'isQuestionAndAnswersToolsShown';
  static const isPdfViewerDarkMode = 'isPdfViewerDarkMode';

  // Categories
  static const selectedCategories = 'selectedCategories';
  static const selectedCategoriesParentsNames = 'selectedCategoriesParentsNames';

  // LastUpdate
  static const categoriesLastUpdate = 'categoriesLastUpdate';

  // Cart
  static const cart = 'cart';
  static const cartItemsCount = 'cartItemsCount';

  // Address
  static const address = 'address';

  // Notifications
  static const notificationsCount = 'notificationsCount';

  // About app
  static const settingsAboutApp = 'settingsAboutApp';

  ///region Secured

  static const authUserData = 'authUserData';
  static const token = 'token';
  static const refreshToken = 'refreshToken';
  static const email = 'email';
  static const settings = 'settings';
  static const support = 'support';
  static const deviceId = 'deviceId';
  static const fcmTopics = 'fcmTopics';

  ///endregion Secured

  ///endregion Keys
}