import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'painters.dart';
import 'theme.dart';
import 'screens/home_tabs.dart';
import 'screens/records.dart';
import 'screens/settings.dart';

enum NavTab { dashboard, system, tasks, weather, records }

void push(BuildContext context, Widget page) =>
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));

/// Replaces the whole stack without animation (bottom navigation).
void goRoot(BuildContext context, Widget page) =>
    Navigator.of(context).pushAndRemoveUntil(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => page,
        transitionDuration: Duration.zero,
      ),
          (_) => false,
    );

Widget tabPage(NavTab tab) => switch (tab) {
  NavTab.dashboard => const DashboardScreen(),
  NavTab.system => const SystemListScreen(),
  NavTab.tasks => const TasksScreen(),
  NavTab.weather => const WeatherScreen(),
  NavTab.records => const RecordsScreen(),
};

Widget gap(double h) => SizedBox(height: h);

/// Common frame: teal header, scrolling body, optional bottom navigation.
class Screen extends StatelessWidget {
  const Screen({
    super.key,
    this.title,
    this.titleWidget,
    this.subtitle = '',
    this.header = true,
    this.back = false,
    this.gear = false,
    this.tab,
    this.overlay,
    required this.children,
  });

  final String? title;
  final Widget? titleWidget;
  final String subtitle;
  final bool header, back, gear;
  final NavTab? tab;
  final Widget? overlay;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: C.bg,
        body: Column(children: [
          Container(
            color: C.teal,
            padding: EdgeInsets.only(top: top),
            width: double.infinity,
            child: header ? _header(context) : null,
          ),
          Expanded(
            child: Stack(children: [
              Positioned.fill(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: children,
                  ),
                ),
              ),
              if (overlay != null) overlay!,
            ]),
          ),
          if (tab != null) BottomNav(tab!),
          Container(
              color: Colors.white,
              height: MediaQuery.paddingOf(context).bottom),
        ]),
      ),
    );
  }

  Widget _header(BuildContext context) => SizedBox(
    height: 64,
    child: Row(children: [
      if (back)
        SizedBox(
          width: 80,
          child: Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              padding: const EdgeInsets.only(left: 6),
              tooltip: 'Kembali / Back',
              icon: const Icon(Icons.arrow_back_ios_new,
                  color: Colors.white, size: 20),
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ),
        )
      else
        const SizedBox(width: 20),
      Expanded(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            titleWidget ??
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(title ?? '',
                      style: anton(26, Colors.white, 1.2)),
                ),
            Text(subtitle, style: inter(12, Colors.white)),
          ],
        ),
      ),
      if (gear)
        Padding(
          padding: const EdgeInsets.only(right: 10),
          child: IconButton(
            tooltip: 'Settings',
            icon: const LineIcon(AppIcon.settings, color: Colors.white),
            onPressed: () => push(context, const SettingsScreen()),
          ),
        ),
    ]),
  );
}

class BottomNav extends StatelessWidget {
  const BottomNav(this.current, {super.key});
  final NavTab current;

  static const _items = [
    (NavTab.dashboard, AppIcon.home, 'Dashboard'),
    (NavTab.system, AppIcon.system, 'System'),
    (NavTab.tasks, AppIcon.tasks, 'Tasks'),
    (NavTab.weather, AppIcon.weather, 'Weather'),
    (NavTab.records, AppIcon.records, 'Records\n& Market'),
  ];

  @override
  Widget build(BuildContext context) => Container(
    color: Colors.white,
    height: 88,
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(children: [
      for (final (tab, icon, label) in _items)
        Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => goRoot(context, tabPage(tab)),
            child: Container(
              decoration: BoxDecoration(
                color: tab == current ? C.mint : null,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  LineIcon(icon,
                      color: tab == current ? C.teal : C.grey),
                  gap(6),
                  Text(label,
                      textAlign: TextAlign.center,
                      style: inter(
                          10,
                          tab == current ? C.teal : C.grey,
                          tab == current
                              ? FontWeight.w700
                              : FontWeight.w400)),
                ],
              ),
            ),
          ),
        ),
    ]),
  );
}

