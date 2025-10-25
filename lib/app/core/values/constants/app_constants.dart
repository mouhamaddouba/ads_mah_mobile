import 'package:ads_mah_mobile/app/core/env/env_configs.dart';

abstract class AppConstants {
  static const defaultShortString = 'Default';
  static const defaultLongString =
      'Default default default default default default default default default default default default default default default default';

  static const maxChunksCount = 5;

  static const spaceText01 = ' ';
  static const spaceText02 = '   ';
  static const spaceText03 = '     ';
  static const requiredTextStar = ' * ';

  static const opacityAnimationDelayInMilliseconds = 500;
  static const videoToolsHideTimeoutInMilliseconds = 5000;

  static const scrollControllerDelay01 = 300;

  static const drawerDelay = 300;

  static const splashDelay = 3;

  static const videoSeekingSeconds = 60 * 2;

  static const buildDelay = 200;

  static const buildDelayDuration = Duration(
    microseconds: buildDelay,
  );

  static const resendCodeExpirationSeconds = 60 * 2;

  static const userBioMaxCharacters = 1000;

  static const dashSeparator = '-';

  static const countryCode = '+963';

  static const syrianPounds = 'ل.س';

  static const appVisibilityDetector = 'appVisibilityDetector';

  static const issueTitleMaxLength = 125;
  static const issueDescriptionMaxLength = 2000;

  static const arrowRight = '\u{1433}'; // '>' '\u{276F}' '\u{1433}'

  static const logoFileName = 'AppLogo';

  static const appToken = 'app';
  static const appFilesToken = 'files';
  static const dbToken = 'db';
  static const usersToken = 'users';
  static const storageToken = 'storage';
  static const securedStorageToken = 'secured-storage';
  static const thumbnailToken = 'thumbnail';
  static const tempToken = 'temp';
  static const encToken = 'enc';
  static const learning = 'learning';
  static const categories = 'categories';
  static const subjects = 'subjects';
  static const protectedToken = 'protected';
  static const eduVideosToken = 'eduvideos';
  static const status = 'status';
  static const dashToken = '-';

  static const imagesToken = 'images';
  static const videosToken = 'videos';
  static const audiosToken = 'audios';
  static const filesToken = 'files';

  static const email = 'Email';
  static const phoneNumber = 'PhoneNumber';
  static const website = 'Website';

  static const pdfsToken = 'pdfs';
  static final deviceIdFileToken = '.di-${EnvConfigs.currentFlavor}';
  static const decryptedToken = 'decrypted';
  static const backSlashToken = '/';

  static const thumbnailMaxWidth = 400;
  static const thumbnailMaxHeight = 400;
  static const thumbnailQuality = 50;
  static const thumbnailSize = 500 * 1024; //50kb

  static const appLoadingOpacity = 0.6;

  static const url = 12;

  static const updateTimelineDurationSeconds = 5;

  static const defaultMaxLevelSections = 3;

  static const alpha = 70;

  /// SIZE
  // Very small elements e.g. small icons, notification badge
  static const sizeSmallXPhone = 12;
  static const sizeSmallXTablet = 18;

  // Small Elements. Standard size of icons
  static const sizeSmallPhone = 24;
  static const sizeSmallTablet = 36;

  // Medium sized elements, like bigger icons.
  static const sizeMediumPhone = 36;
  static const sizeMediumTablet = 48;

  // Standard height of buttons, like primary button or FAB
  static const sizeLargePhone = 56;
  static const sizeLargeTablet = 72;

  // Rarely used if focus needs to be on very big icons
  static const sizeLargeXPhone = 120;
  static const sizeLargeXTablet = 136;

  // Very Large size used for sidebar width
  static const sizeLargeXXPhone = 360;
  static const sizeLargeXXTablet = 416;

  /// PADDING
  // Padding for united elements e.g. two text-widgets forming one etc.
  static const paddingTinyPhone = 4;
  static const paddingTinyTablet = 6;

  // Padding for grouped components e.g. two buttons, label with text-input etc.
  static const paddingSmallPhone = 8;
  static const paddingSmallTablet = 12;

  // Standard padding for e.g. margin, between components etc.
  static const paddingMediumPhone = 16;
  static const paddingMediumTablet = 24;

  // Large padding for special use only.
  static const paddingLargePhone = 32;
  static const paddingLargeTablet = 48;

  // Very Large padding for special use only.
  static const paddingLargeXPhone = 56;
  static const paddingLargeXTablet = 72;

  /// SHAPE
  static const shapeSmallPhone = 6;
  static const shapeMediumPhone = 12;
  static const shapeLargePhone = 24;

  ///GLOBAL TEMPLATE
  static const globalTemplateName = 'Adding Facts and Figures';
  static const titleGlobalTemplate = '#X#GlobalTemplateX#X';
  static const templateIdGlobalTemplate = '96ac2632-ee84-4775-b550-85eee2e46f4d';

  //static const versionIdGlobalTemplate = '978a94ba-87f7-4ace-8a27-3d4f21c2ebb1';

  static const defaultPageSize = 2;

  static const maxExceptionMessageLength = 400;

  static const done = 'Done';
  static const none = 'None';

  static const darkMode = 'dark';
  static const lightMode = 'light';

  static const springAnimationDurationInMillisecondsForRefreshIndicator = 500;
  static const animSpeedFactorForRefreshIndicator = 2.0;

  static const border1_5 = 1.5;

  static const opacity_00 = 0.0;
  static const opacity_01 = 0.1;
  static const opacity_02 = 0.2;
  static const opacity_03 = 0.3;
  static const opacity_05 = 0.5;
  static const opacity_06 = 0.6;
  static const opacity_07 = 0.7;
  static const opacity_08 = 0.8;
  static const opacity_09 = 0.9;
  static const opacity_10 = 1.0;
}