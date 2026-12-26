import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'screens/onboarding.dart';
import 'theme.dart';

void main() => runApp(const IkangMasApp());

class IkangMasApp extends StatelessWidget {
  const IkangMasApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'IkangMas',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      fontFamily: 'Inter',
      scaffoldBackgroundColor: C.bg,
      colorScheme: ColorScheme.fromSeed(seedColor: C.teal),
    ),
    builder: (context, child) => _DesignScale(child: child!),
    home: const WelcomeScreen(),
  );
}

/// Lays the app out at the Figma width (390) and scales it to the phone,
/// so proportions match the prototype on every screen size.
class _DesignScale extends StatelessWidget {
  const _DesignScale({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final scale = math.min(mq.size.width / 390, 1.3);
    if (scale <= 0) return child;
    final size = Size(390, mq.size.height / scale);
    return ColoredBox(
      color: C.bg,
      child: Center(
        child: SizedBox(
          width: 390 * scale,
          height: mq.size.height,
          child: FittedBox(
            child: SizedBox.fromSize(
              size: size,
              child: MediaQuery(
                data: mq.copyWith(
                  size: size,
                  padding: mq.padding / scale,
                  viewPadding: mq.viewPadding / scale,
                  viewInsets: mq.viewInsets / scale,
                  textScaler: mq.textScaler.clamp(maxScaleFactor: 1.15),
                ),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