enum Btn { primary, white, text }

class AppButton extends StatelessWidget {
  const AppButton(this.label, this.onTap, {super.key, this.kind = Btn.primary});
  final String label;
  final VoidCallback onTap;
  final Btn kind;

  @override
  Widget build(BuildContext context) => Material(
    color: switch (kind) {
      Btn.primary => C.teal,
      Btn.white => Colors.white,
      Btn.text => Colors.transparent,
    },
    shape: const StadiumBorder(),
    child: InkWell(
      customBorder: const StadiumBorder(),
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 52),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(label,
              style: inter(16, kind == Btn.primary ? Colors.white : C.teal,
                  FontWeight.w600)),
        ),
      ),
    ),
  );
}

class Box extends StatelessWidget {
  const Box({
    super.key,
    required this.children,
    this.color = Colors.white,
    this.padding = const EdgeInsets.all(16),
    this.radius = 16,
  });
  final List<Widget> children;
  final Color color;
  final EdgeInsets padding;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: padding,
    decoration: BoxDecoration(
        color: color, borderRadius: BorderRadius.circular(radius)),
    child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, children: children),
  );
}

/// White row with a title, subtitle and chevron.
class NavRow extends StatelessWidget {
  const NavRow(this.title, this.subtitle, this.onTap,
      {super.key, this.titleSize = 18});
  final String title, subtitle;
  final VoidCallback onTap;
  final double titleSize;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    child: InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 17, 16, 16),
        child: Row(children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: inter(titleSize, C.ink, FontWeight.w600)),
                gap(4),
                Text(subtitle, style: inter(14, C.grey)),
              ],
            ),
          ),
          Text('›', style: inter(22, C.teal, FontWeight.w600)),
        ]),
      ),
    ),
  );
}

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.alert});
  final bool alert;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
    decoration: BoxDecoration(
      color: alert ? C.yellow : C.green,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text(alert ? '! AMARAN / ALERT' : '✓ BAIK / GOOD',
        style: inter(14, C.ink, FontWeight.w700)),
  );
}

/// Gold wordmark with a dark outline.
class Wordmark extends StatelessWidget {
  const Wordmark(this.size, {super.key});
  final double size;

  @override
  Widget build(BuildContext context) => Stack(children: [
    Text('IKANGMAS',
        style: TextStyle(
          fontFamily: 'Anton',
          fontSize: size,
          height: 1.2,
          foreground: Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = size * .09
            ..strokeJoin = StrokeJoin.round
            ..color = C.ink,
        )),
    Text('IKANGMAS', style: anton(size, C.gold, 1.2)),
  ]);
}

/// Teal confirmation panel ("Task saved", "Record saved").
class Toast extends StatelessWidget {
  const Toast(this.title, this.body, {super.key, this.bodySize = 16});
  final String title, body;
  final double bodySize;

  @override
  Widget build(BuildContext context) => Box(
    color: C.teal,
    radius: 14,
    padding: const EdgeInsets.all(14),
    children: [
      Text(title, style: inter(17, Colors.white, FontWeight.w600)),
      gap(6),
      Text(body, style: inter(bodySize, Colors.white)),
    ],
  );
}

/// Bottom sheet matching the prototype's rounded white panel.
Future<T?> showAppSheet<T>(
    BuildContext context, {
      required List<Widget> Function(BuildContext) children,
      double minHeight = 410,
      bool handle = false,
    }) =>
    showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      barrierColor: C.barrier,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (ctx) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: minHeight),
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(20, handle ? 12 : 20, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (handle)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      width: 44,
                      height: 5,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                          color: C.handle,
                          borderRadius: BorderRadius.circular(3)),
                    ),
                  ),
                ...children(ctx),
              ],
            ),
          ),
        ),
      ),
    );
