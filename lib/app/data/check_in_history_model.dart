class CheckInHistory {
  final String date;
  final String time;
  final String location;
  final String? imagePath;

  CheckInHistory({
    required this.date,
    required this.time,
    required this.location,
    this.imagePath,
  });
}
