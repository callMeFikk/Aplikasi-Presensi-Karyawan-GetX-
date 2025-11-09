import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

class CheckOutController extends GetxController {
  var imageFile = Rx<File?>(null);
  var currentDate = ''.obs;
  var currentTime = ''.obs;

  @override
  void onInit() {
    super.onInit();
    updateDateTime();
  }

  void updateDateTime() {
    final now = DateTime.now();
    currentDate.value = DateFormat('EEEE, dd/MM/yyyy', 'id_ID').format(now);
    currentTime.value = DateFormat('HH : mm : ss').format(now);
  }

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.camera);
    if (picked != null) {
      imageFile.value = File(picked.path);
    }
  }

  void checkOut() {
    Get.defaultDialog(
      title: "",
      titlePadding: EdgeInsets.zero,
      contentPadding: const EdgeInsets.all(16),
      content: Column(
        children: [
          const Icon(
            Icons.warning_amber_rounded,
            color: Colors.orange,
            size: 60,
          ),
          const SizedBox(height: 10),
          const Text(
            "Anda sedang berada di luar kantor.",
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            "Apakah masih ingin melanjutkan?",
            textAlign: TextAlign.center,
          ),
        ],
      ),
      actions: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey[300],
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () => Get.back(),
          child: const Text("Batal"),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {
            Get.back();
            Get.snackbar(
              "Berhasil",
              "Check Out berhasil disimpan!",
              snackPosition: SnackPosition.BOTTOM,
            );
          },
          child: const Text("Lanjutkan"),
        ),
      ],
    );
  }
}
