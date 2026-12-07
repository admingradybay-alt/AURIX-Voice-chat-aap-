// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'config/aurix_brand_config.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AurixApp());
}

class AurixApp extends StatelessWidget {
  const AurixApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: AurixBrandConfig.appName,
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AurixBrandConfig.background,
      colorScheme: const ColorScheme.dark(
        primary: AurixBrandConfig.gold,
        secondary: AurixBrandConfig.purple,
        surface: AurixBrandConfig.surface,
      ),
      useMaterial3: true,
    ),
    home: const SplashScreen(),
  );
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController glow;
  late final AnimationController entrance;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    glow = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat();
    entrance = AnimationController(vsync: this, duration: AurixBrandConfig.animationDuration)..forward();
    _navigationTimer = Timer(AurixBrandConfig.splashDuration, () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 650),
        pageBuilder: (_, animation, __) => const WelcomeScreen(),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(opacity: animation, child: child),
      ));
    });
  }

  @override
  void dispose() { _navigationTimer?.cancel(); glow.dispose(); entrance.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: AnimatedBuilder(
      animation: Listenable.merge([glow, entrance]),
      builder: (context, _) {
        final pulse = .5 + .5 * math.sin(glow.value * math.pi * 2);
        return Stack(children: [
          const _AurixBackdrop(),
          Positioned(top: -85, left: -95, child: _GlowOrb(size: 260, color: AurixBrandConfig.purple.withValues(alpha: .2))),
          Positioned(bottom: 110, right: -100, child: _GlowOrb(size: 270, color: AurixBrandConfig.gold.withValues(alpha: .09))),
          SafeArea(child: Column(children: [
            const Spacer(flex: 3),
            Transform.scale(
              scale: .82 + .18 * Curves.easeOutBack.transform(entrance.value),
              child: _Emblem(glow: pulse),
            ),
            const SizedBox(height: 22),
            const Text(AurixBrandConfig.appName, style: TextStyle(fontSize: 44, letterSpacing: 7, fontWeight: FontWeight.w900, color: AurixBrandConfig.goldLight, shadows: [Shadow(color: AurixBrandConfig.gold, blurRadius: 22)])),
            const SizedBox(height: 7),
            const Text(AurixBrandConfig.tagline, style: TextStyle(color: AurixBrandConfig.goldLight, fontSize: 15, letterSpacing: 1)),
            const SizedBox(height: 15),
            const Text('Talk  •  Chat  •  Share  •  Grow', style: TextStyle(color: AurixBrandConfig.textSecondary, fontSize: 12)),
            const Spacer(flex: 3),
            Container(width: 190, height: 4, decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(9)), child: Align(alignment: Alignment.centerLeft, child: FractionallySizedBox(widthFactor: .35 + pulse * .65, child: DecoratedBox(decoration: BoxDecoration(gradient: const LinearGradient(colors: [AurixBrandConfig.gold, AurixBrandConfig.goldLight]), borderRadius: BorderRadius.circular(9), boxShadow: [BoxShadow(color: AurixBrandConfig.gold.withValues(alpha: .7), blurRadius: 12)]))))),
            const SizedBox(height: 22),
            const Text(AurixBrandConfig.splashFooter, style: TextStyle(color: AurixBrandConfig.textSecondary, fontSize: 12)),
            const SizedBox(height: 32),
          ])),
        ]);
      },
    ),
  );
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(children: [
      const _AurixBackdrop(),
      Positioned(top: -90, right: -85, child: _GlowOrb(size: 260, color: AurixBrandConfig.purple.withValues(alpha: .22))),
      SafeArea(child: LayoutBuilder(builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(25, 24, 25, 25),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight - 49),
          child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const SizedBox(height: 8),
            Column(children: [
              const _Emblem(glow: .8, size: 132),
              const SizedBox(height: 28),
              const Text(AurixBrandConfig.welcomeTitle, textAlign: TextAlign.center, style: TextStyle(color: AurixBrandConfig.goldLight, fontSize: 28, fontWeight: FontWeight.w800, shadows: [Shadow(color: AurixBrandConfig.gold, blurRadius: 15)])),
              const SizedBox(height: 8),
              const Text(AurixBrandConfig.welcomeSubtitle, style: TextStyle(color: AurixBrandConfig.textSecondary, fontSize: 15)),
              const SizedBox(height: 42),
              if (AurixBrandConfig.showGoogleButton) _GoldButton(label: AurixBrandConfig.googleButtonLabel, icon: const _GoogleMark(), onTap: () => _demoMessage(context)),
              if (AurixBrandConfig.showGoogleButton && AurixBrandConfig.showAurixIdButton) const SizedBox(height: 14),
              if (AurixBrandConfig.showAurixIdButton) _OutlineButton(label: AurixBrandConfig.idButtonLabel, icon: Icons.badge_outlined, onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AurixIdLoginScreen()))),
            ]),
            if (AurixBrandConfig.showLegalLinks) Padding(
              padding: const EdgeInsets.only(top: 40),
              child: Wrap(alignment: WrapAlignment.center, children: [
                const Text('By continuing, you agree to our ', style: TextStyle(color: AurixBrandConfig.textSecondary, fontSize: 11)),
                const _LegalText(AurixBrandConfig.termsLabel),
                const Text(' & ', style: TextStyle(color: AurixBrandConfig.textSecondary, fontSize: 11)),
                const _LegalText(AurixBrandConfig.privacyLabel),
              ]),
            ),
          ]),
        ),
      ))),
    ]),
  );

  static void _demoMessage(BuildContext context) => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Google sign-up is a UI preview. Authentication is not connected yet.')));
}

