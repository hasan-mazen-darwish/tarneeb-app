import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("صفحة اللعب اﻷساسية"),
            onTap: () {
              GoRouter.of(context).go("/");
              Scaffold.of(context).closeDrawer();
            },
          ),
          ListTile(
            leading: const Icon(Icons.people),
            title: const Text("اللاعبين"),
            onTap: () {
              GoRouter.of(context).push("/players");
              Scaffold.of(context).closeDrawer();
            },
          ),
        ],
      ),
    );
  }
}
