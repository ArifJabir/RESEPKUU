import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resepku/app/modules/akun/controllers/akun_controller.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final AkunController controller = Get.find();

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController birthDateController;
  late TextEditingController addressController;

  String selectedGender = "";

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: controller.name.value);
    emailController = TextEditingController(text: controller.email.value);
    birthDateController = TextEditingController(
      text: controller.birthDate.value,
    );
    addressController = TextEditingController(text: controller.address.value);
    selectedGender = controller.gender.value;
  }

  void showPasswordConfirmationSheet(
    BuildContext context,
    String newName,
    String newEmail,
    String newBirthDate,
    String newAddress,
    String newGender,
  ) {
    final passwordController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Konfirmasi Password',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Masukkan password akun Anda',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      final password = passwordController.text.trim();
                      if (password.isEmpty) {
                        Get.snackbar("Gagal", "Password harus diisi.");
                        return;
                      }

                      controller.saveData(
                        newName,
                        newEmail,
                        newBirthDate,
                        newAddress,
                        newGender,
                        password,
                      );
                      Get.back(); // Tutup bottom sheet
                      Get.back(); // Kembali ke halaman sebelumnya
                    },
                    child: const Text("Konfirmasi & Simpan"),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profil'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundImage: AssetImage('assets/avatar.png'),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Nama',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: birthDateController,
              readOnly: true,
              onTap: () async {
                DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                );
                if (picked != null) {
                  setState(() {
                    birthDateController.text =
                        "${picked.day}-${picked.month}-${picked.year}";
                  });
                }
              },
              decoration: const InputDecoration(
                labelText: 'Tanggal Lahir',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: addressController,
              decoration: const InputDecoration(
                labelText: 'Alamat',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedGender.isEmpty ? null : selectedGender,
              items: const [
                DropdownMenuItem(value: "Pria", child: Text("Pria")),
                DropdownMenuItem(value: "Wanita", child: Text("Wanita")),
              ],
              onChanged: (val) {
                setState(() {
                  selectedGender = val ?? "";
                });
              },
              decoration: const InputDecoration(
                labelText: "Jenis Kelamin",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final name = nameController.text.trim();
                  final email = emailController.text.trim();
                  final birthDate = birthDateController.text.trim();
                  final address = addressController.text.trim();

                  if (name.isEmpty ||
                      email.isEmpty ||
                      birthDate.isEmpty ||
                      address.isEmpty ||
                      selectedGender.isEmpty) {
                    Get.snackbar('Gagal', 'Semua field harus diisi');
                    return;
                  }

                  showPasswordConfirmationSheet(
                    context,
                    name,
                    email,
                    birthDate,
                    address,
                    selectedGender,
                  );
                },
                child: const Text('Simpan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
