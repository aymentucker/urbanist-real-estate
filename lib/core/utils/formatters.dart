class AppFormatters {
  AppFormatters._();

  static String money(num value, {String currency = r'$'}) {
    final text = value.round().toString().replaceAllMapped(
          RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (match) => ',',
        );
    return '$currency$text';
  }
}
