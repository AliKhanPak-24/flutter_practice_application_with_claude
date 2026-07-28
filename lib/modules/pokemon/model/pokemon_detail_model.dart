import '../entity/pokemon_entity.dart';
import '../entity/pokemon_stat_entity.dart';
import '../entity/pokemon_type_entity.dart';

class PokemonDetailModel {
  const PokemonDetailModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.height,
    required this.weight,
    required this.types,
    required this.abilities,
    required this.stats,
  });

  final int id;
  final String name;
  final String imageUrl;
  final int height;
  final int weight;
  final List<String> types;
  final List<String> abilities;
  final List<PokemonStatModel> stats;

  factory PokemonDetailModel.fromJson(Map<String, dynamic> json) {
    final id = json['id'] as int;
    final sprite = (json['sprites'] as Map<String, dynamic>?)?['front_default'] as String?;
    return PokemonDetailModel(
      id: id,
      name: json['name'] as String,
      imageUrl: sprite ?? 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png',
      height: json['height'] as int,
      weight: json['weight'] as int,
      types: (json['types'] as List)
          .map((e) => (e as Map<String, dynamic>)['type']['name'] as String)
          .toList(),
      abilities: (json['abilities'] as List)
          .map((e) => (e as Map<String, dynamic>)['ability']['name'] as String)
          .toList(),
      stats: (json['stats'] as List).map((e) => PokemonStatModel.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  PokemonEntity toEntity() {
    return PokemonEntity(
      id: id,
      name: name,
      imageUrl: imageUrl,
      height: height,
      weight: weight,
      types: types.map((name) => PokemonTypeEntity(name: name)).toList(),
      abilities: abilities,
      stats: stats.map((s) => PokemonStatEntity(name: s.name, baseStat: s.baseStat)).toList(),
    );
  }
}

class PokemonStatModel {
  const PokemonStatModel({required this.name, required this.baseStat});

  final String name;
  final int baseStat;

  factory PokemonStatModel.fromJson(Map<String, dynamic> json) {
    return PokemonStatModel(
      name: (json['stat'] as Map<String, dynamic>)['name'] as String,
      baseStat: json['base_stat'] as int,
    );
  }
}
