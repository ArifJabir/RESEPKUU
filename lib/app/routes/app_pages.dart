import 'package:get/get.dart';
import 'package:resepku/app/modules/article_detail/bindings/article_detail_bindings.dart';
import 'package:resepku/app/modules/article_detail/views/article_detail_view.dart';

import 'package:resepku/app/modules/article_detail/views/article_detail_web_view.dart';
import 'package:resepku/app/modules/login/controllers/register_controller.dart';
import 'package:resepku/app/modules/login/views/register_view.dart';

import 'package:resepku/app/modules/news/bindings/news_binding.dart';
import 'package:resepku/app/modules/news/views/news_view.dart';

import '../modules/akun/bindings/akun_binding.dart';
import '../modules/akun/views/akun_view.dart';

import '../modules/beranda/bindings/beranda_binding.dart';
import '../modules/beranda/views/beranda_view.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';

import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';

import '../modules/http_screen/bindings/http_binding.dart';
import '../modules/http_screen/views/http_view.dart';

import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(name: _Paths.HOME, page: () => HomeView(), binding: HomeBinding()),
    GetPage(
      name: _Paths.SPLASH,
      page: () => SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.REGISTER,
      page: () => RegisterView(),
      binding: BindingsBuilder(() => Get.put(RegisterController())),
    ),

    GetPage(
      name: _Paths.BERANDA,
      page: () => BerandaView(),
      binding: BerandaBinding(),
    ),
    GetPage(name: _Paths.NEWS, page: () => NewsView(), binding: NewsBinding()),
    GetPage(name: _Paths.AKUN, page: () => AkunView(), binding: AkunBinding()),
    GetPage(
      name: _Paths.HTTP,
      page: () => const HttpView(),
      binding: HttpBinding(),
    ),
    GetPage(
      name: _Paths.ARTICLE_DETAILS,
      page: () => ArticleDetailPage(article: Get.arguments),
      binding: ArticleDetailBinding(),
    ),
    GetPage(
      name: _Paths.ARTICLE_DETAILS_WEBVIEW,
      page: () => ArticleDetailWebView(article: Get.arguments),
      binding: ArticleDetailBinding(),
    ),
  ];
}
