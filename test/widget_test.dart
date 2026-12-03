import 'package:flutter_test/flutter_test.dart';

import 'package:pas_mobiledev/main.dart';

void main() {
  testWidgets('menampilkan halaman login saat aplikasi dibuka', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Lanjutkan'), findsOneWidget);
  });
}
