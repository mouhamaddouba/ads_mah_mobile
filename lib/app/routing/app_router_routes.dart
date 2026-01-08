import 'dart:io';

import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/@application/favorites/presentation/favorites/favorites_page.dart';
import 'package:ads_mah_mobile/app/features/@application/products/presentation/products/products_page.dart';
import 'package:ads_mah_mobile/app/features/@application/products/presentation/products_details/product_details_controller.dart';
import 'package:ads_mah_mobile/app/features/@application/products/presentation/products_details/providers/product_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/@application/reviews/presentation/reviews/reviews_page.dart';
import 'package:ads_mah_mobile/app/features/about/presentation/about_page.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/publish_ad/publish_ad_mode_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/domain/entities/ad.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/ad_details_controller.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/providers/ad_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/ads_controller.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads_filter/ads_filter_controller.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads_filter/providers/ads_filter_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads_search/ads_search_controller.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads_search/ads_search_page.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads_search/providers/ads_search_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/favorite_ads/favorite_ads_page.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/my_ads/my_ads_page.dart';
import 'package:ads_mah_mobile/app/features/app_settings/presentation/app_settings_page.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/forgot_password/forgot_password_page.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/login_page.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/register/register_page.dart';
import 'package:ads_mah_mobile/app/features/contact_us/presentation/contact_us_page.dart';
import 'package:ads_mah_mobile/app/features/generic/code_scanner/presentation/code_scanner_page.dart';
import 'package:ads_mah_mobile/app/features/generic/image_cropper/image_cropper_page.dart';
import 'package:ads_mah_mobile/app/features/generic/map/presentation/map_page.dart';
import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications/notifications_page.dart';
import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications_details/notification_details_page.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/profile_page.dart';
import 'package:ads_mah_mobile/app/features/settings/core/values/enums/settings_about_app_section_enum.dart';
import 'package:ads_mah_mobile/app/features/splash/presentation/splash_page.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/user_info_details/providers/user_info_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/user_info_details/user_info_details_controller.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/user_info_details/user_info_details_page.dart';
import 'package:ads_mah_mobile/app/global_pages/app_security_error_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_error_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../features/@application/products/presentation/products_details/product_details_page.dart';
import '../features/ads/presentation/ad_contact/ad_contact_page.dart';
import '../features/ads/presentation/ad_details/ad_details_page.dart';
import '../features/ads/presentation/publish_ad/publish_ad_page.dart';
import '../features/auth/presentation/confirm_account/confirm_account_page.dart';
import '../features/auth/presentation/reset_password/reset_password_page.dart';
import '../features/dashboard/presentation/dashboard_page.dart';
import '../features/generic/image_editor/image_editor_page.dart';
import '../features/knowledge_bases/presentation/knowledge_bases/knowledge_bases_page.dart';
import '../features/notifications/presentation/notification_upsert/notification_upsert_page.dart';
import '../features/security/presentation/security_page.dart';
import '../features/settings/presentation/settings_page.dart';
import '../global_pages/app_image_preview_page.dart';
import '../global_pages/app_video_preview_page.dart';
import '../features/chat/presentation/chat/chat_page.dart';
import '../features/chat/presentation/chat_details/chat_details_page.dart';

part 'app_router_enum.dart';

abstract class AppRouterRoutes {
  static final routes = [
    // Root
    GoRoute(
      path: AppRouterEnum.root.path,
      name: AppRouterEnum.root.name,
      redirect:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return AppRouterEnum.splash.path;
            // return AppRouterEnum.dashboard.path;
          },
    ),

