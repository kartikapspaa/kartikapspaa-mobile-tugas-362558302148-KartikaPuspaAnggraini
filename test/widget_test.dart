
import 'package:flutter_test/flutter_test.dart';
import 'package:poliwangi_mobile_starter/main.dart';

void main() {
  testWidgets('Aplikasi Poliwangi berhasil ditampilkan',
      (WidgetTester tester) async {
    await tester.pumpWidget(const PoliwangiStarterApp());

    expect(find.byType(PoliwangiStarterApp), findsOneWidget);
  });
}
