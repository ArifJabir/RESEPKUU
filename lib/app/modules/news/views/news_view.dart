import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:resepku/app/modules/components/appbar_view.dart';

import '../controllers/news_controller.dart';

class NewsView extends GetView<NewsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(titleText: "NEWS"),
      body: const Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("1. Buka icon titik 3 di pojok kanan atas"),
          Text("2. klik news untuk menampilkan berita"),
        ],
      ),
    );
  }
}
