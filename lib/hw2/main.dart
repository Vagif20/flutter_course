// ДЗ 2. Экран списка каталога.
// Тема: космос — планеты и космические миссии.
//
// Запуск: flutter run -t lib/hw2/main.dart

import 'package:flutter/material.dart';

void main() {
  runApp(const CatalogApp());
}

class CatalogApp extends StatelessWidget {
  const CatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Космос',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3949AB),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0E1020),
        useMaterial3: true,
      ),
      home: const CatalogScreen(),
    );
  }
}

/// Одна запись каталога.
class SpaceItem {
  final String title;
  final String subtitle;
  final String category;
  final IconData categoryIcon;
  final IconData coverIcon;
  final List<Color> gradient;
  final String year;
  final bool liked;

  const SpaceItem({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.categoryIcon,
    required this.coverIcon,
    required this.gradient,
    required this.year,
    this.liked = false,
  });
}

const List<SpaceItem> items = [
  SpaceItem(
    title: 'Меркурий',
    subtitle: 'Ближайшая к Солнцу планета, год длится 88 земных суток',
    category: 'Планета',
    categoryIcon: Icons.public,
    coverIcon: Icons.circle,
    gradient: [Color(0xFF8D6E63), Color(0xFF4E342E)],
    year: 'древность',
  ),
  SpaceItem(
    title: 'Венера',
    subtitle: 'Самая горячая планета Солнечной системы из-за парникового эффекта',
    category: 'Планета',
    categoryIcon: Icons.public,
    coverIcon: Icons.circle,
    gradient: [Color(0xFFFFCA28), Color(0xFFE65100)],
    year: 'древность',
    liked: true,
  ),
  SpaceItem(
    title: 'Земля',
    subtitle: 'Единственная известная планета, на которой есть жизнь',
    category: 'Планета',
    categoryIcon: Icons.public,
    coverIcon: Icons.public,
    gradient: [Color(0xFF42A5F5), Color(0xFF2E7D32)],
    year: '—',
    liked: true,
  ),
  SpaceItem(
    title: 'Марс',
    subtitle: 'Красная планета с самым высоким вулканом — горой Олимп',
    category: 'Планета',
    categoryIcon: Icons.public,
    coverIcon: Icons.circle,
    gradient: [Color(0xFFEF5350), Color(0xFF8E2A1E)],
    year: 'древность',
  ),
  SpaceItem(
    title: 'Юпитер',
    subtitle: 'Газовый гигант, Большое красное пятно — шторм больше Земли',
    category: 'Планета',
    categoryIcon: Icons.public,
    coverIcon: Icons.blur_circular,
    gradient: [Color(0xFFFFB74D), Color(0xFF795548)],
    year: 'древность',
  ),
  SpaceItem(
    title: 'Сатурн',
    subtitle: 'Планета с самыми заметными кольцами из льда и камней',
    category: 'Планета',
    categoryIcon: Icons.public,
    coverIcon: Icons.radio_button_checked,
    gradient: [Color(0xFFFFE082), Color(0xFFA1887F)],
    year: 'древность',
    liked: true,
  ),
  SpaceItem(
    title: 'Восток-1',
    subtitle: 'Первый полёт человека в космос, один виток вокруг Земли',
    category: 'Миссия',
    categoryIcon: Icons.rocket_launch,
    coverIcon: Icons.rocket,
    gradient: [Color(0xFFE53935), Color(0xFF311B92)],
    year: '1961',
    liked: true,
  ),
  SpaceItem(
    title: 'Аполлон-11',
    subtitle: 'Первая высадка людей на Луну',
    category: 'Миссия',
    categoryIcon: Icons.rocket_launch,
    coverIcon: Icons.nightlight_round,
    gradient: [Color(0xFFB0BEC5), Color(0xFF263238)],
    year: '1969',
  ),
  SpaceItem(
    title: 'Вояджер-1 — самый далёкий от Земли рукотворный объект в истории человечества',
    subtitle: 'Покинул гелиосферу и продолжает передавать данные',
    category: 'Миссия',
    categoryIcon: Icons.rocket_launch,
    coverIcon: Icons.satellite_alt,
    gradient: [Color(0xFF5C6BC0), Color(0xFF1A237E)],
    year: '1977',
  ),
  SpaceItem(
    title: 'Джеймс Уэбб',
    subtitle: 'Инфракрасный телескоп в точке Лагранжа L2',
    category: 'Телескоп',
    categoryIcon: Icons.visibility,
    coverIcon: Icons.hexagon,
    gradient: [Color(0xFFFFD54F), Color(0xFF6A1B9A)],
    year: '2021',
    liked: true,
  ),
];

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Космос: планеты и миссии'),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, i) => CatalogCard(item: items[i]),
      ),
    );
  }
}

class CatalogCard extends StatelessWidget {
  const CatalogCard({super.key, required this.item});

  final SpaceItem item;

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
          CardCover(item: item),
          const SizedBox(width: 14),
          // Текстовый блок занимает всё место справа от обложки.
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
                    Icon(item.categoryIcon, size: 16, color: Colors.lightBlueAccent),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        item.category,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.lightBlueAccent,
                        ),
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
}

/// Обложка — Stack из трёх слоёв: фон, иконка с буквой по центру, лайк.
class CardCover extends StatelessWidget {
  const CardCover({super.key, required this.item});

  final SpaceItem item;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 96,
        height: 96,
        child: Stack(
          children: [
            // 1. Цветной фон с градиентом.
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: item.gradient,
                  ),
                ),
              ),
            ),
            // 2. Иконка и первая буква названия по центру.
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(item.coverIcon, size: 34, color: Colors.white70),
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
            // 3. Лайк в правом верхнем углу поверх остальных слоёв.
            Positioned(
              top: 6,
              right: 6,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.black38,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  item.liked ? Icons.favorite : Icons.favorite_border,
                  size: 16,
                  color: item.liked ? Colors.pinkAccent : Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
