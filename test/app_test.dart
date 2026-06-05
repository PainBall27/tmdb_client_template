import 'package:flutter_test/flutter_test.dart';
import 'package:tmdb_client_template/app.dart';

void main() {
  testWidgets('shows the app title', (tester) async {
    await tester.pumpWidget(const App());

    expect(find.text('TMDB Client Template'), findsWidgets);
  });
}
