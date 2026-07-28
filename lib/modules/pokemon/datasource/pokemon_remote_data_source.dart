import '../../../data/api/api.dart';
import '../../../data/api/api_endpoints.dart';
import '../model/pokemon_detail_model.dart';
import '../model/pokemon_list_response_model.dart';

// Only place that knows the raw PokeAPI JSON shape/endpoint.
class PokemonRemoteDataSource {
  PokemonRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<PokemonListResponseModel> fetchPokemonList({required int offset, required int limit}) async {
    final json = await _apiClient.get(
      kPokemonList,
      queryParameters: {'offset': offset, 'limit': limit},
    );
    return PokemonListResponseModel.fromJson(json as Map<String, dynamic>);
  }

  // Detail lives at the same base path as the list (kPokemonList == '/pokemon'),
  // just with the id/name appended — no separate endpoint constant needed.
  Future<PokemonDetailModel> fetchPokemonDetail(String idOrName) async {
    final json = await _apiClient.get('$kPokemonList/$idOrName');
    return PokemonDetailModel.fromJson(json as Map<String, dynamic>);
  }
}
