import 'package:get/get.dart';
import 'package:app_presensi_karyawan/app/data/check_in_history_model.dart';

class HistoryController extends GetxController {
  var historyList = <CheckInHistory>[].obs;

  void addHistory(CheckInHistory history) {
    historyList.add(history);
  }
}
