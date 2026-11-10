import 'package:flutter/material.dart';

import '../helpers/buka_url.dart';
import '../helpers/format.dart';
import '../model/pembayaran.dart';
import '../service/kamar_service.dart';
import '../service/pembayaran_service.dart';
import '../service/penghuni_service.dart';
import '../theme.dart';
import '../widget/shell.dart';
import 'kamar_form.dart';
import 'pembayaran_form.dart';
import 'penghuni_form.dart';

class Beranda extends StatelessWidget {
  const Beranda({super.key});

  @override
  Widget build(BuildContext context) => const Shell();
}

class _Ringkasan {
  _Ringkasan(
    this.kosong,
    this.terisi,
    this.total,
    this.penghuni,
    this.bayar,
    this.hp,
  );
  final int kosong;
  final int terisi;
  final int total;
  final int penghuni;
  final List<Pembayaran> bayar;
  final Map<String, String> hp;

  int get belum => bayar.where((p) => p.status.toLowerCase() != "lunas").length;
}

class BerandaIsi extends StatelessWidget {
  const BerandaIsi({super.key, this.onBayar});

  final void Function()? onBayar;

  Future<_Ringkasan> _muat() async {
    final kamar = await KamarService().listData();
    final penghuni = await PenghuniService().listData();
    final bayar = await PembayaranService().listData();
    return _Ringkasan(
      kamar.where((k) => k.status.toLowerCase() == "kosong").length,
      kamar.where((k) => k.status.toLowerCase() == "terisi").length,
      kamar.length,
      penghuni.length,
      bayar,
      {for (final p in penghuni) p.nama: p.noHp},
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_Ringkasan>(
      future: _muat(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const ErrorState(pesan: "Gagal memuat ringkasan");
        }
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        final r = snapshot.data!;
        return ListView(
          padding: const EdgeInsets.fromLTRB(18, 6, 18, 36),
          children: [
            FadeIn(delay: 0, child: _kepala()),
            const SizedBox(height: 14),
            FadeIn(delay: 0.08, child: _okupansi(r)),
            const SizedBox(height: 14),
            FadeIn(delay: 0.14, child: _ringkasan(r)),
            const SizedBox(height: 26),
            FadeIn(
              delay: 0.2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: SectionLabel("Tagihan Belum Lunas"),
                      ),
                      if (r.belum > 0 && onBayar != null)
                        InkWell(
                          borderRadius: BorderRadius.circular(999),
                          onTap: onBayar,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.field,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              "Semua (${r.belum})",
                              style: tMeta.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.ink,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  if (r.belum == 0)
                    Padding(
                      padding: const EdgeInsets.only(left: 4),
                      child: Text("Semua tagihan sudah lunas", style: tMeta),
                    )
                  else
                    _tagihan(r, context),
                ],
              ),
            ),
            const SizedBox(height: 26),
            const SectionLabel("Akses Cepat"),
            FadeIn(delay: 0.32, child: _aksiCepat(context)),
          ],
        );
      },
    );
  }

  Widget _kepala() {
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0FB5AA), AppColors.brandDeep],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Color(0x4000A99D),
                blurRadius: 14,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: const Text(
            "A",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
        ),
        const SizedBox(width: 13),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Selamat Datang", style: tMeta),
              SizedBox(height: 2),
              Text("Admin KosKu", style: tTitle),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: AppColors.line),
          ),
          child: Text(
            hariTanggal(),
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.1,
              color: AppColors.ink,
            ),
          ),
        ),
      ],
    );
  }

  Widget _okupansi(_Ringkasan r) {
    final int pct = r.total == 0 ? 0 : ((r.terisi * 100) / r.total).round();
    return InkPanel(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  "Tingkat Okupansi",
                  style: TextStyle(
                    color: Color(0xB3FFFFFF),
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                "$pct%",
                style: const TextStyle(
                  color: AppColors.brand,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: r.total == 0 ? 0 : r.terisi / r.total,
              minHeight: 8,
              backgroundColor: const Color(0x24FFFFFF),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.brand),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "${r.terisi}/${r.total} Unit terisi",
            style: const TextStyle(color: Color(0x80FFFFFF), fontSize: 12.5),
          ),
        ],
      ),
    );
  }

  Widget _ringkasan(_Ringkasan r) {
    return Panel(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Ringkasan Kos", style: tCard),
          const SizedBox(height: 14),
          Row(
            children: [
              _metrik(
                "Kamar Kosong",
                r.kosong,
                Icons.king_bed_rounded,
                AppColors.brand,
              ),
              _metrik(
                "Penghuni Aktif",
                r.penghuni,
                Icons.people_rounded,
                AppColors.violet,
              ),
              _metrik(
                "Pembayaran Belum Lunas",
                r.belum,
                Icons.schedule_rounded,
                AppColors.accent,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _metrik(String label, int nilai, IconData icon, Color warna) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, size: 19, color: warna),
          const SizedBox(height: 8),
          _nilai(nilai, tNum.copyWith(fontSize: 24)),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.subtle,
              height: 1.25,
            ),
          ),
        ],
      ),
    );
  }

  Widget _aksiCepat(BuildContext context) {
    return Panel(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      child: Row(
        children: [
          _aksi(
            Icons.add_home_rounded,
            "Tambah Kamar",
            AppColors.brand,
            AppColors.brandTint,
            () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const KamarForm()),
              );
            },
          ),
          _aksi(
            Icons.person_add_rounded,
            "Tambah Penghuni",
            AppColors.violet,
            AppColors.violetTint,
            () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PenghuniForm()),
              );
            },
          ),
          _aksi(
            Icons.receipt_long_rounded,
            "Tambah Pembayaran",
            AppColors.accent,
            AppColors.accentTint,
            () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PembayaranForm()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _aksi(
    IconData icon,
    String judul,
    Color warna,
    Color latar,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: PressScale(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
              child: Column(
                children: [
                  Container(
                    width: 54,
                    height: 54,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: latar,
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0x0F08191C)),
                    ),
                    child: Icon(icon, size: 24, color: warna),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    judul,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.2,
                      height: 1.25,
                      color: AppColors.ink,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tagihan(_Ringkasan r, BuildContext context) {
    final data = r.bayar
        .where((p) => p.status.toLowerCase() != "lunas")
        .toList();
    return Column(
      children: [
        for (int i = 0; i < data.length; i++)
          FadeIn(
            delay: 0.04 * i,
            child: _kartuTagihan(data[i], r.hp[data[i].namaPenghuni], context),
          ),
      ],
    );
  }

  Widget _kartuTagihan(Pembayaran p, String? hp, BuildContext context) {
    final pesan =
        "Halo ${p.namaPenghuni}, tagihan kos periode ${p.periode} "
        "sebesar Rp ${ribuan(angkaDari(p.jumlah))} belum lunas. Terima kasih.";
    return Panel(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const IconTile(
                icon: Icons.receipt_long_rounded,
                size: 40,
                radius: 14,
                warna: AppColors.accent,
                latar: AppColors.accentTint,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.namaPenghuni,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: tCard.copyWith(fontSize: 15),
                    ),
                    const SizedBox(height: 2),
                    Text("Periode ${p.periode}", style: tMeta),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Tagihan", style: tMeta.copyWith(fontSize: 11)),
                    const SizedBox(height: 2),
                    Text(
                      "Rp ${ribuan(angkaDari(p.jumlah))}",
                      style: tCard.copyWith(fontSize: 15),
                    ),
                  ],
                ),
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: () {
                    if (hp == null || hp.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Kontak WhatsApp belum tersedia"),
                        ),
                      );
                      return;
                    }
                    bukaUrl(waLink(hp, pesan: pesan));
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF12403F), AppColors.ink],
                      ),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.notifications_rounded,
                          size: 14,
                          color: Colors.white,
                        ),
                        SizedBox(width: 6),
                        Text(
                          "Ingatkan",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _nilai(int nilai, TextStyle gaya) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: nilai.toDouble()),
      duration: const Duration(milliseconds: 750),
      curve: Curves.easeOutCubic,
      builder: (context, v, _) => Text(v.round().toString(), style: gaya),
    );
  }
}
