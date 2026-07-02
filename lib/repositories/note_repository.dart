import 'package:sqflite/sqflite.dart';

import '../core/database/database_helper.dart';
import '../models/note.dart';

class NoteRepository {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  /// ==========================
  /// Ajouter une note
  /// ==========================
  Future<int> ajouter(Note note) async {
    final Database db = await _databaseHelper.database;

    return await db.insert(
      "note",
      note.toMap(),
    );
  }

  /// ==========================
  /// Recuperer toutes les notes
  /// ==========================
  Future<List<Note>> recupererTous() async {
    final Database db = await _databaseHelper.database;

    final List<Map<String, dynamic>> resultat = await db.query("note");

    return resultat.map((e) => Note.fromMap(e)).toList();
  }

  Future<List<Note>> recupererParEtudiant(int idEtudiant) async {
    final Database db = await _databaseHelper.database;

    final List<Map<String, dynamic>> resultat = await db.query(
      "note",
      where: "id_etudiant = ?",
      whereArgs: [idEtudiant],
      orderBy: "id ASC",
    );

    return resultat.map((e) => Note.fromMap(e)).toList();
  }

  Future<int> enregistrerOuModifier(Note note) async {
    final Database db = await _databaseHelper.database;

    final resultat = await db.query(
      "note",
      where: "id_etudiant = ? AND id_cours = ?",
      whereArgs: [note.idEtudiant, note.idCours],
      limit: 1,
    );

    if (resultat.isEmpty) {
      return await db.insert(
        "note",
        note.toMap(),
      );
    }

    return await db.update(
      "note",
      note.toMap()..remove("id"),
      where: "id_etudiant = ? AND id_cours = ?",
      whereArgs: [note.idEtudiant, note.idCours],
    );
  }

  /// ==========================
  /// Recuperer une note par son id
  /// ==========================
  Future<Note?> recupererParId(int id) async {
    final Database db = await _databaseHelper.database;

    final resultat = await db.query(
      "note",
      where: "id = ?",
      whereArgs: [id],
    );

    if (resultat.isEmpty) {
      return null;
    }

    return Note.fromMap(resultat.first);
  }

  /// ==========================
  /// Modifier une note
  /// ==========================
  Future<int> modifier(Note note) async {
    final Database db = await _databaseHelper.database;

    return await db.update(
      "note",
      note.toMap(),
      where: "id = ?",
      whereArgs: [note.id],
    );
  }

  /// ==========================
  /// Supprimer une note
  /// ==========================
  Future<int> supprimer(int id) async {
    final Database db = await _databaseHelper.database;

    return await db.delete(
      "note",
      where: "id = ?",
      whereArgs: [id],
    );
  }
}
