import 'package:flutter/services.dart';

const MethodChannel _kanal = MethodChannel('kost/link');

/// Buka URL di aplikasi luar (WhatsApp dll). Fallback: salin ke clipboard.
Future<void> bukaUrl(String url) async {
  try {
    await _kanal.invokeMethod('buka', url);
  } catch (_) {
    await Clipboard.setData(ClipboardData(text: url));
  }
}

/// Tautan WhatsApp untuk nomor tertentu.
String waLink(String noHp, {String pesan = ''}) {
  final digit = noHp.replaceAll(RegExp(r'\D'), '');
  final teks = pesan.isEmpty ? '' : '?text=${Uri.encodeComponent(pesan)}';
  return 'https://wa.me/$digit$teks';
}
