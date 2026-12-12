import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/caracter.dart';

class CharacterDetailScreen extends StatelessWidget {
  final Character character;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;

  const CharacterDetailScreen({
    super.key,
    required this.character,
    required this.isFavorite,
    required this.onFavoriteToggle,
  });

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'alive':
        return Colors.green;
      case 'dead':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      appBar: AppBar(
        title: Text(character.name),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.05, // 5% de margen lateral responsivo
          vertical: 20,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Imagen responsiva: 70% en móvil con tope nativo de 300x300 px
                Hero(
                  tag: 'character_${character.id}',
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 300,
                      maxHeight: 300,
                    ),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          character.image,
                          width: screenWidth * 0.7,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                            color: Colors.grey.shade300,
                            child: const Icon(Icons.broken_image, size: 48),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  character.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                // Chip visual con el estado del personaje
                Chip(
                  avatar: CircleAvatar(
                    backgroundColor: _getStatusColor(character.status),
                    radius: 6,
                  ),
                  label: Text(
                    '${character.status} • ${character.species}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: 20),
                // Tarjeta de información detallada
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _buildInfoRow(
                          Icons.monitor_heart,
                          'Estado',
                          character.status,
                        ),
                        const Divider(),
                        _buildInfoRow(
                          Icons.person_outline,
                          'Especie',
                          character.species,
                        ),
                        const Divider(),
                        _buildInfoRow(
                          Icons.wc,
                          'Género',
                          character.gender,
                        ),
                        const Divider(),
                        _buildInfoRow(
                          Icons.public,
                          'Origen',
                          character.origin,
                        ),
                        const Divider(),
                        _buildInfoRow(
                          Icons.location_on_outlined,
                          'Ubicación',
                          character.location,
                        ),
                        const Divider(),
                        _buildInfoRow(
                          Icons.movie_outlined,
                          'Episodios',
                          '${character.episodeCount} apariciones',
                        ),
                        const Divider(),
                        _buildInfoRow(
                          Icons.tag,
                          'ID en API',
                          '#${character.id}',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.teal),
          const SizedBox(width: 12),
          Text(
            '$label: ',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}