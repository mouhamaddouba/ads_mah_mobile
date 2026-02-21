part of 'app_router_routes.dart';

enum AppRouterEnum {
  // Root
  root(
    path: '/',
    name: 'root',
  ),

  // Root
  securityError(
    path: '/securityError',
    name: 'securityError',
  ),

  // Splash
  splash(
    path: '/splash',
    name: 'splash',
  ),

  // Auth
  login(
    path: '/login',
    name: 'login',
  ),
  register(
    path: '/register',
    name: 'register',
  ),
  forgotPassword(
    path: '/forgotPassword',
    name: 'forgotPassword',
  ),
  confirmAccount(
    path: '/confirmAccount',
    name: 'confirmAccount',
  ),
  resetPassword(
    path: '/resetPassword',
    name: 'resetPassword',
  ),

  // Ads
  publishAd(
    path: '/publishAd',
    name: 'publishAd',
  ),
  adDetails(
    path: '/ad/:adId',
    name: 'adDetails',
  ),
  favoriteAds(
    path: '/favoriteAds',
    name: 'favoriteAds',
  ),
  myAds(
    path: '/myAds',
    name: 'myAds',
  ),
  adsSearch(
    path: '/adsSearch',
    name: 'adsSearch',
  ),
  adBoosts(
    path: '/adBoosts',
    name: 'adBoosts',
  ),

  // Users
  userDetails(
    path: '/user/:userId',
    name: 'userDetails',
  ),

  // Dashboard
  dashboard(
    path: '/dashboard',
    name: 'dashboard',
  ),

  // App settings
  appSettings(
    path: '/appSettings',
    name: 'appSettings',
  ),

  // ContactUs
  contactUs(
    path: '/contactUs',
    name: 'contactUs',
  ),

  // Category details
  categoryDetails(
    path: '/category',
    name: 'category',
  ),

  // Stores
  stores(
    path: '/stores',
    name: 'stores',
  ),

  // Store dashboard
  storeDashboard(
    path: '/storeDashboard',
    name: 'storeDashboard',
  ),

  // Store paged products
  storePagedProducts(
    path: '/storePagedProducts',
    name: 'storePagedProducts',
  ),

  // Store products
  storeProducts(
    path: '/storeProducts',
    name: 'storeProducts',
  ),

  // Store products search
  storeProductsSearch(
    path: '/storeProductsSearch',
    name: 'storeProductsSearch',
  ),

  // Store details
  storeDetails(
    path: '/storesDetails',
    name: 'storesDetails',
  ),

  // StoreBranches
  storeBranches(
    path: '/storeBranches',
    name: 'storeBranches',
  ),

  // Products
  products(
    path: '/products',
    name: 'products',
  ),

  // Product details
  productDetails(
    path: '/productDetails',
    name: 'productDetails',
  ),

  // orders
  orders(
    path: '/orders',
    name: 'orders',
  ),

  // Orders details
  orderDetails(
    path: '/orderDetails',
    name: 'orderDetails',
  ),

  // Checkout
  checkout(
    path: '/checkout',
    name: 'checkout',
  ),

  // Cart
  cart(
    path: '/cart',
    name: 'cart',
  ),

  // Favorite
  favorites(
    path: '/favorites',
    name: 'favorites',
  ),

  // Reviews
  reviews(
    path: '/reviews',
    name: 'reviews',
  ),

  // Profile
  profile(
    path: '/profile',
    name: 'profile',
  ),
  settings(
    path: '/profile/settings',
    name: 'settings',
  ),
  security(
    path: '/profile/security',
    name: 'security',
  ),

  // Home
  home(
    path: '/home',
    name: 'home',
  ),

  // Notifications
  notificationUpsert(
    path: '/notificationUpsert',
    name: 'notificationUpsert',
  ),

  // Notifications
  notifications(
    path: '/notifications',
    name: 'notifications',
  ),

  // Notification details
  notificationDetails(
    path: '/notificationDetails',
    name: 'notificationDetails',
  ),

  // About tarboosh_mobile
  about(
    path: '/about',
    name: 'about',
  ),

  // Related to AppImagePreviewPage
  imagePreview(
    path: '/imagePreview',
    name: 'imagePreview',
  ),

  // Code scanner
  codeScanner(
    path: '/codeScanner',
    name: 'codeScanner',
  ),

  // Knowledge bases
  knowledgeBases(
    path: '/knowledgeBases',
    name: 'knowledgeBases',
  ),

  // Image editor
  imageEditor(
    path: '/imageEditor',
    name: 'imageEditor',
  ),

  // Image cropper
  imageCropper(
    path: '/imageCropper',
    name: 'imageCropper',
  ),

  // Video player
  videoPlayer(
    path: '/videoPlayer',
    name: 'videoPlayer',
  ),

  // Pdf viewer
  pdfViewer(
    path: '/pdfViewer',
    name: 'pdfViewer',
  ),

  // Map
  map(
    path: '/map',
    name: 'map',
  ),

  // Chat
  chat(
    path: '/chat',
    name: 'chat',
  ),

  // Chat details
  chatDetails(
    path: '/chat-details',
    name: 'chatDetails',
  ),

  // Ad contact
  adContact(
    path: '/adContact',
    name: 'adContact',
  );

  final String path;
  final String name;

  const AppRouterEnum({
    required this.path,
    required this.name,
  });
}
