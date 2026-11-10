import 'package:flutter/material.dart';

import '../model/kamar.dart';
import '../theme.dart';
import 'kamar_detail.dart';

class KamarItem extends StatelessWidget {
  final Kamar kamar;
  final String? penghuni;

  const KamarItem({super.key, required this.kamar, this.penghuni});

  @override
  Widget build(BuildContext context) {
    final bool terisi = kamar.status.toLowerCase() == 'terisi';
    final String meta = [
      if (kamar.lantai.isNotEmpty) "Lantai ${kamar.lantai}",
      "Rp ${kamar.harga}/bln",
    ].join(" · ");
    return PressScale(
      child: Panel(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(13),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => KamarDetail(kamar: kamar),
                ),
              );
            },
            child: Row(
              children: [
                IconTile(
                  icon: Icons.king_bed_rounded,
                  size: 46,
                  radius: 16,
                  warna: terisi ? AppColors.accent : AppColors.brandDeep,
                  latar: terisi ? AppColors.accentTint : AppColors.brandTint,
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            kamar.nomor,
                            style: tCard.copyWith(fontSize: 16),
                          ),
                          const SizedBox(width: 7),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.field,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              kamar.jenis,
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.subtle,
                              ),
                            ),
                          ),
                          const Spacer(),
                          StatusPill(teks: kamar.status, ok: !terisi),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        meta,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: tMeta.copyWith(fontSize: 11),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.field,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Text(
                              "Penghuni",
                              style: tMeta.copyWith(fontSize: 10.5),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                penghuni ?? (terisi ? "Terisi" : "Kosong"),
                                textAlign: TextAlign.right,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.ink,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
