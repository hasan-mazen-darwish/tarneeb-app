import 'dart:io';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  Future<Database>? _db;
  Future<Database> get database => _db ??= _open();

  Future<void> _schemaOfDatabase(Database db, int version) async {
    await db.execute('''
      CREATE OR REPLACE TABLE players (
        id INT PRIMARY KEY AUTOINCREMENT,
        player1 INT NOT NULL,
        FOREIGN KEY(player1) REFERENCES players(id),
        player2 INT NOT NULL,
        FOREIGN KEY(player2) REFERENCES players(id),
        player3 INT NOT NULL,
        FOREIGN KEY(player3) REFERENCES players(id),
        player4 INT NOT NULL,
        FOREIGN KEY(player4) REFERENCES players(id),
        name TEXT NOT NULL,
        description TEXT NULL,
        image TEXT NULL,
        created_at INT NOT NULL
      );

      CREATE OR REPLACE TABLE scores (
        id INT PRIMARY KEY AUTOINCREMENT,
        player1 INT NOT NULL,
        FOREIGN KEY(player1) REFERENCES players(id),
        player2 INT NOT NULL,
        FOREIGN KEY(player2) REFERENCES players(id),
        player3 INT NOT NULL,
        FOREIGN KEY(player3) REFERENCES players(id),
        player4 INT NOT NULL,
        FOREIGN KEY(player4) REFERENCES players(id)
      );

      CREATE OR REPLACE TABLE games (
        id INT PRIMARY KEY AUTOINCREMENT,
        title TEXT NULL,
        description TEXT NULL,
        scores_table INT NOT NULL,
        FOREIGN KEY (scores_table) REFERENCES scores(id),
        created_at INT NOT NULL
      );
    ''');
  }

  Future<Database> _open() async {
    final dir = await getDatabasesPath();
    try {
      await Directory(dir).create(recursive: true);
    } catch (_) {}

    final path = join(dir, "base.db");
    return openDatabase(
      path,
      version: 1,
      onCreate: _schemaOfDatabase,
      onConfigure: (db) => db.execute('''PRAGMA foreign_keys = ON'''),
    );
  }
}
