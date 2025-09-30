import 'package:get/get.dart';
import 'package:resepku/app/modules/article_detail/controllers/article_detail_controller.dart';

class ArticleDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ArticleDetailController());
  }
}
