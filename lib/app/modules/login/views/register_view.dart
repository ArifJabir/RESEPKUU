import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resepku/app/modules/login/controllers/register_controller.dart';

class RegisterView extends StatelessWidget {
  RegisterView({super.key});

  // inject controller manual
  final RegisterController controller = Get.put(RegisterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Register")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: controller.emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: controller.passwordController,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            TextField(
              controller: controller.nameController,
              decoration: const InputDecoration(labelText: "Nama"),
            ),
            TextField(
              controller: controller.birthDateController,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: "Tanggal Lahir",
                suffixIcon: Icon(Icons.calendar_today),
              ),
              onTap: () async {
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime(2000),
                  firstDate: DateTime(1900),
                  lastDate: DateTime.now(),
                );
                if (pickedDate != null) {
                  controller.birthDateController.text =
                      "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                }
              },
            ),
            TextField(
              controller: controller.addressController,
              decoration: const InputDecoration(labelText: "Alamat"),
            ),
            Obx(
              () => DropdownButtonFormField<String>(
                value:
                    controller.gender.value.isEmpty
                        ? null
                        : controller.gender.value,
                items:
                    ["Pria", "Wanita"]
                        .map(
                          (gender) => DropdownMenuItem(
                            value: gender,
                            child: Text(gender),
                          ),
                        )
                        .toList(),
                decoration: const InputDecoration(labelText: "Jenis Kelamin"),
                onChanged: (value) {
                  if (value != null) controller.gender.value = value;
                },
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: controller.register,
              child: const Text("DAFTAR"),
            ),
          ],
        ),
      ),
    );
  }
}
