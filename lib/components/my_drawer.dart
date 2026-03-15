import 'package:flutter/material.dart';
import 'package:foody/components/my_drawer_tile.dart';
import 'package:foody/services/auth/auth_service.dart';

import '../pages/settings_page.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  void logout() {
    final authService = AuthService();
    authService.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.background,
      child: Column(
        children: [
          //app logo
          Padding(padding: const EdgeInsets.only(top: 100.0),
          child: Icon(
            Icons.lock_open_rounded,
            size: 80.0,
            color: Theme.of(context).colorScheme.inversePrimary,
          ),),

          Padding(
            padding: const EdgeInsets.all(25.0),
              child: Divider(
                color: Theme.of(context).colorScheme.secondary,
              ),),

          //home list tile
          MyDrawerTile(onTap: () => Navigator.pop(context), text: 'H O M E', icon: Icons.home),

          //settings list tile
          MyDrawerTile(
              onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(
                 builder: (context) => const SettingsPage(),
              ));},
              text: 'S E T T I N G S', icon: Icons.settings),

          const Spacer(),

          //logout list tile
          MyDrawerTile(onTap: logout, text: 'L O G O U T', icon: Icons.logout),

          const SizedBox(height: 25.0,),

        ],
      ),
    );
  }
}
