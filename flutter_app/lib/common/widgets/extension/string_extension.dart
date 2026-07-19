import 'package:intl/intl.dart';

extension ReadableString on String {
  String toReadableText() {
    if (isEmpty) return this;

    return split('_')
        .map(
          (word) =>
              word.isEmpty ? '' : word[0].toUpperCase() + word.substring(1),
        )
        .join(' ');
  }
}

extension DoubleParsing on String {
  double? toDoubleSafe() {
    return double.tryParse(replaceAll(',', ''));
  }

  String toPriceText({int decimalDigits = 2}) {
    final amount = double.tryParse(replaceAll(',', '').trim());
    if (amount == null) return this;

    return NumberFormat.currency(
      locale: 'en_US',
      symbol: '',
      decimalDigits: decimalDigits,
    ).format(amount).trim();
  }
}

extension PriceFormatting on num {
  String toPriceText({int decimalDigits = 2}) {
    return NumberFormat.currency(
      locale: 'en_US',
      symbol: '',
      decimalDigits: decimalDigits,
    ).format(this).trim();
  }
}
