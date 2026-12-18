import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_exercise/main.dart';

void main() {
  Future<void> openBooking(WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Book Now'));
    await tester.pumpAndSettle();
  }

  testWidgets('hati berubah saat diklik lalu kembali', (tester) async {
    await tester.pumpWidget(const MyApp());
    Color? heart() => tester.widget<Icon>(find.byIcon(Icons.favorite)).color;
    expect(heart(), Colors.grey);
    await tester.tap(find.byIcon(Icons.favorite));
    await tester.pump();
    expect(heart(), Colors.red);
    await tester.tap(find.byIcon(Icons.favorite));
    await tester.pump();
    expect(heart(), Colors.grey);
  });

  testWidgets('tombol kembali dari form ke Home', (tester) async {
    await openBooking(tester);
    expect(find.text('Booking Form'), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Mission 1'), findsOneWidget);
  });

  testWidgets('satu isian kosong membuat booking gagal', (tester) async {
    await openBooking(tester);
    for (var i = 0; i < 3; i++) {
      await tester.enterText(find.byType(TextField).at(i), 'isi');
    }
    await tester.tap(find.text('Book Now'));
    await tester.pumpAndSettle();
    expect(find.text('Booking Failed'), findsOneWidget);
    expect(find.text('Please fill all form field!'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Booking Form'), findsOneWidget);
  });

  testWidgets('form lengkap menampilkan konfirmasi lalu ke Home', (tester) async {
    await openBooking(tester);
    final values = ['Budi', 'budi@mail.com', '0812345', 'Surabaya'];
    for (var i = 0; i < 4; i++) {
      await tester.enterText(find.byType(TextField).at(i), values[i]);
    }
    await tester.tap(find.text('Book Now'));
    await tester.pumpAndSettle();
    expect(find.text('Booking Confirmation'), findsOneWidget);
    expect(
      find.text('Name: Budi\nEmail: budi@mail.com\nPhone: 0812345\nCity: Surabaya'),
      findsOneWidget,
    );
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Mission 1'), findsOneWidget);
    expect(find.text('Booking Form'), findsNothing);
  });
}
