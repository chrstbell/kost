import 'package:flutter/services.dart';

/// dd/MM/yyyy (maksimal 8 digit).
class FormatTanggal extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue lama,
    TextEditingValue baru,
  ) {
    final angka = baru.text.replaceAll(RegExp(r'\D'), '');
    final buf = StringBuffer();
    for (var i = 0; i < angka.length && i < 8; i++) {
      buf.write(angka[i]);
      if (i == 1 || i == 3) buf.write('/');
    }
    final teks = buf.toString();
    return TextEditingValue(
      text: teks,
      selection: TextSelection.collapsed(offset: teks.length),
    );
  }
}

/// Angka dari teks berformat ("2.000.000" -> 2000000).
int angkaDari(String teks) =>
    int.tryParse(teks.replaceAll(RegExp(r'\D'), '')) ?? 0;

/// Pemisah ribuan gaya Indonesia (950000 -> "950.000").
String ribuan(int n) {
  final s = n.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return buf.toString();
}

const List<String> _hari = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
const List<String> _bulan = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'Mei',
  'Jun',
  'Jul',
  'Agu',
  'Sep',
  'Okt',
  'Nov',
  'Des',
];

String _dua(int n) => n.toString().padLeft(2, '0');

/// "dd/MM/yyyy" hari ini.
String tglHariIni() {
  final d = DateTime.now();
  return "${_dua(d.day)}/${_dua(d.month)}/${d.year}";
}

/// "MM/yyyy" bulan ini.
String periodeHariIni() {
  final d = DateTime.now();
  return "${_dua(d.month)}/${d.year}";
}

/// "Sen, 5 Okt" hari ini.
String hariTanggal() {
  final d = DateTime.now();
  return "${_hari[d.weekday - 1]}, ${d.day} ${_bulan[d.month - 1]}";
}

/// MM/yyyy (maksimal 6 digit).
class FormatPeriode extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue lama,
    TextEditingValue baru,
  ) {
    final angka = baru.text.replaceAll(RegExp(r'\D'), '');
    final buf = StringBuffer();
    for (var i = 0; i < angka.length && i < 6; i++) {
      buf.write(angka[i]);
      if (i == 1) buf.write('/');
    }
    final teks = buf.toString();
    return TextEditingValue(
      text: teks,
      selection: TextSelection.collapsed(offset: teks.length),
    );
  }
}
