import 'package:flutter_test/flutter_test.dart';
import 'package:lifevault_app/app/dashboard_shell.dart';
import 'package:lifevault_app/app/life_vault_app.dart';
import 'package:lifevault_app/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('welcome flow reaches registration', (tester) async {
    await tester.pumpWidget(const LifeVaultApp());

    expect(
        find.text('Everything important,\nin one safe place.'), findsOneWidget);
    await tester.tap(find.text('Create your vault'));
    await tester.pumpAndSettle();
    expect(find.text('Prepared feels lighter.'), findsOneWidget);

    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Start your family vault'), findsOneWidget);
    expect(
        find.text(
            'Preview only · Sample information is shown. Nothing is saved or shared.'),
        findsOneWidget);
  });

  testWidgets('login validates required fields before continuing',
      (tester) async {
    await tester.pumpWidget(const LifeVaultApp());
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue to my vault'));
    await tester.pumpAndSettle();

    expect(find.text('Enter your email address'), findsOneWidget);
    expect(find.text('Enter a password'), findsOneWidget);
  });

  testWidgets('desktop navigation opens documents and security screens',
      (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const DashboardShell()),
    );

    expect(find.text('Good morning, Alex'), findsOneWidget);
    await tester.tap(find.text('My Documents').first);
    await tester.pumpAndSettle();
    expect(find.text('My Documents'), findsWidgets);

    await tester.tap(find.text('Security').last);
    await tester.pumpAndSettle();
    expect(find.text('Security settings'), findsOneWidget);
  });

  testWidgets('mobile more menu exposes secondary destinations',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const DashboardShell()),
    );
    expect(find.text('Good morning, Alex'), findsOneWidget);

    await tester.tap(find.text('More'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Insurance'));
    await tester.pumpAndSettle();

    expect(find.text('Insurance'), findsWidgets);
    expect(find.text('3 policies in your overview'), findsOneWidget);
  });
}
