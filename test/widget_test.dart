import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kost_app/helpers/api_client.dart';
import 'package:kost_app/ui/beranda.dart';
import 'package:kost_app/widget/shell.dart';

Map<String, List<Map<String, dynamic>>> dataAwal() => {
  'kamar': [
    {
      'id': '1',
      'nomor': 'A1',
      'jenis': 'Single',
      'harga': '850000',
      'status': 'terisi',
    },
    {
      'id': '2',
      'nomor': 'A2',
      'jenis': 'Double',
      'harga': '1200000',
      'status': 'kosong',
    },
    {
      'id': '3',
      'nomor': 'B1',
      'jenis': 'AC',
      'harga': '950000',
      'status': 'kosong',
    },
  ],
  'kost': [
    {
      'id': '1',
      'tipe': 'penghuni',
      'nama': 'Budi Santoso',
      'no_hp': '081234567890',
      'kamar': 'A1',
      'tgl_masuk': '2026-10-01',
    },
    {
      'id': '2',
      'tipe': 'penghuni',
      'nama': 'Siti Aminah',
      'no_hp': '081298765432',
      'kamar': 'B1',
      'tgl_masuk': '2026-09-15',
    },
    {
      'id': '3',
      'tipe': 'penghuni',
      'nama': 'Andi Wijaya',
      'no_hp': '08111222333',
      'kamar': 'A1',
      'tgl_masuk': '2026-08-01',
    },
    {
      'id': '4',
      'tipe': 'pembayaran',
      'nama_penghuni': 'Budi Santoso',
      'periode': 'Oktober 2026',
      'jumlah': '850000',
      'status': 'lunas',
    },
    {
      'id': '5',
      'tipe': 'pembayaran',
      'nama_penghuni': 'Siti Aminah',
      'periode': 'Oktober 2026',
      'jumlah': '950000',
      'status': 'belum',
    },
    {
      'id': '6',
      'tipe': 'pembayaran',
      'nama_penghuni': 'Andi Wijaya',
      'periode': 'Agustus 2026',
      'jumlah': '850000',
      'status': 'lunas',
    },
  ],
};

class ApiPalsu implements HttpClientAdapter {
  ApiPalsu(this.db);

  final Map<String, List<Map<String, dynamic>>> db;
  int _urut = 10;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final String rel = options.path.split('?').first;
    final List<String> bagian = rel
        .split('/')
        .where((bagian) => bagian.isNotEmpty)
        .toList();
    final String resource = bagian.isNotEmpty ? bagian.first : '';
    final String? idQuery = options.uri.queryParameters['id'];
    final String? id = bagian.length > 1
        ? bagian[1]
        : idQuery?.replaceFirst('eq.', '');

    final bool pakaiTipe = resource == 'penghuni' || resource == 'pembayaran';
    final List<Map<String, dynamic>> induk = pakaiTipe
        ? (db['kost'] ?? <Map<String, dynamic>>[])
        : (db[resource] ?? <Map<String, dynamic>>[]);
    final List<Map<String, dynamic>> baris = pakaiTipe
        ? induk.where((row) => row['tipe'] == resource).toList()
        : induk;

    Map<String, dynamic> isi = {};
    if (requestStream != null) {
      final List<int> bytes = await requestStream.fold<List<int>>(
        <int>[],
        (prev, chunk) => prev..addAll(chunk),
      );
      isi = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
    }

    Object hasil;
    switch (options.method) {
      case 'POST':
        final barisBaru = <String, dynamic>{
          ...isi,
          if (pakaiTipe) 'tipe': resource,
          'id': '${_urut++}',
        };
        induk.add(barisBaru);
        hasil = barisBaru;
        break;
      case 'PUT':
      case 'PATCH':
        final barisUbah = baris.firstWhere((row) => row['id'] == id);
        barisUbah.addAll(isi);
        hasil = barisUbah;
        break;
      case 'DELETE':
        final barisHapus = baris.firstWhere((row) => row['id'] == id);
        induk.removeWhere((row) => identical(row, barisHapus));
        hasil = barisHapus;
        break;
      default:
        hasil = id == null ? baris : baris.firstWhere((row) => row['id'] == id);
    }

