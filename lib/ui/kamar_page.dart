import 'package:flutter/material.dart';

import '../model/kamar.dart';
import '../theme.dart';
import 'kamar_item.dart';
import '../service/kamar_service.dart';
import '../service/penghuni_service.dart';

class _HasilKamar {
  _HasilKamar(this.kamar, this.penghuni);
  final List<Kamar> kamar;
  final Map<String, String> penghuni;
}

class KamarPage extends StatefulWidget {
  const KamarPage({super.key});

  @override
  State<KamarPage> createState() => _KamarPageState();
}

class _KamarPageState extends State<KamarPage> {
  final _cariCtrl = TextEditingController();
  String _cari = "";
  String _filter = "semua";
  late final Future<_HasilKamar> _data = _muat();

  Future<_HasilKamar> _muat() async {
    final kamar = KamarService().listData();
    final penghuni = PenghuniService().listData();
    final map = <String, String>{};
    for (final p in await penghuni) {
      map.putIfAbsent(p.kamar, () => p.nama);
    }
    return _HasilKamar(await kamar, map);
  }

  @override
  void dispose() {
    _cariCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_HasilKamar>(
      future: _data,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const ErrorState(pesan: "Gagal memuat data kamar");
        }
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        final hasil = snapshot.data!;
        final data = hasil.kamar
            .where(
              (k) =>
                  (_filter == "semua" || k.status.toLowerCase() == _filter) &&
                  ("${k.nomor} ${k.jenis}".toLowerCase().contains(
                    _cari.toLowerCase(),
                  )),
            )
            .toList();
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Total ${hasil.kamar.length} unit · "
                  "${hasil.kamar.where((k) => k.status.toLowerCase() == 'kosong').length} kamar kosong",
                  style: tMeta,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 10),
              child: TextField(
                decoration: const InputDecoration(
                  labelText: "Cari no. kamar atau jenis...",
                  prefixIcon: Icon(Icons.search_rounded),
                ),
                controller: _cariCtrl,
                onChanged: (value) => setState(() => _cari = value),
              ),
            ),
            PilFilter(
              opsi: const [
                ("semua", "Semua"),
                ("kosong", "Kosong"),
                ("terisi", "Terisi"),
              ],
              aktif: _filter,
              onPilih: (value) => setState(() => _filter = value),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: data.isEmpty
                  ? const EmptyState(
                      icon: Icons.king_bed_rounded,
                      judul: "Tidak ada kamar",
                      sub: "Coba kata kunci atau filter lain",
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(18, 0, 18, 104),
                      itemCount: data.length,
                      itemBuilder: (context, index) => FadeIn(
                        delay: index * 0.06,
                        child: KamarItem(
                          kamar: data[index],
                          penghuni: hasil.penghuni[data[index].nomor],
                        ),
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }
}
