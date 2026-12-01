import 'package:flutter/material.dart';

import '../../domain/entities/space_object.dart';
import '../widgets/space_object_card.dart';

/// Данные каталога: константа вне build.
const List<SpaceObject> spaceObjects = [
  SpaceObject(
    id: 1,
    title: 'Меркурий',
    subtitle: 'Ближайшая к Солнцу планета, год длится 88 земных суток',
    category: SpaceCategory.planet,
    year: 'древность',
  ),
  SpaceObject(
    id: 2,
    title: 'Венера',
    subtitle: 'Самая горячая планета Солнечной системы из-за парникового эффекта',
    category: SpaceCategory.planet,
    year: 'древность',
  ),
  SpaceObject(
    id: 3,
    title: 'Земля',
    subtitle: 'Единственная известная планета, на которой есть жизнь',
    category: SpaceCategory.planet,
    year: '—',
    description: 'Третья планета от Солнца.',
  ),
  SpaceObject(
    id: 4,
    title: 'Марс',
    subtitle: 'Красная планета с самым высоким вулканом — горой Олимп',
    category: SpaceCategory.planet,
    year: 'древность',
  ),
  SpaceObject(
    id: 5,
    title: 'Юпитер',
    subtitle: 'Газовый гигант, Большое красное пятно — шторм больше Земли',
    category: SpaceCategory.planet,
    year: 'древность',
  ),
  SpaceObject(
    id: 6,
    title: 'Сатурн',
    subtitle: 'Планета с самыми заметными кольцами из льда и камней',
    category: SpaceCategory.planet,
    year: 'древность',
  ),
  SpaceObject(
    id: 7,
    title: 'Восток-1',
    subtitle: 'Первый полёт человека в космос, один виток вокруг Земли',
    category: SpaceCategory.mission,
    year: '1961',
  ),
  SpaceObject(
    id: 8,
    title: 'Аполлон-11',
    subtitle: 'Первая высадка людей на Луну',
    category: SpaceCategory.mission,
    year: '1969',
  ),
  SpaceObject(
    id: 9,
    title: 'Вояджер-1 — самый далёкий от Земли рукотворный объект в истории человечества',
    subtitle: 'Покинул гелиосферу и продолжает передавать данные',
    category: SpaceCategory.mission,
    year: '1977',
  ),
  SpaceObject(
    id: 10,
    title: 'Джеймс Уэбб',
    subtitle: 'Инфракрасный телескоп в точке Лагранжа L2',
    category: SpaceCategory.telescope,
    year: '2021',
  ),
];

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final Set<int> _likedIds = {};
  bool _onlyFavorites = false;

  void _toggleLike(int id) {
    setState(() {
      if (_likedIds.contains(id)) {
        _likedIds.remove(id);
      } else {
        _likedIds.add(id);
      }
    });
  }

  void _toggleOnlyFavorites() {
    setState(() => _onlyFavorites = !_onlyFavorites);
  }

  @override
  Widget build(BuildContext context) {
    // Отфильтрованный список считаем здесь, отдельно не храним.
    final visible = _onlyFavorites
        ? spaceObjects.where((o) => _likedIds.contains(o.id)).toList()
        : spaceObjects;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Космос: планеты и миссии'),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(52),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: Row(
              children: [
                const Icon(Icons.favorite, size: 18, color: Colors.pinkAccent),
                const SizedBox(width: 6),
                Text(
                  'В избранном: ${_likedIds.length}',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                FilterChip(
                  label: const Text('Только избранные'),
                  selected: _onlyFavorites,
                  onSelected: (_) => _toggleOnlyFavorites(),
                ),
              ],
            ),
          ),
        ),
      ),
      body: visible.isEmpty
          ? const Center(
              child: Text(
                'Ничего не нашлось',
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: visible.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final item = visible[i];
                return SpaceObjectCard(
                  item: item,
                  isLiked: _likedIds.contains(item.id),
                  onLikeTap: () => _toggleLike(item.id),
                );
              },
            ),
    );
  }
}
