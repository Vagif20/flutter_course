import 'package:flutter/material.dart';

import '../../domain/entities/space_object.dart';

/// Карточка элемента каталога. Сама состояние не хранит:
/// получает isLiked и сообщает о нажатии на сердечко через onLikeTap.
class SpaceObjectCard extends StatelessWidget {
  const SpaceObjectCard({
    super.key,
    required this.item,
    required this.isLiked,
    required this.onLikeTap,
  });

  final SpaceObject item;
  final bool isLiked;
  final VoidCallback onLikeTap;

  /// Цвет обложки из строки RRGGBB; если строка битая — запасной цвет.
  static Color colorFrom(String hex) {
    final value = int.tryParse('FF$hex', radix: 16);
    return value == null ? const Color(0xFF5C6BC0) : Color(value);
  }

  static IconData iconFor(SpaceCategory category) => switch (category) {
        SpaceCategory.planet => Icons.public,
        SpaceCategory.mission => Icons.rocket_launch,
        SpaceCategory.telescope => Icons.visibility,
      };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1D33),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black45, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCover(),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13, color: Colors.white70),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Icon(iconFor(item.category), size: 16, color: Colors.lightBlueAccent),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        item.category.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13, color: Colors.lightBlueAccent),
                      ),
                    ),
                    Text(
                      item.year,
                      style: const TextStyle(fontSize: 12, color: Colors.white54),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Обложка — Stack из трёх слоёв: фон, буква с иконкой, лайк.
  Widget _buildCover() {
    final base = colorFrom(item.color);
    final colors = [base, Color.lerp(base, Colors.black, 0.55)!];
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 96,
        height: 96,
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: colors,
                  ),
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(iconFor(item.category), size: 30, color: Colors.white70),
                  Text(
                    item.title.characters.first.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 4,
              right: 4,
              child: Material(
                color: Colors.black38,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: onLikeTap,
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: Icon(
                      isLiked ? Icons.favorite : Icons.favorite_border,
                      size: 18,
                      color: isLiked ? Colors.pinkAccent : Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
