import 'package:auto_moto/application/providers/providers.dart';
import 'package:auto_moto/ui/widgets/vehicle_card.widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

class VehiculesWidget extends ConsumerWidget {
  const VehiculesWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final voitures = ref.watch(filteredVehiculesProvider);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: TextField(
            decoration: const InputDecoration(
              hintText: 'Search by marque, modele, type...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (value) =>
                ref.read(searchQueryProvider.notifier).state = value,
          ),
        ),
        Expanded(
          child: voitures.isEmpty
              ? const Center(child: Text('No vehicles found'))
              : ListView.builder(
                  itemCount: voitures.length,
                  itemBuilder: (context, index) =>
                      VehicleCardWithFavorite(voiture: voitures[index]),
                ),
        ),
      ],
    );
  }
}
