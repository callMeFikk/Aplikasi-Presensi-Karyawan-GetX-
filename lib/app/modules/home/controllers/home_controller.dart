import 'package:get/get.dart';
import '../views/check_in.dart';
import '../views/check_out.dart';

class HomeController extends GetxController {
  var isCheckedIn = false.obs;

  void goToCheckInPage() {
    Get.to(() => const CheckIn())?.then((result) {
      if (result == true) {
        isCheckedIn.value = true;
      }
    });
  }

  void goToCheckOutPage() {
    Get.to(() => const CheckOut())?.then((result) {
      if (result == true) {
        isCheckedIn.value = false;
      }
    });
  }

  void checkOut() {
    if (isCheckedIn.value) {
      isCheckedIn.value = false;
      Get.snackbar(
        'Check Out',
        'Kamu berhasil melakukan Check Out!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      Get.snackbar(
        'Gagal',
        'Kamu belum Check In hari ini.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
