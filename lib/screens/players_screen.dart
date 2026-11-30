import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:tarneeb/utils/imaging.dart';

class PlayersScreen extends StatefulWidget {
  const PlayersScreen({super.key});

  @override
  State<PlayersScreen> createState() => _PlayersScreenState();
}

class _PlayersScreenState extends State<PlayersScreen> {
  String name = "";
  String? description;
  Uint8List? image;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text("اللاعبين", textScaler: TextScaler.linear(1.6)),
          ),
          const Divider(),
          const Text("إضافة لاعب جديد:", textScaler: TextScaler.linear(1.2)),
          Form(
            child: Padding(
              padding: EdgeInsetsGeometry.all(3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: "الاسم *",
                      icon: Icon(Icons.edit),
                    ),
                    validator: (v) =>
                        (v == null || v.isEmpty) ? "اسم اللاعب مطلوب" : null,
                    onChanged: (name) {
                      setState(() {
                        this.name = name;
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: "وصف اللاعب",
                      icon: Icon(Icons.article),
                    ),
                    onChanged: (description) {
                      setState(() {
                        this.description = description.isEmpty
                            ? null
                            : description;
                      });
                    },
                    maxLines: 3,
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: Center(
                      child: Row(
                        spacing: 10,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () async {
                              final img = await getGalleryImage();
                              if (img != null) {
                                final bin = await compressImage(img);
                                setState(() {
                                  image = bin;
                                });
                              } else {
                                setState(() {
                                  image = null;
                                });
                              }
                            },
                            label: const Text("أخذ صورة من المعرض"),
                            icon: const Icon(Icons.image),
                          ),
                          ElevatedButton.icon(
                            onPressed: () async {
                              final img = await getCameraImage();
                              if (img != null) {
                                final bin = await compressImage(img);
                                setState(() {
                                  image = bin;
                                });
                              } else {
                                setState(() {
                                  image = null;
                                });
                              }
                            },
                            label: const Text("أخذ صورة من الكاميرا"),
                            icon: const Icon(Icons.camera),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          image != null && image!.isNotEmpty
              ? Image.memory(image!)
              : const Center(child: Text("لم يتم تحديد صورة للاعب بعد.")),
        ],
      ),
    );
  }
}
