import 'package:flutter/material.dart';
import '../painters.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets.dart';
import 'home_tabs.dart';

void _enterDemo(BuildContext context) {
  app.reset();
  goRoot(context, const DashboardScreen());
}

/// A1 Welcome
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Screen(
    header: false,
    children: [
      const Center(child: Wordmark(58)),
      gap(24),
      Text('Dari Kolam ke Pembeli',
          textAlign: TextAlign.center,
          style: inter(18, C.teal, FontWeight.w600)),
      gap(26),
      const Center(child: FishArt()),
      gap(26),
      Text('IKAN SIHAT.\nTANAMAN SEGAR.', style: anton(34, C.ink, 1.37)),
      gap(20),
      Text('Jaga kolam dan tanaman,\nkongsi hasil dengan pembeli.',
          style: inter(18, C.ink, FontWeight.w400, 1.33)),
      gap(20),
      Text('Fish, plants and buyers. All together.',
          style: inter(16, C.grey)),
      gap(20),
      AppButton('Mula / Get started',
              () => push(context, const LoginScreen())),
      gap(20),
      AppButton('Lihat demo / Explore demo', () => _enterDemo(context),
          kind: Btn.white),
      gap(20),
      Text('BM + English  •  Sample data only', style: inter(14, C.grey)),
    ],
  );
}

/// A2 Login
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) => Screen(
    title: 'Log masuk',
    subtitle: 'Login',
    back: true,
    children: [
      Text('SELAMAT KEMBALI', style: anton(32)),
      gap(14),
      Text('Masuk dengan satu ketikan.\nOne tap to explore your farm.',
          style: inter(18, C.grey, FontWeight.w400, 1.33)),
      gap(16),
      Box(children: [
        Text('AKAUN DEMO / DEMO ACCOUNT',
            style: inter(13, C.teal, FontWeight.w700)),
        gap(14),
        Text('Pak Amir', style: inter(24, C.ink, FontWeight.w700)),
        gap(14),
        Text('Kebun Seri • Shah Alam', style: inter(16, C.grey)),
        gap(14),
        Text(
            'Tiada kata laluan diperlukan.\nNo password needed for this demo.',
            style: inter(16, C.ink, FontWeight.w400, 1.38)),
      ]),
      gap(18),
      AppButton('Masuk demo / Enter demo', () => _enterDemo(context)),
      gap(18),
      Box(color: const Color(0xFFE4F1EA), children: [
        Text('✓ Selamat untuk dicuba',
            style: inter(18, C.teal, FontWeight.w600)),
        gap(10),
        Text('Sample data. No live sensors, real orders or payments.',
            style: inter(16, C.ink, FontWeight.w400, 1.38)),
      ]),
      gap(20),
      Text('Bahasa / Language', style: inter(16, C.ink, FontWeight.w600)),
      gap(18),
      ListenableBuilder(
        listenable: app,
        builder: (_, __) => AppButton(
          'Bahasa Melayu  /  English',
              () => app.update(() => app.malay = !app.malay),
          kind: Btn.white,
        ),
      ),
    ],
  );
}
