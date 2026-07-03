import 'package:flutter_test/flutter_test.dart';
import 'package:get_storage/get_storage.dart';

import 'package:auto_moto/main.dart';

void main() {
  testWidgets('App renders login screen', (WidgetTester tester) async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await GetStorage.init();
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Login'), findsOneWidget);
  });
}
