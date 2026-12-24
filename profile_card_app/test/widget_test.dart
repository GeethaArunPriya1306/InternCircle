import 'package:flutter_test/flutter_test.dart';
import 'package:profile_card_app/main.dart';

void main() {
  testWidgets('shows the profile details', (tester) async {
    await tester.pumpWidget(const ProfileCardApp());

    expect(find.text('AK'), findsOneWidget);
    expect(find.text('Arun Kumar'), findsOneWidget);
    expect(find.text('Flutter Developer'), findsOneWidget);
  });
}
