import 'package:flutter/material.dart';

import '../helpers/format.dart';
import '../model/pembayaran.dart';
import '../service/pembayaran_service.dart';
import '../theme.dart';
import 'pembayaran_detail.dart';

class PembayaranItem extends StatelessWidget {
  final Pembayaran pembayaran;
  final String? kamar;
  final void Function()? onUbah;

  const PembayaranItem({
    super.key,
    required this.pembayaran,
    this.kamar,
    this.onUbah,
  });

  Future<void> _toggleStatus() async {
    final lunasBaru = pembayaran.status.toLowerCase() == "lunas"
        ? "belum"
        : "lunas";
    await PembayaranService().ubah(
      Pembayaran(
        id: pembayaran.id,
        namaPenghuni: pembayaran.namaPenghuni,
        periode: pembayaran.periode,
        jumlah: pembayaran.jumlah,
        status: lunasBaru,
        metode: pembayaran.metode,
        tglBayar: lunasBaru == "lunas"
            ? (pembayaran.tglBayar.isEmpty ? tglHariIni() : pembayaran.tglBayar)
            : pembayaran.tglBayar,
      ),
      pembayaran.id!,
    );
    onUbah?.call();
  }

  @override
  Widget build(BuildContext context) {
    final bool lunas = pembayaran.status.toLowerCase() == "lunas";
    return PressScale(
      child: Panel(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      PembayaranDetail(pembayaran: pembayaran),
                ),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconTile(
                      icon: Icons.receipt_long_rounded,
                      size: 46,
                      radius: 16,
                      warna: lunas ? AppColors.ok : AppColors.accent,
                      latar: lunas ? AppColors.okBg : AppColors.accentTint,
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  pembayaran.namaPenghuni,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: tCard.copyWith(fontSize: 16),
                                ),
                              ),
                              if (kamar != null) ...[
                                const SizedBox(width: 7),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.ink,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    "#$kamar",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                              const SizedBox(width: 7),
                              StatusPill(teks: pembayaran.status, ok: lunas),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Periode ${pembayaran.periode} · Rp ${pembayaran.jumlah}",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: tMeta.copyWith(fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        lunas ? "Sudah dibayar" : "Belum dibayar",
                        style: tMeta.copyWith(fontSize: 11),
                      ),
                    ),
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(999),
                        onTap: _toggleStatus,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            gradient: lunas
                                ? null
                                : const LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [Color(0xFF12403F), AppColors.ink],
                                  ),
                            color: lunas ? AppColors.field : null,
                            border: lunas
                                ? Border.all(color: AppColors.line)
                                : null,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            lunas ? "Ubah Belum Lunas" : "Tandai Lunas",
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                              color: lunas ? AppColors.subtle : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
