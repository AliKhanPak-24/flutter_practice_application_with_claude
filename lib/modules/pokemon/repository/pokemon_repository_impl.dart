import '../datasource/pokemon_remote_data_source.dart';
import '../entity/pokemon_entity.dart';
import 'pokemon_repository.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  PokemonRepositoryImpl({required this.dataSource});

  final PokemonRemoteDataSource dataSource;

  @override
  Future<PokemonPage> getPokemonList({required int offset, required int limit}) async {
    final response = await dataSource.fetchPokemonList(offset: offset, limit: limit);
    return PokemonPage(
      items: response.results.map((e) => e.toEntity()).toList(),
      hasMore: response.hasMore,
    );
  }

  @override
  Future<PokemonEntity> getPokemonDetail(String idOrName) async {
    final detail = await dataSource.fetchPokemonDetail(idOrName);
    return detail.toEntity();
  }
}
