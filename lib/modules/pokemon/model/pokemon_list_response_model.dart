import '../entity/pokemon_entity.dart';

class PokemonListResponseModel {
  const PokemonListResponseModel({required this.results, required this.hasMore});

  final List<PokemonSummaryModel> results;
  final bool hasMore;

  factory PokemonListResponseModel.fromJson(Map<String, dynamic> json) {
    return PokemonListResponseModel(
      results: (json['results'] as List)
          .map((e) => PokemonSummaryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      hasMore: json['next'] != null,
    );
  }
}

// A /pokemon list entry only has {name, url} — the id (and sprite) are derived from the url.
class PokemonSummaryModel {
  const PokemonSummaryModel({required this.name, required this.url});

  final String name;
  final String url;

  factory PokemonSummaryModel.fromJson(Map<String, dynamic> json) {
    return PokemonSummaryModel(name: json['name'] as String, url: json['url'] as String);
  }

  int get id {
    final segments = url.split('/').where((s) => s.isNotEmpty).toList();
    return int.parse(segments.last);
  }

  PokemonEntity toEntity() {
    return PokemonEntity(
      id: id,
      name: name,
      imageUrl: 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png',
    );
  }
}
