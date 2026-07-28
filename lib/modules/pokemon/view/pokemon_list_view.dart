import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../core/extensions/string_extensions.dart';
import '../../../core/global_widgets/custom_sliver_table_widget.dart';
import '../../../core/global_widgets/loading_widget.dart';
import '../../../core/global_widgets/no_record_widget.dart';
import '../../../routes/app_routes.dart';
import '../../login/repository/login_repository_impl.dart';
import '../controller/pokemon_controller.dart';

class PokemonListView extends StatelessWidget {
  const PokemonListView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.isRegistered<PokemonController>() ? Get.find<PokemonController>() : Get.put(PokemonController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokémon'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Log out',
            onPressed: () async {
              await LoginRepositoryImpl().logout();
              if (context.mounted) context.go(Routes.login);
            },
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value == PokemonLoadingType.initial) {
          return const LoadingWidget();
        }
        if (controller.pokemonList.isEmpty) {
          return const NoRecordWidget(message: 'No Pokémon found');
        }
        return NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification.metrics.pixels >= notification.metrics.maxScrollExtent - 200) {
              controller.fetchMore();
            }
            return false;
          },
          child: CustomScrollView(
            slivers: [
              CustomSliverTableWidget(
                columns: const ['#', 'Sprite', 'Name'],
                columnFlex: const [1, 2, 4],
                rowCount: controller.pokemonList.length,
                onRowTap: (row) => context.go(Routes.pokemonDetailPath(controller.pokemonList[row].id)),
                cellBuilder: (row, col) {
                  final pokemon = controller.pokemonList[row];
                  switch (col) {
                    case 0:
                      return Text('${pokemon.id}');
                    case 1:
                      return SizedBox(
                        height: 48,
                        width: 48,
                        child: Image.network(
                          pokemon.imageUrl,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported_outlined),
                        ),
                      );
                    default:
                      return Text(pokemon.name.toCapitalized());
                  }
                },
              ),
              if (controller.hasMore.value)
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: LoadingWidget(size: 32)),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}
