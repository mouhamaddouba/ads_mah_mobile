import 'package:ads_mah_mobile/app/core/env/env_configs.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter/material.dart';

@immutable
class AppAssets {
  static AppAssets? _instance;

  static final _assetsFlavors = 'assets/flavors/${EnvConfigs.currentFlavor}';
  static const _assetsCommon = 'assets/common';

  static final _imagesFlavors = '$_assetsFlavors/images';
  static final _svgsFlavors = '$_imagesFlavors/svgs';

  static const _imagesCommon = '$_assetsCommon/images';
  static const _iconsCommon = '$_assetsCommon/icons';
  static const _iconsCommonContact = '$_assetsCommon/icons/contact';
  static const _iconsCommonFlags = '$_assetsCommon/icons/flags';
  static const _jsonsCommon = '$_assetsCommon/jsons';
  static const _svgsCommon = '$_assetsCommon/svgs';

  ///region Fonts

  ///endregion Fonts

  ///region Icons

  String get camera => '$_iconsCommon/ic_camera.png';

  String get gallery => '$_iconsCommon/ic_gallery.png';
  static const cameraSwitchLight = '$_iconsCommon/ic_camera_switch_light.svg';
  static const boltBordered = '$_iconsCommon/ic_bolt_bordered.svg';
  static const boltSolid = '$_iconsCommon/ic_bolt_solid.svg';

  // String get checkboxList => '$_iconsCommon/ic_checkbox_list.svg';
  String get checkboxList => '$_iconsCommon/ic_checkbox_list.png';

  String get location => '$_iconsCommon/ic_location.png';
  String get address => location;

  // Flags
  static const syriaFlag = '$_iconsCommonFlags/syria.svg';
  static const lebanonFlag = '$_iconsCommonFlags/lebanon.svg';

  // Contact
  static const youtube = '$_iconsCommonContact/ic_youtube.svg';
  static const facebook = '$_iconsCommonContact/ic_facebook.svg';
  static const instagram = '$_iconsCommonContact/ic_instagram.svg';
  static const whatsapp = '$_iconsCommonContact/ic_whatsapp.svg';
  static const telegram = '$_iconsCommonContact/ic_telegram.svg';
  static const twitter = '$_iconsCommonContact/ic_twitter.svg';
  static const email = '$_iconsCommonContact/ic_email.svg';
  static const linkedIn = '$_iconsCommonContact/ic_linkedin.svg';
  static const tikTok = '$_iconsCommonContact/ic_tikTok.svg';
  static const pinterest = '$_iconsCommonContact/ic_pinterest.svg';
  static const snapchat = '$_iconsCommonContact/ic_snapchat.svg';
  static const reddit = '$_iconsCommonContact/ic_reddit.svg';
  static const weChat = '$_iconsCommonContact/ic_weChat.svg';
  static const beReal = '$_iconsCommonContact/ic_beReal.svg';
  static const threads = '$_iconsCommonContact/ic_threads.svg';
  static const lemon8 = '$_iconsCommonContact/ic_lemon8.svg';
  static const kick = '$_iconsCommonContact/ic_kick.svg';
  static const phoneNumber = '$_iconsCommonContact/ic_phoneNumber.svg';
  static const website = '$_iconsCommonContact/ic_website.svg';

  static const notFound = '$_iconsCommon/ic_not_found.svg';
  static const pdf = '$_iconsCommon/ic_pdf.svg';
  static const image = '$_iconsCommon/ic_image.svg';
  static const video = '$_iconsCommon/ic_video.svg';
  static const audio = '$_iconsCommon/ic_audio.svg';
  static const file = '$_iconsCommon/ic_file.svg';
  static const map = '$_iconsCommon/ic_map.jpg';

  static const photoByGallery = '$_iconsCommon/ic_photo_by_gallery.svg';
  static const photoByCamera = '$_iconsCommon/ic_photo_by_camera.svg';
  static const videoByGallery = '$_iconsCommon/ic_video_by_gallery.svg';
  static const videoByCamera = '$_iconsCommon/ic_video_by_camera.svg';
  static const audioByFiles = '$_iconsCommon/ic_audio_by_files.svg';
  static const audioByRecorder = '$_iconsCommon/ic_audio_by_recorder.svg';

  ///endregion Icons

  ///region Images

  String get classifiedAds => '$_imagesFlavors/img_classified_ads.png';

  String get connectionAndSecurity => '$_imagesFlavors/img_connection_and_security.png';

  String get settings => '$_imagesFlavors/img_settings.png';

  String get pinCode => '$_imagesFlavors/img_pincode.png';

  String get emailFlavor => '$_imagesFlavors/img_email.png';

  String get question => '$_imagesFlavors/img_question.png';

  String get addImage => '$_imagesFlavors/img_add_image.png';

  String get twoFactorAuthentication => '$_imagesFlavors/img_two_factor_authentication.png';

  String get devices => '$_imagesFlavors/img_devices.png';

  String get category => '$_imagesFlavors/img_category.png';

  String get ad => '$_imagesFlavors/img_ad.png';

  String get user => '$_imagesFlavors/img_user.png';

  String get logoWhite => '$_imagesFlavors/logo/img_logo_white.png';

  String get logoColored => '$_imagesFlavors/logo/img_logo_colored.png';

  String get contactUs => '$_assetsCommon/images/img_contact_us.png';

  String get noData => '$_imagesFlavors/img_no_data.png';

  String get noDataDesert => '$_imagesFlavors/img_no_data_desert.png';

  // String get noDataDesert => '$_svgsFlavors/img_no_data_desert.svg';

  String noversLogo({
    required String themeModeName,
  }) =>
      '$_assetsCommon/images/img_logo_novers_$themeModeName.png';

  String profileUser() => '$_assetsCommon/images/img_profile_user.png';

  String get whatsappImage => '$_imagesCommon/img_whatsapp.png';

  String get telegramImage => '$_imagesCommon/img_telegram.png';

  String get googlePlayImage => '$_imagesCommon/img_google_play.png';

  String get appStoreImage => '$_imagesCommon/img_app_store.png';

  ///endregion Images

  ///region Svgs

  // String get classifiedAds => '$_svgsFlavors/img_classified_ads.svg';
  //
  // String get connectionAndSecurity => '$_svgsFlavors/img_connection_and_security.svg';
  //
  // String get settings => '$_svgsFlavors/img_settings.svg';

  String get boost01 => '$_svgsFlavors/boost_01.svg';
  String get boost02 => '$_svgsFlavors/boost_02.svg';
  String get boost03 => '$_svgsFlavors/boost_03.svg';

  ///endregion Svgs

  ///region Jsons

  static const lightMapStyle = '$_jsonsCommon/map/light_map_style.json';
  static const darkMapStyle = '$_jsonsCommon/map/dark_map_style.json';

  ///endregion Jsons

  const AppAssets._();

  static AppAssets getInstance() {
    _instance ??= const AppAssets._();

    return _instance!;
  }
}