class AurixIdLoginScreen extends StatefulWidget {
  const AurixIdLoginScreen({super.key});
  @override
  State<AurixIdLoginScreen> createState() => _AurixIdLoginScreenState();
}

class _AurixIdLoginScreenState extends State<AurixIdLoginScreen> {
  final id = TextEditingController();
  final password = TextEditingController();
  bool remember = true;
  bool obscure = true;

  @override
  void dispose() { id.dispose(); password.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(backgroundColor: Colors.transparent, foregroundColor: AurixBrandConfig.textPrimary, elevation: 0),
    body: Stack(children: [
      const _AurixBackdrop(),
      SafeArea(child: Center(child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 10, 24, 32),
        child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 430), child: Column(children: [
          const Icon(Icons.workspace_premium, color: AurixBrandConfig.goldLight, size: 36),
          const SizedBox(height: 6),
          const Text(AurixBrandConfig.appName, style: TextStyle(color: AurixBrandConfig.gold, fontSize: 34, fontWeight: FontWeight.w900, letterSpacing: 4)),
          const SizedBox(height: 7),
          const Text(AurixBrandConfig.tagline, style: TextStyle(color: AurixBrandConfig.goldLight, fontSize: 12)),
          const SizedBox(height: 35),
          const Text(AurixBrandConfig.idLoginTitle, style: TextStyle(color: AurixBrandConfig.textPrimary, fontSize: 21, fontWeight: FontWeight.w700)),
          const SizedBox(height: 24),
          _AurixField(controller: id, hint: AurixBrandConfig.idHint, icon: Icons.person_outline),
          const SizedBox(height: 13),
          _AurixField(controller: password, hint: AurixBrandConfig.passwordHint, icon: Icons.lock_outline, obscure: obscure, suffix: IconButton(onPressed: () => setState(() => obscure = !obscure), icon: Icon(obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: AurixBrandConfig.textSecondary))),
          const SizedBox(height: 10),
          Row(children: [
            if (AurixBrandConfig.showRememberMe) Expanded(child: CheckboxListTile(contentPadding: EdgeInsets.zero, dense: true, value: remember, activeColor: AurixBrandConfig.purple, onChanged: (value) => setState(() => remember = value ?? false), title: const Text(AurixBrandConfig.rememberMeLabel, style: TextStyle(color: AurixBrandConfig.textSecondary, fontSize: 12)))),
            if (AurixBrandConfig.showForgotPassword) TextButton(onPressed: _preview, child: const Text(AurixBrandConfig.forgotPasswordLabel, style: TextStyle(color: AurixBrandConfig.goldLight, fontSize: 12))),
          ]),
          const SizedBox(height: 15),
          SizedBox(width: double.infinity, height: 56, child: ElevatedButton(onPressed: _preview, style: ElevatedButton.styleFrom(backgroundColor: AurixBrandConfig.gold, foregroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))), child: const Text('Login  →', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)))),
        ])),
      ))),
    ]),
  );

  void _preview() => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Login is a UI preview. Authentication will be connected later.')));
}

