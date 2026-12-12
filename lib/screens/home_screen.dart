import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/caracter.dart';
import 'package:flutter_application_1/services/api_services.dart';
import 'package:flutter_application_1/widgets/character_card.dart';
import 'advanced_filter_screen.dart';
import 'character_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  final _searchFormKey = GlobalKey<FormState>();
  final TextEditingController _searchController = TextEditingController();

  List<Character> _characters = [];
  Set<int> _favoriteIds = {};
  bool _isLoading = true;
  bool _showOnlyFavorites = false;
  String _selectedStatus = '';
  String _selectedSpecies = '';
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final favs = await _apiService.getFavoriteIds();
      final chars = await _apiService.fetchCharacters(
        query: _searchController.text,
        status: _selectedStatus,
        species: _selectedSpecies,
      );
      setState(() {
        _favoriteIds = favs.toSet();
        _characters = chars;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  Future<void> _applySearchAndFilters() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final chars = await _apiService.fetchCharacters(
        query: _searchController.text,
        status: _selectedStatus,
        species: _selectedSpecies,
      );
      setState(() {
        _characters = chars;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  Future<void> _openAdvancedFilter() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AdvancedFilterScreen(
          initialName: _searchController.text,
          initialStatus: _selectedStatus,
          initialSpecies: _selectedSpecies,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        _searchController.text = result['name'] ?? '';
        _selectedStatus = result['status'] ?? '';
        _selectedSpecies = result['species'] ?? '';
      });
      await _applySearchAndFilters();
    }
  }

  Future<void> _handleToggleFavorite(int characterId) async {
    final isNowFav = await _apiService.toggleFavorite(characterId);
    setState(() {
      if (isNowFav) {
        _favoriteIds.add(characterId);
      } else {
        _favoriteIds.remove(characterId);
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayedCharacters = _showOnlyFavorites
        ? _characters.where((c) => _favoriteIds.contains(c.id)).toList()
        : _characters;

    final hasActiveFilters =
        _selectedStatus.isNotEmpty || _selectedSpecies.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rick and Morty'),
        actions: [
          IconButton(
            tooltip: 'Filtro avanzado',
            icon: Badge(
              isLabelVisible: hasActiveFilters,
              child: const Icon(Icons.tune),
            ),
            onPressed: _openAdvancedFilter,
          ),
          IconButton(
            tooltip: _showOnlyFavorites ? 'Ver todos' : 'Ver favoritos',
            icon: Icon(
              _showOnlyFavorites ? Icons.favorite : Icons.favorite_border,
              color: _showOnlyFavorites ? Colors.red : null,
            ),
            onPressed: () {
              setState(() {
                _showOnlyFavorites = !_showOnlyFavorites;
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Form(
              key: _searchFormKey,
              child: TextFormField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Buscar personaje...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            _applySearchAndFilters();
                          },
                        )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  final text = value?.trim() ?? '';
                  if (text.isNotEmpty && text.length < 2) {
                    return 'Escribe al menos 2 letras para buscar';
                  }
                  if (text.isNotEmpty &&
                      !RegExp(r'^[a-zA-ZÀ-ÿ\s]+$').hasMatch(text)) {
                    return 'Solo se permiten letras';
                  }
                  return null;
                },
                onFieldSubmitted: (_) {
                  if (_searchFormKey.currentState!.validate()) {
                    _applySearchAndFilters();
                  }
                },
              ),
            ),
          ),
          Expanded(
            child: _buildBody(displayedCharacters),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(List<Character> displayedCharacters) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_errorMessage!, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _loadInitialData,
              child: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    if (displayedCharacters.isEmpty) {
      return const Center(child: Text('No se encontraron personajes.'));
    }

    return RefreshIndicator(
      onRefresh: _applySearchAndFilters,
      child: ListView.builder(
        itemCount: displayedCharacters.length,
        itemBuilder: (context, index) {
          final character = displayedCharacters[index];
          final isFav = _favoriteIds.contains(character.id);

          return CharacterCard(
            character: character,
            isFavorite: isFav,
            onFavoriteToggle: () => _handleToggleFavorite(character.id),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CharacterDetailScreen(
                    character: character,
                    isFavorite: isFav,
                    onFavoriteToggle: () => _handleToggleFavorite(character.id),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}