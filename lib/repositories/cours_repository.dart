import 'package:sqflite/sqflite.dart';

import '../core/database/database_helper.dart';
import '../models/course.dart';

class CourseRepository {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  /// ==========================
  /// Ajouter un cours
  /// ==========================
  Future<int> ajouter(Course course) async {
    final Database db = await _databaseHelper.database;

    return await db.insert(
      "cours",
      course.toMap(),
    );
  }

  /// ==========================
  /// Récupérer tous les cours
  /// ==========================
  Future<List<Course>> recupererTous() async {
    final Database db = await _databaseHelper.database;

    final List<Map<String, dynamic>> resultat =
        await db.query("cours");

    return resultat.map((e) => Course.fromMap(e)).toList();
  }

  /// ==========================
  /// Récupérer un cours par son id
  /// ==========================
  Future<Course?> recupererParId(int id) async {
    final Database db = await _databaseHelper.database;

    final resultat = await db.query(
      "cours",
      where: "id = ?",
      whereArgs: [id],
    );

    if (resultat.isEmpty) {
      return null;
    }

    return Course.fromMap(resultat.first);
  }

  /// ==========================
  /// Modifier un cours
  /// ==========================
  Future<int> modifier(Course course) async {
    final Database db = await _databaseHelper.database;

    return await db.update(
      "cours",
      course.toMap(),
      where: "id = ?",
      whereArgs: [course.id],
    );
  }

  /// ==========================
  /// Supprimer un cours
  /// ==========================
  Future<int> supprimer(int id) async {
    final Database db = await _databaseHelper.database;

    return await db.delete(
      "cours",
      where: "id = ?",
      whereArgs: [id],
    );
  }
}