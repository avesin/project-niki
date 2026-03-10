extension StringToInt on String? {
  int toInt() {
    return int.parse(this ?? "0");
  }
}