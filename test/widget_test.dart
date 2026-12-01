import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_course/domain/entities/space_object.dart';
import 'package:flutter_course/main.dart';

void main() {
  test('fromJson и toJson: id не отправляется, остальные поля на месте', () {
    final item = SpaceObject.fromJson({
      'id': '7',
      'title': 'Восток-1',
      'subtitle': 'Первый полёт человека в космос',
      'category': 'mission',
      'year': '1961',
      'color': 'E53935',
      'description': '',
    });

    expect(item.id, '7');
    expect(item.category, SpaceCategory.mission);

    final json = item.toJson();
    expect(json.containsKey('id'), isFalse);
    expect(json['category'], 'mission');
    expect(json['title'], 'Восток-1');
  });

  testWidgets('При открытии экрана видна загрузка и форма',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CatalogApp());

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Отправить'), findsOneWidget);
  });
}
