import 'package:flutter/material.dart';

import '../model/kamar.dart';
import '../model/penghuni.dart';
import '../service/kamar_service.dart';
import '../service/penghuni_service.dart';
import '../theme.dart';

const TextStyle _tNilai = TextStyle(
  fontSize: 14.5,
  fontWeight: FontWeight.w700,
  letterSpacing: -0.2,
  color: AppColors.ink,
);

Widget _barisPilihan({
  required Widget teks,
  Widget? leading,
  Widget? merek,
  required bool aktif,
}) {
  return Row(
    children: [
      if (leading != null) ...[leading, const SizedBox(width: 10)],
      Expanded(child: teks),
      if (merek != null) ...[const SizedBox(width: 8), merek],
      const SizedBox(width: 8),
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        transitionBuilder: (anak, anim) =>
            ScaleTransition(scale: anim, child: anak),
        child: aktif
            ? const Icon(
                Icons.check_circle_rounded,
                key: ValueKey(true),
                size: 19,
                color: AppColors.brand,
              )
            : const Icon(
                Icons.check_circle_rounded,
                key: ValueKey(false),
                size: 19,
                color: Colors.transparent,
              ),
      ),
    ],
  );
}

Widget _merek(
  String teks, {
  Color warna = AppColors.brandDeep,
  Color latar = AppColors.brandTint,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
    decoration: BoxDecoration(
      color: latar,
      borderRadius: BorderRadius.circular(999),
    ),
    child: Text(
      teks,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.2,
        color: warna,
      ),
    ),
  );
}

DropdownButtonFormField<String> _dropdown({
  required String nilai,
  required String hint,
  required IconData icon,
  required List<DropdownMenuItem<String>> items,
  required ValueChanged<String?> onUbah,
}) {
  return DropdownButtonFormField<String>(
    initialValue: nilai.isEmpty || !items.any((i) => i.value == nilai)
        ? null
        : nilai,
    isExpanded: true,
    dropdownColor: Colors.white,
    elevation: 14,
    borderRadius: BorderRadius.circular(22),
    icon: const Icon(
      Icons.keyboard_arrow_down_rounded,
      size: 26,
      color: AppColors.subtle,
    ),
    style: _tNilai,
    decoration: InputDecoration(
      labelText: hint,
      hintText: hint,
      prefixIcon: Icon(icon),
    ),
    items: items,
    onChanged: onUbah,
  );
}

class PilihKamar extends StatefulWidget {
  const PilihKamar({super.key, required this.nilai, required this.onUbah});

  final String nilai;
  final ValueChanged<String?> onUbah;

  @override
  State<PilihKamar> createState() => _PilihKamarState();
}

class _PilihKamarState extends State<PilihKamar> {
  List<Kamar> _data = [];

  @override
  void initState() {
    super.initState();
    _muat();
  }

