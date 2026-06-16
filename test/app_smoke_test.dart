import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spring_slumber_app/src/app/spring_slumber_app.dart';

void main() {
  testWidgets('renders the home screen', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: SpringSlumberApp()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Inbox'), findsOneWidget);
    expect(find.text('Me'), findsOneWidget);
  });
}
