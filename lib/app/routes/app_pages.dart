import 'package:get/get.dart';

import '../modules/all_shop_page/bindings/all_shop_page_binding.dart';
import '../modules/all_shop_page/views/all_shop_page_view.dart';
import '../modules/cart_page/bindings/cart_page_binding.dart';
import '../modules/cart_page/views/cart_page_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/product_category_page/bindings/product_category_page_binding.dart';
import '../modules/product_category_page/views/product_category_page_view.dart';
import '../modules/product_detail_page/bindings/product_detail_page_binding.dart';
import '../modules/product_detail_page/views/product_detail_page_view.dart';
import '../modules/single_shop_page/bindings/single_shop_page_binding.dart';
import '../modules/single_shop_page/views/single_shop_page_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_CATEGORY_PAGE,
      page: () => const ProductCategoryPageView(),
      binding: ProductCategoryPageBinding(),
    ),
    GetPage(
      name: _Paths.ALL_SHOP_PAGE,
      page: () => const AllShopPageView(),
      binding: AllShopPageBinding(),
    ),
    GetPage(
      name: _Paths.SINGLE_SHOP_PAGE,
      page: () => const SingleShopPageView(),
      binding: SingleShopPageBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_DETAIL_PAGE,
      page: () => const ProductDetailPageView(),
      binding: ProductDetailPageBinding(),
    ),
    GetPage(
      name: _Paths.CART_PAGE,
      page: () => const CartPageView(),
      binding: CartPageBinding(),
    ),
  ];
}
