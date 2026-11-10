import 'package:flutter/material.dart';

import 'pembayaran_update_form.dart';
import '../model/pembayaran.dart';
import '../theme.dart';
import '../service/pembayaran_service.dart';

class PembayaranDetail extends StatefulWidget {
  final Pembayaran pembayaran;

  const PembayaranDetail({super.key, required this.pembayaran});

  @override
  State<PembayaranDetail> createState() => _PembayaranDetailState();
}

class _PembayaranDetailState extends State<PembayaranDetail> {
  Stream<Pembayaran> getData() async* {
    Pembayaran data = await PembayaranService().getById(
      widget.pembayaran.id.toString(),
    );
    yield data;
  }

  @override
  Widget build(BuildContext context) {
    final Pembayaran pembayaran = widget.pembayaran;
    final bool lunas = pembayaran.status.toLowerCase() == "lunas";
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Pembayaran")),
      body: StreamBuilder<Pembayaran>(
        stream: getData(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const ErrorState(pesan: "Gagal memuat data pembayaran");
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
                  icon: Icons.receipt_long_rounded,
                  judul: pembayaran.namaPenghuni,
                  sub: pembayaran.periode,
                  pill: StatusPill(teks: pembayaran.status, ok: lunas),
                ),
              ),
              const SizedBox(height: 18),
              FadeIn(
                delay: 0.1,
                child: Panel(
                  child: Column(
                    children: [
                      InfoRow(
                        icon: Icons.badge_rounded,
                        teks: "Nama Penghuni : ${pembayaran.namaPenghuni}",
                      ),
                      InfoRow(
                        icon: Icons.calendar_month_rounded,
                        teks: "Periode : ${pembayaran.periode}",
                      ),
                      InfoRow(
                        icon: Icons.payments_rounded,
                        teks: "Jumlah : Rp ${pembayaran.jumlah}",
                      ),
                      InfoRow(
                        icon: Icons.toggle_on_rounded,
                        teks: "Status : ${pembayaran.status}",
                      ),
                      InfoRow(
                        icon: Icons.account_balance_wallet_rounded,
                        teks:
                            "Metode : ${pembayaran.metode.isEmpty ? '-' : pembayaran.metode}",
                      ),
                      InfoRow(
                        icon: Icons.event_rounded,
                        teks:
                            "Tgl Bayar : ${pembayaran.tglBayar.isEmpty ? '-' : pembayaran.tglBayar}",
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
            builder: (context) =>
                PembayaranUpdateForm(pembayaran: widget.pembayaran),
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
                await PembayaranService().hapus(widget.pembayaran.id!);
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
