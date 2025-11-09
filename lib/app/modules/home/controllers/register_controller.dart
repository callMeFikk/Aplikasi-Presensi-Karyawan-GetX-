import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AuthRegisterController extends GetxController {
  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  void register() {
    // TODO: Tambahkan validasi & logic register di sini
    Get.offAllNamed('/home');
  }
}
