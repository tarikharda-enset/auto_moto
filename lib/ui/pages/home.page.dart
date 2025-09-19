import 'package:auto_moto/application/providers/providers.dart';
import 'package:auto_moto/ui/widgets/login.widget.dart';
import 'package:auto_moto/ui/widgets/signed-in.widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authNotifierProvider);

    return Scaffold(
      body: auth.when(
        data: (data) {
          if (data.isAuthenticated == true) {
            return SignedInWidget();
          } else {
            return LoginWidget();
          }
        },
        error: (error, stackTrace) {
          return LoginWidget();
        },
        loading: () {
          return LoginWidget();
        },
      ),
    );
  }
}
