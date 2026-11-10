import 'package:flutter/material.dart';

class AppColors {
  static const ink = Color(0xFF08191C);
  static const inkSoft = Color(0xFF0D3134);
  static const inkLift = Color(0xFF0F3A3E);
  static const deep = ink;
  static const brand = Color(0xFF00A99D);
  static const brandDeep = Color(0xFF00837A);
  static const brandDark = brandDeep;
  static const accent = Color(0xFFFF7A45);
  static const violet = Color(0xFF6C5CE7);
  static const bg = Color(0xFFF1F5F4);
  static const line = Color(0xFFE6EDEC);
  static const field = Color(0xFFEDF3F2);
  static const muted = Color(0xFFE7EEED);
  static const subtle = Color(0xFF6A7F7E);
  static const danger = Color(0xFFE5484D);
  static const brandTint = Color(0x1A00A99D);
  static const accentTint = Color(0x1FFF7A45);
  static const violetTint = Color(0x146C5CE7);
  static const dangerTint = Color(0x1FE5484D);
  static const ok = Color(0xFF0E9C6E);
  static const okBg = Color(0xFFD8F7EA);
  static const warnBg = Color(0xFFFFEFD6);
  static const warnFg = Color(0xFFB25B0B);
  static const shadow = Color(0x1E043C37);
  static const glow = Color(0x4D00A99D);
  static const glass = Color(0xF2FFFFFF);
}

const TextStyle tDisplay = TextStyle(
  fontSize: 32,
  fontWeight: FontWeight.w800,
  letterSpacing: -1.4,
  height: 1.04,
  color: AppColors.ink,
);
const TextStyle tTitle = TextStyle(
  fontSize: 21,
  fontWeight: FontWeight.w800,
  letterSpacing: -0.7,
  height: 1.15,
  color: AppColors.ink,
);
const TextStyle tCard = TextStyle(
  fontSize: 15.5,
  fontWeight: FontWeight.w700,
  letterSpacing: -0.2,
  color: AppColors.ink,
);
const TextStyle tNum = TextStyle(
  fontSize: 32,
  fontWeight: FontWeight.w800,
  letterSpacing: -1.4,
  height: 1,
  color: AppColors.ink,
  fontFeatures: [FontFeature.tabularFigures()],
);
const TextStyle tLabel = TextStyle(
  fontSize: 11,
  fontWeight: FontWeight.w700,
  letterSpacing: 2.2,
  height: 1.3,
  color: AppColors.subtle,
);
const TextStyle tBody = TextStyle(
  fontSize: 14.5,
  fontWeight: FontWeight.w500,
  color: AppColors.ink,
  height: 1.4,
);
const TextStyle tMeta = TextStyle(
  fontSize: 12.5,
  fontWeight: FontWeight.w500,
  color: AppColors.subtle,
  height: 1.35,
);

class TransisiHalus extends PageTransitionsBuilder {
  const TransisiHalus();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final anim = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
    return FadeTransition(
      opacity: anim,
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.985, end: 1).animate(anim),
        child: child,
      ),
    );
  }
}

