import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/maps_controller.dart';

class MapsView extends StatelessWidget {
  const MapsView({super.key, required this.title});
  final String title;

  void _launchURL(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      throw 'Tidak bisa membuka $url';
    }
  }

  void _copyToClipboard(BuildContext context, String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label berhasil disalin!'),
        backgroundColor: Colors.green,
        action: SnackBarAction(
          label: 'Tutup',
          textColor: Colors.white,
          onPressed: () {},
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MapsController());

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: controller.getCurrentLocation,
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Obx(
            () => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Titik Koordinat',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onLongPress:
                      () => _copyToClipboard(
                        context,
                        controller.coordinateText.value,
                        'Koordinat',
                      ),
                  child: Text(controller.coordinateText.value),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Alamat',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onLongPress:
                      () => _copyToClipboard(
                        context,
                        controller.addressText.value,
                        'Alamat',
                      ),
                  child: Text(controller.addressText.value),
                ),
                const SizedBox(height: 20),
                controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                      onPressed: controller.getCurrentLocation,
                      child: const Text('Dapatkan Lokasi'),
                    ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    final pos = controller.currentPosition.value;
                    if (pos != null) {
                      final url =
                          'https://www.google.com/maps?q=${pos.latitude},${pos.longitude}';
                      _launchURL(url);
                    }
                  },
                  child: const Text('Buka di Google Maps'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
