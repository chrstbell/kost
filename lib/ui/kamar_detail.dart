import 'package:flutter/material.dart';

import 'kamar_update_form.dart';
import '../model/kamar.dart';
import '../theme.dart';
import '../service/kamar_service.dart';

class KamarDetail extends StatefulWidget {
  final Kamar kamar;

  const KamarDetail({super.key, required this.kamar});

  @override
  State<KamarDetail> createState() => _KamarDetailState();
}

class _KamarDetailState extends State<KamarDetail> {
  Stream<Kamar> getData() async* {
    Kamar data = await KamarService().getById(widget.kamar.id.toString());
    yield data;
  }

  @override
  Widget build(BuildContext context) {
    final Kamar kamar = widget.kamar;
    final bool terisi = kamar.status.toLowerCase() == 'terisi';
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Kamar")),
      body: StreamBuilder<Kamar>(
        stream: getData(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const ErrorState(pesan: "Gagal memuat data kamar");
          }
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.data == null) {
            return const ErrorState(pesan: "Data Tidak Ditemukan");
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              FadeIn(
                delay: 0,
                child: InkHero(
                  icon: Icons.king_bed_rounded,
                  judul: kamar.nomor,
                  sub: kamar.jenis,
                  pill: StatusPill(teks: kamar.status, ok: !terisi),
                ),
              ),
              const SizedBox(height: 18),
              FadeIn(
                delay: 0.1,
                child: Panel(
                  child: Column(
                    children: [
                      InfoRow(
                        icon: Icons.tag_rounded,
                        teks: "Nomor : ${kamar.nomor}",
                      ),
                      InfoRow(
                        icon: Icons.category_rounded,
                        teks: "Jenis : ${kamar.jenis}",
                      ),
                      InfoRow(
                        icon: Icons.payments_rounded,
                        teks: "Harga : Rp ${kamar.harga}",
                      ),
                      InfoRow(
                        icon: Icons.toggle_on_rounded,
                        teks: "Status : ${kamar.status}",
                      ),
                      if (kamar.lantai.isNotEmpty)
                        InfoRow(
                          icon: Icons.stairs_rounded,
                          teks: "Lantai : ${kamar.lantai}",
                        ),
                      if (kamar.fasilitas.isNotEmpty)
                        InfoRow(
                          icon: Icons.wifi_rounded,
                          teks: "Fasilitas : ${kamar.fasilitas}",
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              FadeIn(
                delay: 0.18,
                child: Row(
                  children: [
                    Expanded(child: _tombolUbah()),
                    const SizedBox(width: 12),
                    Expanded(child: _tombolHapus()),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _tombolUbah() {
    return ElevatedButton.icon(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => KamarUpdateForm(kamar: widget.kamar),
          ),
        );
      },
      icon: const Icon(Icons.edit_rounded, size: 18),
      label: const Text("Ubah"),
    );
  }

  Widget _tombolHapus() {
    return OutlinedButton.icon(
      onPressed: () {
        AlertDialog alertDialog = AlertDialog(
          title: const Text("Hapus data"),
          content: const Text("Yakin ingin menghapus data ini?"),
          actions: [
            ElevatedButton(
              onPressed: () async {
                await KamarService().hapus(widget.kamar.id!);
                if (!mounted) return;
                Navigator.pop(context);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.danger,
                minimumSize: const Size(0, 44),
              ),
              child: const Text("Ya"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.muted,
                foregroundColor: AppColors.deep,
                minimumSize: const Size(0, 44),
              ),
              child: const Text("Tidak"),
            ),
          ],
        );
        showDialog(context: context, builder: (context) => alertDialog);
      },
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.danger,
        side: const BorderSide(color: AppColors.dangerTint, width: 1.5),
        minimumSize: const Size(0, 52),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
      icon: const Icon(Icons.delete_outline_rounded, size: 18),
      label: const Text("Hapus"),
    );
  }
}
