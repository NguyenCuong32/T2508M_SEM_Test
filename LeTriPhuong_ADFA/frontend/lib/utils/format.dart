/// Formats a whole amount of Vietnamese dong, e.g. `1.200.000 ₫`.
String formatVnd(int amount) {
  final grouped = amount.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+$)'),
    (_) => '.',
  );
  return '$grouped ₫';
}
