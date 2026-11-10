import 'package:flutter/material.dart';

import '../helpers/buka_url.dart';
import 'penghuni_update_form.dart';
import '../model/penghuni.dart';
import '../theme.dart';
import '../service/penghuni_service.dart';

class PenghuniDetail extends StatefulWidget {
  final Penghuni penghuni;

  const PenghuniDetail({super.key, required this.penghuni});

  @override
  State<PenghuniDetail> createState() => _PenghuniDetailState();
}

class _PenghuniDetailState extends State<PenghuniDetail> {
  Stream<Penghuni> getData() async* {
    Penghuni data = await PenghuniService().getById(
      widget.penghuni.id.toString(),
    );
    yield data;
  }

  @override
  Widget build(BuildContext context) {
    final Penghuni penghuni = widget.penghuni;
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Penghuni")),
      body: StreamBuilder<Penghuni>(
        stream: getData(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const ErrorState(pesan: "Gagal memuat data penghuni");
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
                  icon: Icons.person_rounded,
                  judul: penghuni.nama,
                  sub: "Kamar ${penghuni.kamar}",
                ),
              ),
              const SizedBox(height: 18),
              FadeIn(
                delay: 0.06,
                child: Panel(
                  padding: const EdgeInsets.fromLTRB(15, 12, 12, 12),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.phone_rounded,
                        size: 18,
                        color: AppColors.brand,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "WhatsApp : ${penghuni.noHp}",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: tCard.copyWith(fontSize: 14),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () => bukaUrl(
                          waLink(
                            penghuni.noHp,
                            pesan:
                                "Halo ${penghuni.nama}, pengingat pembayaran kos.",
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(0, 40),
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                        ),
                        child: const Text("Chat WA"),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              FadeIn(
                delay: 0.1,
                child: Panel(
                  child: Column(
                    children: [
                      InfoRow(
                        icon: Icons.badge_rounded,
                        teks: "Nama : ${penghuni.nama}",
                      ),
                      InfoRow(
                        icon: Icons.phone_rounded,
                        teks: "No HP : ${penghuni.noHp}",
                      ),
                      InfoRow(
                        icon: Icons.king_bed_rounded,
                        teks: "Kamar : ${penghuni.kamar}",
                      ),
                      InfoRow(
                        icon: Icons.calendar_month_rounded,
                        teks: "Tgl Masuk : ${penghuni.tglMasuk}",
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
            builder: (context) => PenghuniUpdateForm(penghuni: widget.penghuni),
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
                await PenghuniService().hapus(widget.penghuni.id!);
                await PenghuniService().sinkronKamar(widget.penghuni.kamar);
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
