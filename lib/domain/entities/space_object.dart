/// Категория объекта в каталоге. В JSON хранится строкой: имя варианта.
enum SpaceCategory {
  planet('Планета'),
  mission('Миссия'),
  telescope('Телескоп');

  const SpaceCategory(this.label);

  /// Подпись категории для экрана.
  final String label;
}

/// Один элемент каталога «Космос»: планета, миссия или телескоп.
/// Поля совпадают с ресурсом spaceobjects на MockAPI.
class SpaceObject {
  const SpaceObject({
    this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.year,
    required this.color,
    this.description = '',
  });

  /// id выдаёт сервер, поэтому у нового объекта его ещё нет.
  final String? id;
  final String title;
  final String subtitle;
  final SpaceCategory category;
  final String year;

  /// Цвет обложки в формате RRGGBB, например "FFB74D".
  final String color;
  final String description;

  bool get hasDescription => description.isNotEmpty;

  factory SpaceObject.fromJson(Map<String, dynamic> json) {
    return SpaceObject(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      category: SpaceCategory.values.byName(json['category'] as String),
      year: json['year'] as String,
      color: json['color'] as String,
      description: json['description'] as String,
    );
  }

  /// id не отправляем: его присваивает сервер.
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'subtitle': subtitle,
      'category': category.name,
      'year': year,
      'color': color,
      'description': description,
    };
  }

  @override
  String toString() => 'SpaceObject($id, $title)';
}
