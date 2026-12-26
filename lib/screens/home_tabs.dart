import 'package:flutter/material.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets.dart';

Widget _listen(Widget Function() build) =>
    ListenableBuilder(listenable: app, builder: (_, __) => build());

const _sensorNote = 'Sensor • Sample data • 09:40';

/// B1 Dashboard (good and alert)
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  Widget _metric(String value, String label) => Expanded(
    child: Box(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      children: [
        Text(value, style: anton(36, C.teal)),
        gap(2),
        Text(label, style: inter(15, C.grey)),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => _listen(() => Screen(
    title: 'Dashboard',
    subtitle: 'Ringkasan ladang',
    gear: true,
    tab: NavTab.dashboard,
    children: [
      Text('PAGI, PAK AMIR', style: anton(30)),
      Text('Isnin, 16 Jun 2025 • Shah Alam', style: inter(15, C.grey)),
      gap(12),
      Box(color: app.alert ? C.yellow : C.green, children: [
        StatusChip(alert: app.alert),
        gap(10),
        Text(
            app.alert
                ? 'Oksigen rendah di Sistem A'
                : 'Semuanya dalam keadaan baik',
            style: inter(19, C.ink, FontWeight.w600)),
        gap(10),
        Text(
            app.alert
                ? 'Low oxygen • Check the air pump.'
                : 'Your fish and plants are doing well.',
            style: inter(17)),
      ]),
      gap(12),
      Row(children: [
        _metric(app.oxygen, 'Oksigen • mg/L'),
        const SizedBox(width: 12),
        _metric('6.8', 'pH air / Water'),
      ]),
      gap(12),
      Text(_sensorNote, style: inter(12, C.grey)),
      gap(12),
      NavRow('Sistem A / System A', '80 tilapia • 48 pak choy',
              () => push(context, const SystemDetailsScreen())),
      gap(12),
      NavRow('2 tugasan hari ini / Tasks', 'Beri makan & periksa pam',
              () => goRoot(context, const TasksScreen())),
      gap(12),
      AppButton(
          app.alert
              ? 'Periksa sistem / Check system'
              : 'Lihat sistem / View system',
              () => push(context, const SystemDetailsScreen())),
    ],
  ));
}

/// C1 System list
class SystemListScreen extends StatelessWidget {
  const SystemListScreen({super.key});

  Widget _count(String value, String label) => Expanded(
    child: Box(
      color: C.bg,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      children: [
        Text(value, style: anton(30)),
        Text(label, style: inter(14, C.grey)),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => _listen(() => Screen(
    title: 'Sistem saya',
    subtitle: 'My systems',
    gear: true,
    tab: NavTab.system,
    children: [
      Text('SATU SISTEM, DUA HASIL', style: anton(28)),
      gap(6),
      Text('Ikan + tanaman dalam satu pandangan.\nFish + plants, one view.',
          style: inter(16, C.grey, FontWeight.w400, 1.3)),
      gap(12),
      Box(children: [
        StatusChip(alert: app.alert),
        gap(12),
        Text('SISTEM A', style: anton(28)),
        gap(8),
        Text('Tilapia + Pak choy',
            style: inter(18, C.teal, FontWeight.w600)),
        gap(10),
        Row(children: [
          _count('80', 'ekor / fish'),
          const SizedBox(width: 14),
          _count('48', 'pokok / plants'),
        ]),
        gap(12),
        Text('pH 6.8  •  28°C  •  O₂ ${app.oxygen} mg/L',
            style: inter(16)),
        gap(10),
        Text(_sensorNote, style: inter(12, C.grey)),
        gap(10),
        AppButton('Buka sistem / Open system',
                () => push(context, const SystemDetailsScreen())),
      ]),
      gap(10),
      Box(color: C.yellow, padding: const EdgeInsets.all(14), children: [
        Text('7 HARI LAGI / DAYS TO GO', style: anton(22)),
        gap(6),
        Text(
            'Anggaran tuaian pak choy: 23 Jun.\nEstimated harvest: 23 Jun.',
            style: inter(16, C.ink, FontWeight.w400, 1.35)),
      ]),
    ],
  ));
}

/// C2 System details (good and alert)
class SystemDetailsScreen extends StatelessWidget {
  const SystemDetailsScreen({super.key});

  Widget _bed(Color color, String title, String body, Color titleColor) => Box(
    color: color,
    padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
    children: [
      Text(title, style: anton(19, titleColor)),
      Text(body, style: inter(16)),
    ],
  );

  @override
  Widget build(BuildContext context) => _listen(() {
    final reading = inter(17, C.ink, FontWeight.w600);
    final flow = inter(14, C.teal, FontWeight.w600);
    return Screen(
      title: 'Sistem A',
      subtitle: 'System details',
      back: true,
      tab: NavTab.system,
      children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          StatusChip(alert: app.alert),
          const SizedBox(width: 8),
          Text('Sample data', style: inter(12, C.grey)),
        ]),
        gap(10),
        Box(padding: const EdgeInsets.all(14), children: [
          _bed(C.green, 'BATAS TANAMAN / GROW BED',
              '48 pak choy • Hari / Day 28', C.ink),
          gap(8),
          Row(children: [
            Text('↑ Air bersih / Clean water', style: flow),
            const SizedBox(width: 18),
            Text('↓ Nutrien', style: flow),
          ]),
          gap(6),
          _bed(C.tank, 'TANGKI IKAN / FISH TANK', '80 tilapia • 500 L',
              C.teal),
          gap(8),
          Text('Pam / Pump  →  Penapis / Filter  →  Batas',
              style: inter(13, C.grey)),
        ]),
        gap(10),
        Box(
            color: app.alert ? C.yellow : Colors.white,
            padding: const EdgeInsets.all(14),
            children: [
              Text('BACAAN AIR / WATER', style: anton(22)),
              gap(8),
              Row(children: [
                Text('pH 6.8', style: reading),
                const SizedBox(width: 36),
                Text('Suhu / Temp 28°C', style: reading),
              ]),
              gap(9),
              Text(
                  '${app.alert ? '! ' : ''}Oksigen / Oxygen ${app.oxygen} mg/L',
                  style: reading),
              gap(10),
              Text(
                  app.alert
                      ? '! Rendah / Low • Periksa pam / Check pump'
                      : '✓ Dalam julat / Within range',
                  style: inter(16, app.alert ? C.brown : C.greenText)),
              gap(8),
              Text(_sensorNote, style: inter(12, C.grey)),
            ]),
        gap(10),
        AppButton('Lihat tugasan / View tasks',
                () => goRoot(context, const TasksScreen())),
      ],
    );
  });
}

/// D1 Tasks and D2 Done + toast
class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) => _listen(() {
    final done = app.feedDone;
    return Screen(
      title: 'Tugasan',
      subtitle: 'Tasks',
      gear: true,
      tab: NavTab.tasks,
      children: [
        Text('HARI INI / TODAY', style: anton(30)),
        gap(10),
        Box(color: C.green, padding: const EdgeInsets.all(14), children: [
          Text(
              done
                  ? '1 daripada 2 selesai / 1 of 2 done'
                  : '0 daripada 2 selesai / 0 of 2 done',
              style: inter(17, C.ink, FontWeight.w600)),
          gap(8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: done ? .5 : 0,
              minHeight: 8,
              color: C.teal,
              backgroundColor: C.greenTrack,
            ),
          ),
        ]),
        gap(12),
        Box(color: done ? C.greenDone : Colors.white, children: [
          Text('${done ? '✓' : '◯'} Beri makan ikan', style: anton(22)),
          gap(7),
          Text('Feed the fish • Sistem A', style: inter(16, C.grey)),
          gap(10),
          Text(
              done
                  ? 'Selesai pada 09:41 / Done at 09:41'
                  : '09:00 • Pelet / Feed 200 g',
              style: inter(16)),
          gap(9),
          AppButton(
            done ? 'Batal selesai / Undo' : 'Tandakan siap / Mark done',
                () => app.update(() => app.feedDone = !done),
            kind: done ? Btn.white : Btn.primary,
          ),
        ]),
        gap(12),
        NavRow('○ Periksa pam udara', 'Check air pump • 10:00',
                () => push(context, const SystemDetailsScreen()),
            titleSize: 17),
        gap(12),
        if (done)
          const Toast('✓ Tugasan disimpan / Task saved',
              'Kerja bagus, Pak Amir! / Nicely done!')
        else
          Box(
              color: C.yellow,
              padding: const EdgeInsets.all(14),
              children: [
                Text('TIP HARI INI / TODAY’S TIP', style: anton(19)),
                gap(5),
                Text(
                    'Periksa aliran air sebelum memberi makan.\nCheck water flow before feeding.',
                    style: inter(16, C.ink, FontWeight.w400, 1.35)),
              ]),
      ],
    );
  });
}

