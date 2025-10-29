import 'package:ads_mah_mobile/app/core/env/env_configs.dart';

import 'app_constants.dart';

abstract class AppUrls {
  // static var serverUrl = EnvConfigs.serverUrl;
  static var serverUrl = 'https://tarboosh.cloud';
  static var apiUrl = '$serverUrl/api/';

  ///region Auth

  static String get login => 'auth/login';

  static String get register => 'auth/register';

  static String get resetPassword => 'auth/reset-password';

  static String get otp => 'auth/otp';

  static String get verify => 'auth/verify';

  static String get authorized => 'authorized';

  static String get loginAsGuest => 'mob/auth/loginAsGuest';

  static String get refresh => 'mob/auth/refresh';

  static String get confirm => 'mob/auth/confirm';

  static String get resendConfirmCode => 'mob/auth/resendConfirmCode';

  static String get forgotPassword => 'mob/auth/forgotPassword';

  ///endregion Auth

  ///region Auth info

  static String get profile => 'mob/authInfo/profile';

  static String get changePassword => 'mob/authInfo/changePassword';

  static String get update => 'mob/authInfo/update';

  static String get changePhoneNumber => 'mob/authInfo/changePhoneNumber';

  static String get confirmNewPhoneNumber => 'mob/authInfo/confirmNewPhoneNumber';

  static String get changeEmail => 'mob/authInfo/changeEmail';

  static String get confirmNewEmail => 'mob/authInfo/confirmNewEmail';

  static String get logout => 'mob/authInfo/logout';

  ///endregion Auth info

  ///region Notifications

  static String notificationsGet({
    required String id,
  }) =>
      'mob/notifications/get?'
          'id=$id';

