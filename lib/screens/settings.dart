import 'package:flutter/material.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets.dart';
import 'home_tabs.dart';
import 'records.dart';

/// G1 Settings (EN / BM)
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _demoStates(BuildContext context) {
    showAppSheet<void>(context, children: (sheet) => [
      Text('KEADAAN DEMO', style: anton(28)),
      gap(10),
      Text('Explore sample feedback states', style: inter(17, C.grey)),
      gap(16),
      AppButton('! Amaran sensor / Sensor alert', () {
        Navigator.pop(sheet);
        app.update(() => app.alert = true);
        goRoot(context, const DashboardScreen());
      }),
      gap(14),
      AppButton('Tiada sambungan / Connection error', () {
        Navigator.pop(sheet);
        push(context, const ErrorScreen());
      }, kind: Btn.text),
      gap(14),
      AppButton('Tiada tuaian / Empty harvests', () {
        Navigator.pop(sheet);
        push(context, const EmptyScreen());
      }, kind: Btn.text),
      gap(14),
      AppButton('Tutup / Close', () => Navigator.pop(sheet),
          kind: Btn.text),
    ]);
  }

  Widget _language(String label, bool malay) => AppButton(
    app.malay == malay ? '$label  ✓' : label,
        () => app.update(() => app.malay = malay),
    kind: app.malay == malay ? Btn.primary : Btn.white,
  );

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: app,
    builder: (context, _) {
      final bm = app.malay;
      return Screen(
        title: bm ? 'Tetapan' : 'Settings',
        subtitle: bm ? 'Settings' : 'Tetapan',
        back: true,
        tab: NavTab.records,
        children: [
          Text(bm ? 'IKUT KESELESAAN ANDA' : 'MAKE IT YOURS',
              style: anton(28)),
          gap(12),
          Box(children: [
            Text('Pak Amir • Kebun Seri',
                style: inter(22, C.ink, FontWeight.w600)),
            gap(14),
            Text('Akaun demo / Demo account', style: inter(16, C.grey)),
          ]),
          gap(14),
          Text(bm ? 'Bahasa / Language' : 'Language / Bahasa',
              style: inter(16, C.ink, FontWeight.w600)),
          gap(12),
          _language('Bahasa Melayu', true),
          gap(12),
          _language('English', false),
          gap(12),
          Box(children: [
            Row(children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(bm ? 'Peringatan tugasan' : 'Task reminders',
                        style: inter(17, C.ink, FontWeight.w600)),
                    gap(4),
                    Text(bm ? 'Task reminders' : 'Peringatan tugasan',
                        style: inter(14, C.grey)),
                  ],
                ),
              ),
              Switch(
                value: app.reminders,
                activeTrackColor: C.teal,
                inactiveTrackColor: C.handle,
                thumbColor: const WidgetStatePropertyAll(Colors.white),
                onChanged: (v) => app.update(() => app.reminders = v),
              ),
            ]),
          ]),
          gap(12),
          NavRow(
              'Lihat keadaan demo / Demo states',
              'Amaran, ralat & kosong / Alert, error, empty',
                  () => _demoStates(context),
              titleSize: 17),
          gap(14),
          Text(
              'Versi / Version 1.0 • Sample data\nNo payments. No live data.',
              style: inter(14, C.grey, FontWeight.w400, 1.35)),
        ],
      );
    },
  );
}

/// H1 Error
class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key});

  @override
  Widget build(BuildContext context) => Screen(
    title: 'Tiada sambungan',
    subtitle: 'Connection error',
    back: true,
    children: [
      Box(color: C.yellow, padding: const EdgeInsets.all(20), children: [
        Text('!', style: anton(64)),
        gap(14),
        Text('TAK DAPAT DISAMBUNG', style: anton(28)),
        gap(10),
        Text('Unable to connect',
            style: inter(20, C.ink, FontWeight.w600)),
      ]),
      gap(20),
      Text('Bacaan terakhir masih selamat.\nData baharu belum diterima.',
          style: inter(19, C.ink, FontWeight.w400, 1.35)),
      gap(18),
      Text('Your last readings are saved.\nNew data is not available.',
          style: inter(17, C.grey, FontWeight.w400, 1.35)),
      gap(18),
      Text('Last sample: 09:40 • Sample data', style: inter(14, C.grey)),
      gap(20),
      AppButton('Cuba lagi / Try again',
              () => goRoot(context, const DashboardScreen())),
      gap(20),
      AppButton('Kembali / Back to dashboard',
              () => goRoot(context, const DashboardScreen()),
          kind: Btn.white),
    ],
  );
}
