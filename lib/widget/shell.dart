import 'package:flutter/material.dart';

import '../theme.dart';
import '../ui/beranda.dart';
import '../ui/login.dart';
import '../ui/kamar_page.dart';
import '../ui/kamar_form.dart';
import '../ui/penghuni_page.dart';
import '../ui/penghuni_form.dart';
import '../ui/pembayaran_page.dart';
import '../ui/pembayaran_form.dart';

void konfirmasiKeluar(BuildContext context) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text("Keluar"),
      content: const Text("Apakah anda yakin untuk keluar?"),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(ctx);
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const Login()),
              (Route<dynamic> route) => false,
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.danger,
            minimumSize: const Size(0, 44),
          ),
          child: const Text("Ya"),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(ctx),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.muted,
            foregroundColor: AppColors.ink,
            minimumSize: const Size(0, 44),
          ),
          child: const Text("Tidak"),
        ),
      ],
    ),
  );
}

const List<(String, IconData, String)> menuBawah = [
  ('beranda', Icons.home_rounded, "Beranda"),
  ('kamar', Icons.king_bed_rounded, "Kamar"),
  ('penghuni', Icons.people_rounded, "Penghuni"),
  ('pembayaran', Icons.receipt_long_rounded, "Pembayaran"),
];

const Duration _durasiPil = Duration(milliseconds: 350);
const Curve _kurvaPil = Curves.easeOutCubic;
const Duration _durasiWarna = Duration(milliseconds: 700);

const double _ikon = 25;
const double _paddingItem = 12;
const double _tonjol = 13;
const double _tinggiItem = _ikon + _paddingItem * 2;