ThemeData appTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: AppColors.bg,
  colorScheme: ColorScheme.fromSeed(seedColor: AppColors.brand),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
    elevation: 0,
    scrolledUnderElevation: 0,
    foregroundColor: AppColors.ink,
    titleTextStyle: TextStyle(
      color: AppColors.ink,
      fontSize: 24,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.9,
    ),
  ),
  dividerTheme: const DividerThemeData(
    color: AppColors.line,
    thickness: 1,
    space: 1,
  ),
  hoverColor: AppColors.brandTint,
  highlightColor: AppColors.brandTint,
  focusColor: AppColors.brandTint,
  dialogTheme: DialogThemeData(
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
    titleTextStyle: const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.4,
      color: AppColors.ink,
    ),
    contentTextStyle: const TextStyle(
      fontSize: 14.5,
      color: AppColors.subtle,
      height: 1.4,
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.field,
    isDense: false,
    floatingLabelBehavior: FloatingLabelBehavior.never,
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 17),
    labelStyle: const TextStyle(
      color: AppColors.subtle,
      fontSize: 14.5,
      fontWeight: FontWeight.w500,
    ),
    hintStyle: const TextStyle(
      color: Color(0xFF93A5A4),
      fontSize: 14.5,
      fontWeight: FontWeight.w500,
    ),
    prefixIconColor: AppColors.brandDeep,
    border: _fieldBorder(),
    enabledBorder: _fieldBorder(),
    focusedBorder: _fieldBorder(color: AppColors.brand, width: 1.5),
    errorBorder: _fieldBorder(color: AppColors.danger),
    focusedErrorBorder: _fieldBorder(color: AppColors.danger),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.ink,
      foregroundColor: Colors.white,
      minimumSize: const Size(0, 54),
      elevation: 0,
      padding: const EdgeInsets.symmetric(horizontal: 22),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      textStyle: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
      ),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColors.ink,
      side: const BorderSide(color: AppColors.line, width: 1.4),
      minimumSize: const Size(0, 54),
      padding: const EdgeInsets.symmetric(horizontal: 22),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      textStyle: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
      ),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColors.brandDeep,
      textStyle: const TextStyle(fontWeight: FontWeight.w700),
    ),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: AppColors.ink,
    foregroundColor: Colors.white,
    elevation: 0,
    highlightElevation: 0,
    shape: CircleBorder(),
  ),
  progressIndicatorTheme: const ProgressIndicatorThemeData(
    color: AppColors.brand,
    strokeWidth: 3,
  ),
  pageTransitionsTheme: const PageTransitionsTheme(
    builders: {
      TargetPlatform.android: TransisiHalus(),
      TargetPlatform.iOS: TransisiHalus(),
      TargetPlatform.windows: TransisiHalus(),
      TargetPlatform.macOS: TransisiHalus(),
      TargetPlatform.linux: TransisiHalus(),
    },
  ),
);

OutlineInputBorder _fieldBorder({
  Color color = Colors.transparent,
  double width = 0,
}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(26),
    borderSide: BorderSide(color: color, width: width),
  );
}

class FadeIn extends StatefulWidget {
  const FadeIn({super.key, required this.delay, required this.child});

  final double delay;
  final Widget child;

  @override
  State<FadeIn> createState() => _FadeInState();
}

class _FadeInState extends State<FadeIn> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 560),
  );
  late final Animation<double> _a = CurvedAnimation(
    parent: _c,
    curve: Interval(
      widget.delay > 0.5 ? 0.5 : widget.delay,
      1,
      curve: Curves.easeOutCubic,
    ),
  );

  @override
  void initState() {
    super.initState();
    _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _a,
      child: widget.child,
      builder: (context, child) => Opacity(
        opacity: _a.value,
        child: Transform.translate(
          offset: Offset(0, 20 * (1 - _a.value)),
          child: child,
        ),
      ),
    );
  }
}

class Panel extends StatelessWidget {
  const Panel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.margin,
    this.radius = 26,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: AppColors.line),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 28,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

class InkPanel extends StatelessWidget {
  const InkPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(22),
    this.radius = 30,
    this.deco = true,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final bool deco;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: const LinearGradient(
          colors: [Color(0xFF0B2B2F), AppColors.ink, Color(0xFF0A3438)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: const Color(0x14FFFFFF), width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x66034540),
            blurRadius: 40,
            offset: Offset(0, 18),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          if (deco) ...const [
            Positioned(
              top: -70,
              right: -50,
              child: _Glow(200, Color(0x4000A99D)),
            ),
            Positioned(
              bottom: -90,
              left: -50,
              child: _Glow(220, Color(0x3300A99D)),
            ),
            Positioned(top: 34, right: 74, child: _Glow(56, Color(0x26FFFFFF))),
          ],
          Padding(padding: padding, child: child),
        ],
      ),
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow(this.size, this.warna);

  final double size;
  final Color warna;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [warna, Colors.transparent]),
      ),
    );
  }
}

/// Latar canvas dengan glow ambien teal + violet agar tidak flat.
class AmbientBg extends StatelessWidget {
  const AmbientBg({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(color: AppColors.bg),
        child: Stack(
          children: const [
            Positioned(
              bottom: 60,
              left: -150,
              child: _Glow(360, Color(0x1A6C5CE7)),
            ),
          ],
        ),
      ),
    );
  }
}

class InkHero extends StatelessWidget {
  const InkHero({
    super.key,
    required this.icon,
    required this.judul,
    this.sub,
    this.pill,
    this.judulStyle = tTitle,
  });

  final IconData icon;
  final String judul;
  final String? sub;
  final Widget? pill;
  final TextStyle judulStyle;

