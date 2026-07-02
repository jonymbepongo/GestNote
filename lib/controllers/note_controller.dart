import '../models/note.dart';
import '../repositories/note_repository.dart';

class NoteController {
  final NoteRepository _repository = NoteRepository();

  /// ==========================
  /// Ajouter une note
  /// ==========================
  Future<int> ajouter(Note note) async {
    return await _repository.ajouter(note);
  }

  /// ==========================
  /// Récupérer toutes les notes
  /// ==========================
  Future<List<Note>> recupererTous() async {
    return await _repository.recupererTous();
  }

  Future<List<Note>> recupererParEtudiant(int idEtudiant) async {
    return await _repository.recupererParEtudiant(idEtudiant);
  }

  Future<int> enregistrerOuModifier(Note note) async {
    return await _repository.enregistrerOuModifier(note);
  }

  /// ==========================
  /// Récupérer une note par son id
  /// ==========================
  Future<Note?> recupererParId(int id) async {
    return await _repository.recupererParId(id);
  }

  /// ==========================
  /// Modifier une note
  /// ==========================
  Future<int> modifier(Note note) async {
    return await _repository.modifier(note);
  }

  /// ==========================
  /// Supprimer une note
  /// ==========================
  Future<int> supprimer(int id) async {
    return await _repository.supprimer(id);
  }
}
