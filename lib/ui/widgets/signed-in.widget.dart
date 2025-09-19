import 'package:auto_moto/application/providers/providers.dart';
import 'package:auto_moto/ui/widgets/account.widget.dart';
import 'package:auto_moto/ui/widgets/gallery.widget.dart';
import 'package:auto_moto/ui/widgets/vehicules.widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignedInWidget extends ConsumerWidget {
  const SignedInWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(navigationNotifierProvider);
    final authProvider = ref.watch(authNotifierProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text("Private Space"),
        actions: [
          Text(
            "${authProvider.value?.email}",
            style: TextStyle(color: Theme.of(context).indicatorColor),
          ),
          IconButton(
            onPressed: () {
              ref.read(authNotifierProvider.notifier).logout();
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body:
          [
            const VehiculesWidget(),
            const GalleryWidget(),
            const AccountWidget(),
          ][index as int],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        indicatorColor: Colors.amberAccent,
        onDestinationSelected: (value) {
          ref.read(navigationNotifierProvider.notifier).selectIndex(value);
        },
        destinations: const [
          NavigationDestination(
            selectedIcon: Icon(Icons.home),
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.browse_gallery),
            icon: Icon(Icons.browse_gallery_outlined),
            label: "Gallery",
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.person),
            icon: Icon(Icons.person_outline),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}
