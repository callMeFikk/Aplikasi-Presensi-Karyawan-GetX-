import 'package:app_presensi_karyawan/app/modules/home/bindings/main_binding.dart';
import 'package:app_presensi_karyawan/app/modules/home/services/authLogin.dart';
import 'package:app_presensi_karyawan/app/modules/home/services/authRegister.dart';
import 'package:app_presensi_karyawan/app/modules/home/services/splash_screen.dart';
import 'package:app_presensi_karyawan/app/modules/home/views/history_view.dart';
import 'package:app_presensi_karyawan/app/modules/home/views/laporan_view.dart';
import 'package:app_presensi_karyawan/app/modules/home/views/main_view.dart';
import 'package:app_presensi_karyawan/app/modules/home/views/profile_view.dart';
import 'package:get/get.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH_SCREEN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(name: _Paths.MAIN, page: () => MainView(), binding: MainBinding()),
    GetPage(name: _Paths.HISTORY, page: () => const HistoryView()),
    GetPage(name: _Paths.LAPORAN, page: () => const LaporanView()),
    GetPage(name: _Paths.PROFILE, page: () => const ProfileView()),
    GetPage(name: _Paths.LOGIN, page: () => const AuthLogin()),
    GetPage(name: _Paths.REGISTER, page: () => const AuthRegister()),
    GetPage(name: _Paths.SPLASH_SCREEN, page: () => const SplashScreen()),
  ];
}