class _AurixField extends StatelessWidget {
  const _AurixField({required this.controller, required this.hint, required this.icon, this.obscure = false, this.suffix});
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscure;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    obscureText: obscure,
    style: const TextStyle(color: AurixBrandConfig.textPrimary),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AurixBrandConfig.textSecondary, fontSize: 13),
      prefixIcon: Icon(icon, color: AurixBrandConfig.textSecondary),
      suffixIcon: suffix,
      filled: true,
      fillColor: AurixBrandConfig.surface.withValues(alpha: .88),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 17),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: const BorderSide(color: AurixBrandConfig.border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: const BorderSide(color: AurixBrandConfig.gold, width: 1.4)),
    ),
  );
}

class _AurixBackdrop extends StatelessWidget {
  const _AurixBackdrop();
  @override
  Widget build(BuildContext context) => const Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(gradient: RadialGradient(center: Alignment(0, -.65), radius: 1.2, colors: [Color(0xFF351052), Color(0xFF160A22), AurixBrandConfig.background], stops: [0, .46, 1]))));
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.color});
  final double size;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: [BoxShadow(color: color, blurRadius: 85, spreadRadius: 18)]));
}

class _Emblem extends StatelessWidget {
  const _Emblem({required this.glow, this.size = 174});
  final double glow;
  final double size;
  @override
  Widget build(BuildContext context) => Container(
    width: size, height: size,
    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AurixBrandConfig.gold.withValues(alpha: .75), width: 1.5), gradient: const RadialGradient(colors: [Color(0xFF39115B), Color(0xFF10091B)]), boxShadow: [BoxShadow(color: AurixBrandConfig.gold.withValues(alpha: .15 + glow * .18), blurRadius: 34, spreadRadius: 3), BoxShadow(color: AurixBrandConfig.purple.withValues(alpha: .25), blurRadius: 42, spreadRadius: 6)]),
    child: Stack(alignment: Alignment.center, children: [
      Positioned(top: size * .08, child: Icon(Icons.workspace_premium, color: AurixBrandConfig.goldLight, size: size * .22)),
      Padding(padding: EdgeInsets.only(top: size * .13), child: Text(AurixBrandConfig.logoMark, style: TextStyle(fontSize: size * .59, height: 1, fontWeight: FontWeight.w900, fontStyle: FontStyle.italic, color: AurixBrandConfig.gold, shadows: const [Shadow(color: AurixBrandConfig.gold, blurRadius: 20)]))),
    ]),
  );
}

class _GoldButton extends StatelessWidget {
  const _GoldButton({required this.label, required this.icon, required this.onTap});
  final String label;
  final Widget icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => SizedBox(width: double.infinity, height: 58, child: ElevatedButton.icon(onPressed: onTap, icon: icon, label: Text(label, style: const TextStyle(color: Color(0xFF1A1010), fontWeight: FontWeight.w800, fontSize: 15)), style: ElevatedButton.styleFrom(backgroundColor: AurixBrandConfig.gold, foregroundColor: Colors.black, elevation: 9, shadowColor: AurixBrandConfig.gold.withValues(alpha: .35), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)))));
}

class _OutlineButton extends StatelessWidget {
  const _OutlineButton({required this.label, required this.icon, required this.onTap});
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => SizedBox(width: double.infinity, height: 58, child: OutlinedButton.icon(onPressed: onTap, icon: Icon(icon, color: AurixBrandConfig.goldLight), label: Text(label, style: const TextStyle(color: AurixBrandConfig.textPrimary, fontWeight: FontWeight.w700, fontSize: 15)), style: OutlinedButton.styleFrom(side: const BorderSide(color: AurixBrandConfig.border, width: 1.2), backgroundColor: AurixBrandConfig.surface.withValues(alpha: .72), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)))));
}

class _GoogleMark extends StatelessWidget {
  const _GoogleMark();
  @override
  Widget build(BuildContext context) => const Text('G', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, color: Color(0xFF4285F4)));
}

class _LegalText extends StatelessWidget {
  const _LegalText(this.value);
  final String value;
  @override
  Widget build(BuildContext context) => Text(value, style: const TextStyle(color: AurixBrandConfig.goldLight, fontSize: 11, decoration: TextDecoration.underline, decorationColor: AurixBrandConfig.goldLight));
}