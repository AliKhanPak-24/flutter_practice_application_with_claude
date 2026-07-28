import 'package:get/get.dart';
import '../../../core/utils/message.dart';
import '../../../data/api/api.dart';
import '../../../data/api/api_endpoints.dart';
import '../datasource/pokemon_remote_data_source.dart';
import '../entity/pokemon_entity.dart';
import '../repository/pokemon_repository.dart';
import '../repository/pokemon_repository_impl.dart';

enum PokemonDetailLoadingType { idle, initial }

class PokemonDetailController extends GetxController {
  // Repository is injectable so tests/other callers can swap in a fake
  // instead of hitting the real API; defaults to the real one when omitted.
  PokemonDetailController(this.idOrName, {PokemonRepository? repository}) : _injectedRepository = repository;

  final String idOrName;
  final PokemonRepository? _injectedRepository;
  late PokemonRepository pokemonRepository;

  final isLoading = PokemonDetailLoadingType.idle.obs;
  final pokemon = Rx<PokemonEntity?>(null);

  @override
  void onInit() {
    super.onInit();
    pokemonRepository = _injectedRepository ??
        PokemonRepositoryImpl(
          dataSource: PokemonRemoteDataSource(ApiClient(baseUrl: kPokeApiBaseUrl)),
        );
    fetchDetail();
  }

  Future<void> fetchDetail() async {
    isLoading.value = PokemonDetailLoadingType.initial;
    try {
      pokemon.value = await pokemonRepository.getPokemonDetail(idOrName);
    } catch (e) {
      Message.errorSnackBar(message: 'Failed to load Pokémon detail. $e');
    } finally {
      isLoading.value = PokemonDetailLoadingType.idle;
    }
  }
}
