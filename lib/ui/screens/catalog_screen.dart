import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../domain/entities/space_object.dart';
import '../widgets/space_object_card.dart';

/// Базовый адрес API на MockAPI.
const baseUrl = 'https://6b0f27819c7de9cee4073f1c.mockapi.io';

/// Ресурс с элементами каталога.
const resource = 'spaceobjects';

/// Цвета обложек для новых элементов из формы.
const List<String> _newItemColors = ['26A69A', 'AB47BC', 'FF7043', '29B6F6', 'D4E157'];

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  // Данные с сервера и состояние загрузки.
  List<SpaceObject> _items = [];
  bool _isLoading = false;
  String? _error;

  // Локальные лайки и фильтр (на сервер не отправляем).
  final Set<String> _likedIds = {};
  bool _onlyFavorites = false;

  // Форма добавления.
  final _titleController = TextEditingController();
  final _subtitleController = TextEditingController();
  SpaceCategory _newCategory = SpaceCategory.planet;
  bool _showForm = true;
  bool _showMoreFields = false;
  bool _isSending = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _subtitleController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final response = await http.get(Uri.parse('$baseUrl/$resource'));
      if (response.statusCode != 200) {
        throw Exception('Статус ${response.statusCode}');
      }
      final list = jsonDecode(utf8.decode(response.bodyBytes)) as List;
      final items = list
          .map((e) => SpaceObject.fromJson(e as Map<String, dynamic>))
          .toList();
      if (!mounted) return;
      // Новые элементы — сверху, как после отправки.
      setState(() => _items = items.reversed.toList());
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<SpaceObject> _create(SpaceObject item) async {
    final response = await http.post(
      Uri.parse('$baseUrl/$resource'),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(item.toJson()),
    );
    if (response.statusCode != 201) {
      throw Exception('Статус ${response.statusCode}');
    }
    return SpaceObject.fromJson(
      jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>,
    );
  }

  Future<void> _send() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      _showMessage('Введите название');
      return;
    }
    final subtitle = _subtitleController.text.trim();
    setState(() => _isSending = true);
    try {
      final created = await _create(SpaceObject(
        title: title,
        subtitle: subtitle.isEmpty ? 'Добавлено из приложения' : subtitle,
        category: _newCategory,
        year: '—',
        color: _newItemColors[_items.length % _newItemColors.length],
      ));
      if (!mounted) return;
      setState(() => _items.insert(0, created));
      _titleController.clear();
      _subtitleController.clear();
      _showMessage('Добавлено: ${created.title}');
    } catch (e) {
      if (!mounted) return;
      _showMessage('Не удалось отправить: $e');
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  void _toggleLike(String id) {
    setState(() {
      if (_likedIds.contains(id)) {
        _likedIds.remove(id);
      } else {
        _likedIds.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Космос: планеты и миссии'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: _showForm ? 'Скрыть форму' : 'Добавить элемент',
            icon: Icon(_showForm ? Icons.close : Icons.add),
            onPressed: () => setState(() => _showForm = !_showForm),
          ),
        ],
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
                  onSelected: (_) => setState(() => _onlyFavorites = !_onlyFavorites),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          if (_showForm) _buildForm(),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off, size: 48, color: Colors.white54),
              const SizedBox(height: 12),
              Text(
                'Не удалось загрузить каталог\n$_error',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _load,
                icon: const Icon(Icons.refresh),
                label: const Text('Обновить'),
              ),
            ],
          ),
        ),
      );
    }

    // Отфильтрованный список считаем здесь, отдельно не храним.
    final visible = _onlyFavorites
        ? _items.where((o) => _likedIds.contains(o.id)).toList()
        : _items;

    if (visible.isEmpty) {
      return const Center(
        child: Text(
          'Ничего не нашлось',
          style: TextStyle(fontSize: 16, color: Colors.white70),
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: visible.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final item = visible[i];
          final id = item.id ?? '';
          return SpaceObjectCard(
            item: item,
            isLiked: _likedIds.contains(id),
            onLikeTap: () => _toggleLike(id),
          );
        },
      ),
    );
  }

  Widget _buildForm() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1D33),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _titleController,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => _send(),
                  decoration: InputDecoration(
                    hintText: 'Название',
                    filled: true,
                    fillColor: const Color(0xFF262A45),
                    isDense: true,
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: _isSending ? null : _send,
                child: _isSending
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Отправить'),
              ),
            ],
          ),
          TextButton.icon(
            onPressed: () => setState(() => _showMoreFields = !_showMoreFields),
            icon: Icon(_showMoreFields ? Icons.expand_less : Icons.expand_more),
            label: Text(_showMoreFields ? 'Скрыть поля' : 'Ещё поля'),
          ),
          if (_showMoreFields) ...[
            TextField(
              controller: _subtitleController,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: 'Подпись (необязательно)',
                filled: true,
                fillColor: const Color(0xFF262A45),
                isDense: true,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (final c in SpaceCategory.values)
                  ChoiceChip(
                    label: Text(c.label),
                    selected: _newCategory == c,
                    onSelected: (_) => setState(() => _newCategory = c),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