    return ResponseBody.fromString(
      jsonEncode(hasil),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

late Map<String, List<Map<String, dynamic>>> db;

const ikonDock = <String, IconData>{
  'Kamar': Icons.king_bed_rounded,
  'Penghuni': Icons.people_rounded,
  'Pembayaran': Icons.receipt_long_rounded,
  'Keluar': Icons.logout_rounded,
};

Finder tombolDock(String menu) => find.descendant(
  of: find.byType(DockBawah),
  matching: find.byIcon(ikonDock[menu]!),
);

Future<void> bukaSidebar(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: Beranda()));
  await tester.pumpAndSettle();

  expect(find.text('Selamat Datang'), findsOneWidget);

  await tester.tap(find.byTooltip('Open navigation menu'));
  await tester.pumpAndSettle();
}

Future<void> bukaMenu(WidgetTester tester, String menu) async {
  await bukaSidebar(tester);

  await tester.tap(tombolDock(menu));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    db = dataAwal();
    dio.httpClientAdapter = ApiPalsu(db);
  });

  testWidgets('Beranda tampil dan sidebar punya semua menu', (
    WidgetTester tester,
  ) async {
    await bukaSidebar(tester);

    expect(find.text('Admin'), findsOneWidget);
    expect(find.text('admin@admin.com'), findsOneWidget);
    expect(find.text('Beranda'), findsWidgets);
    expect(
      find.descendant(
        of: find.byType(DockBawah),
        matching: find.byIcon(Icons.home_rounded),
      ),
      findsOneWidget,
    );
    for (final menu in ikonDock.keys) {
      expect(tombolDock(menu), findsOneWidget);
    }
  });

  testWidgets('Beranda menampilkan ringkasan dari API', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: Beranda()));
    await tester.pumpAndSettle();

    expect(find.text('Kamar Kosong'), findsOneWidget);
    expect(find.text('Penghuni Aktif'), findsOneWidget);
    expect(find.text('Pembayaran Belum Lunas'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('Menu Kamar membuka daftar kamar lengkap dengan badge', (
    WidgetTester tester,
  ) async {
    await bukaMenu(tester, 'Kamar');

    expect(find.text('Data Kamar'), findsOneWidget);
    expect(find.text('A1'), findsOneWidget);
    expect(find.text('A2'), findsOneWidget);
    expect(find.text('B1'), findsOneWidget);
    expect(find.text('terisi'), findsOneWidget);
    expect(find.text('kosong'), findsNWidgets(2));
  });

  testWidgets('Klik kamar membuka halaman detail', (WidgetTester tester) async {
    await bukaMenu(tester, 'Kamar');

    await tester.tap(find.text('A1'));
    await tester.pumpAndSettle();

    expect(find.text('Detail Kamar'), findsOneWidget);
    expect(find.text('Nomor : A1'), findsOneWidget);
    expect(find.text('Jenis : Single'), findsOneWidget);
    expect(find.text('Status : terisi'), findsOneWidget);
    expect(find.text('Ubah'), findsOneWidget);
    expect(find.text('Hapus'), findsOneWidget);
  });

  testWidgets('Isi form lalu Simpan menampilkan Detail Kamar', (
    WidgetTester tester,
  ) async {
    await bukaMenu(tester, 'Kamar');

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.text('Tambah Kamar'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'C1');
    await tester.enterText(find.byType(TextField).at(1), 'Suite');
    await tester.enterText(find.byType(TextField).at(2), '1500000');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Detail Kamar'), findsOneWidget);
    expect(find.text('Nomor : C1'), findsOneWidget);
    expect(db['kamar']!.last['nomor'], 'C1');
    expect(db['kamar']!.last['status'], 'Kosong');
  });

  testWidgets('Ubah: detail -> form terisi awal -> simpan -> detail terbaru', (
    WidgetTester tester,
  ) async {
    await bukaMenu(tester, 'Kamar');

    await tester.tap(find.text('A1'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ubah'));
    await tester.pumpAndSettle();
    expect(find.text('Ubah Kamar'), findsOneWidget);
    expect(
      tester.widget<TextField>(find.byType(TextField).at(0)).controller!.text,
      'A1',
    );

    await tester.enterText(find.byType(TextField).at(0), 'A9');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Detail Kamar'), findsOneWidget);
    expect(find.text('Nomor : A9'), findsOneWidget);
    expect(db['kamar']!.first['nomor'], 'A9');
  });

  testWidgets('Hapus: tombol Tidak membatalkan konfirmasi', (
    WidgetTester tester,
  ) async {
    await bukaMenu(tester, 'Kamar');

    await tester.tap(find.text('A1'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Hapus'));
    await tester.pumpAndSettle();
    expect(find.text('Yakin ingin menghapus data ini?'), findsOneWidget);

    await tester.tap(find.text('Tidak'));
    await tester.pumpAndSettle();
    expect(find.text('Yakin ingin menghapus data ini?'), findsNothing);
    expect(find.text('Nomor : A1'), findsOneWidget);
    expect(db['kamar']!.length, 3);
  });

  testWidgets('Hapus: tombol Ya kembali ke daftar kamar', (
    WidgetTester tester,
  ) async {
    await bukaMenu(tester, 'Kamar');

    await tester.tap(find.text('A1'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Hapus'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ya'));
    await tester.pumpAndSettle();

    expect(find.text('Data Kamar'), findsOneWidget);
    expect(find.text('Detail Kamar'), findsNothing);
    expect(db['kamar']!.length, 2);
  });

  testWidgets('Menu Penghuni membuka daftar dan pencarian menyaring nama', (
    WidgetTester tester,
  ) async {
    await bukaMenu(tester, 'Penghuni');

    expect(find.text('Data Penghuni'), findsOneWidget);
    expect(find.text('Budi Santoso'), findsOneWidget);
    expect(find.text('Siti Aminah'), findsOneWidget);
    expect(find.text('Andi Wijaya'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Budi');
    await tester.pumpAndSettle();

    expect(find.text('Budi Santoso'), findsOneWidget);
    expect(find.text('Siti Aminah'), findsNothing);
    expect(find.text('Andi Wijaya'), findsNothing);
  });

  testWidgets('Isi form lalu Simpan menampilkan Detail Penghuni', (
    WidgetTester tester,
  ) async {
    await bukaMenu(tester, 'Penghuni');

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.text('Tambah Penghuni'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(3));

    await tester.enterText(find.byType(TextField).at(0), 'Rina Marlina');
    await tester.enterText(find.byType(TextField).at(1), '081345678901');
    await tester.enterText(find.byType(TextField).at(2), '05102026');
    await tester.pump();

    await tester.tap(
      find.byType(DropdownButtonFormField<String>),
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('A2'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Detail Penghuni'), findsOneWidget);
    expect(find.text('Nama : Rina Marlina'), findsOneWidget);
    expect(db['kost']!.last['tipe'], 'penghuni');
    expect(db['kost']!.last['kamar'], 'A2');
    expect(db['kost']!.last['tgl_masuk'], '05/10/2026');
  });

  testWidgets('Menu Pembayaran menampilkan laporan di bawah list', (
    WidgetTester tester,
  ) async {
    await bukaMenu(tester, 'Pembayaran');

    expect(find.text('Data Pembayaran'), findsOneWidget);
    expect(find.text('Budi Santoso'), findsOneWidget);
    expect(find.text('Siti Aminah'), findsOneWidget);
    expect(find.text('Laporan Pembayaran'), findsOneWidget);
    expect(
      find.text('Total Pembayaran Belum Lunas : Rp 950000'),
      findsOneWidget,
    );
    expect(find.text('Belum Lunas : 1 record'), findsOneWidget);
  });

  testWidgets('Menu Keluar minta konfirmasi lalu membuka halaman Login', (
    WidgetTester tester,
  ) async {
    await bukaSidebar(tester);

    await tester.tap(tombolDock('Keluar'));
    await tester.pumpAndSettle();

    expect(find.text('Apakah anda yakin untuk keluar?'), findsOneWidget);

    await tester.tap(find.text('Tidak'));
    await tester.pumpAndSettle();

    expect(find.text('Apakah anda yakin untuk keluar?'), findsNothing);
    expect(tombolDock('Keluar'), findsOneWidget);

    await tester.tap(tombolDock('Keluar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ya'));
    await tester.pumpAndSettle();

    expect(find.text('Login Admin'), findsOneWidget);
    expect(find.text('Username'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
