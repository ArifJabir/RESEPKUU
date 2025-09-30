import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resepku/app/routes/app_pages.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final birthDateController = TextEditingController();
  final addressController = TextEditingController();
  var gender = "".obs;

  Future<void> register() async {
    // ✅ Validasi input
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty ||
        birthDateController.text.trim().isEmpty ||
        addressController.text.trim().isEmpty ||
        gender.value.isEmpty) {
      Get.snackbar("Gagal", "Semua field harus diisi!");
      return;
    }

    try {
      // Buat akun dengan email dan password
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          );

      final user = userCredential.user;

      if (user != null) {
        // Simpan nama ke profile Firebase Auth
        await user.updateDisplayName(nameController.text.trim());
        await user.reload();

        // Simpan data ke Firestore
        await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'name': nameController.text.trim(),
          'email': emailController.text.trim(),
          'birthDate': birthDateController.text.trim(),
          'address': addressController.text.trim(),
          'gender': gender.value,
          'createdAt': FieldValue.serverTimestamp(),
        });

        // Simpan data ke SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool("is_logged_in", true);
        await prefs.setString('uid', user.uid);
        await prefs.setString('name', nameController.text.trim());
        await prefs.setString('email', emailController.text.trim());
        await prefs.setString('birthDate', birthDateController.text.trim());
        await prefs.setString('address', addressController.text.trim());
        await prefs.setString('gender', gender.value);

        // Navigasi ke halaman utama
        Get.offAllNamed(Routes.HOME);
      }
    } on FirebaseAuthException catch (e) {
      String message = "";
      if (e.code == 'email-already-in-use') {
        message = "Email sudah terdaftar!";
      } else if (e.code == 'weak-password') {
        message = "Password terlalu lemah!";
      } else {
        message = e.message ?? "Terjadi kesalahan.";
      }
      Get.snackbar("Registrasi Gagal", message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    birthDateController.dispose();
    addressController.dispose();
    super.onClose();
  }
}
