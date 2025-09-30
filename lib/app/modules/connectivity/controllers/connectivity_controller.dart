import 'dart:async';
import 'package:get/get.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:resepku/app/modules/akun/controllers/akun_controller.dart';

class ConnectivityController extends GetxController {
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _subscription;

  var isConnected = true.obs;

  @override
  void onInit() {
    super.onInit();
    _checkConnection();
    _subscription = _connectivity.onConnectivityChanged.listen(
      _updateConnectionStatus,
    );
  }

  Future<void> _checkConnection() async {
    List<ConnectivityResult> results = await _connectivity.checkConnectivity();
    _updateConnectionStatus(results);
  }

  void _updateConnectionStatus(List<ConnectivityResult> results) {
    bool connected = results.any((result) => result != ConnectivityResult.none);
    isConnected.value = connected;

    if (!connected) {
      Get.snackbar(
        'Koneksi Terputus',
        'Tidak ada koneksi internet.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
        duration: const Duration(seconds: 4),
      );
    } else {
      // Jika koneksi kembali, sinkronkan data tertunda
      if (connected) {
        Future.delayed(Duration(seconds: 2), () {
          final akunController = Get.put(AkunController());
          akunController.syncPendingProfileUpdate();
        });
      }
    }
  }

  @override
  void onClose() {
    _subscription.cancel();
    super.onClose();
  }
}
