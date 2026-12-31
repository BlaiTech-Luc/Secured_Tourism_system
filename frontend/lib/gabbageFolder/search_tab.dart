import 'dart:async';
import 'package:flutter/material.dart';


class SearchTab extends StatefulWidget {
  const SearchTab({super.key});

  @override
  State<SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<SearchTab> {
  final TextEditingController _queryController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  Timer? _debounce;
  bool _isLoading = false;
  String? _errorMessage;
  List<String> _results = const [];
  final List<String> _recentSearches = [
    'Restaurants',
    'Hotels',
    'Libraries near by',
    'Municipal lake',
  ];

  @override
  void dispose() {
    _debounce?.cancel();
    _queryController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();
    final trimmed = value.trim();

    if (trimmed.isEmpty) {
      setState(() {
        _isLoading = false;
        _errorMessage = null;
        _results = const [];
      });
      return;
    }

    setState(() => _isLoading = true);
    _debounce = Timer(
      const Duration(milliseconds: 350),
      () => _performSearch(trimmed),
    );
  }

  Future<void> _performSearch(String query) async {
    try {
      await Future<void>.delayed(const Duration(milliseconds: 250));
      if (!mounted) return;

      const mockData = [
        'Restaurants',
        'Municipal lake',
        'National Museum',
        'Mvog-betsi zoo',
      ];
      final matches = mockData
          .where((item) => item.toLowerCase().contains(query.toLowerCase()))
          .toList();

      setState(() {
        _isLoading = false;
        _errorMessage = null;
        _results = matches;
      });
      if (!_recentSearches.contains(query)) {
        _recentSearches.insert(0, query);
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = 'Could not load results. Please try again.';
      });
    }
  }

  void _selectSuggestion(String query) {
    _queryController.text = query;
    _queryController.selection = TextSelection.fromPosition(
      TextPosition(offset: query.length),
    );
    _focusNode.unfocus();
    _onQueryChanged(query);
  }

  @override
  Widget build(BuildContext context) {
    final query = _queryController.text.trim();

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _queryController,
              focusNode: _focusNode,
              textInputAction: TextInputAction.search,
              onChanged: _onQueryChanged,
              onSubmitted: (value) {
                _debounce?.cancel();
                if (value.trim().isNotEmpty) {
                  _performSearch(value.trim());
                }
              },
              decoration: InputDecoration(
                hintText: 'search...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _queryController.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _queryController.clear();
                          _onQueryChanged('');
                        },
                      ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
            ),
          ),
          Expanded(child: _buildBody(query)),
        ],
      ),
    );
  }

  Widget _buildBody(String query) {
    if (query.isEmpty) {
      return _RecentSearchesView(
        items: _recentSearches,
        onSelect: _selectSuggestion,
      );
    }
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_errorMessage!),
            FilledButton(
              onPressed: () => _performSearch(query),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }
    if (_results.isEmpty) {
      return Center(child: Text('No results for "$query"'));
    }

    return ListView.builder(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: _results.length,
      itemBuilder: (context, index) {
        final item = _results[index];
        return ListTile(
          leading: const Icon(Icons.article_outlined),
          title: Text(item),
          onTap: () {
            // Navigate to details page.
          },
        );
      },
    );
  }
}

class _RecentSearchesView extends StatelessWidget {
  const _RecentSearchesView({
    required this.items,
    required this.onSelect,
  });

  final List<String> items;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        const SizedBox(height: 8),
        Text(
          'Recent searches',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: items
              .map(
                (item) => ActionChip(
                  label: Text(item),
                  onPressed: () => onSelect(item),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