  Future<void> _muat() async {
    final List<Kamar> semua = await KamarService().listData();
    if (!mounted) return;
    setState(() {
      _data = semua
          .where(
            (k) =>
                k.status.toLowerCase() == "kosong" || k.nomor == widget.nilai,
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return _dropdown(
      nilai: widget.nilai,
      hint: "Pilih kamar kosong",
      icon: Icons.king_bed_rounded,
      onUbah: widget.onUbah,
      items: _data
          .map(
            (k) => DropdownMenuItem(
              value: k.nomor,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: _barisPilihan(
                  aktif: k.nomor == widget.nilai,
                  teks: Text(
                    k.nomor,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _tNilai.copyWith(fontWeight: FontWeight.w800),
                  ),
                  merek: _merek(
                    k.jenis,
                    warna: AppColors.subtle,
                    latar: AppColors.field,
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class PilihNamaPenghuni extends StatefulWidget {
  const PilihNamaPenghuni({
    super.key,
    required this.nilai,
    required this.onUbah,
  });

  final String nilai;
  final ValueChanged<String?> onUbah;

  @override
  State<PilihNamaPenghuni> createState() => _PilihNamaPenghuniState();
}

class _PilihNamaPenghuniState extends State<PilihNamaPenghuni> {
  List<String> _nama = [];

  @override
  void initState() {
    super.initState();
    _muat();
  }

  Future<void> _muat() async {
    final List<Penghuni> semua = await PenghuniService().listData();
    if (!mounted) return;
    final List<String> daftar = semua.map((p) => p.nama).toList();
    if (widget.nilai.isNotEmpty && !daftar.contains(widget.nilai)) {
      daftar.insert(0, widget.nilai);
    }
    setState(() => _nama = daftar);
  }

  @override
  Widget build(BuildContext context) {
    return _dropdown(
      nilai: widget.nilai,
      hint: "Pilih nama penghuni",
      icon: Icons.person_rounded,
      onUbah: widget.onUbah,
      items: _nama
          .map(
            (nama) => DropdownMenuItem(
              value: nama,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: _barisPilihan(
                  aktif: nama == widget.nilai,
                  teks: Text(
                    nama,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _tNilai,
                  ),
                  leading: Container(
                    width: 30,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.brandTint,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      nama.isEmpty ? "?" : nama.substring(0, 1).toUpperCase(),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: AppColors.brandDeep,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class OpsiStatus {
  const OpsiStatus(this.nilai, this.teks, this.icon);
  final String nilai;
  final String teks;
  final IconData icon;
}

const List<OpsiStatus> opsiStatusBayar = [
  OpsiStatus("lunas", "Lunas", Icons.check_circle_rounded),
  OpsiStatus("belum", "Belum Lunas", Icons.schedule_rounded),
];

const List<OpsiStatus> opsiStatusKamar = [
  OpsiStatus("Kosong", "Kosong", Icons.king_bed_rounded),
  OpsiStatus("Terisi", "Terisi", Icons.person_rounded),
];

class PilihStatus extends StatelessWidget {
  const PilihStatus({
    super.key,
    required this.nilai,
    required this.onUbah,
    this.opsi = opsiStatusBayar,
  });

  final String nilai;
  final ValueChanged<String> onUbah;
  final List<OpsiStatus> opsi;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 4, bottom: 9),
          child: Text("STATUS", style: tLabel),
        ),
        Row(
          children: [
            for (var i = 0; i < opsi.length; i++) ...[
              if (i > 0) const SizedBox(width: 10),
              Expanded(
                child: _Chip(
                  teks: opsi[i].teks,
                  icon: opsi[i].icon,
                  aktif: nilai.toLowerCase() == opsi[i].nilai.toLowerCase(),
                  onTap: () => onUbah(opsi[i].nilai),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.teks,
    required this.icon,
    required this.aktif,
    required this.onTap,
  });

  final String teks;
  final IconData icon;
  final bool aktif;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        splashColor: AppColors.brandTint,
        highlightColor: AppColors.brandTint,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
          decoration: BoxDecoration(
            gradient: aktif
                ? const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF103C3F), AppColors.ink],
                  )
                : null,
            color: aktif ? null : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: aktif ? AppColors.ink : AppColors.line,
              width: 1.4,
            ),
            boxShadow: aktif
                ? const [
                    BoxShadow(
                      color: Color(0x4000A99D),
                      blurRadius: 18,
                      offset: Offset(0, 7),
                    ),
                  ]
                : const [
                    BoxShadow(
                      color: Color(0x0F08191C),
                      blurRadius: 8,
                      offset: Offset(0, 3),
                    ),
                  ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                transitionBuilder: (anak, anim) =>
                    ScaleTransition(scale: anim, child: anak),
                child: Icon(
                  icon,
                  key: ValueKey(aktif),
                  size: 18,
                  color: aktif ? Colors.white : AppColors.subtle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                teks,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.2,
                  color: aktif ? Colors.white : AppColors.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
