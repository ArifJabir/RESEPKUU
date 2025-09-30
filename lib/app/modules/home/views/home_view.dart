import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:resepku/app/modules/akun/views/akun_view.dart';
import 'package:resepku/app/modules/beranda/views/beranda_view.dart';
import 'package:resepku/app/modules/connectivity/controllers/connectivity_controller.dart';
// import 'package:resepku/app/modules/news/views/news_view.dart';
import 'package:resepku/constans.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  final connectivityController = Get.find<ConnectivityController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) {
        return Scaffold(
          body: Column(
            children: [
              Obx(() {
                if (!connectivityController.isConnected.value) {
                  return Container(
                    color: Colors.red,
                    width: double.infinity,
                    padding: const EdgeInsets.all(8),
                    child: const Center(
                      child: Text(
                        'Tidak ada koneksi internet',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              }),
              Expanded(
                child: IndexedStack(
                  index: controller.tabIndex,
                  children: [
                    BerandaView(),
                    // NewsView(),
                    AkunView(),
                  ],
                ),
              ),
            ],
          ),

          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: Colors.white,
            selectedItemColor: Const.bg1,
            type: BottomNavigationBarType.fixed,
            onTap: controller.changeTabIndex,
            currentIndex: controller.tabIndex,
            items: [
              BottomNavigationBarItem(
                activeIcon: Icon(Icons.home, color: Const.bg1),
                icon: Icon(Icons.home_outlined, color: Const.bg2),
                label: 'Home',
              ),
              // BottomNavigationBarItem(
              //   activeIcon: Icon(Icons.newspaper, color: Const.bg1),
              //   icon: Icon(Icons.newspaper_outlined, color: Const.bg2),
              //   label: 'News',
              // ),
              BottomNavigationBarItem(
                activeIcon: Icon(Icons.person, color: Const.bg1),
                icon: Icon(Icons.person_outline, color: Const.bg2),
                label: 'Akun',
              ),
            ],
          ),
        );
      },
    );
  }
}
