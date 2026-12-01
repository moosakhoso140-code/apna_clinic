import 'package:flutter/material.dart';
import 'package:medical/login.dart';
import 'cardiologist.dart';
import 'premiumDashborad.dart';
import 'doctors.dart';

import 'help.dart';
import 'homescreen.dart';
import 'registration.dart';
import 'vision.dart';
import 'dental.dart';
import 'medcine.dart';
import 'appoinments.dart';
import 'package:flutter/material.dart';
import 'package:medical/login.dart';
import 'registration.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Medical AI Assistant',
      themeMode: ThemeMode.system,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: _Pal.light.bg,
        colorScheme: ColorScheme.fromSeed(seedColor: _Pal.light.accent),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: _Pal.dark.bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _Pal.dark.accent,
          brightness: Brightness.dark,
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}

/// Colour tokens for light and dark mode.
class _Pal {
  final Color bg, surface, ink, muted, border, accent, accentSoft, alert;
  const _Pal({
    required this.bg,
    required this.surface,
    required this.ink,
    required this.muted,
    required this.border,
    required this.accent,
    required this.accentSoft,
    required this.alert,
  });

  static const light = _Pal(
    bg: Color(0xFFF4F8F6),
    surface: Colors.white,
    ink: Color(0xFF0B2B2A),
    muted: Color(0xFF5B7270),
    border: Color(0xFFDCE7E3),
    accent: Color(0xFF0F766E),
    accentSoft: Color(0xFFD5EFE8),
    alert: Color(0xFFE5533F),
  );

  static const dark = _Pal(
    bg: Color(0xFF0A1514),
    surface: Color(0xFF12211F),
    ink: Color(0xFFEAF5F2),
    muted: Color(0xFF93AAA6),
    border: Color(0xFF223634),
    accent: Color(0xFF2DD4BF),
    accentSoft: Color(0xFF123B37),
    alert: Color(0xFFFF7A66),
  );

  static _Pal of(BuildContext c) =>
      Theme.of(c).brightness == Brightness.dark ? dark : light;
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _login(BuildContext c) => Navigator.push(
      c, MaterialPageRoute(builder: (_) => const LoginScreen()));

  void _signUp(BuildContext c) => Navigator.push(
      c, MaterialPageRoute(builder: (_) => const RegistrationScreen()));

