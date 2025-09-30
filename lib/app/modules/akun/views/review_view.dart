import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReviewView extends StatefulWidget {
  const ReviewView({Key? key}) : super(key: key);

  @override
  State<ReviewView> createState() => _ReviewViewState();
}

class _ReviewViewState extends State<ReviewView> {
  final _reviewController = TextEditingController();
  int _rating = 0;
  bool _submitting = false;

  void _submitReview() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      Get.snackbar("Error", "Anda belum login.");
      return;
    }

    if (_reviewController.text.trim().isEmpty || _rating == 0) {
      Get.snackbar("Invalid", "Isi review dan beri rating dulu ya.");
      return;
    }

    setState(() {
      _submitting = true;
    });

    try {
      await FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .update({
            "review": _reviewController.text.trim(),
            "rating": _rating,
            "reviewedAt": FieldValue.serverTimestamp(),
          });

      Get.snackbar("Berhasil", "Terima kasih atas review Anda!");
      Get.back(); // Kembali ke halaman sebelumnya
    } catch (e) {
      Get.snackbar("Gagal", "Review gagal dikirim: $e");
    } finally {
      setState(() {
        _submitting = false;
      });
    }
  }

  Widget _buildStarRating() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        int starIndex = index + 1;
        return IconButton(
          icon: Icon(
            starIndex <= _rating ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: 32,
          ),
          onPressed: () {
            setState(() {
              _rating = starIndex;
            });
          },
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Berikan Review")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              "Bagaimana pengalaman Anda menggunakan aplikasi ini?",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            _buildStarRating(),
            const SizedBox(height: 16),
            TextField(
              controller: _reviewController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Tulis review di sini...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 24),
            _submitting
                ? const CircularProgressIndicator()
                : ElevatedButton.icon(
                  onPressed: _submitReview,
                  icon: const Icon(Icons.send),
                  label: const Text("Kirim Review"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 12,
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
