import 'package:flutter_test/flutter_test.dart';

import 'package:my_first_app/main.dart';

void main() {
  testWidgets('Заголовок приложения отображается', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Калории за день'), findsOneWidget);
    expect(find.text('0 ккал'), findsOneWidget);
  });

  testWidgets('Калории прибавляются', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('+ Завтрак (300 ккал)'));
    await tester.pump();

    expect(find.text('300 ккал'), findsOneWidget);
  });

  testWidgets('Кнопка «−» убирает калории', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('+ Обед (600 ккал)'));
    await tester.pump();

    await tester.tap(find.text('− Убрать 150 ккал'));
    await tester.pump();

    expect(find.text('450 ккал'), findsOneWidget);
  });
}
