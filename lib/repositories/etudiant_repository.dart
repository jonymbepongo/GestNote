import 'package:sqflite/sqflite.dart';

import '../core/database/database_helper.dart';
import '../models/student.dart';

class StudentRepository {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  /// ==========================
  /// Ajouter un étudiant
  /// ==========================
  Future<int> ajouter(Student student) async {
    final Database db = await _databaseHelper.database;

    return await db.insert(
      "etudiant",
      student.toMap(),
    );
  }

  /// ==========================
  /// Récupérer tous les étudiants
  /// ==========================
  Future<List<Student>> recupererTous() async {
    final Database db = await _databaseHelper.database;

    final List<Map<String, dynamic>> resultat =
        await db.query("etudiant");

    return resultat.map((e) => Student.fromMap(e)).toList();
  }

  /// ==========================
  /// Récupérer un étudiant par son id
  /// ==========================
  Future<Student?> recupererParId(int id) async {
    final Database db = await _databaseHelper.database;

    final resultat = await db.query(
      "etudiant",
      where: "id = ?",
      whereArgs: [id],
    );

    if (resultat.isEmpty) {
      return null;
    }

    return Student.fromMap(resultat.first);
  }

  /// ==========================
  /// Modifier un étudiant
  /// ==========================
  Future<int> modifier(Student student) async {
    final Database db = await _databaseHelper.database;

    return await db.update(
      "etudiant",
      student.toMap(),
      where: "id = ?",
      whereArgs: [student.id],
    );
  }

  /// ==========================
  /// Supprimer un étudiant
  /// ==========================
  Future<int> supprimer(int id) async {
    final Database db = await _databaseHelper.database;

    return await db.delete(
      "etudiant",
      where: "id = ?",
      whereArgs: [id],
    );
  }
}