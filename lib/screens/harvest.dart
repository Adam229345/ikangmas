import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../painters.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets.dart';
import 'records.dart';

void _pickerSheet(BuildContext context, String title, String subtitle,
    List<Widget> choice) {
  showAppSheet<void>(context, children: (sheet) => [
    Text(title, style: anton(28)),
    gap(10),
    Text(subtitle, style: inter(17, C.grey)),
    gap(16),
    Box(color: C.green, children: choice),
    gap(14),
    AppButton('Sahkan / Confirm', () => Navigator.pop(sheet)),
    gap(14),
    AppButton('Batal / Cancel', () => Navigator.pop(sheet),
        kind: Btn.text),
  ]);
}

/// F3 Record harvest
class RecordHarvestScreen extends StatelessWidget {
  const RecordHarvestScreen({super.key});

  Widget _step(String symbol, String label, bool enabled, int delta) =>
      Semantics(
        button: true,
        enabled: enabled,
        label: label,
        child: Material(
          color: enabled ? C.mint : const Color(0xFFEDF2EE),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap:
            enabled ? () => app.update(() => app.weight += delta) : null,
            child: SizedBox(
              width: 56,
              height: 52,
              child: Center(
                child: Text(symbol,
                    style: inter(28, enabled ? C.teal : const Color(0xFF7CC0C4),
                        FontWeight.w600, 1)),
              ),
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) => Screen(
    title: 'Rekod tuaian',
    subtitle: 'Record harvest',
    back: true,
    children: [
      Text('RANCANG TUAIAN', style: anton(30)),
      gap(6),
      Text('Pre-harvest • Belum dituai / Not harvested',
          style: inter(14, C.teal, FontWeight.w600)),
      gap(12),
      NavRow(
          'Sistem A / System A',
          'Pak choy • 48 pokok / plants',
              () => _pickerSheet(
              context, 'PILIH TANAMAN', 'Choose crop • Sistem A', [
            Text('✓ Pak choy',
                style: inter(21, C.ink, FontWeight.w600)),
            gap(12),
            Text('48 pokok / plants • Sample data', style: inter(16)),
          ])),
      gap(12),
      NavRow(
          '23 Jun 2025  ›',
          'Jangkaan tuaian / Expected harvest',
              () => _pickerSheet(context, 'TARIKH TUAIAN',
              'Expected harvest date • Sample data', [
                Text('✓ Isnin / Monday',
                    style: inter(18, C.ink, FontWeight.w600)),
                gap(6),
                Text('23 JUN 2025', style: anton(30)),
              ])),
      gap(14),
      Text('Anggaran berat / Estimated weight',
          style: inter(16, C.ink, FontWeight.w600)),
      gap(12),
      Box(padding: const EdgeInsets.all(8), children: [
        ListenableBuilder(
          listenable: app,
          builder: (_, __) => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _step('−', 'Kurang / Decrease',
                  app.weight > AppState.minWeight, -1),
              Text.rich(TextSpan(children: [
                TextSpan(
                    text: '${app.weight}',
                    style: inter(30, C.ink, FontWeight.w700)),
                TextSpan(
                    text: 'kg',
                    style: inter(20, C.ink, FontWeight.w600)),
              ])),
              _step('+', 'Tambah / Increase',
                  app.weight < AppState.maxWeight, 1),
            ],
          ),
        ),
      ]),
      gap(12),
      Box(color: C.yellow, padding: const EdgeInsets.all(14), children: [
        Text('UNTUK PEMBELI / FOR BUYERS', style: anton(19)),
        gap(4),
        Text('Pak Amir • Kebun Seri\nShah Alam • Ambil sendiri / Pickup',
            style: inter(16, C.ink, FontWeight.w400, 1.35)),
        gap(4),
        Text('Order data • Sample data', style: inter(12, C.grey)),
      ]),
      gap(12),
      AppButton('Simpan & jana kad / Create card',
              () => push(context, const CardPreviewScreen(fromForm: true))),
      gap(14),
      Text('Boleh diubah sebelum dikongsi.\nYou can edit before sharing.',
          style: inter(14, C.grey, FontWeight.w400, 1.35)),
      gap(10),
      Text('Demo range: 4–6 kg', style: inter(12, C.grey)),
    ],
  );
}

/// The Freshness Card shared by the preview and buyer screens.
class FreshnessCard extends StatelessWidget {
  const FreshnessCard({super.key});

  @override
  Widget build(BuildContext context) => Box(
    radius: 20,
    padding: const EdgeInsets.all(18),
    children: [
      Box(color: C.teal, padding: const EdgeInsets.all(14), children: [
        const Wordmark(26),
        gap(4),
        Text('PRE-HARVEST FRESHNESS CARD',
            style: inter(14, Colors.white, FontWeight.w700)),
      ]),
      gap(10),
      Text('PAK CHOY', style: anton(32)),
      gap(8),
      Text('Kebun Seri • Pak Amir\nShah Alam, Selangor',
          style: inter(16, C.grey, FontWeight.w400, 1.38)),
      gap(12),
      Box(color: C.green, padding: const EdgeInsets.all(12), children: [
        Text('23 JUN 2025', style: anton(24)),
        gap(4),
        Text('Jangkaan tuaian / Expected harvest', style: inter(14)),
        gap(6),
        ListenableBuilder(
          listenable: app,
          builder: (_, __) => Text(
              '${app.weight} kg • Ambil sendiri / Pickup',
              style: inter(17, C.ink, FontWeight.w600)),
        ),
      ]),
      gap(12),
      Text('✓ Ditanam dalam sistem akuaponik\nGrown in an aquaponics system',
          style: inter(16, C.ink, FontWeight.w400, 1.38)),
      gap(10),
      Text('pH 6.8  •  28°C  •  O₂ 6.2 mg/L',
          style: inter(16, C.teal, FontWeight.w600)),
      gap(10),
      Text(
          'Sensor & order data • Sample data\nUpdated 16 Jun 2025 • Card IK-0623-A',
          style: inter(12, C.grey, FontWeight.w400, 1.35)),
      gap(12),
      Text(
          'Belum dituai / Not harvested yet.\nGrower-reported, not a food-safety certificate.',
          style: inter(13, C.grey, FontWeight.w400, 1.35)),
    ],
  );
}

