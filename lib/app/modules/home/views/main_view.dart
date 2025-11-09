import 'package:app_presensi_karyawan/app/modules/home/views/history_view.dart';
import 'package:app_presensi_karyawan/app/modules/home/views/laporan_view.dart';
import 'package:app_presensi_karyawan/app/modules/home/views/profile_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/main_controller.dart';
import '../../home/views/home_view.dart';

class MainView extends StatelessWidget {
  MainView({super.key});

  // 🔹 Inisialisasi controller langsung di sini agar tidak error
  final MainController controller = Get.put(MainController());

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomeView(),
      const HistoryView(),
      const LaporanView(),
      const ProfileView(),
    ];

    return Obx(() {
      final currentIndex = controller.currentIndex.value;

      return Scaffold(
        backgroundColor: const Color(0xFFF8F9FF),
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.97, end: 1.0).animate(
                  CurvedAnimation(parent: animation, curve: Curves.easeOut),
                ),
                child: child,
              ),
            );
          },
          child: pages[currentIndex],
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, -5),
              ),
            ],
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(28),
              topRight: Radius.circular(28),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(
                    icon: Icons.home_rounded,
                    label: 'Home',
                    index: 0,
                    currentIndex: currentIndex,
                    color: const Color(0xFF4F46E5),
                  ),
                  _buildNavItem(
                    icon: Icons.history_rounded,
                    label: 'History',
                    index: 1,
                    currentIndex: currentIndex,
                    color: const Color(0xFF6366F1),
                  ),
                  _buildNavItem(
                    icon: Icons.bar_chart_rounded,
                    label: 'Laporan',
                    index: 2,
                    currentIndex: currentIndex,
                    color: const Color(0xFF8B5CF6),
                  ),
                  _buildNavItem(
                    icon: Icons.person_rounded,
                    label: 'Profile',
                    index: 3,
                    currentIndex: currentIndex,
                    color: const Color(0xFF10B981),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
    required int currentIndex,
    required Color color,
  }) {
    final isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () => controller.changeTabIndex(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 16 : 12,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: [color, color.withOpacity(0.8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.grey.shade500,
              size: isSelected ? 26 : 24,
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