class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  String _aktif = 'beranda';
  bool _profil = false;

  String get _judul => switch (_aktif) {
    'kamar' => "Data Kamar",
    'penghuni' => "Data Penghuni",
    'pembayaran' => "Data Pembayaran",
    _ => "Beranda",
  };

  Widget get _isi => switch (_aktif) {
    'kamar' => const KamarPage(),
    'penghuni' => const PenghuniPage(),
    'pembayaran' => const PembayaranPage(),
    _ => BerandaIsi(onBayar: () => _ke('pembayaran')),
  };

  Widget? get _fab => switch (_aktif) {
    'kamar' => _tombol(const KamarForm()),
    'penghuni' => _tombol(const PenghuniForm()),
    'pembayaran' => _tombol(const PembayaranForm()),
    _ => null,
  };

  Widget _tombol(Widget halaman) => Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF12403F), AppColors.ink],
      ),
      shape: BoxShape.circle,
      boxShadow: [
        BoxShadow(
          color: Color(0x6600A99D),
          blurRadius: 24,
          offset: Offset(0, 10),
        ),
      ],
    ),
    child: FloatingActionButton(
      onPressed: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => halaman),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      highlightElevation: 0,
      child: const Icon(Icons.add),
    ),
  );

  void _toggleProfil() => setState(() => _profil = !_profil);

  void _ke(String kunci) {
    if (kunci == _aktif) {
      if (_profil) setState(() => _profil = false);
      return;
    }
    setState(() {
      _profil = false;
      _aktif = kunci;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AnimatedSwitcher(
          duration: _durasiPil,
          switchInCurve: _kurvaPil,
          child: Text(
            _judul,
            key: ValueKey(_judul),
            style: const TextStyle(
              color: AppColors.ink,
              fontSize: 24,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.9,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18),
            child: Tooltip(
              message: 'Open navigation menu',
              child: InkWell(
                onTap: _toggleProfil,
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF0FB5AA), AppColors.brandDeep],
                    ),
                    borderRadius: BorderRadius.circular(14),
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
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: _fab,
      bottomNavigationBar: DockBawah(aktif: _aktif, onPilih: _ke),
      body: Stack(
        children: [
          const AmbientBg(),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 320),
            switchInCurve: _kurvaPil,
            switchOutCurve: Curves.easeInCubic,
            transitionBuilder: (anak, anim) => FadeTransition(
              opacity: anim,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.985, end: 1).animate(anim),
                child: anak,
              ),
            ),
            child: Container(key: ValueKey(_aktif), child: _isi),
          ),
          if (_profil) ...[
            Positioned.fill(
              child: GestureDetector(
                onTap: () => setState(() => _profil = false),
                child: const ColoredBox(color: Color(0x66000000)),
              ),
            ),
            Positioned(
              left: 12,
              top: 10,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 220),
                curve: _kurvaPil,
                builder: (context, t, anak) => Opacity(
                  opacity: t,
                  child: Transform.translate(
                    offset: Offset(0, 10 * (1 - t)),
                    child: anak,
                  ),
                ),
                child: _kartuProfil(),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _kartuProfil() {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.circular(26),
        boxShadow: const [
          BoxShadow(
            color: Color(0x4D08191C),
            blurRadius: 26,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.brand,
              borderRadius: BorderRadius.circular(17),
            ),
            child: const Text(
              "A",
              style: TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.6,
              ),
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Admin",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  "admin@admin.com",
                  style: TextStyle(color: Color(0x99FFFFFF), fontSize: 12.5),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0x24FFFFFF),
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text(
              "ADMIN",
              style: TextStyle(
                color: Colors.white,
                fontSize: 9.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DockBawah extends StatelessWidget {
  const DockBawah({super.key, required this.aktif, required this.onPilih});

  final String aktif;
  final ValueChanged<String> onPilih;

  @override
  Widget build(BuildContext context) {
    final int total = menuBawah.length + 1;
    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(14, 0, 14, 12),
      child: LayoutBuilder(
        builder: (context, batas) {
          final double lebar = (batas.maxWidth - 16) / total;
          final int idx = menuBawah.indexWhere((m) => m.$1 == aktif);
          return SizedBox(
            height: _tinggiItem,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(
                      begin: idx.toDouble(),
                      end: idx.toDouble(),
                    ),
                    duration: _durasiPil,
                    curve: _kurvaPil,
                    builder: (context, t, _) => DecoratedBox(
                      decoration: ShapeDecoration(
                        color: AppColors.glass,
                        shape: _DockShape(8 + (t + 0.5) * lebar, lebar),
                        shadows: const [
                          BoxShadow(
                            color: AppColors.shadow,
                            blurRadius: 30,
                            offset: Offset(0, 14),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      children: [
                        for (final (kunci, icon, judul) in menuBawah)
                          _item(kunci, icon, judul),
                        Container(
                          width: 1,
                          height: 26,
                          color: const Color(0x1A08191C),
                        ),
                        _keluar(context),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _item(String kunci, IconData icon, String judul) {
    final bool aktifSini = aktif == kunci;
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => onPilih(kunci),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: _paddingItem,
              horizontal: 4,
            ),
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(
                begin: aktifSini ? 1 : 0,
                end: aktifSini ? 1 : 0,
              ),
              duration: _durasiPil,
              curve: _kurvaPil,
              builder: (context, t, anak) => Transform.translate(
                offset: Offset(0, -6 * t),
                child: Transform.scale(
                  scale: 1 + 0.14 * t,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(
                      begin: aktifSini ? 1 : 0,
                      end: aktifSini ? 1 : 0,
                    ),
                    duration: _durasiWarna,
                    curve: Curves.easeInOut,
                    builder: (context, w, ikon) => IconTheme(
                      data: IconThemeData(
                        color: Color.lerp(AppColors.subtle, AppColors.brand, w),
                      ),
                      child: ikon!,
                    ),
                    child: anak!,
                  ),
                ),
              ),
              child: Tooltip(
                message: judul,
                child: Icon(icon, size: _ikon),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _keluar(BuildContext context) {
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => konfirmasiKeluar(context),
          child: const Padding(
            padding: EdgeInsets.symmetric(
              vertical: _paddingItem,
              horizontal: 4,
            ),
            child: Tooltip(
              message: "Keluar",
              child: Icon(
                Icons.logout_rounded,
                size: _ikon,
                color: AppColors.danger,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DockShape extends ShapeBorder {
  const _DockShape(this.cx, this.lebar);

  final double cx;
  final double lebar;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    final double pusat = rect.left + cx;
    final bar = Path()
      ..addRRect(RRect.fromRectAndRadius(rect, const Radius.circular(28)));
    double xL = pusat - lebar * 0.6;
    double xR = pusat + lebar * 0.6;
    if (xL < rect.left + 14) {
      xL = rect.left + 14;
      xR = 2 * pusat - xL;
    }
    if (xR > rect.right - 14) {
      xR = rect.right - 14;
      xL = 2 * pusat - xR;
    }
    final double w = xR - xL;
    final double kontrol = rect.top - _tonjol * 4 / 3;
    final tonjol = Path()
      ..moveTo(xL, rect.top)
      ..cubicTo(xL + w * 0.28, kontrol, xR - w * 0.28, kontrol, xR, rect.top)
      ..lineTo(xR, rect.top + 14)
      ..lineTo(xL, rect.top + 14)
      ..close();
    return Path.combine(PathOperation.union, bar, tonjol);
  }

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      Path()..addRect(rect);

  @override
  ShapeBorder scale(double t) => this;

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    canvas.drawPath(
      getOuterPath(rect),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = const Color(0x1408191C),
    );
  }
}