  @override
  Widget build(BuildContext context) {
    return Panel(
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          IconTile(icon: icon, size: 58, radius: 20),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  judul,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: judulStyle,
                ),
                if (sub != null) ...[
                  const SizedBox(height: 3),
                  Text(
                    sub!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tMeta,
                  ),
                ],
              ],
            ),
          ),
          if (pill != null) ...[const SizedBox(width: 10), pill!],
        ],
      ),
    );
  }
}

class IconTile extends StatelessWidget {
  const IconTile({
    super.key,
    required this.icon,
    this.size = 46,
    this.radius = 16,
    this.warna = AppColors.brand,
    this.latar = AppColors.brandTint,
  });

  final IconData icon;
  final double size;
  final double radius;
  final Color warna;
  final Color latar;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            latar,
            latar.withValues(alpha: latar.a * 0.45),
          ],
        ),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: const Color(0x0F08191C)),
      ),
      child: Icon(icon, size: size * 0.5, color: warna),
    );
  }
}

class SectionLabel extends StatelessWidget {
  const SectionLabel(this.teks, {super.key});

  final String teks;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        teks,
        style: const TextStyle(
          fontSize: 16.5,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.4,
          color: AppColors.ink,
        ),
      ),
    );
  }
}

class ArrowDot extends StatelessWidget {
  const ArrowDot({super.key, this.warna = AppColors.ink});

  final Color warna;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: AppColors.ink,
        shape: BoxShape.circle,
        boxShadow: const [
          BoxShadow(
            color: Color(0x3308191C),
            blurRadius: 12,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Icon(Icons.arrow_forward_rounded, size: 16, color: Colors.white),
    );
  }
}

/// Tekan-lepas: scale halus 0.97 tanpa mengganggu gesture InkWell di dalamnya.
class PressScale extends StatefulWidget {
  const PressScale({super.key, required this.child});

  final Widget child;

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  bool _tekan = false;

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) => setState(() => _tekan = true),
      onPointerUp: (_) => setState(() => _tekan = false),
      onPointerCancel: (_) => setState(() => _tekan = false),
      child: AnimatedScale(
        scale: _tekan ? 0.97 : 1,
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

class StatusPill extends StatelessWidget {
  const StatusPill({super.key, required this.teks, required this.ok});

  final String teks;
  final bool ok;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: ok ? AppColors.okBg : AppColors.warnBg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: ok ? const Color(0x330E9C6E) : const Color(0x33FF7A45),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: ok ? AppColors.ok : AppColors.warnFg,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            teks,
            style: TextStyle(
              color: ok ? AppColors.ok : AppColors.warnFg,
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}

class PilFilter extends StatelessWidget {
  const PilFilter({
    super.key,
    required this.opsi,
    required this.aktif,
    required this.onPilih,
  });

  final List<(String, String)> opsi;
  final String aktif;
  final ValueChanged<String> onPilih;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        itemCount: opsi.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final (kunci, teks) = opsi[i];
          final bool on = kunci == aktif;
          return Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(999),
              onTap: () => onPilih(kunci),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: on ? AppColors.ink : Colors.white,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: on ? AppColors.ink : AppColors.line,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x0F08191C),
                      blurRadius: 8,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Text(
                  teks,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                    color: on ? Colors.white : AppColors.subtle,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.judul,
    required this.sub,
  });

  final IconData icon;
  final String judul;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.brandTint, Colors.white],
                ),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: AppColors.line),
              ),
              child: Icon(icon, size: 40, color: AppColors.brand),
            ),
            const SizedBox(height: 22),
            Text(
              judul,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 7),
            Text(sub, textAlign: TextAlign.center, style: tMeta),
          ],
        ),
      ),
    );
  }
}

class ErrorState extends StatelessWidget {
  const ErrorState({super.key, required this.pesan});

  final String pesan;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.dangerTint, Colors.white],
                ),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: AppColors.line),
              ),
              child: const Icon(
                Icons.wifi_off_rounded,
                size: 40,
                color: AppColors.danger,
              ),
            ),
            const SizedBox(height: 18),
            Text(pesan, textAlign: TextAlign.center, style: tBody),
          ],
        ),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  const InfoRow({super.key, required this.icon, required this.teks});

  final IconData icon;
  final String teks;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          IconTile(
            icon: icon,
            size: 36,
            radius: 12,
            warna: AppColors.brandDeep,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              teks,
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.1,
                color: AppColors.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
