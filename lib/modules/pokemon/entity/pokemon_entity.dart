import 'pokemon_stat_entity.dart';
import 'pokemon_type_entity.dart';

class PokemonEntity {
  const PokemonEntity({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.height,
    this.weight,
    this.types = const [],
    this.abilities = const [],
    this.stats = const [],
  });

  final int id;
  final String name;
  final String imageUrl;

  // Populated only by getPokemonDetail — the list view only needs id/name/imageUrl.
  final int? height;
  final int? weight;
  final List<PokemonTypeEntity> types;
  final List<String> abilities;
  final List<PokemonStatEntity> stats;
}
