import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resepku/app/modules/connectivity/controllers/connectivity_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AkunController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  RxString name = ''.obs;
  RxString email = ''.obs;
  RxString birthDate = ''.obs;
  RxString address = ''.obs;
  RxString gender = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserDataFromFirestore();
  }

  void _loadUserDataFromFirestore() async {
    final user = _auth.currentUser;
    if (user != null) {
      try {
        final doc =
            await FirebaseFirestore.instance
                .collection('users')
                .doc(user.uid)
                .get();

        if (doc.exists) {
          final data = doc.data();
          name.value = data?['name'] ?? 'User';
          email.value = data?['email'] ?? 'user@email.com';
          birthDate.value = data?['birthDate'] ?? '';
          address.value = data?['address'] ?? '';
          gender.value = data?['gender'] ?? '';

          // Simpan ke SharedPreferences
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('name', name.value);
          await prefs.setString('email', email.value);
          await prefs.setString('birthDate', birthDate.value);
          await prefs.setString('address', address.value);
          await prefs.setString('gender', gender.value);
        }
      } catch (e) {
        Get.snackbar("Error", "Gagal mengambil data profil: $e");
      }
    }
  }

  Future<void> syncPendingProfileUpdate() async {
    final prefs = await SharedPreferences.getInstance();
    final pendingName = prefs.getString('pending_name');
    final pendingEmail = prefs.getString('pending_email');
    final pendingBirthDate = prefs.getString('pending_birthDate');
    final pendingAddress = prefs.getString('pending_address');
    final pendingGender = prefs.getString('pending_gender');

    if (pendingName != null ||
        pendingEmail != null ||
        pendingBirthDate != null ||
        pendingAddress != null ||
        pendingGender != null) {
      try {
        final user = _auth.currentUser;
        if (user != null) {
          // Update Firestore
          await FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .update({
                'name': pendingName ?? name.value,
                'email': pendingEmail ?? email.value,
                'birthDate': pendingBirthDate ?? birthDate.value,
                'address': pendingAddress ?? address.value,
                'gender': pendingGender ?? gender.value,
              });

          // Update local state dan UI
          name.value = pendingName ?? name.value;
          email.value = pendingEmail ?? email.value;
          birthDate.value = pendingBirthDate ?? birthDate.value;
          address.value = pendingAddress ?? address.value;
          gender.value = pendingGender ?? gender.value;

          // Hapus data pending
          await prefs.remove('pending_name');
          await prefs.remove('pending_email');
          await prefs.remove('pending_birthDate');
          await prefs.remove('pending_address');
          await prefs.remove('pending_gender');

          Get.snackbar("Sukses", "Data offline berhasil disinkronkan.");
        }
      } catch (e) {
        Get.snackbar("Gagal Sinkronisasi", e.toString());
      }
    }
  }

  Future<void> saveData(
    String newName,
    String newEmail,
    String newBirthDate,
    String newAddress,
    String newGender,
    String password,
  ) async {
    final user = _auth.currentUser;
    final prefs = await SharedPreferences.getInstance();

    final isOnline = Get.find<ConnectivityController>().isConnected.value;

    if (!isOnline) {
      await prefs.setString('pending_name', newName);
      await prefs.setString('pending_email', newEmail);
      await prefs.setString('pending_birthDate', newBirthDate);
      await prefs.setString('pending_address', newAddress);
      await prefs.setString('pending_gender', newGender);

      await prefs.setString('name', newName);
      await prefs.setString('email', newEmail);
      await prefs.setString('birthDate', newBirthDate);
      await prefs.setString('address', newAddress);
      await prefs.setString('gender', newGender);

      // Update tampilan
      name.value = newName;
      email.value = newEmail;
      birthDate.value = newBirthDate;
      address.value = newAddress;
      gender.value = newGender;

      Get.snackbar(
        "Offline",
        "Perubahan disimpan sementara. Akan diunggah saat koneksi tersedia.",
      );
      return;
    }

    if (user != null && user.email != null) {
      final cred = EmailAuthProvider.credential(
        email: user.email!,
        password: password,
      );

      try {
        await user.reauthenticateWithCredential(cred);
        await user.updateDisplayName(newName);
        await user.verifyBeforeUpdateEmail(newEmail);
        await user.reload();

        final updatedUser = _auth.currentUser;
        name.value = updatedUser?.displayName ?? '';
        email.value = updatedUser?.email ?? '';

        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .update({
              'name': newName,
              'email': newEmail,
              'birthDate': newBirthDate,
              'address': newAddress,
              'gender': newGender,
            });

        await prefs.setString('name', name.value);
        await prefs.setString('email', email.value);
        await prefs.setString('birthDate', newBirthDate);
        await prefs.setString('address', newAddress);
        await prefs.setString('gender', newGender);

        birthDate.value = newBirthDate;
        address.value = newAddress;
        gender.value = newGender;

        Get.snackbar("Sukses", "Profil berhasil diperbarui.");
      } catch (e) {
        Get.snackbar("Gagal", e.toString());
      }
    }
  }

  void hapusAkun() {
    Get.defaultDialog(
      title: "Hapus Akun",
      middleText: "Apakah Anda yakin ingin menghapus akun ini?",
      textCancel: "Batal",
      textConfirm: "Hapus",
      confirmTextColor: Colors.white,
      onConfirm: () async {
        final user = _auth.currentUser;
        final uid = user?.uid;

        if (uid != null) {
          // Hapus data user dari Firestore
          await FirebaseFirestore.instance
              .collection('users')
              .doc(uid)
              .delete();

          // Hapus akun dari Firebase Auth
          await user?.delete();

          Get.snackbar("Akun Dihapus", "Akun berhasil dihapus.");
          Get.offAllNamed('/login');
        }
      },
    );
  }
}