    // SecurityError
    GoRoute(
      path: AppRouterEnum.securityError.path,
      name: AppRouterEnum.securityError.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return const AppSecurityErrorPage();
          },
    ),

    // Splash
    GoRoute(
      path: AppRouterEnum.splash.path,
      name: AppRouterEnum.splash.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return const SplashPage();
          },
    ),

    // Auth

    // Login
    GoRoute(
      path: AppRouterEnum.login.path,
      name: AppRouterEnum.login.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return const LoginPage();
          },
    ),

    // Register
    GoRoute(
      path: AppRouterEnum.register.path,
      name: AppRouterEnum.register.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return const RegisterPage();
          },
    ),

    // Forgot password
    GoRoute(
      path: AppRouterEnum.forgotPassword.path,
      name: AppRouterEnum.forgotPassword.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return const ForgotPasswordPage();
          },
    ),

    // Confirm account
    GoRoute(
      path: AppRouterEnum.confirmAccount.path,
      name: AppRouterEnum.confirmAccount.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            // return const ConfirmAccountPage(
            //   phoneNumber: 'phoneNumber',
            //   email: 'email',
            // );

            if (state.extra != null && state.extra is Map<String, dynamic>) {
              final extra = state.extra as Map<String, dynamic>;

              // final phoneNumber = extra[AppRouterKeys.phoneNumber] as String;
              final purpose = extra[AppRouterKeys.purpose] as String;
              final email = extra[AppRouterKeys.email] as String;
              // final password = extra[AppRouterKeys.password] as String;

              return ConfirmAccountPage(
                // phoneNumber: phoneNumber,
                purpose: purpose,
                email: email,
                // password: password,
              );
            }

            return const AppErrorWidget(
              message: 'Extra error',
            );
          },
    ),

    // Reset password
    GoRoute(
      path: AppRouterEnum.resetPassword.path,
      name: AppRouterEnum.resetPassword.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            if (state.extra != null && state.extra is Map<String, dynamic>) {
              final extra = state.extra as Map<String, dynamic>;

              final phoneNumberOrEmail = extra[AppRouterKeys.phoneNumberOrEmail] as String;

              return ResetPasswordPage(
                phoneNumberOrEmail: phoneNumberOrEmail,
              );
            }

            return const AppErrorWidget(
              message: 'Extra error',
            );
          },
    ),

    // Ads

    // Publish ad
    GoRoute(
      path: AppRouterEnum.publishAd.path,
      name: AppRouterEnum.publishAd.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            final extra = state.extra as Map<String, dynamic>?;
            final mode = extra?[AppRouterKeys.publishAdMode] as PublishAdModeEnum?;
            final ad = extra?[AppRouterKeys.ad] as Ad?;

            return PublishAdPage(
              mode: mode,
              ad: ad,
            );
          },
    ),

    // Ad details
    GoRoute(
      path: AppRouterEnum.adDetails.path,
      name: AppRouterEnum.adDetails.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            final adId = state.pathParameters[AppRouterKeys.adId];

            if (adId == null) {
              return const AppErrorWidget(
                message: 'Path parameter error, ad ID needed',
              );
            }

            return ProviderScope(
              overrides: [
                adDetailsControllerProvider.overrideWith(
                  () => AdDetailsController(),
                ),
              ],
              child: AdDetailsPage(
                id: int.parse(
                  adId,
                ),
              ),
            );
          },
    ),

    // Favorite ads
    GoRoute(
      path: AppRouterEnum.favoriteAds.path,
      name: AppRouterEnum.favoriteAds.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return const FavoriteAdsPage();
          },
    ),

    // My ads
    GoRoute(
      path: AppRouterEnum.myAds.path,
      name: AppRouterEnum.myAds.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return const MyAdsPage();
          },
    ),

    // Ads search
    GoRoute(
      path: AppRouterEnum.adsSearch.path,
      name: AppRouterEnum.adsSearch.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            final extraMap = state.extra as Map<String, dynamic>?;

            final categoryId = extraMap?[AppRouterKeys.categoryId] as int?;
            final selectableCategorySpecId = extraMap?[AppRouterKeys.selectableCategorySpecId] as int?;
            final selectableCategorySpecSelectedValueId =
                extraMap?[AppRouterKeys.selectableCategorySpecSelectedValueId] as int?;

            return ProviderScope(
              overrides: [
                adsSearchControllerProvider.overrideWith(
                  () => AdsSearchController(),
                ),
                adsFilterControllerProvider.overrideWith(
                  () => AdsFilterController(),
                ),
                adsControllerProvider.overrideWith(
                  () => AdsController(),
                ),
              ],
              child: AdsSearchPage(
                categoryId: categoryId,
                selectableCategorySpecId: selectableCategorySpecId,
                selectableCategorySpecSelectedValueId: selectableCategorySpecSelectedValueId,
              ),
            );
          },
    ),

    // User details
    GoRoute(
      path: AppRouterEnum.userDetails.path,
      name: AppRouterEnum.userDetails.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            final userId = state.pathParameters[AppRouterKeys.userId];
            final userIdInt = int.tryParse(
              userId ?? '',
            );

            if (userIdInt == null) {
              return const AppErrorWidget(
                message: 'Path parameter error, user ID needed',
              );
            }

            return ProviderScope(
              overrides: [
                userInfoDetailsControllerProvider.overrideWith(
                  () => UserInfoDetailsController(),
                ),
                adsControllerProvider.overrideWith(
                  () => AdsController(),
                ),
              ],
              child: UserInfoDetailsPage(
                id: userIdInt,
              ),
            );
          },
    ),

    // Dashboard
    GoRoute(
      path: AppRouterEnum.dashboard.path,
      name: AppRouterEnum.dashboard.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            // return ProviderScope(
            //   overrides: [
            //     dashboardControllerProvider.overrideWith(
            //       () => DashboardController(),
            //     ),
            //   ],
            //   child:const DashboardPage(),
            // );

            return DashboardPage();
          },
    ),

    // App settings
    GoRoute(
      path: AppRouterEnum.appSettings.path,
      name: AppRouterEnum.appSettings.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return AppSettingsPage(
              openDrawer: () {
                context.openDrawer();
              },
            );
          },
    ),

    // Contact us
    GoRoute(
      path: AppRouterEnum.contactUs.path,
      name: AppRouterEnum.contactUs.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return const ContactUsPage();
          },
    ),

    // About tarboosh_mobile
    GoRoute(
      path: AppRouterEnum.about.path,
      name: AppRouterEnum.about.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            final extra = state.extra as Map<String, dynamic>?;
            final type = extra?[AppRouterKeys.aboutSettingType] as SettingsAboutAppSectionEnum?;

            if (type == null) {
              return const AppErrorWidget(
                message: 'Extra error',
              );
            }

            return AboutPage(
              type: type,
            );
          },
    ),

    // Settings
    GoRoute(
      path: AppRouterEnum.settings.path,
      name: AppRouterEnum.settings.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return const SettingsPage();
          },
    ),

    // Security
    GoRoute(
      path: AppRouterEnum.security.path,
      name: AppRouterEnum.security.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return const SecurityPage();
          },
    ),

    // Products
    GoRoute(
      path: AppRouterEnum.products.path,
      name: AppRouterEnum.products.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            if (state.extra != null && state.extra is Map<String, dynamic>) {
              final extra = state.extra as Map<String, dynamic>;

              final withAppBar = extra[AppRouterKeys.withAppBar] as bool?;
              final isFavorite = extra[AppRouterKeys.isFavorite] as bool?;

              return ProductsPage(
                withAppBar: withAppBar,
                isFavorite: isFavorite,
              );
            }

            return const AppErrorWidget(
              message: 'Extra error',
            );
          },
    ),

    // Product details
    GoRoute(
      path: AppRouterEnum.productDetails.path,
      name: AppRouterEnum.productDetails.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            if (state.extra != null && state.extra is Map<String, dynamic>) {
              final extra = state.extra as Map<String, dynamic>;

              final id = extra[AppRouterKeys.productId] as String;

              return ProviderScope(
                overrides: [
                  productDetailsControllerProvider.overrideWith(
                    () => ProductDetailsController(),
                  ),
                ],
                child: ProductDetailsPage(
                  id: id,
                ),
              );
            }

            return const AppErrorWidget(
              message: 'Extra error',
            );
          },
    ),

    // Orders
    // GoRoute(
    //   path: AppRouterEnum.orders.path,
    //   name: AppRouterEnum.orders.name,
    //   builder: (
    //       BuildContext context,
    //       GoRouterState state,
    //       ) {
    //     return const OrdersPage();
    //   },
    // ),

    // Favorites
    GoRoute(
      path: AppRouterEnum.favorites.path,
      name: AppRouterEnum.favorites.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return const FavoritesPage();
          },
    ),

    // Reviews
    GoRoute(
      path: AppRouterEnum.reviews.path,
      name: AppRouterEnum.reviews.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            if (state.extra != null && state.extra is Map<String, dynamic>) {
              final extra = state.extra as Map<String, dynamic>;

              final title = extra[AppRouterKeys.title] as String;
              final type = extra[AppRouterKeys.type] as String;
              final orderId = extra[AppRouterKeys.orderId] as String?;
              final storeId = extra[AppRouterKeys.storeId] as String?;
              final productId = extra[AppRouterKeys.productId] as String?;
              final productVariationId = extra[AppRouterKeys.productVariationId] as String?;
              final deliveryUserId = extra[AppRouterKeys.deliveryUserId] as String?;
              final onlyMine = extra[AppRouterKeys.onlyMine] as bool;

              return ReviewsPage(
                title: title,
                type: type,
                orderId: orderId,
                storeId: storeId,
                productId: productId,
                productVariationId: productVariationId,
                deliveryUserId: deliveryUserId,
                onlyMine: onlyMine,
              );
            }

            return const AppErrorWidget(
              message: 'Extra error',
            );
          },
    ),

    // Profile
    GoRoute(
      path: AppRouterEnum.profile.path,
      name: AppRouterEnum.profile.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return const ProfilePage();
          },
    ),

    // Home
    // GoRoute(
    //   path: AppRouterEnum.home.path,
    //   name: AppRouterEnum.home.name,
    //   builder: (
    //     BuildContext context,
    //     GoRouterState state,
    //   ) {
    //     return const HomePage();
    //   },
    // ),

    // Notification upsert
    GoRoute(
      path: AppRouterEnum.notificationUpsert.path,
      name: AppRouterEnum.notificationUpsert.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            if (state.extra != null && state.extra is Map<String, dynamic>) {
              final extra = state.extra as Map<String, dynamic>;

              final id = extra[AppRouterKeys.notificationId] as String;

              return NotificationUpsertPage(
                id: id,
              );
            }

            return const AppErrorWidget(
              message: 'Extra error',
            );
          },
    ),

    // Notifications
    GoRoute(
      path: AppRouterEnum.notifications.path,
      name: AppRouterEnum.notifications.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return const NotificationsPage();
          },
    ),

    // Notifications details
    GoRoute(
      path: AppRouterEnum.notificationDetails.path,
      name: AppRouterEnum.notificationDetails.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            if (state.extra != null && state.extra is Map<String, dynamic>) {
              final extra = state.extra as Map<String, dynamic>;

              final id = extra[AppRouterKeys.notificationId] as String;

              return NotificationDetailsPage(
                id: id,
              );
            }

            return const AppErrorWidget(
              message: 'Extra error',
            );
          },
    ),

    // Image preview
    GoRoute(
      path: AppRouterEnum.imagePreview.path,
      name: AppRouterEnum.imagePreview.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            if (state.extra != null && state.extra is Map<String, dynamic>) {
              final extra = state.extra as Map<String, dynamic>;

              final path = extra[AppRouterKeys.path] as String;
              final pathsToPreview = extra[AppRouterKeys.pathsToPreview] as List<String>;
              final selectedIndex = extra[AppRouterKeys.selectedIndex] as int;
              final tag = extra[AppRouterKeys.heroTag] as dynamic;
              final color = extra[AppRouterKeys.color] as Color?;

              return AppImagePreviewPage(
                path: path,
                pathsToPreview: pathsToPreview,
                selectedIndex: selectedIndex,
                tag: tag,
                backgroundColor: color,
              );
            }

            return const AppErrorWidget(
              message: 'Extra error',
            );
          },
    ),

    // Image preview
    GoRoute(
      path: AppRouterEnum.codeScanner.path,
      name: AppRouterEnum.codeScanner.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return const CodeScannerPage();
          },
    ),

    // Knowledge bases
    GoRoute(
      path: AppRouterEnum.knowledgeBases.path,
      name: AppRouterEnum.knowledgeBases.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return const KnowledgeBasesPage();
          },
    ),

    // Image editor
    GoRoute(
      path: AppRouterEnum.imageEditor.path,
      name: AppRouterEnum.imageEditor.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            if (state.extra != null && state.extra is Map<String, dynamic>) {
              final extra = state.extra as Map<String, dynamic>;

              final file = extra[AppRouterKeys.file] as File;
              final caption = extra[AppRouterKeys.caption] as String;

              return ImageEditorPage(
                file: file,
                caption: caption,
              );
            }

            return const AppErrorWidget(
              message: 'Extra error',
            );
          },
    ),

    // Image cropper
    GoRoute(
      path: AppRouterEnum.imageCropper.path,
      name: AppRouterEnum.imageCropper.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            if (state.extra != null && state.extra is Map<String, dynamic>) {
              final extra = state.extra as Map<String, dynamic>;

              final file = extra[AppRouterKeys.file] as File;

              return ImageCropperPage(
                file: file,
              );
            }

            return const AppErrorWidget(
              message: 'Extra error',
            );
          },
    ),

    // Video player
    GoRoute(
      path: AppRouterEnum.videoPlayer.path,
      name: AppRouterEnum.videoPlayer.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            if (state.extra != null && state.extra is Map<String, dynamic>) {
              final extra = state.extra as Map<String, dynamic>;

              final path = extra[AppRouterKeys.path] as String;

              return AppVideoPreviewPage(
                path: path,
              );
            }

            return const AppErrorWidget(
              message: 'Extra error',
            );
          },
    ),

    // Map
    GoRoute(
      path: AppRouterEnum.map.path,
      name: AppRouterEnum.map.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            if (state.extra != null && state.extra is Map<String, dynamic>) {
              final extra = state.extra as Map<String, dynamic>;

              final locationLongitude = extra[AppRouterKeys.locationLongitude] as double?;
              final locationLatitude = extra[AppRouterKeys.locationLatitude] as double?;

              return MapPage(
                locationLongitude: locationLongitude,
                locationLatitude: locationLatitude,
              );
            }

            return const AppErrorWidget(
              message: 'Extra error',
            );
          },
    ),

    // Chat
    GoRoute(
      path: AppRouterEnum.chat.path,
      name: AppRouterEnum.chat.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            return const ChatPage();
          },
    ),

    // Chat details
    GoRoute(
      path: AppRouterEnum.chatDetails.path,
      name: AppRouterEnum.chatDetails.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            final chatId = state.pathParameters[AppRouterKeys.chatId];

            if (chatId == null) {
              return const AppErrorWidget(
                message: 'Path parameter error, chat ID needed',
              );
            }

            return ChatDetailsPage(
              chatId: int.parse(chatId),
            );
          },
    ),

    // Ad contact
    GoRoute(
      path: AppRouterEnum.adContact.path,
      name: AppRouterEnum.adContact.name,
      builder:
          (
            BuildContext context,
            GoRouterState state,
          ) {
            final extra = state.extra as Map<String, dynamic>?;
            final ad = extra?[AppRouterKeys.ad] as Ad?;

            if (ad == null) {
              return const AppErrorWidget(
                message: 'Extra error, ad needed',
              );
            }

            return AdContactPage(
              ad: ad,
            );
          },
    ),
  ];
}
