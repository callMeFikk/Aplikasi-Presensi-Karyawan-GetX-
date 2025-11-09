import 'package:app_presensi_karyawan/app/modules/home/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi SharedPreferences (atau service penyimpanan lokal)
  await StorageService.init();

  // Tentukan initial route berdasarkan kondisi
  String initialRoute;

  if (StorageService.isFirstTime()) {
    // Pertama kali buka aplikasi -> Splash Screen
    initialRoute = Routes.SPLASH_SCREEN;
  } else if (StorageService.isLoggedIn()) {
    // Sudah login -> ke MainView agar tab muncul
    initialRoute = Routes.MAIN;
  } else {
    // Sudah pernah buka tapi belum login -> ke Login Page
    initialRoute = Routes.LOGIN;
  }

  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "App Presensi Karyawan",
      initialRoute: initialRoute,
      getPages: AppPages.routes,
    ),
  );
}
