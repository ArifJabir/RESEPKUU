import 'package:resepku/app/modules/connectivity/bindings/connectivity_binding.dart';

class DependencyInjection {
  static void init() {
    ConnectionBinding().dependencies();
  }
}
