import 'package:ads_mah_mobile/app/core/values/constants/app_assets.dart';

enum AppContactEnum {
  youtube(
    platform: 'youtube',
  ),
  facebook(
    platform: 'facebook',
  ),
  instagram(
    platform: 'instagram',
  ),
  whatsapp(
    platform: 'whatsapp',
  ),
  telegram(
    platform: 'telegram',
  ),
  twitter(
    platform: 'twitter',
  ),
  linkedIn(
    platform: 'linkedIn',
  ),
  tikTok(
    platform: 'tikTok',
  ),
  pinterest(
    platform: 'pinterest',
  ),
  snapchat(
    platform: 'snapchat',
  ),
  reddit(
    platform: 'reddit',
  ),
  weChat(
    platform: 'weChat',
  ),
  beReal(
    platform: 'beReal',
  ),
  threads(
    platform: 'threads',
  ),
  lemon8(
    platform: 'lemon8',
  ),
  kick(
    platform: 'kick',
  ),
  email(
    platform: 'Email',
  ),
  phoneNumber(
    platform: 'PhoneNumber',
  ),
  website(
    platform: 'Website',
  ),
  ;

  final String platform;

  const AppContactEnum({
    required this.platform,
  });

  static String getIcon({
    String? platform,
  }) {
    if (AppContactEnum.youtube.platform == platform) {
      return AppAssets.youtube;
    }

    if (AppContactEnum.facebook.platform == platform) {
      return AppAssets.facebook;
    }

    if (AppContactEnum.instagram.platform == platform) {
      return AppAssets.instagram;
    }

    if (AppContactEnum.whatsapp.platform == platform) {
      return AppAssets.whatsapp;
    }

    if (AppContactEnum.telegram.platform == platform) {
      return AppAssets.telegram;
    }

    if (AppContactEnum.twitter.platform == platform) {
      return AppAssets.twitter;
    }

    if (AppContactEnum.linkedIn.platform == platform) {
      return AppAssets.linkedIn;
    }

    if (AppContactEnum.tikTok.platform == platform) {
      return AppAssets.tikTok;
    }

    if (AppContactEnum.pinterest.platform == platform) {
      return AppAssets.pinterest;
    }

    if (AppContactEnum.snapchat.platform == platform) {
      return AppAssets.snapchat;
    }

    if (AppContactEnum.reddit.platform == platform) {
      return AppAssets.reddit;
    }

    if (AppContactEnum.weChat.platform == platform) {
      return AppAssets.weChat;
    }

    // if (AppContactEnum.beReal.platform == platform) {
    //   return AppAssets.beReal;
    // }

    if (AppContactEnum.lemon8.platform == platform) {
      return AppAssets.lemon8;
    }

    // if (AppContactEnum.kick.platform == platform) {
    //   return AppAssets.kick;
    // }

    if (AppContactEnum.email.platform == platform) {
      return AppAssets.email;
    }

    if (AppContactEnum.phoneNumber.platform == platform) {
      return AppAssets.phoneNumber;
    }

    if (AppContactEnum.website.platform == platform) {
      return AppAssets.website;
    }
    return AppAssets.notFound;
  }
}
