import 'package:flutter/material.dart';

import '../helpers/format.dart';
import '../model/pembayaran.dart';
import '../theme.dart';
import 'pembayaran_item.dart';
import '../service/pembayaran_service.dart';
import '../service/penghuni_service.dart';

class _HasilBayar {
  _HasilBayar(this.bayar, this.kamar);
  final List<Pembayaran> bayar;
  final Map<String, String> kamar;
}

class PembayaranPage extends StatefulWidget {
  const PembayaranPage({super.key});

  @override
  State<PembayaranPage> createState() => _PembayaranPageState();
}

class _PembayaranPageState extends State<PembayaranPage> {
  final _cariCtrl = TextEditingController();
  String _cari = "";
  String _filter = "semua";
  late Future<_HasilBayar> _data = _muat();

  Future<_HasilBayar> _muat() async {
    final bayar = await PembayaranService().listData();
    final kamar = <String, String>{};
    for (final p in await PenghuniService().listData()) {
      kamar.putIfAbsent(p.nama, () => p.kamar);
    }
    return _HasilBayar(bayar, kamar);
  }

  void _muatUlang() {
    setState(() => _data = _muat());
  }

  @override
  void dispose() {
    _cariCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_HasilBayar>(
      future: _data,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const ErrorState(pesan: "Gagal memuat data pembayaran");
        }
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        final hasil = snapshot.data!;
        final semua = hasil.bayar;
        if (semua.isEmpty) {
          return const EmptyState(
            icon: Icons.receipt_long_rounded,
            judul: "Belum ada pembayaran",
            sub: "Ketuk tombol + untuk mencatat pembayaran kos",
          );
        }
        final cari = _cari.toLowerCase();
        final data = semua.where((p) {
          final status = p.status.toLowerCase();
          final cocok = _filter == "semua" || status == _filter;
          final teks =
              "${p.namaPenghuni} ${p.periode} ${hasil.kamar[p.namaPenghuni] ?? ""}"
                  .toLowerCase();
          return cocok && teks.contains(cari);
        }).toList();
        final belum = semua
            .where((p) => p.status.toLowerCase() != "lunas")
            .length;
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 2, 18, 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "$belum tagihan belum lunas saat ini",
                  style: tMeta,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 8),
              child: TextField(
                decoration: const InputDecoration(
                  labelText: "Cari nama, periode, atau kamar...",
                  prefixIcon: Icon(Icons.search_rounded),
                ),
                controller: _cariCtrl,
                onChanged: (value) => setState(() => _cari = value),
              ),
            ),
            PilFilter(
              opsi: const [
                ("semua", "Semua"),
                ("belum", "Belum Lunas"),
                ("lunas", "Lunas"),
              ],
              aktif: _filter,
              onPilih: (value) => setState(() => _filter = value),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: data.isEmpty
                  ? const EmptyState(
                      icon: Icons.receipt_long_rounded,
                      judul: "Tidak ada pembayaran",
                      sub: "Coba kata kunci atau filter lain",
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(18, 0, 18, 8),
                      itemCount: data.length,
                      itemBuilder: (context, index) => FadeIn(
                        delay: index * 0.06,
                        child: PembayaranItem(
                          pembayaran: data[index],
                          kamar: hasil.kamar[data[index].namaPenghuni],
                          onUbah: _muatUlang,
                        ),
                      ),
                    ),
            ),
            _laporan(semua),
          ],
        );
      },
    );
  }

  Widget _laporan(List<Pembayaran> data) {
    int total = 0;
    int belum = 0;
    for (var item in data) {
      if (item.status.toLowerCase() != "lunas") {
        total += angkaDari(item.jumlah);
        belum++;
      }
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 4, 18, 14),
      child: InkPanel(
        radius: 26,
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    "Laporan Pembayaran",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                      color: Colors.white,
                    ),
                  ),
                ),
                const IconTile(
                  icon: Icons.query_stats_rounded,
                  size: 38,
                  radius: 13,
                  warna: Colors.white,
                  latar: Color(0x24FFFFFF),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              "Total Pembayaran Belum Lunas : Rp $total",
              style: const TextStyle(
                fontSize: 14.5,
                color: Colors.white,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.2,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              "Belum Lunas : $belum record",
              style: const TextStyle(
                fontSize: 13,
                color: Color(0x99FFFFFF),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
