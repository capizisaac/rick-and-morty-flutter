class Character {
  final int id;
  final String name;
  final String status;
  final String species;
  final String gender;
  final String origin;
  final String location;
  final int episodeCount;
  final String image;

  Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    this.gender = 'Unknown',
    this.origin = 'Unknown',
    this.location = 'Unknown',
    this.episodeCount = 0,
    required this.image,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      species: json['species'],
      gender: json['gender'] ?? 'Unknown',
      origin: json['origin']?['name'] ?? 'Unknown',
      location: json['location']?['name'] ?? 'Unknown',
      episodeCount: (json['episode'] as List?)?.length ?? 0,
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'status': status,
      'species': species,
      'gender': gender,
      'origin': {'name': origin},
      'location': {'name': location},
      'episode': List.filled(episodeCount, ''),
      'image': image,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Character &&
        other.id == id &&
        other.name == name &&
        other.status == status &&
        other.species == species &&
        other.gender == gender &&
        other.origin == origin &&
        other.location == location &&
        other.episodeCount == episodeCount &&
        other.image == image;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      name,
      status,
      species,
      gender,
      origin,
      location,
      episodeCount,
      image,
    );
  }
}
