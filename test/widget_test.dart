import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_course/main.dart';
import 'package:flutter_course/ui/widgets/space_object_card.dart';

void main() {
  testWidgets('Лайк меняет счётчик, фильтр показывает только избранное',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CatalogApp());

    expect(find.text('В избранном: 0'), findsOneWidget);

    // Ставим лайк первой карточке.
    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pump();
    expect(find.text('В избранном: 1'), findsOneWidget);

    // Включаем фильтр — остаётся одна карточка.
    await tester.tap(find.text('Только избранные'));
    await tester.pump();
    expect(find.text('Меркурий'), findsOneWidget);
    expect(find.text('Венера'), findsNothing);

    // Снимаем лайк — список пуст.
    await tester.tap(find.descendant(
      of: find.byType(SpaceObjectCard),
      matching: find.byIcon(Icons.favorite),
    ));
    await tester.pump();
    expect(find.text('В избранном: 0'), findsOneWidget);
    expect(find.text('Ничего не нашлось'), findsOneWidget);
  });
}
