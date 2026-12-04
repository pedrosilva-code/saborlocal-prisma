

String? detectarBandeira(String? numero) {
  final n = (numero ?? '').replaceAll(RegExp(r'\D'), '');
  if (n.isEmpty) return '';
  if (RegExp(
          r'^(4011|4312|4389|4514|4576|5041|5066|5067|509|6277|6362|6363|650|6516|6550)')
      .hasMatch(n)) return 'Elo';
  if (RegExp(r'^606282|^3841').hasMatch(n)) return 'Hipercard';
  if (RegExp(r'^4').hasMatch(n)) return 'Visa';
  if (RegExp(r'^(5[1-5]|2[2-7])').hasMatch(n)) return 'Mastercard';
  if (RegExp(r'^3[47]').hasMatch(n)) return 'Amex';
  return '';
}
