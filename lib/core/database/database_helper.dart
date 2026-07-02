import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instance = DatabaseHelper._();

  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initialiserBaseDeDonnees();
    return _database!;
  }

  Future<Database> _initialiserBaseDeDonnees() async {
    final cheminBase = await getDatabasesPath();

    final chemin = join(cheminBase, "gestion_etudiant.db");
    print("Chemin de la base de données : $chemin");

    return await openDatabase(
      chemin,
      version: 1,
      onCreate: _creationBaseDeDonnees,
    );
  }

  Future<void> _creationBaseDeDonnees(Database db, int version) async {
    // =============================
    // TABLE UTILISATEUR
    // =============================

    await db.execute('''
      CREATE TABLE utilisateur(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nom TEXT NOT NULL,
        prenom TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        mot_de_passe TEXT NOT NULL
      )
    ''');

    // =============================
    // TABLE ETUDIANT
    // =============================

    await db.execute('''
      CREATE TABLE etudiant(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nom TEXT NOT NULL,
        prenom TEXT NOT NULL,
        promotion TEXT NOT NULL,
        email TEXT NOT NULL,
        telephone TEXT NOT NULL
      )
    ''');

    // =============================
    // TABLE COURS
    // =============================

    await db.execute('''
      CREATE TABLE cours(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        intitule TEXT NOT NULL,
        ponderation REAL NOT NULL
      )
    ''');

    // =============================
    // TABLE NOTE
    // =============================

    await db.execute('''
      CREATE TABLE note(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        id_etudiant INTEGER NOT NULL,
        id_cours INTEGER NOT NULL,
        note REAL NOT NULL,
        total_note INTEGER NOT NULL,
        moyenne REAL NOT NULL,

        FOREIGN KEY(id_etudiant) REFERENCES etudiant(id),
        FOREIGN KEY(id_cours) REFERENCES cours(id)
      )
    ''');

    // =============================
    // TABLE BULLETIN
    // =============================

    await db.execute('''
      CREATE TABLE bulletin(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        id_etudiant INTEGER NOT NULL,
        moyenne REAL NOT NULL,
        date_impression TEXT,

        FOREIGN KEY(id_etudiant) REFERENCES etudiant(id)
      )
    ''');
  }

  Future<void> fermerBaseDeDonnees() async {
    final db = await database;
    await db.close();
  }
}