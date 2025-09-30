import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:resepku/app/modules/akun/views/edit_profile_page.dart';
import 'package:resepku/app/modules/akun/views/contact_us_view.dart';
import 'package:resepku/app/modules/akun/views/maps_view.dart';
import 'package:resepku/app/modules/akun/views/review_view.dart';
import 'package:resepku/app/modules/login/views/login_view.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../controllers/akun_controller.dart';

class AkunView extends GetView<AkunController> {
  final Controller = Get.put(AkunController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(56),
        child: AppBar(
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Akun',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.to(() => EditProfilePage());
                },
                child: Text(
                  'Edit...',
                  style: TextStyle(fontSize: 14, color: Colors.blue[600]),
                ),
              ),
            ],
          ),
          backgroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 12),
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/avatar.png'),
            ),
            SizedBox(height: 20),
            Obx(
              () => Text(
                controller.name.value,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Obx(
              () => Text(
                controller.email.value,
                style: TextStyle(color: Colors.grey),
              ),
            ),
            Obx(() {
              String birthDate = controller.birthDate.value;
              String ageText = "";
              if (birthDate.isNotEmpty) {
                try {
                  DateTime birth = DateTime.parse(
                    birthDate,
                  ); // format yyyy-MM-dd
                  int age = DateTime.now().year - birth.year;
                  if (DateTime.now().month < birth.month ||
                      (DateTime.now().month == birth.month &&
                          DateTime.now().day < birth.day)) {
                    age--;
                  }
                  ageText = "$age tahun";
                } catch (e) {
                  ageText = birthDate; // fallback kalau format salah
                }
              }

              return Column(
                children: [
                  if (ageText.isNotEmpty || controller.gender.value.isNotEmpty)
                    Text(
                      "${ageText.isNotEmpty ? ageText : ''}"
                      "${ageText.isNotEmpty && controller.gender.value.isNotEmpty ? ' · ' : ''}"
                      "${controller.gender.value}",
                      style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                    ),
                  if (controller.address.value.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        controller.address.value,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ),
                ],
              );
            }),

            SizedBox(height: 24),
            Divider(),

            Container(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
              ),
              child: ListTile(
                leading: Icon(Icons.assistant_navigation),
                title: Text('Maps'),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Get.to(() => MapsView(title: 'Lokasi Saya'));
                },
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
              ),
              child: ListTile(
                title: Text(
                  'Lainnya',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            // Container(
            //   decoration: BoxDecoration(
            //     border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
            //   ),
            //   child: ListTile(
            //     leading: Icon(Icons.question_answer),
            //     title: Text('FAQ'),
            //     trailing: Icon(Icons.arrow_forward_ios, size: 16),
            //     onTap: () {},
            //   ),
            // ),
            Container(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
              ),
              child: ListTile(
                leading: Icon(Icons.feedback),
                title: Text('Kirim Saran'),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Get.to(() => const ContactUsView());
                },
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
              ),
              child: ListTile(
                leading: Icon(Icons.reviews),
                title: Text('Berikan Review'),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Get.to(() => const ReviewView());
                },
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
              ),
              child: ListTile(
                leading: Icon(Icons.delete),
                title: Text('Hapus Akun'),
                onTap: () {
                  controller.hapusAkun();
                },
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
              ),
              child: ListTile(
                leading: Icon(Icons.logout, color: Colors.red),
                title: Text('Logout', style: TextStyle(color: Colors.red)),
                onTap: () {
                  Get.defaultDialog(
                    title: "Konfirmasi",
                    middleText: "Apakah Anda yakin ingin logout?",
                    textCancel: "Batal",
                    textConfirm: "Logout",
                    confirmTextColor: Colors.white,
                    onConfirm: () async {
                      await FirebaseAuth.instance.signOut();
                      final prefs = await SharedPreferences.getInstance();
                      // await prefs.remove("is_logged_in");
                      prefs.clear();
                      Get.offAll(() => LoginView());
                    },
                  );
                },
              ),
            ),

            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
