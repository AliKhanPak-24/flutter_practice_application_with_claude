import '../entity/pokemon_entity.dart';

abstract class PokemonRepository {
  Future<PokemonPage> getPokemonList({required int offset, required int limit});

  Future<PokemonEntity> getPokemonDetail(String idOrName);
}

class PokemonPage {
  const PokemonPage({required this.items, required this.hasMore});

  final List<PokemonEntity> items;
  final bool hasMore;
}
