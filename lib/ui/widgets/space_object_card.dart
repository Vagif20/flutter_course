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

  static const List<List<Color>> _gradients = [
    [Color(0xFF8D6E63), Color(0xFF4E342E)],
    [Color(0xFFFFCA28), Color(0xFFE65100)],
    [Color(0xFF42A5F5), Color(0xFF2E7D32)],
    [Color(0xFFEF5350), Color(0xFF8E2A1E)],
    [Color(0xFFFFB74D), Color(0xFF795548)],
    [Color(0xFFFFE082), Color(0xFFA1887F)],
    [Color(0xFFE53935), Color(0xFF311B92)],
    [Color(0xFFB0BEC5), Color(0xFF263238)],
    [Color(0xFF5C6BC0), Color(0xFF1A237E)],
    [Color(0xFFFFD54F), Color(0xFF6A1B9A)],
  ];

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
    final colors = _gradients[(item.id - 1) % _gradients.length];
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
                    item.title.characters.first,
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
