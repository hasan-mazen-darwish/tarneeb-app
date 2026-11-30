import 'package:material_ui/material_ui.dart';

class PlayersScreen extends StatelessWidget {
  const PlayersScreen({super.key});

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
