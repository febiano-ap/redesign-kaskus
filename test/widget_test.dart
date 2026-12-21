import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:redesign_kaskus/main.dart';

void main() {
  testWidgets('RedesignKaskusApp menampilkan navigasi Subforum dan Profil',
      (WidgetTester tester) async {
    await tester.pumpWidget(const RedesignKaskusApp());
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Subforum'), findsOneWidget);
    expect(find.text('Profil'), findsOneWidget);
  });
}