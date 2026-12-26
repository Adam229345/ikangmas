import 'dart:async';
import 'package:flutter/material.dart';
import '../painters.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets.dart';
import 'harvest.dart';

/// F1 Records (and "Saved" toast)
class RecordsScreen extends StatefulWidget {
  const RecordsScreen({super.key, this.saved = false});
  final bool saved;

  @override
  State<RecordsScreen> createState() => _RecordsScreenState();
}

class _RecordsScreenState extends State<RecordsScreen> {
  late bool _toast = widget.saved;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (_toast) {
      _timer = Timer(const Duration(seconds: 3),
              () => setState(() => _toast = false));
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget _segment(String label, bool selected, VoidCallback onTap) => Expanded(
    child: AppButton(label, onTap,
        kind: selected ? Btn.primary : Btn.white),
  );

  @override
  Widget build(BuildContext context) => Screen(
    title: 'Rekod & Pasaran',
    subtitle: 'Records & Market',
    gear: true,
    tab: NavTab.records,
    overlay: Stack(children: [
      if (_toast)
        const Positioned(
          left: 20,
          right: 20,
          bottom: 90,
          child: Toast('✓ Rekod disimpan / Record saved',
              'Sample data • Demo only',
              bodySize: 14),
        ),
      Positioned(
        right: 20,
        bottom: 20,
        child: SizedBox(
          width: 56,
          height: 56,
          child: FloatingActionButton(
            heroTag: null,
            backgroundColor: C.teal,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: const CircleBorder(),
            tooltip: 'Tambah rekod / Add record',
            onPressed: () => push(context, const AddRecordScreen()),
            child: const Icon(Icons.add, size: 26),
          ),
        ),
      ),
    ]),
    children: [
      Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
            color: C.segment, borderRadius: BorderRadius.circular(14)),
        child: Row(children: [
          _segment('Rekod / Records', true, () {}),
          const SizedBox(width: 4),
          // The prototype has no Market screen; this opens the buyer view.
          _segment('Pasaran / Market', false,
                  () => push(context, const BuyerCardScreen())),
        ]),
      ),
      gap(14),
      Text('HASIL KEBUN ANDA', style: anton(30)),
      gap(10),
      Box(color: C.green, children: [
        Text('Sedia dirancang / Ready to plan',
            style: inter(18, C.ink, FontWeight.w600)),
        gap(6),
        Text('Pak choy • Sistem A', style: anton(22)),
        gap(8),
        Text('Anggaran / Expected: 23 Jun 2025\n48 pokok / plants',
            style: inter(16, C.ink, FontWeight.w400, 1.35)),
        gap(8),
        AppButton('Jana kad / Generate card',
                () => push(context, const CardPreviewScreen())),
      ]),
      gap(12),
      Text('REKOD TERKINI / RECENT', style: anton(20)),
      gap(12),
      NavRow('Bacaan air / Water reading', '16 Jun • pH 6.8 • 28°C',
              () => showRecordSheet(context, water: true),
          titleSize: 17),
      gap(12),
      NavRow('Makanan ikan / Fish feed', '16 Jun • 200 g • Sistem A',
              () => showRecordSheet(context, water: false),
          titleSize: 17),
      gap(12),
      Text('Sensor & order data • Sample data', style: inter(12, C.grey)),
    ],
  );
}

/// F2 Water / Feed record sheets
void showRecordSheet(BuildContext context, {required bool water}) {
  showAppSheet<void>(context, children: (sheet) => [
    Text(water ? 'BACAAN AIR' : 'MAKANAN IKAN', style: anton(28)),
    gap(10),
    Text('Sample record • Tap to save demo data', style: inter(17, C.grey)),
    gap(16),
    Box(color: C.green, children: [
      Text(
          water
              ? 'pH 6.8 • 28°C • O₂ ${app.oxygen} mg/L'
              : '200 g • Sistem A',
          style: inter(21, C.ink, FontWeight.w600)),
      gap(12),
      Text('16 Jun 2025 • 09:41\nSample data',
          style: inter(16, C.ink, FontWeight.w400, 1.35)),
    ]),
    gap(14),
    AppButton('Simpan / Save', () {
      Navigator.pop(sheet);
      goRoot(context, const RecordsScreen(saved: true));
    }),
    gap(14),
    AppButton('Batal / Cancel', () => Navigator.pop(sheet),
        kind: Btn.text),
  ]);
}

/// F2 Add record
class AddRecordScreen extends StatelessWidget {
  const AddRecordScreen({super.key});

  @override
  Widget build(BuildContext context) => Screen(
    title: 'Tambah rekod',
    subtitle: 'Add record',
    back: true,
    children: [
      Text('APA YANG DIREKOD?', style: anton(30)),
      gap(14),
      Text('What would you like to record?\nPilih satu / Choose one.',
          style: inter(18, C.grey, FontWeight.w400, 1.33)),
      gap(16),
      Box(color: C.green, children: [
        Text('TUAIAN / HARVEST', style: anton(22)),
        gap(8),
        Text(
            'Rancang hasil dan jana kad kesegaran.\nPlan your harvest and create a card.',
            style: inter(16, C.ink, FontWeight.w400, 1.38)),
        gap(10),
        AppButton('Pilih tuaian / Choose harvest',
                () => push(context, const RecordHarvestScreen())),
      ]),
      gap(16),
      NavRow(
          'Bacaan air / Water reading',
          'pH, suhu & oksigen / Water quality',
              () => showRecordSheet(context, water: true),
          titleSize: 17),
      gap(16),
      NavRow('Makanan / Feed', 'Jumlah pelet / Feed amount',
              () => showRecordSheet(context, water: false),
          titleSize: 17),
      gap(18),
      Text(
          'Tiada menaip panjang. Pilih dan simpan.\nNo long forms. Just select and save.',
          style: inter(15, C.grey, FontWeight.w400, 1.45)),
    ],
  );
}

/// H2 Empty
class EmptyScreen extends StatelessWidget {
  const EmptyScreen({super.key});

  @override
  Widget build(BuildContext context) => Screen(
    title: 'Rekod tuaian',
    subtitle: 'Harvest records',
    back: true,
    tab: NavTab.records,
    children: [
      gap(4),
      const Padding(
        padding: EdgeInsets.only(left: 20),
        child: Align(
            alignment: Alignment.centerLeft,
            child: FishArt(width: 240, bubbles: false)),
      ),
      gap(22),
      Text('BELUM ADA TUAIAN', style: anton(32)),
      gap(20),
      Text('Your first harvest starts here.',
          style: inter(20, C.teal, FontWeight.w600)),
      gap(20),
      Text(
          'Rancang tuaian pertama dan kongsi\nkad kesegaran dengan pembeli.',
          style: inter(18, C.ink, FontWeight.w400, 1.33)),
      gap(18),
      Text('Plan a harvest, then share a\nFreshness Card with your buyers.',
          style: inter(17, C.grey, FontWeight.w400, 1.35)),
      gap(20),
      AppButton('Tambah tuaian / Add harvest',
              () => push(context, const RecordHarvestScreen())),
      gap(20),
      AppButton('Kembali ke rekod / Back to records',
              () => goRoot(context, const RecordsScreen()),
          kind: Btn.white),
    ],
  );
}
