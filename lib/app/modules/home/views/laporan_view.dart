import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LaporanView extends StatelessWidget {
  const LaporanView({super.key});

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
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.05,
              vertical: screenHeight * 0.02,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Text(
                  'Laporan',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 24 : (isMediumScreen ? 26 : 28),
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E1E2C),
                    letterSpacing: -0.5,
                  ),
                ),
                SizedBox(height: screenHeight * 0.008),
                Text(
                  'Ringkasan presensi kamu',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 13 : (isMediumScreen ? 14 : 15),
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: screenHeight * 0.04),

                // Summary Cards
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cardHeight = isSmallScreen
                        ? 110.0
                        : (isMediumScreen ? 120.0 : 130.0);
                    return Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _summaryCard(
                                icon: Icons.check_circle_rounded,
                                title: 'Hadir',
                                value: '24',
                                color: const Color(0xFF10B981),
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF10B981),
                                    Color(0xFF059669),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                height: cardHeight,
                                isSmallScreen: isSmallScreen,
                              ),
                            ),
                            SizedBox(width: screenWidth * 0.03),
                            Expanded(
                              child: _summaryCard(
                                icon: Icons.schedule_rounded,
                                title: 'Terlambat',
                                value: '3',
                                color: const Color(0xFFF59E0B),
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFFF59E0B),
                                    Color(0xFFD97706),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                height: cardHeight,
                                isSmallScreen: isSmallScreen,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: screenWidth * 0.03),
                        Row(
                          children: [
                            Expanded(
                              child: _summaryCard(
                                icon: Icons.cancel_rounded,
                                title: 'Tidak Hadir',
                                value: '1',
                                color: const Color(0xFFEF4444),
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFFEF4444),
                                    Color(0xFFDC2626),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                height: cardHeight,
                                isSmallScreen: isSmallScreen,
                              ),
                            ),
                            SizedBox(width: screenWidth * 0.03),
                            Expanded(
                              child: _summaryCard(
                                icon: Icons.event_available_rounded,
                                title: 'Total Hari',
                                value: '28',
                                color: const Color(0xFF4F46E5),
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF4F46E5),
                                    Color(0xFF6366F1),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                height: cardHeight,
                                isSmallScreen: isSmallScreen,
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),

                SizedBox(height: screenHeight * 0.04),

                // Period Filter
                Text(
                  'Periode',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 14 : (isMediumScreen ? 15 : 16),
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E1E2C),
                  ),
                ),
                SizedBox(height: screenHeight * 0.015),
                Container(
                  padding: EdgeInsets.all(screenWidth * 0.01),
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
                      Expanded(
                        child: _periodButton('Hari Ini', true, isSmallScreen),
                      ),
                      Expanded(
                        child: _periodButton(
                          'Minggu Ini',
                          false,
                          isSmallScreen,
                        ),
                      ),
                      Expanded(
                        child: _periodButton('Bulan Ini', false, isSmallScreen),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: screenHeight * 0.04),

                // Recent Activity
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Aktivitas Terkini',
                      style: TextStyle(
                        fontSize: isSmallScreen
                            ? 14
                            : (isMediumScreen ? 15 : 16),
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E1E2C),
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.03,
                          vertical: screenHeight * 0.01,
                        ),
                      ),
                      child: Text(
                        'Lihat Semua',
                        style: TextStyle(
                          color: const Color(0xFF4F46E5),
                          fontWeight: FontWeight.w600,
                          fontSize: isSmallScreen
                              ? 12
                              : (isMediumScreen ? 13 : 14),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.015),

                // Activity List
                _activityItem(
                  date: '08 Nov 2025',
                  checkIn: '08:00',
                  checkOut: '17:00',
                  status: 'Tepat Waktu',
                  statusColor: const Color(0xFF10B981),
                  isSmallScreen: isSmallScreen,
                  screenWidth: screenWidth,
                ),
                SizedBox(height: screenHeight * 0.015),
                _activityItem(
                  date: '07 Nov 2025',
                  checkIn: '08:15',
                  checkOut: '17:05',
                  status: 'Terlambat',
                  statusColor: const Color(0xFFF59E0B),
                  isSmallScreen: isSmallScreen,
                  screenWidth: screenWidth,
                ),
                SizedBox(height: screenHeight * 0.015),
                _activityItem(
                  date: '06 Nov 2025',
                  checkIn: '08:00',
                  checkOut: '17:00',
                  status: 'Tepat Waktu',
                  statusColor: const Color(0xFF10B981),
                  isSmallScreen: isSmallScreen,
                  screenWidth: screenWidth,
                ),

                SizedBox(height: screenHeight * 0.04),

                // Export Button
                Container(
                  width: double.infinity,
                  height: isSmallScreen ? 50 : (isMediumScreen ? 54 : 56),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF4F46E5), Color(0xFF6366F1)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF4F46E5).withOpacity(0.4),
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
                        Get.snackbar(
                          'Export Laporan',
                          'Laporan berhasil diexport ke PDF',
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
                      child: Center(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.download_rounded,
                              color: Colors.white,
                              size: isSmallScreen ? 20 : 24,
                            ),
                            SizedBox(width: screenWidth * 0.03),
                            Text(
                              'Export Laporan PDF',
                              style: TextStyle(
                                fontSize: isSmallScreen
                                    ? 14
                                    : (isMediumScreen ? 15 : 16),
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: screenHeight * 0.02),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _summaryCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
    required Gradient gradient,
    required double height,
    required bool isSmallScreen,
  }) {
    return Container(
      height: height + 10,
      padding: EdgeInsets.all(isSmallScreen ? 10 : 14),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(isSmallScreen ? 16 : 20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            padding: EdgeInsets.all(isSmallScreen ? 6 : 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.25),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: isSmallScreen ? 20 : 24,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: isSmallScreen ? 22 : 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.1,
                ),
              ),
              Text(
                title,
                style: TextStyle(
                  fontSize: isSmallScreen ? 12 : 13,
                  color: Colors.white.withOpacity(0.9),
                  fontWeight: FontWeight.w600,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _periodButton(String text, bool isActive, bool isSmallScreen) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: isSmallScreen ? 10 : 12),
      decoration: BoxDecoration(
        gradient: isActive
            ? const LinearGradient(
                colors: [Color(0xFF4F46E5), Color(0xFF6366F1)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: isSmallScreen ? 11 : 13,
          fontWeight: FontWeight.w600,
          color: isActive ? Colors.white : Colors.grey[600],
        ),
      ),
    );
  }

  Widget _activityItem({
    required String date,
    required String checkIn,
    required String checkOut,
    required String status,
    required Color statusColor,
    required bool isSmallScreen,
    required double screenWidth,
  }) {
    return Container(
      padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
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
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(isSmallScreen ? 6 : 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF4F46E5).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.calendar_today_rounded,
                        size: isSmallScreen ? 16 : 18,
                        color: const Color(0xFF4F46E5),
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.03),
                    Flexible(
                      child: Text(
                        date,
                        style: TextStyle(
                          fontSize: isSmallScreen ? 13 : 15,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1E1E2C),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isSmallScreen ? 8 : 12,
                  vertical: isSmallScreen ? 4 : 6,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: isSmallScreen ? 10 : 12,
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isSmallScreen ? 10 : 12),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(isSmallScreen ? 5 : 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.login_rounded,
                        size: isSmallScreen ? 14 : 16,
                        color: const Color(0xFF10B981),
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.02),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Check In',
                            style: TextStyle(
                              fontSize: isSmallScreen ? 10 : 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            checkIn,
                            style: TextStyle(
                              fontSize: isSmallScreen ? 12 : 14,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF1E1E2C),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(isSmallScreen ? 5 : 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEF4444).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.logout_rounded,
                        size: isSmallScreen ? 14 : 16,
                        color: const Color(0xFFEF4444),
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.02),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Check Out',
                            style: TextStyle(
                              fontSize: isSmallScreen ? 10 : 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            checkOut,
                            style: TextStyle(
                              fontSize: isSmallScreen ? 12 : 14,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF1E1E2C),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
