import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 360;
    final isMediumScreen = screenWidth >= 360 && screenWidth < 400;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // Header with Profile Picture
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.06,
                  vertical: screenHeight * 0.04,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4F46E5), Color(0xFF6366F1)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF4F46E5).withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    SizedBox(height: screenHeight * 0.02),
                    // Profile Picture
                    Stack(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 4),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: isSmallScreen
                                ? 50
                                : (isMediumScreen ? 55 : 60),
                            backgroundColor: Colors.white,
                            child: Icon(
                              Icons.person,
                              size: isSmallScreen
                                  ? 50
                                  : (isMediumScreen ? 60 : 70),
                              color: const Color(0xFF4F46E5),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: EdgeInsets.all(isSmallScreen ? 8 : 10),
                            decoration: BoxDecoration(
                              color: const Color(0xFF10B981),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(
                                    0xFF10B981,
                                  ).withOpacity(0.5),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.camera_alt_rounded,
                              color: Colors.white,
                              size: isSmallScreen ? 16 : 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: screenHeight * 0.02),
                    // Name
                    Text(
                      'Fikk',
                      style: TextStyle(
                        fontSize: isSmallScreen
                            ? 22
                            : (isMediumScreen ? 24 : 26),
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.008),
                    // Role/Position
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.04,
                        vertical: screenHeight * 0.008,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Software Engineer',
                        style: TextStyle(
                          fontSize: isSmallScreen
                              ? 13
                              : (isMediumScreen ? 14 : 15),
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),
                  ],
                ),
              ),

              // Content Section
              Padding(
                padding: EdgeInsets.all(screenWidth * 0.05),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: screenHeight * 0.02),

                    // Personal Info Section
                    Text(
                      'Informasi Pribadi',
                      style: TextStyle(
                        fontSize: isSmallScreen
                            ? 16
                            : (isMediumScreen ? 17 : 18),
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E1E2C),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),

                    _infoCard(
                      icon: Icons.badge_rounded,
                      title: 'ID Karyawan',
                      value: 'EMP001234',
                      color: const Color(0xFF4F46E5),
                      screenWidth: screenWidth,
                      isSmallScreen: isSmallScreen,
                    ),
                    SizedBox(height: screenHeight * 0.015),

                    _infoCard(
                      icon: Icons.email_rounded,
                      title: 'Email',
                      value: 'fikk@company.com',
                      color: const Color(0xFF6366F1),
                      screenWidth: screenWidth,
                      isSmallScreen: isSmallScreen,
                    ),
                    SizedBox(height: screenHeight * 0.015),

                    _infoCard(
                      icon: Icons.phone_rounded,
                      title: 'Telepon',
                      value: '+62 812-3456-7890',
                      color: const Color(0xFF10B981),
                      screenWidth: screenWidth,
                      isSmallScreen: isSmallScreen,
                    ),
                    SizedBox(height: screenHeight * 0.015),

                    _infoCard(
                      icon: Icons.business_rounded,
                      title: 'Departemen',
                      value: 'Engineering',
                      color: const Color(0xFF8B5CF6),
                      screenWidth: screenWidth,
                      isSmallScreen: isSmallScreen,
                    ),
                    SizedBox(height: screenHeight * 0.015),

                    _infoCard(
                      icon: Icons.calendar_month_rounded,
                      title: 'Tanggal Bergabung',
                      value: '15 Januari 2023',
                      color: const Color(0xFFF59E0B),
                      screenWidth: screenWidth,
                      isSmallScreen: isSmallScreen,
                    ),

                    SizedBox(height: screenHeight * 0.04),

                    // Settings Section
                    Text(
                      'Pengaturan',
                      style: TextStyle(
                        fontSize: isSmallScreen
                            ? 16
                            : (isMediumScreen ? 17 : 18),
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E1E2C),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),

                    _menuItem(
                      icon: Icons.edit_rounded,
                      title: 'Edit Profile',
                      color: const Color(0xFF4F46E5),
                      onTap: () {
                        Get.snackbar(
                          'Edit Profile',
                          'Fitur edit profile akan segera hadir',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.white,
                          colorText: const Color(0xFF1E1E2C),
                          margin: const EdgeInsets.all(16),
                          borderRadius: 12,
                          icon: const Icon(
                            Icons.info_outline,
                            color: Color(0xFF4F46E5),
                          ),
                        );
                      },
                      screenWidth: screenWidth,
                      isSmallScreen: isSmallScreen,
                    ),
                    SizedBox(height: screenHeight * 0.015),

                    _menuItem(
                      icon: Icons.lock_rounded,
                      title: 'Ubah Password',
                      color: const Color(0xFF6366F1),
                      onTap: () {
                        Get.snackbar(
                          'Ubah Password',
                          'Fitur ubah password akan segera hadir',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.white,
                          colorText: const Color(0xFF1E1E2C),
                          margin: const EdgeInsets.all(16),
                          borderRadius: 12,
                          icon: const Icon(
                            Icons.info_outline,
                            color: Color(0xFF6366F1),
                          ),
                        );
                      },
                      screenWidth: screenWidth,
                      isSmallScreen: isSmallScreen,
                    ),
                    SizedBox(height: screenHeight * 0.015),

                    _menuItem(
                      icon: Icons.notifications_rounded,
                      title: 'Notifikasi',
                      color: const Color(0xFFF59E0B),
                      onTap: () {
                        Get.snackbar(
                          'Notifikasi',
                          'Fitur pengaturan notifikasi akan segera hadir',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.white,
                          colorText: const Color(0xFF1E1E2C),
                          margin: const EdgeInsets.all(16),
                          borderRadius: 12,
                          icon: const Icon(
                            Icons.info_outline,
                            color: Color(0xFFF59E0B),
                          ),
                        );
                      },
                      screenWidth: screenWidth,
                      isSmallScreen: isSmallScreen,
                    ),
                    SizedBox(height: screenHeight * 0.015),

                    _menuItem(
                      icon: Icons.help_rounded,
                      title: 'Bantuan & Dukungan',
                      color: const Color(0xFF10B981),
                      onTap: () {
                        Get.snackbar(
                          'Bantuan',
                          'Hubungi admin untuk bantuan lebih lanjut',
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Colors.white,
                          colorText: const Color(0xFF1E1E2C),
                          margin: const EdgeInsets.all(16),
                          borderRadius: 12,
                          icon: const Icon(
                            Icons.info_outline,
                            color: Color(0xFF10B981),
                          ),
                        );
                      },
                      screenWidth: screenWidth,
                      isSmallScreen: isSmallScreen,
                    ),

                    SizedBox(height: screenHeight * 0.04),

                    // Logout Button
                    Container(
                      width: double.infinity,
                      height: isSmallScreen ? 52 : (isMediumScreen ? 54 : 56),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFEF4444).withOpacity(0.4),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () {
                            Get.defaultDialog(
                              title: 'Logout',
                              titleStyle: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E1E2C),
                              ),
                              middleText: 'Apakah kamu yakin ingin keluar?',
                              middleTextStyle: TextStyle(
                                color: Colors.grey[700],
                              ),
                              textCancel: 'Batal',
                              textConfirm: 'Ya, Keluar',
                              cancelTextColor: const Color(0xFF6B7280),
                              confirmTextColor: Colors.white,
                              buttonColor: const Color(0xFFEF4444),
                              radius: 16,
                              onConfirm: () {
                                Get.back();
                                Get.snackbar(
                                  'Logout',
                                  'Berhasil keluar dari aplikasi',
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: Colors.white,
                                  colorText: const Color(0xFF1E1E2C),
                                  margin: const EdgeInsets.all(16),
                                  borderRadius: 12,
                                  icon: const Icon(
                                    Icons.check_circle,
                                    color: Color(0xFF10B981),
                                  ),
                                );
                              },
                            );
                          },
                          child: Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.logout_rounded,
                                  color: Colors.white,
                                  size: isSmallScreen ? 20 : 24,
                                ),
                                SizedBox(width: screenWidth * 0.03),
                                Text(
                                  'Keluar',
                                  style: TextStyle(
                                    fontSize: isSmallScreen
                                        ? 15
                                        : (isMediumScreen ? 16 : 17),
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.02),

                    // App Version
                    Center(
                      child: Text(
                        'Version 1.0.0',
                        style: TextStyle(
                          fontSize: isSmallScreen ? 12 : 13,
                          color: Colors.grey[500],
                        ),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.02),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
    required double screenWidth,
    required bool isSmallScreen,
  }) {
    return Container(
      padding: EdgeInsets.all(isSmallScreen ? 14 : 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(isSmallScreen ? 10 : 12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: isSmallScreen ? 22 : 24, color: color),
          ),
          SizedBox(width: screenWidth * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: isSmallScreen ? 12 : 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: isSmallScreen ? 14 : 15,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E1E2C),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
    required double screenWidth,
    required bool isSmallScreen,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(isSmallScreen ? 14 : 16),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(isSmallScreen ? 10 : 12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    size: isSmallScreen ? 22 : 24,
                    color: color,
                  ),
                ),
                SizedBox(width: screenWidth * 0.04),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: isSmallScreen ? 14 : 15,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1E1E2C),
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: Colors.grey[400],
                  size: isSmallScreen ? 22 : 24,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
