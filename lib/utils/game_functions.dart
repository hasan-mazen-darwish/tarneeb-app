import "dart:typed_data";

import "package:tarneeb/utils/database_service.dart";

class GameFunctions {
  static Future<int> addPlayer(
    String name,
    String? description,
    Uint8List image,
  ) async {
    final db = await DatabaseService.database;
    return await db.insert("players", {
      "name": name,
      "description": description,
      "image": image,
      "created_at": DateTime.now().millisecondsSinceEpoch,
    });
  }
}
