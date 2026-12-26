import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ikangmas_app/main.dart';

void main() {
  testWidgets('demo flow: enter, open tasks, mark done', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const IkangMasApp());
    final demo = find.text('Lihat demo / Explore demo');
    await tester.ensureVisible(demo);
    await tester.tap(demo);
    await tester.pumpAndSettle();
    expect(find.text('PAGI, PAK AMIR'), findsOneWidget);

    await tester.tap(find.text('Tasks'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tandakan siap / Mark done'));
    await tester.pumpAndSettle();
    expect(find.text('1 daripada 2 selesai / 1 of 2 done'), findsOneWidget);
  });
}
