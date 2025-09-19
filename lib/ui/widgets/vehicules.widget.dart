import 'package:auto_moto/application/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

class VehiculesWidget extends ConsumerWidget {
  const VehiculesWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final voitures = ref.watch(vehiculesProvider);
    return voitures.when(
      data:
          (data) => ListView.separated(
            itemBuilder:
                (context, index) => ListTile(
                  title: Card.outlined(
                    color: Colors.white,
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset("${data[index].photo}"),
                            Divider(),
                            Card.outlined(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Text("${data[index].marque}"),
                                    Text("${data[index].couleur}"),
                                    Text("${data[index].modele}"),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            separatorBuilder: (context, index) => Divider(),
            itemCount: voitures.value?.length as int,
          ),
      error: (error, stackTrace) => Center(child: Text(error.toString())),
      loading: () => CircularProgressIndicator(),
    );
  }
}
