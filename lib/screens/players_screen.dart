import 'package:material_ui/material_ui.dart';

class PlayersScreen extends StatefulWidget {
  const PlayersScreen({super.key});

  @override
  State<PlayersScreen> createState() => _PlayersScreenState();
}

class _PlayersScreenState extends State<PlayersScreen> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(3),
      child: Column(
        children: [
          const Center(
            child: Text("اللاعبين", textScaler: TextScaler.linear(1.6)),
          ),
          const Divider(),
          const Text("إضافة لاعب جديد:"),
        ],
      ),
    );
  }
}
