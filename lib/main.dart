import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarneeb/screens/main_screen.dart';
import 'package:tarneeb/screens/players_screen.dart';
import 'package:tarneeb/theme.dart';
import 'package:tarneeb/widgets/drawer.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;

void main() {
  runApp(const MainApp());
}

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter _router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: "/",
  routes: [
    ShellRoute(
      routes: [
        GoRoute(path: "/", builder: (context, state) => MainScreen()),
        GoRoute(path: "/players", builder: (context, state) => PlayersScreen()),
      ],
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) => ScaffoldApp(child: child),
    ),
  ],
);

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: "تطبيق الطرنيب",
      theme: appTheme,
      routerConfig: _router,
      locale: const Locale("ar"),
      supportedLocales: const [Locale("ar"), Locale("en")],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
    );
  }
}

class ScaffoldApp extends StatelessWidget {
  final Widget child;
  const ScaffoldApp({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("تطبيق الطرنيب"),
        leading: DrawerButton(),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: child,
      drawer: AppDrawer(),
    );
  }
}
