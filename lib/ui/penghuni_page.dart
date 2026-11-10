import 'package:flutter/material.dart';

import '../model/penghuni.dart';
import '../theme.dart';
import 'penghuni_item.dart';
import '../service/penghuni_service.dart';

class PenghuniPage extends StatefulWidget {
  const PenghuniPage({super.key});

  @override
  State<PenghuniPage> createState() => _PenghuniPageState();
}

class _PenghuniPageState extends State<PenghuniPage> {
  final _cariCtrl = TextEditingController();
  String _cari = "";
  late final Future<List<Penghuni>> _data = PenghuniService().listData();

  @override
  void dispose() {
    _cariCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Penghuni>>(
      future: _data,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const ErrorState(pesan: "Gagal memuat data penghuni");
        }
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        final semua = snapshot.data ?? [];
        final cari = _cari.toLowerCase();
        final data = semua
            .where(
              (item) =>
                  item.nama.toLowerCase().contains(cari) ||
                  item.kamar.toLowerCase().contains(cari) ||
                  item.noHp.toLowerCase().contains(cari),
            )
            .toList();
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "${semua.length} penghuni terdaftar dan aktif",
                  style: tMeta,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 10),
              child: TextField(
                decoration: const InputDecoration(
                  labelText: "Cari nama penghuni, kamar, atau no HP...",
                  prefixIcon: Icon(Icons.search_rounded),
                ),
                controller: _cariCtrl,
                onChanged: (value) {
                  setState(() {
                    _cari = value;
                  });
                },
              ),
            ),
            Expanded(
              child: data.isEmpty
                  ? const EmptyState(
                      icon: Icons.people_rounded,
                      judul: "Belum ada penghuni",
                      sub: "Ketuk tombol + untuk mendaftarkan penghuni baru",
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(18, 0, 18, 104),
                      itemCount: data.length,
                      itemBuilder: (context, index) => FadeIn(
                        delay: index * 0.06,
                        child: PenghuniItem(penghuni: data[index]),
                      ),
                    ),
            ),
          ],
        );
      },
    );
  }
}