/// E1 Weather + alert
class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  Widget _hour(String time, String icon, String temp) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(time, style: inter(14, C.grey, FontWeight.w600)),
        gap(8),
        Text(icon, style: const TextStyle(fontSize: 24, height: 1.2)),
        gap(8),
        Text(temp, style: inter(20, C.ink, FontWeight.w700)),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => Screen(
    title: 'Cuaca',
    subtitle: 'Weather',
    gear: true,
    tab: NavTab.weather,
    children: [
      Text('SHAH ALAM', style: anton(28)),
      gap(6),
      Text('Weather • Sample data • 09:40', style: inter(14, C.grey)),
      gap(12),
      Box(color: C.teal, padding: const EdgeInsets.all(18), children: [
        Row(children: [
          const Text('☂️', style: TextStyle(fontSize: 52)),
          const SizedBox(width: 24),
          Text('30°', style: anton(62, Colors.white, 1.2)),
        ]),
        gap(6),
        Text('Hujan ringan / Light rain',
            style: inter(20, Colors.white, FontWeight.w600)),
        gap(8),
        Text('Terasa / Feels 34° • Lembap / Humidity 82%',
            style: inter(14, Colors.white)),
      ]),
      gap(12),
      Box(color: C.yellow, children: [
        Text('! HUJAN LEBAT / HEAVY RAIN', style: anton(22)),
        gap(6),
        Text('14:00–17:00 • Lindungi pam dan periksa limpahan tangki.',
            style: inter(17, C.ink, FontWeight.w400, 1.35)),
        gap(8),
        Text('Cover the pump. Check tank overflow.', style: inter(16)),
      ]),
      gap(12),
      Box(children: [
        Row(children: [
          _hour('12:00', '☁️', '31°'),
          _hour('14:00', '☂️', '29°'),
          _hour('16:00', '☂️', '28°'),
        ]),
      ]),
      gap(12),
      AppButton('Semak tugasan / Check tasks',
              () => goRoot(context, const TasksScreen())),
    ],
  );
}
