import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:flutter_practice_application_with_claude/core/preferences/app_preferences.dart';
import 'package:flutter_practice_application_with_claude/main.dart';
import 'package:flutter_practice_application_with_claude/modules/pokemon/controller/pokemon_controller.dart';
import 'package:flutter_practice_application_with_claude/modules/pokemon/controller/pokemon_detail_controller.dart';
import 'package:flutter_practice_application_with_claude/modules/pokemon/entity/pokemon_entity.dart';
import 'package:flutter_practice_application_with_claude/modules/pokemon/entity/pokemon_stat_entity.dart';
import 'package:flutter_practice_application_with_claude/modules/pokemon/entity/pokemon_type_entity.dart';
import 'package:flutter_practice_application_with_claude/modules/pokemon/repository/pokemon_repository.dart';
import 'package:flutter_practice_application_with_claude/services/app_bootstrap_service.dart';

class _FakePokemonRepository implements PokemonRepository {
  _FakePokemonRepository({this.items = const [], this.detail});

  final List<PokemonEntity> items;
  final PokemonEntity? detail;

  @override
  Future<PokemonPage> getPokemonList({required int offset, required int limit}) async {
    return PokemonPage(items: items, hasMore: false);
  }

  @override
  Future<PokemonEntity> getPokemonDetail(String idOrName) async {
    return detail ?? PokemonEntity(id: int.parse(idOrName), name: 'unknown', imageUrl: '');
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    // GetStorage resolves a documents directory via path_provider, which has
    // no platform implementation in the plain `flutter test` VM — mock it.
    const channel = MethodChannel('plugins.flutter.io/path_provider');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (MethodCall methodCall) async => Directory.systemTemp.path,
    );
    await GetStorage.init();
  });

  setUp(() {
    AppPreferences.removeApiToken();
    Get.put<AppBootstrapService>(AppBootstrapService());
    // Each test registers its own PokemonController (if it needs one) instead
    // of sharing one from here — Get.put on an already-registered type does
    // NOT replace the existing singleton, so registering a default here and
    // then re-registering inside a test silently keeps the first one.
  });

  tearDown(() {
    AppPreferences.removeApiToken();
    Get.reset();
  });

  testWidgets('Shows the login screen when not authenticated', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Pokémon App'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });

  testWidgets('Redirects straight to the Pokemon list when already authenticated', (WidgetTester tester) async {
    AppPreferences.setApiToken('test-session-token');
    Get.put<PokemonController>(PokemonController(repository: _FakePokemonRepository()));

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Pokémon'), findsOneWidget);
    expect(find.text('No Pokémon found'), findsOneWidget);
  });

  testWidgets('Login screen links to the signup screen and back', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text("Don't have an account? Create one"));
    await tester.pumpAndSettle();

    expect(find.text('Create Account'), findsWidgets);

    await tester.tap(find.text('Already have an account? Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Pokémon App'), findsOneWidget);
  });

  testWidgets('Tapping a Pokemon row navigates to its detail screen', (WidgetTester tester) async {
    AppPreferences.setApiToken('test-session-token');
    const detail = PokemonEntity(
      id: 1,
      name: 'bulbasaur',
      imageUrl: 'https://example.com/bulbasaur.png',
      height: 7,
      weight: 69,
      types: [PokemonTypeEntity(name: 'grass')],
      abilities: ['overgrow'],
      stats: [PokemonStatEntity(name: 'hp', baseStat: 45)],
    );
    final fakeRepository = _FakePokemonRepository(items: const [detail], detail: detail);
    Get.put<PokemonController>(PokemonController(repository: fakeRepository));
    Get.put<PokemonDetailController>(PokemonDetailController('1', repository: fakeRepository), tag: '1');

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Bulbasaur'), findsOneWidget);

    await tester.tap(find.text('Bulbasaur'));
    await tester.pumpAndSettle();

    expect(find.text('#1 Bulbasaur'), findsOneWidget);
    expect(find.text('Hp'), findsOneWidget);
  });
}
