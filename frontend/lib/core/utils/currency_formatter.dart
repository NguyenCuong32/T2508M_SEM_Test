/// Formatting helpers for Vietnamese currency values.
class CurrencyFormatter {
  const CurrencyFormatter._();

  static String formatVnd(int amount) {
    final negative = amount < 0;
    final digits = amount.abs().toString();
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      final posFromEnd = digits.length - i;
      buffer.write(digits[i]);
      if (posFromEnd > 1 && posFromEnd % 3 == 1) {
        buffer.write('.');
      }
    }
    return '${negative ? '-' : ''}${buffer.toString()} đ';
  }
}
