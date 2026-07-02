import 'package:sqflite/sqflite.dart';

import '../core/database/database_helper.dart';
import '../models/user.dart';

class UserRepository {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  /// ==========================
  /// Ajouter un utilisateur
  /// ==========================
  Future<int> ajouter(User user) async {
    final Database db = await _databaseHelper.database;

    return await db.insert(
      "utilisateur",
      user.toMap(),
    );
  }

  /// ==========================
  /// Récupérer tous les utilisateurs
  /// ==========================
  Future<List<User>> recupererTous() async {
    final Database db = await _databaseHelper.database;

    final List<Map<String, dynamic>> resultat =
        await db.query("utilisateur");

    return resultat.map((e) => User.fromMap(e)).toList();
  }

  /// ==========================
  /// Rechercher un utilisateur par son id
  /// ==========================
  Future<User?> recupererParId(int id) async {
    final Database db = await _databaseHelper.database;

    final resultat = await db.query(
      "utilisateur",
      where: "id = ?",
      whereArgs: [id],
    );

    if (resultat.isEmpty) {
      return null;
    }

    return User.fromMap(resultat.first);
  }

  /// ==========================
  /// Rechercher un utilisateur par email
  /// ==========================
  Future<User?> recupererParEmail(String email) async {
    final Database db = await _databaseHelper.database;

    final resultat = await db.query(
      "utilisateur",
      where: "email = ?",
      whereArgs: [email],
    );

    if (resultat.isEmpty) {
      return null;
    }

    return User.fromMap(resultat.first);
  }

  /// ==========================
  /// Modifier un utilisateur
  /// ==========================
  Future<int> modifier(User user) async {
    final Database db = await _databaseHelper.database;

    return await db.update(
      "utilisateur",
      user.toMap(),
      where: "id = ?",
      whereArgs: [user.id],
    );
  }

  /// ==========================
  /// Supprimer un utilisateur
  /// ==========================
  Future<int> supprimer(int id) async {
    final Database db = await _databaseHelper.database;

    return await db.delete(
      "utilisateur",
      where: "id = ?",
      whereArgs: [id],
    );
  }
}