import 'package:auto_moto/application/providers/providers.dart';
import 'package:auto_moto/domain/voiture.model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VehicleCard extends StatelessWidget {
  final Voiture voiture;
  final VoidCallback onToggleFavorite;
  final bool isFavorite;

  const VehicleCard({
    super.key,
    required this.voiture,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            if (voiture.photo != null)
              Image.asset(
                voiture.photo!,
                errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
              ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(voiture.marque ?? ''),
                Text(voiture.couleur ?? ''),
                Text(voiture.modele ?? ''),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  voiture.prixEur != null
                      ? '${voiture.prixEur} €'
                      : '',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.red : null,
                  ),
                  onPressed: onToggleFavorite,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class VehicleCardWithFavorite extends ConsumerWidget {
  final Voiture voiture;

  const VehicleCardWithFavorite({super.key, required this.voiture});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFav = ref.watch(favoritesProvider).contains(voiture.id);
    return VehicleCard(
      voiture: voiture,
      isFavorite: isFav,
      onToggleFavorite: () {
        ref.read(favoritesProvider.notifier).toggle(voiture.id!);
      },
    );
  }
}
