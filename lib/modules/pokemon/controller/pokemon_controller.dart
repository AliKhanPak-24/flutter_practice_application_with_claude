import 'package:get/get.dart';
import '../../../core/utils/message.dart';
import '../../../data/api/api.dart';
import '../../../data/api/api_endpoints.dart';
import '../datasource/pokemon_remote_data_source.dart';
import '../entity/pokemon_entity.dart';
import '../repository/pokemon_repository.dart';
import '../repository/pokemon_repository_impl.dart';

enum PokemonLoadingType { idle, initial, loadMore }

class PokemonController extends GetxController {
  // Repository is injectable so tests/other callers can swap in a fake
  // instead of hitting the real API; defaults to the real one when omitted.
  PokemonController({PokemonRepository? repository}) : _injectedRepository = repository;

  final PokemonRepository? _injectedRepository;
  late PokemonRepository pokemonRepository;

  final isLoading = PokemonLoadingType.idle.obs;
  final pokemonList = <PokemonEntity>[].obs;
  final hasMore = true.obs;

  static const int _pageSize = 20;
  int _offset = 0;

  @override
  void onInit() {
    super.onInit();
    pokemonRepository = _injectedRepository ??
        PokemonRepositoryImpl(
          dataSource: PokemonRemoteDataSource(ApiClient(baseUrl: kPokeApiBaseUrl)),
        );
    fetchInitial();
  }

  Future<void> fetchInitial() async {
    isLoading.value = PokemonLoadingType.initial;
    _offset = 0;
    try {
      final page = await pokemonRepository.getPokemonList(offset: _offset, limit: _pageSize);
      pokemonList.assignAll(page.items);
      hasMore.value = page.hasMore;
      _offset = pokemonList.length;
    } catch (e) {
      Message.errorSnackBar(message: 'Failed to load Pokémon list. $e');
    } finally {
      isLoading.value = PokemonLoadingType.idle;
    }
  }

  Future<void> fetchMore() async {
    if (isLoading.value != PokemonLoadingType.idle || !hasMore.value) return;
    isLoading.value = PokemonLoadingType.loadMore;
    try {
      final page = await pokemonRepository.getPokemonList(offset: _offset, limit: _pageSize);
      pokemonList.addAll(page.items);
      hasMore.value = page.hasMore;
      _offset = pokemonList.length;
    } catch (e) {
      Message.errorSnackBar(message: 'Failed to load more Pokémon. $e');
    } finally {
      isLoading.value = PokemonLoadingType.idle;
    }
  }
}