  static String notificationsGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String search,
    required bool withDeleted,
    required String topic,
    required String type,
  }) =>
      'mob/notifications/getAll?'
          'pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '&search=$search'
          '&withDeleted=$withDeleted'
          '&topic=$topic'
          '&type=$type';

  ///endregion Notifications

  ///region Stores

  static String storesGet({
    required String id,
    required double? longitude,
    required double? latitude,
  }) =>
      'mob/stores/get?'
          'id=$id'
          '${longitude != null ? '&longitude=$longitude' : '&longitude=0'}'
          '${latitude != null ? '&latitude=$latitude' : '&latitude=0'}';

  static String storesGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
    required String? parentId,
    required String? categoriesTypesIds,
    required String? categoriesIds,
    required double? longitude,
    required double? latitude,
    required bool? isFavorite,
    required bool ignoreParentId,
  }) =>
      'mob/stores/getAll?'
          'pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '${search != null ? '&search=$search' : ''}'
          '${parentId != null ? '&parentId=$parentId' : ''}'
          '${categoriesTypesIds != null ? '&categoriesTypesIds=$categoriesTypesIds' : ''}'
          '${categoriesIds != null ? '&categoriesIds=$categoriesIds' : ''}'
          '${longitude != null ? '&longitude=$longitude' : '&longitude=0'}'
          '${latitude != null ? '&latitude=$latitude' : '&latitude=0'}'
          '${isFavorite != null ? '&isFavorite=$isFavorite' : ''}'
          '&ignoreParentId=$ignoreParentId';

  ///endregion Stores

  ///region Store Menus

  static String storeMenusGet({
    required String id,
  }) =>
      'mob/storeMenus/get?'
          'id=$id';

  static String storeMenusGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? storeId,
    required String? storeBranchId,
    required String? parentId,
    required String? search,
  }) =>
      'mob/storeMenus/getAll?'
          '&pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '${storeId != null ? '&storeId=$storeId' : ''}'
          '${storeBranchId != null ? '&storeBranchId=$storeBranchId' : ''}'
          '${parentId != null ? '&parentId=$parentId' : ''}'
          '${search != null ? '&search=$search' : ''}';

  ///endregion Store Menus

  ///region Product bundles
  static String productBundlesGet({
    required String productId,
    required String? productVariationId,
  }) =>
      'mob/productBundles/get?'
          'productId=$productId'
          '${productVariationId != null ? '&productVariationId=$productVariationId' : ''}';

  static String productBundlesGetAll({
    required String productId,
    required String? productVariationId,
  }) =>
      'mob/productBundles/getAll?'
          '&productId=$productId'
          '${productVariationId != null ? '&productVariationId=$productVariationId' : ''}';

  ///endregion Product bundles

  ///region Product suggestions

  static String productSuggestionsGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String productsIds,
    required String? productVariationsIds,
    required bool? shouldCalcDeliveryInfo,
    required double? longitude,
    required double? latitude,
  }) =>
      'mob/productSuggestions/getAll?'
          'pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '&productsIds=$productsIds'
          '${productVariationsIds != null ? '&productVariationsIds=$productVariationsIds' : ''}'
          '${shouldCalcDeliveryInfo != null ? '&shouldCalcDeliveryInfo=$shouldCalcDeliveryInfo' : ''}'
          '${longitude != null ? '&longitude=$longitude' : '&longitude=0'}'
          '${latitude != null ? '&latitude=$latitude' : '&latitude=0'}';

  ///endregion Product suggestions

  ///region Favorites

  static String favoritesToggle() => 'mob/favorites/toggle';

  static String favoritesGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? itemType,
  }) =>
      'mob/favorites/getAll?'
          '&pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '${itemType != null ? '&itemType=$itemType' : ''}';

  ///endregion Favorites

  ///region Fields
  static String fieldsGet({
    required String id,
  }) =>
      'mob/fields/get?'
          'id=$id';

  static String fieldsGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
  }) =>
      'mob/fields/getAll?'
          'pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '${search != null ? '&search=$search' : ''}';

  ///endregion Fields

  ///region Category types
  static String categoryTypesGet({
    required String id,
  }) =>
      'mob/categoryTypes/get?'
          'id=$id';

  static String categoryTypesGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
    required bool? isPrimary,
  }) =>
      'mob/categoryTypes/getAll?'
          'pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '${search != null ? '&search=$search' : ''}'
          '${isPrimary != null ? '&isPrimary=$isPrimary' : ''}';

  ///endregion Category types

  ///region Categories
  static String categoriesGet({
    required String id,
  }) =>
      'mob/categories/get?'
          'id=$id';

  static String categoriesGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? categoryTypeId,
    required String? parentId,
    required String? storeId,
    required String? search,
    required bool? isFavorite,
  }) =>
      'mob/categories/getAll?'
          'pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '${categoryTypeId != null ? '&categoryTypeId=$categoryTypeId' : ''}'
          '${parentId != null ? '&parentId=$parentId' : ''}'
          '${storeId != null ? '&storeId=$storeId' : ''}'
          '${search != null ? '&search=$search' : ''}'
          '${isFavorite != null ? '&isFavorite=$isFavorite' : ''}';

  ///endregion Categories

  ///region Brands
  static String brandsGet({
    required String id,
  }) =>
      'mob/brands/get?'
          'id=$id';

  static String brandsGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
  }) =>
      'mob/brands/getAll?'
          'pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '${search != null ? '&search=$search' : ''}';

  ///endregion Brands

  ///region Add ons

  static String addOnsGet({
    required String id,
  }) =>
      'mob/addons/get?'
          'id=$id';

  static String addOnsGetAllGroup({
    required String productId,
    required String? productVariationId,
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
  }) =>
      'mob/addons/getAll?'
          'productId=$productId'
          '${productVariationId != null ? '&productVariationId=$productVariationId' : ''}'
          '&pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '${search != null ? '&search=$search' : ''}';

  ///endregion Add on

  ///region Add on customizations
  static String addOnCustomizationsGet({
    required String productId,
    required String? productVariationId,
  }) =>
      'mob/addOnCustomizations/get?'
          'productId=$productId'
          '${productVariationId != null ? '&productVariationId=$productVariationId' : ''}';

  static String addOnCustomizationsGetAll({
    required String productId,
    required String? productVariationId,
  }) =>
      'mob/addOnCustomizations/getAll?'
          '&productId=$productId'
          '${productVariationId != null ? '&productVariationId=$productVariationId' : ''}';

  ///endregion Add on customizations

  ///region Products

  static String productsGet({
    required String id,
    required String? storeId,
    required String? storeBranchId,
    required bool includeStore,
    required bool shouldCalcDeliveryInfo,
    required double? longitude,
    required double? latitude,
  }) =>
      'mob/products/get?'
          'id=$id'
          '${storeId != null ? '&storeId=$storeId' : ''}'
          '${storeBranchId != null ? '&storeBranchId=$storeBranchId' : ''}'
          '&includeStore=$includeStore'
          '&shouldCalcDeliveryInfo=$shouldCalcDeliveryInfo'
          '${longitude != null ? '&longitude=$longitude' : '&longitude=0'}'
          '${latitude != null ? '&latitude=$latitude' : '&latitude=0'}';

  static String productsGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
    required bool includeStore,
    required bool shouldCalcDeliveryInfo,
    required String? storeId,
    required String? storeBranchId,
    required bool onlyWithoutStore,
    required String? categoriesIds,
    required double? longitude,
    required double? latitude,
    required bool? isFavorite,
  }) =>
      'mob/products/getAll?'
          'pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '&includeStore=$includeStore'
          '&ShouldCalcDeliveryInfo=$shouldCalcDeliveryInfo'
          '${storeId != null ? '&storeId=$storeId' : ''}'
          '${storeBranchId != null ? '&storeBranchId=$storeBranchId' : ''}'
          '&onlyWithoutStore=$onlyWithoutStore'
          '${categoriesIds != null ? '&categoriesIds=$categoriesIds' : ''}'
          '${search != null ? '&search=$search' : ''}'
          '${longitude != null ? '&longitude=$longitude' : '&longitude=0'}'
          '${latitude != null ? '&latitude=$latitude' : '&latitude=0'}'
          '${isFavorite != null ? '&isFavorite=$isFavorite' : ''}';

  ///endregion Products

  ///region Orders

  static String ordersUpsert() => 'mob/orders/upsert';

  static String ordersDelete({
    required String id,
  }) =>
      'mob/orders/delete?'
          'id=$id';

  static String ordersGet({
    required String id,
  }) =>
      'mob/orders/get?'
          'id=$id';

  static String ordersGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? dateFilterType,
    required String? startDate,
    required String? endDate,
    required String? statuses,
    required String? orderBy,
    required bool byDeliveryBoy,
    required bool includeStores,
  }) =>
      'mob/orders/getAll?'
          'pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '${dateFilterType != null ? '&dateFilterType=$dateFilterType' : ''}'
          '${startDate != null ? '&startDate=$startDate' : ''}'
          '${endDate != null ? '&endDate=$endDate' : ''}'
          '${statuses != null ? '&statuses=$statuses' : ''}'
          '${orderBy != null ? '&orderBy=$orderBy' : ''}'
          '&byDeliveryBoy=$byDeliveryBoy'
          '&includeStores=$includeStores';

  static String ordersChangeStatus() => 'mob/orders/changeStatus';

  ///endregion Orders

  ///region carts

  static String cartsUpsert() => 'mob/carts/upsert';

  static String cartsDelete({
    required String cartId,
  }) =>
      'mob/carts/delete?'
          'cartId=$cartId';

  static String cartsDeleteItem({
    required String cartItemId,
  }) =>
      'mob/carts/deleteItem?'
          'cartItemId=$cartItemId';

  static String cartsGetAll({
    required double longitude,
    required double latitude,
    required bool shouldCalcDeliveryInfo,
  }) =>
      'mob/carts/getAll?'
          '&longitude=$longitude'
          '&latitude=$latitude'
          '&shouldCalcDeliveryInfo=$shouldCalcDeliveryInfo';

  ///endregion carts

  ///region Reviews

  static String reviewsUpsert() => 'mob/reviews/upsert';

  static String reviewsDelete({
    required String id,
  }) =>
      'mob/reviews/delete?'
          'id=$id';

  static String reviewsGet({
    required String id,
  }) =>
      'mob/reviews/get?'
          'id=$id';

  static String reviewsGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String type,
    required String? orderId,
    required String? storeId,
    required String? productId,
    required String? productVariationId,
    required String? deliveryUserId,
    required bool onlyMine,
  }) =>
      'mob/reviews/getAll?'
          'pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '&type=$type'
          '${orderId != null ? '&orderId=$orderId' : ''}'
          '${storeId != null ? '&storeId=$storeId' : ''}'
          '${productId != null ? '&productId=$productId' : ''}'
          '${productVariationId != null ? '&productVariationId=$productVariationId' : ''}'
          '${deliveryUserId != null ? '&deliveryUserId=$deliveryUserId' : ''}'
          '&onlyMine=$onlyMine';

  ///endregion Reviews

  ///region Discount codes

  static String discountCodesValidate({
    required String discountCode,
    required double? cost,
  }) =>
      'mob/discounts/validate?'
          'discountCode=$discountCode'
          '${cost != null ? '&cost=$cost' : ''}';

  static String discountsGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? storesIds,
    required String? categoryTypesIds,
    required String? categoriesIds,
    required String? productsIds,
    required String? productVariationsIds,
    required String types,
  }) =>
      'mob/reviews/getAll?'
          'pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '${storesIds != null ? '&storesIds=$storesIds' : ''}'
          '${categoryTypesIds != null ? '&categoryTypesIds=$categoryTypesIds' : ''}'
          '${categoriesIds != null ? '&categoriesIds=$categoriesIds' : ''}'
          '${productsIds != null ? '&productsIds=$productsIds' : ''}'
          '${productVariationsIds != null ? '&productVariationsIds=$productVariationsIds' : ''}'
          '&types=$types';

  ///endregion Discount codes

  ///region Addresses

  static String addressGet({
    required String id,
  }) =>
      'mob/addresses/get?'
          'id=$id';

  static String addressesGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
  }) =>
      'mob/addresses/getAll?'
          'pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging';

  static String addressDelete({
    required String id,
  }) =>
      'mob/addresses/delete?'
          'id=$id';

  static String addressUpsert() => 'mob/addresses/upsert';

  ///endregion Addresses

  ///region Attendances

  static String attendancesGet({
    required String id,
  }) =>
      'mob/attendances/get?'
          'id=$id';

  static String attendancesDelete({
    required String id,
  }) =>
      'mob/attendances/delete?'
          'id=$id';

  static String attendancesGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? dateFilterType,
    required String? startDate,
    required String? endDate,
  }) =>
      'mob/attendances/getAll?'
          'pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '${dateFilterType != null ? '&dateFilterType=$dateFilterType' : ''}'
          '${startDate != null ? '&startDate=$startDate' : ''}'
          '${endDate != null ? '&endDate=$endDate' : ''}';

  static String attendancesUpsert() => 'mob/attendances/upsert?';

  ///endregion Attendances

  ///region Maintenance

  static String maintenanceOrdersGet({
    required String id,
  }) =>
      'mob/maintenanceOrders/get?'
          'id=$id';

  static String maintenanceOrdersGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? dateFilterType,
    required String? startDate,
    required String? endDate,
    required String? status,
    required bool byEmployee,
    required String? serialNumber,
    required String? codeNumber,
  }) =>
      'mob/maintenanceOrders/getAll?'
          'pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '${dateFilterType != null ? '&dateFilterType=$dateFilterType' : ''}'
          '${startDate != null ? '&startDate=$startDate' : ''}'
          '${endDate != null ? '&endDate=$endDate' : ''}'
          '${status != null ? '&status=$status' : ''}'
          '&byEmployee=$byEmployee'
          '${serialNumber != null ? '&serialNumber=$serialNumber' : ''}'
          '${codeNumber != null ? '&codeNumber=$codeNumber' : ''}';

  static String maintenanceOrdersUpsert() => 'mob/maintenanceOrders/upsert';

  static String maintenanceOrdersChangeStatus() => 'mob/maintenanceOrders/changeStatus';

  ///endregion Maintenance

  ///region Users

  static String get user => 'user';

  static String get usersUpdateFcmToken => 'mob/users/updateFcmToken';

  static String usersGetAllItems({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String? search,
    required String? roles,
    required String? departmentsCodes,
  }) =>
      'mob/users/getAllItems?'
          'pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '${search != null ? '&search=$search' : ''}'
          '${roles != null ? '&roles=$roles' : ''}'
          '${departmentsCodes != null ? '&departmentsCodes=$departmentsCodes' : ''}';

  ///endregion Users

  ///region Upload

  static String resourcesUploadsUrl(String url,) =>
      '$serverUrl/Resources/Uploads/$url';

  static String publicUploadsUrl(String url,) =>
      '$serverUrl/wwwroot/$url';

  static String serverUploadsUrl(String url,) =>
      '$serverUrl/$url';

  static String upload() => 'web/medias/upload';

  ///endregion Upload

  ///region Settings

  static String settingsGeneral() => 'mob/settings/general';

  ///endregion Settings

  ///region SupportInformation

  static String get supportInformation => 'mob/supportInformation/get';

  ///endregion SupportInformation

  ///region Knowledge bases

  static String knowledgeBasesGetAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String search,
  }) =>
      'mob/knowledgeBases/getAll?'
          'pageSize=$pageSize'
          '&pageNumber=$pageNumber'
          '&withPaging=$withPaging'
          '&search=$search';

///endregion Knowledge bases
}

extension AppUrlsStringsExtension on String {
  String get toResourcesUploadsUrl =>
      AppUrls.resourcesUploadsUrl(
        this,
      );

  String get toPublicUploadsUrl =>
      AppUrls.publicUploadsUrl(
        this,
      );

  String get toServerUploadsUrl =>
      AppUrls.serverUploadsUrl(
        this,
      );

  String get toDownloadablePathUrl =>
      replaceAll(
        '\\',
        '/',
      ).toLowerCase();

  String get removeLearningDirectory =>
      toDownloadablePathUrl.toLowerCase().replaceAll(
        '${AppConstants.learning}/',
        '',
      );
}