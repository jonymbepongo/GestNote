import 'package:sqflite/sqflite.dart';

import '../core/database/database_helper.dart';
import '../models/bulletin.dart';

class BulletinRepository {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  /// ==========================
  /// Ajouter un bulletin
  /// ==========================
  Future<int> ajouter(Bulletin bulletin) async {
    final Database db = await _databaseHelper.database;

    return await db.insert(
      "bulletin",
      bulletin.toMap(),
    );
  }

  /// ==========================
  /// Recuperer tous les bulletins
  /// ==========================
  Future<List<Bulletin>> recupererTous() async {
    final Database db = await _databaseHelper.database;

    final List<Map<String, dynamic>> resultat = await db.query("bulletin");

    return resultat.map((e) => Bulletin.fromMap(e)).toList();
  }

  /// ==========================
  /// Recuperer un bulletin par son id
  /// ==========================
  Future<Bulletin?> recupererParId(int id) async {
    final Database db = await _databaseHelper.database;

    final resultat = await db.query(
      "bulletin",
      where: "id = ?",
      whereArgs: [id],
    );

    if (resultat.isEmpty) {
      return null;
    }

    return Bulletin.fromMap(resultat.first);
  }

  /// ==========================
  /// Modifier un bulletin
  /// ==========================
  Future<int> modifier(Bulletin bulletin) async {
    final Database db = await _databaseHelper.database;

    return await db.update(
      "bulletin",
      bulletin.toMap(),
      where: "id = ?",
      whereArgs: [bulletin.id],
    );
  }

  /// ==========================
  /// Supprimer un bulletin
  /// ==========================
  Future<int> supprimer(int id) async {
    final Database db = await _databaseHelper.database;

    return await db.delete(
      "bulletin",
      where: "id = ?",
      whereArgs: [id],
    );
  }
}
