import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../core/preferences/app_preferences.dart';
import '../modules/login/view/login_view.dart';
import '../modules/pokemon/view/pokemon_detail_view.dart';
import '../modules/pokemon/view/pokemon_list_view.dart';
import '../modules/signup/view/signup_view.dart';
import 'app_routes.dart';
import 'routes_constant.dart';

bool get _isLoggedIn {
  final token = AppPreferences.getApiToken;
  return token != null && token.isNotEmpty;
}

bool _isAuthRoute(String location) => location == Routes.login || location == Routes.signup;

final GoRouter router = GoRouter(
  navigatorKey: Get.key,
  initialLocation: Routes.login,
  redirect: (context, state) {
    final loggedIn = _isLoggedIn;
    final atAuthRoute = _isAuthRoute(state.matchedLocation);
    if (!loggedIn && !atAuthRoute) return Routes.login;
    if (loggedIn && atAuthRoute) return Routes.pokemonList;
    return null;
  },
  routes: [
    GoRoute(
      name: RoutesConstant.login,
      path: Routes.login,
      builder: (context, state) => const LoginView(),
    ),
    GoRoute(
      name: RoutesConstant.signup,
      path: Routes.signup,
      builder: (context, state) => const SignupView(),
    ),
    GoRoute(
      name: RoutesConstant.pokemonList,
      path: Routes.pokemonList,
      builder: (context, state) => const PokemonListView(),
    ),
    GoRoute(
      name: RoutesConstant.pokemonDetail,
      path: Routes.pokemonDetail,
      builder: (context, state) => PokemonDetailView(idOrName: state.pathParameters['id']!),
    ),
    // Additional features are grouped behind a persistent shell via ShellRoute, e.g.:
    // ShellRoute(
    //   builder: (context, state, child) => AppShellView(child: child),
    //   routes: [...],
    // ),
  ],
);
