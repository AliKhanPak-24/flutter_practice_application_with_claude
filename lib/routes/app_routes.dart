// Route path constants.
abstract class Routes {
  static const String login = '/';
  static const String signup = '/signup';
  static const String pokemonList = '/pokemon';
  static const String pokemonDetail = '/pokemon/:id';

  static String pokemonDetailPath(int id) => '$pokemonList/$id';
}