/// F4 Freshness Card preview
class CardPreviewScreen extends StatelessWidget {
  const CardPreviewScreen({super.key, this.fromForm = false});
  final bool fromForm;

  void _share(BuildContext context) {
    void done(BuildContext sheet) {
      Navigator.pop(sheet);
      push(context, const ShareSuccessScreen());
    }

    showAppSheet<void>(context,
        minHeight: 440,
        handle: true,
        children: (sheet) => [
          Text('KONGSI KESEGARAN', style: anton(28)),
          gap(10),
          Text('Share your Freshness Card', style: inter(17, C.grey)),
          gap(16),
          // Demo only: nothing is sent.
          AppButton('WhatsApp • Demo', () => done(sheet)),
          gap(14),
          AppButton('Salin pautan / Copy link', () {
            Clipboard.setData(const ClipboardData(
                text: 'https://example.com/ikangmas/IK-0623-A'));
            done(sheet);
          }, kind: Btn.text),
          gap(14),
          AppButton('Lihat sebagai pembeli / Buyer view', () {
            Navigator.pop(sheet);
            push(context, const BuyerCardScreen());
          }, kind: Btn.text),
          gap(14),
          Text(
              'Sample data. No message is sent.\nDemo sharing only • Tiada bayaran.',
              style: inter(14, C.grey, FontWeight.w400, 1.35)),
          gap(10),
          AppButton('Batal / Cancel', () => Navigator.pop(sheet),
              kind: Btn.text),
        ]);
  }

  @override
  Widget build(BuildContext context) => Screen(
    title: 'Kad kesegaran',
    subtitle: 'Freshness Card',
    back: true,
    children: [
      const FreshnessCard(),
      gap(12),
      AppButton('Kongsi kad / Share card', () => _share(context)),
      gap(12),
      AppButton('Ubah butiran / Edit details', () {
        // Came from the harvest form: go back to it. Otherwise open it.
        if (fromForm) {
          Navigator.pop(context);
        } else {
          Navigator.of(context).pushReplacement(MaterialPageRoute(
              builder: (_) => const RecordHarvestScreen()));
        }
      }, kind: Btn.white),
    ],
  );
}

/// F5 Share success
class ShareSuccessScreen extends StatelessWidget {
  const ShareSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) => Screen(
    title: 'Berjaya!',
    subtitle: 'Success',
    back: true,
    children: [
      gap(4),
      const Padding(
        padding: EdgeInsets.only(left: 20),
        child: Align(
            alignment: Alignment.centerLeft,
            child: FishArt(width: 240, bubbles: false)),
      ),
      gap(22),
      Text('KAD SEDIA DIKONGSI!', style: anton(32)),
      gap(20),
      Text('Your card is ready to share.',
          style: inter(20, C.teal, FontWeight.w600)),
      gap(18),
      Box(color: C.green, children: [
        Text('✓ Berjaya / Success',
            style: inter(23, C.ink, FontWeight.w600)),
        gap(12),
        Text('Kad demo siap untuk dikongsi.\nYour demo card is ready.',
            style: inter(17, C.ink, FontWeight.w400, 1.38)),
        gap(10),
        Text('No message sent. No live orders created.', style: inter(16)),
      ]),
      gap(20),
      AppButton('Lihat kad pembeli / View buyer card',
              () => push(context, const BuyerCardScreen())),
      gap(20),
      AppButton('Kembali ke rekod / Back to records',
              () => goRoot(context, const RecordsScreen()),
          kind: Btn.white),
    ],
  );
}

/// I1 Buyer card view and pre-order feedback
class BuyerCardScreen extends StatelessWidget {
  const BuyerCardScreen({super.key});

  void _preorder(BuildContext context) {
    showAppSheet<void>(context, children: (sheet) => [
      Text('PRA-TEMPAHAN DEMO', style: anton(28)),
      gap(10),
      Text('Demo pre-order • Sample data', style: inter(17, C.grey)),
      gap(16),
      Box(color: C.green, children: [
        Text('✓ Kad pembeli sedia / Card ready',
            style: inter(18, C.ink, FontWeight.w600)),
        gap(10),
        Text(
            'Pak choy • 23 Jun 2025\nTiada mesej dihantar. No message sent.\nNo order placed. No payment.',
            style: inter(16, C.ink, FontWeight.w400, 1.35)),
      ]),
      gap(14),
      AppButton('Faham / Got it', () => Navigator.pop(sheet)),
    ]);
  }

  @override
  Widget build(BuildContext context) => Screen(
    titleWidget: const Wordmark(26),
    subtitle: 'Dari Kolam ke Pembeli',
    back: true,
    children: [
      const FreshnessCard(),
      gap(12),
      AppButton('Pre-order via WhatsApp', () => _preorder(context)),
      gap(14),
      Text(
          'Pra-tempahan demo / Demo pre-order\nNo payment. Availability confirmed by grower.',
          style: inter(14, C.grey, FontWeight.w400, 1.35)),
    ],
  );
}