  @override
  Widget build(BuildContext context) {
    final p = _Pal.of(context);

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, box) {
            final wide = box.maxWidth >= 900;
            final pad = wide ? 40.0 : 20.0;

            final copy = _Copy(p: p, wide: wide, onLogin: () => _login(context), onSignUp: () => _signUp(context));
            final hero = _Hero(p: p);

            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: pad, vertical: 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: box.maxHeight - 48),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1120),
                    child: wide
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(flex: 11, child: copy),
                              const SizedBox(width: 56),
                              Expanded(flex: 10, child: hero),
                            ],
                          )
                        : Column(
                            children: [
                              hero,
                              const SizedBox(height: 28),
                              copy,
                            ],
                          ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ───────────────────────── Text + actions ─────────────────────────

class _Copy extends StatelessWidget {
  final _Pal p;
  final bool wide;
  final VoidCallback onLogin, onSignUp;
  const _Copy({required this.p, required this.wide, required this.onLogin, required this.onSignUp});

  @override
  Widget build(BuildContext context) {
    final align = wide ? CrossAxisAlignment.start : CrossAxisAlignment.center;
    final textAlign = wide ? TextAlign.left : TextAlign.center;

    return Column(
      crossAxisAlignment: align,
      children: [
        // Brand
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: p.accent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.add_rounded, color: Colors.white, size: 26),
            ),
            const SizedBox(width: 10),
            Text('Apna Clinic',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: p.ink,
                    letterSpacing: -0.2)),
          ],
        ),
        SizedBox(height: wide ? 40 : 24),

        // Headline
        Text(
          'See a doctor and get your lab tests, all online.',
          textAlign: textAlign,
          style: TextStyle(
            fontSize: wide ? 50 : 32,
            height: 1.08,
            fontWeight: FontWeight.w800,
            letterSpacing: wide ? -1.6 : -1.0,
            color: p.ink,
          ),
        ),
        const SizedBox(height: 16),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Text(
            'Get an instant AI check, talk to a certified doctor on video, and keep track of your vitals at any hour.',
            textAlign: textAlign,
            style: TextStyle(fontSize: 16, height: 1.55, color: p.muted),
          ),
        ),
        const SizedBox(height: 28),

        // Actions
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: wide ? WrapAlignment.start : WrapAlignment.center,
          children: [
            SizedBox(
              width: wide ? 190 : double.infinity,
              height: 54,
              child: FilledButton(
                onPressed: onLogin,
                style: FilledButton.styleFrom(
                  backgroundColor: p.accent,
                  foregroundColor: p.bg,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                child: const Text('Get started'),
              ),
            ),
            SizedBox(
              width: wide ? 190 : double.infinity,
              height: 54,
              child: OutlinedButton(
                onPressed: onSignUp,
                style: OutlinedButton.styleFrom(
                  foregroundColor: p.ink,
                  side: BorderSide(color: p.border, width: 1.5),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                child: const Text('Create account'),
              ),
            ),
          ],
        ),
        SizedBox(height: wide ? 44 : 32),

        // Features
        Container(
          decoration: BoxDecoration(
            color: p.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: p.border),
          ),
          child: Column(
            children: [
              _FeatureRow(p: p, icon: Icons.psychology_outlined, color: p.accent,
                  title: 'AI analysis', subtitle: 'Describe your symptoms and get a first check in seconds'),
              Divider(height: 1, color: p.border),
              _FeatureRow(p: p, icon: Icons.videocam_outlined, color: const Color(0xFF3B82F6),
                  title: 'Video visits', subtitle: 'Talk to one of 500+ verified doctors'),
              Divider(height: 1, color: p.border),
              _FeatureRow(p: p, icon: Icons.monitor_heart_outlined, color: p.alert,
                  title: 'Live vitals', subtitle: 'Heart rate and readings tracked 24/7'),
            ],
          ),
        ),
      ],
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final _Pal p;
  final IconData icon;
  final Color color;
  final String title, subtitle;
  const _FeatureRow({required this.p, required this.icon, required this.color, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: p.ink)),
                const SizedBox(height: 2),
                Text(subtitle,
                    style: TextStyle(fontSize: 13, height: 1.35, color: p.muted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────── Hero ─────────────────────────

class _Hero extends StatelessWidget {
  final _Pal p;
  const _Hero({required this.p});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: AspectRatio(
          aspectRatio: 1,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Image
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(36),
                    color: p.accentSoft,
                    boxShadow: [
                      BoxShadow(
                        color: p.accent.withOpacity(0.18),
                        blurRadius: 40,
                        offset: const Offset(0, 20),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(36),
                    child: Image.asset(
                      'image.png',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Center(
                        child: Icon(Icons.health_and_safety_rounded,
                            size: 96, color: p.accent),
                      ),
                    ),
                  ),
                ),
              ),

              // AI badge (top left)
              Positioned(
                top: 18,
                left: -10,
                child: _Badge(
                  p: p,
                  icon: Icons.verified_rounded,
                  color: p.accent,
                  label: 'AI diagnosis',
                  value: '99.4% precision',
                ),
              ),

              // Live heart-rate panel (bottom)
              Positioned(
                left: 16,
                right: 16,
                bottom: 16,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  decoration: BoxDecoration(
                    color: p.surface.withOpacity(0.94),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: p.border),
                  ),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(children: [
                            Icon(Icons.favorite_rounded, size: 14, color: p.alert),
                            const SizedBox(width: 6),
                            Text('Heart rate',
                                style: TextStyle(fontSize: 12, color: p.muted)),
                          ]),
                          const SizedBox(height: 2),
                          RichText(
                            text: TextSpan(
                              style: TextStyle(color: p.ink),
                              children: const [
                                TextSpan(
                                    text: '72',
                                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
                                TextSpan(
                                    text: ' bpm',
                                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: _EcgLine(color: p.alert),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final _Pal p;
  final IconData icon;
  final Color color;
  final String label, value;
  const _Badge({required this.p, required this.icon, required this.color, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 14, 8),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: p.border),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 16, offset: const Offset(0, 6)),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(color: color.withOpacity(0.14), shape: BoxShape.circle),
            child: Icon(icon, size: 17, color: color),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: TextStyle(fontSize: 11, color: p.muted)),
              Text(value,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: p.ink)),
            ],
          ),
        ],
      ),
    );
  }
}

// ───────────────────────── Animated ECG line ─────────────────────────

class _EcgLine extends StatefulWidget {
  final Color color;
  const _EcgLine({required this.color});

  @override
  State<_EcgLine> createState() => _EcgLineState();
}

class _EcgLineState extends State<_EcgLine> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, __) => CustomPaint(painter: _EcgPainter(_c.value, widget.color)),
    );
  }
}

class _EcgPainter extends CustomPainter {
  final double t;
  final Color color;
  _EcgPainter(this.t, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    const beats = 2;
    final bw = size.width / beats;
    final mid = size.height * 0.55;
    final path = Path()..moveTo(0, mid);

    for (var i = 0; i < beats; i++) {
      final x = i * bw;
      void pt(double fx, double fy) =>
          path.lineTo(x + bw * fx, mid - size.height * fy);
      pt(.10, 0);
      pt(.16, .10);
      pt(.22, 0);
      pt(.34, 0);
      pt(.38, -.12);
      pt(.43, .45);
      pt(.48, -.22);
      pt(.53, 0);
      pt(.66, 0);
      pt(.74, .16);
      pt(.82, 0);
      pt(1, 0);
    }

    final metric = path.computeMetrics().first;
    final len = metric.length;
    final head = len * t;
    final tail = (head - len * 0.4).clamp(0.0, len);

    // faint full trace
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = color.withOpacity(0.18),
    );

    // bright moving segment
    canvas.drawPath(
      metric.extractPath(tail, head),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = color,
    );

    // leading dot
    final tangent = metric.getTangentForOffset(head);
    if (tangent != null) {
      canvas.drawCircle(tangent.position, 6, Paint()..color = color.withOpacity(0.25));
      canvas.drawCircle(tangent.position, 3.2, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(_EcgPainter old) => old.t != t || old.color != color;
}