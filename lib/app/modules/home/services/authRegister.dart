import 'package:app_presensi_karyawan/app/modules/home/controllers/register_controller.dart';
import 'package:app_presensi_karyawan/app/modules/home/services/authLogin.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthRegister extends StatelessWidget {
  const AuthRegister({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthRegisterController());
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 360;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.06,
            vertical: screenHeight * 0.03,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: screenHeight * 0.02),

              // Judul
              Text(
                "Buat Akun Baru 🚀",
                style: TextStyle(
                  fontSize: isSmallScreen ? 26 : 30,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E1E2C),
                  letterSpacing: -0.5,
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              Text(
                "Daftar untuk memulai",
                style: TextStyle(
                  fontSize: isSmallScreen ? 14 : 16,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: screenHeight * 0.03),

              // Ilustrasi
              Container(
                height: isSmallScreen ? 140 : 170,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF4F46E5).withOpacity(0.15),
                      blurRadius: 30,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset(
                    "assets/images/regis.jpg",
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.03),

              // Nama Lengkap
              _buildInputField(
                controller: controller.nameController,
                label: "Nama Lengkap",
                hint: "Masukkan nama lengkap",
                icon: Icons.person_rounded,
                color: const Color(0xFF4F46E5),
                isSmallScreen: isSmallScreen,
                screenHeight: screenHeight,
              ),
              SizedBox(height: screenHeight * 0.02),

              // Email
              _buildInputField(
                controller: controller.emailController,
                label: "Email",
                hint: "Masukkan email aktif",
                icon: Icons.email_rounded,
                color: const Color(0xFF6366F1),
                keyboardType: TextInputType.emailAddress,
                isSmallScreen: isSmallScreen,
                screenHeight: screenHeight,
              ),
              SizedBox(height: screenHeight * 0.02),

              // Password
              Obx(
                () => _buildInputField(
                  controller: controller.passwordController,
                  label: "Password",
                  hint: "Minimal 8 karakter",
                  icon: Icons.lock_rounded,
                  color: const Color(0xFF8B5CF6),
                  obscureText: controller.isPasswordHidden.value,
                  isSmallScreen: isSmallScreen,
                  screenHeight: screenHeight,
                  suffixIcon: IconButton(
                    icon: Icon(
                      controller.isPasswordHidden.value
                          ? Icons.visibility_off_rounded
                          : Icons.visibility_rounded,
                      color: const Color(0xFF8B5CF6),
                      size: 22,
                    ),
                    onPressed: () {
                      controller.isPasswordHidden.value =
                          !controller.isPasswordHidden.value;
                    },
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),

              // Confirm Password
              Obx(
                () => _buildInputField(
                  controller: controller.confirmPasswordController,
                  label: "Konfirmasi Password",
                  hint: "Ketik ulang password",
                  icon: Icons.lock_reset_rounded,
                  color: const Color(0xFF10B981),
                  obscureText: controller.isConfirmPasswordHidden.value,
                  isSmallScreen: isSmallScreen,
                  screenHeight: screenHeight,
                  suffixIcon: IconButton(
                    icon: Icon(
                      controller.isConfirmPasswordHidden.value
                          ? Icons.visibility_off_rounded
                          : Icons.visibility_rounded,
                      color: const Color(0xFF10B981),
                      size: 22,
                    ),
                    onPressed: () {
                      controller.isConfirmPasswordHidden.value =
                          !controller.isConfirmPasswordHidden.value;
                    },
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.04),

              // Tombol Register
              Container(
                width: double.infinity,
                height: isSmallScreen ? 54 : 58,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF10B981), Color(0xFF059669)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF10B981).withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: controller.register,
                    child: Center(
                      child: Text(
                        "Daftar Sekarang",
                        style: TextStyle(
                          fontSize: isSmallScreen ? 16 : 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.025),

              // Divider
              Row(
                children: [
                  Expanded(
                    child: Divider(color: Colors.grey.shade300, thickness: 1),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      "atau",
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(color: Colors.grey.shade300, thickness: 1),
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.025),

              // Login Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Sudah punya akun? ",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: isSmallScreen ? 14 : 15,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.offAll(
                        () => const AuthLogin(),
                        transition: Transition.leftToRight,
                        duration: const Duration(milliseconds: 300),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF4F46E5), Color(0xFF6366F1)],
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "Masuk Sekarang",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: isSmallScreen ? 14 : 15,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.03),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required Color color,
    required bool isSmallScreen,
    required double screenHeight,
    bool obscureText = false,
    TextInputType? keyboardType,
    Widget? suffixIcon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isSmallScreen ? 13 : 14,
            color: const Color(0xFF1E1E2C),
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: screenHeight * 0.01),
        Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.1),
                blurRadius: 15,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
            cursorColor: color,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
              prefixIcon: Container(
                margin: const EdgeInsets.all(12),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              suffixIcon: suffixIcon,
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 18,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: Colors.grey.shade200, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: color, width: 2),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
