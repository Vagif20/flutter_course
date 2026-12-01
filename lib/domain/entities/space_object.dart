/// Категория объекта в каталоге.
enum SpaceCategory {
  planet('Планета'),
  mission('Миссия'),
  telescope('Телескоп');

  const SpaceCategory(this.label);

  /// Подпись категории для экрана.
  final String label;
}

/// Один элемент каталога «Космос»: планета, миссия или телескоп.
class SpaceObject {
  const SpaceObject({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.year,
    this.description,
  });

  final int id;
  final String title;
  final String subtitle;
  final SpaceCategory category;
  final String year;
  final String? description;

  bool get hasDescription => description?.isNotEmpty ?? false;

  @override
  String toString() => 'SpaceObject($id, $title)';
}
