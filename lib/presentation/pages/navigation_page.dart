import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../generated/slang/slang.g.dart';
import '../../utils/theme_extension.dart';

class NavigationPage extends StatelessWidget {
  const NavigationPage({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurfaceVariant,
        showUnselectedLabels: true,
        onTap: (value) => navigationShell.goBranch(value),
        items: [
          BottomNavigationBarItem(
            // icon: AppAssets.icons.bottomBar.shop.svg(),
            icon: Icon(Icons.home, color: colorScheme.primary),
            label: context.t.navigation.grid,
          ),
          BottomNavigationBarItem(
            // icon: AppAssets.icons.bottomBar.cart.svg(),
            icon: Icon(Icons.access_time, color: colorScheme.primary),
            label: context.t.navigation.history,
          ),
          BottomNavigationBarItem(
            // icon: AppAssets.icons.bottomBar.account.svg(),
            icon: Icon(Icons.settings, color: colorScheme.primary),
            label: context.t.navigation.settings,
          ),
        ],
      ),
    );
  }
}
