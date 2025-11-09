import 'dart:io';
import 'package:app_presensi_karyawan/app/data/check_in_history_model.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'history_controller.dart';
import 'package:intl/date_symbol_data_local.dart';

class CheckInController extends GetxController {
  final ImagePicker _picker = ImagePicker();
  var imageFile = Rx<File?>(null);
  var currentDate = ''.obs;
  var currentTime = ''.obs;
  var location = ''.obs;
  var scope = 'In Scope'.obs;

  final historyController = Get.put(HistoryController());

  @override
  void onInit() {
    super.onInit();
    initializeDateFormatting('id_ID', null);
    _setDateTime();
    _setLocation();
  }

  void _setDateTime() {
    final now = DateTime.now();
    currentDate.value = DateFormat('EEEE, dd/MM/yyyy', 'id_ID').format(now);
    currentTime.value = DateFormat('HH:mm:ss').format(now);
  }

  void _setLocation() {
    location.value =
        'Kantor Quantum Leap, Jl. Rungkut Asri Timur X No.A-11, Rungkut Kidul, Kota SBY, Jawa Timur 60293';
  }

  Future<void> takePhoto() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
    if (photo != null) {
      imageFile.value = File(photo.path);
    }
  }

  void checkIn() {
    final newHistory = CheckInHistory(
      date: currentDate.value,
      time: currentTime.value,
      location: location.value,
      imagePath: imageFile.value?.path,
    );

    historyController.addHistory(newHistory);

    Get.snackbar(
      'Check In Berhasil',
      'Waktu: ${currentTime.value}',
      snackPosition: SnackPosition.BOTTOM,
    );

    Get.back();
  }
}
