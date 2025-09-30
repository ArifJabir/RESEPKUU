import 'package:get/get.dart';
import 'package:resepku/app/modules/connectivity/controllers/connectivity_controller.dart';

class ConnectionBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ConnectivityController>(ConnectivityController(), permanent: true);
  }
}
