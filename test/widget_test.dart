import 'package:flutter_test/flutter_test.dart';
import 'package:classroom_booking_system/main.dart';

void main() {
  testWidgets('Login screen opens first', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('User Login'), findsOneWidget);
  });
}