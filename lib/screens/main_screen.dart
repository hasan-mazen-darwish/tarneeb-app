import 'package:material_ui/material_ui.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(3),
      child: Column(
        children: [
          const Center(
            child: Text(
              "تسجيل ضمانات الطرنيب",
              textScaler: TextScaler.linear(1.6),
            ),
          ),
          const Divider(),
        ],
      ),
    );
  }
}
