import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/extensions/string_extensions.dart';
import '../../../core/global_widgets/loading_widget.dart';
import '../../../core/global_widgets/no_record_widget.dart';
import '../../../core/utils/app_text_style.dart';
import '../controller/pokemon_detail_controller.dart';
import '../widget/pokemon_stat_bar_widget.dart';
import '../widget/pokemon_type_badge_widget.dart';

class PokemonDetailView extends StatelessWidget {
  const PokemonDetailView({super.key, required this.idOrName});

  final String idOrName;

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<PokemonDetailController>(tag: idOrName)
        ? Get.find<PokemonDetailController>(tag: idOrName)
        : Get.put(PokemonDetailController(idOrName), tag: idOrName);

    return Scaffold(
      appBar: AppBar(title: const Text('Pokémon Detail')),
      body: Obx(() {
        if (controller.isLoading.value == PokemonDetailLoadingType.initial) {
          return const LoadingWidget();
        }
        final pokemon = controller.pokemon.value;
        if (pokemon == null) {
          return const NoRecordWidget(message: 'Pokémon not found');
        }
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Image.network(
                  pokemon.imageUrl,
                  height: 160,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_not_supported_outlined, size: 120),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '#${pokemon.id} ${pokemon.name.toCapitalized()}',
                style: AppTextStyle.textStyleLargeBold,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  for (final type in pokemon.types) PokemonTypeBadgeWidget(label: type.name),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text('Height: ${(pokemon.height ?? 0) / 10} m', style: AppTextStyle.textStyleSmallNormal),
                  Text('Weight: ${(pokemon.weight ?? 0) / 10} kg', style: AppTextStyle.textStyleSmallNormal),
                ],
              ),
              const SizedBox(height: 20),
              Text('Abilities', style: AppTextStyle.textStyleMediumBold),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final ability in pokemon.abilities) PokemonTypeBadgeWidget(label: ability),
                ],
              ),
              const SizedBox(height: 20),
              Text('Base Stats', style: AppTextStyle.textStyleMediumBold),
              const SizedBox(height: 8),
              for (final stat in pokemon.stats) PokemonStatBarWidget(label: stat.name, value: stat.baseStat),
            ],
          ),
        );
      }),
    );
  }
}
