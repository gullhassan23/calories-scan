import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:calories_counter/app.dart';
import 'package:calories_counter/bindings/initial_binding.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await GetStorage.init();
    Get.put<GetStorage>(GetStorage(), permanent: true);
    InitialBinding().dependencies();

    await tester.pumpWidget(const App());
    await tester.pump();

    expect(find.text('AI Calorie Scanner'), findsOneWidget);
  });
}
