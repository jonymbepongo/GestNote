import '../models/student.dart';
import '../repositories/etudiant_repository.dart';

class StudentController {
  final StudentRepository _repository = StudentRepository();

  /// ==========================
  /// Ajouter un étudiant
  /// ==========================
  Future<int> ajouter(Student student) async {
    return await _repository.ajouter(student);
  }

  /// ==========================
  /// Récupérer tous les étudiants
  /// ==========================
  Future<List<Student>> recupererTous() async {
    return await _repository.recupererTous();
  }

  Future<int> nombreEtudiants() async {
    final etudiants = await _repository.recupererTous();
    return etudiants.length;
  }

  /// ==========================
  /// Récupérer un étudiant par son id
  /// ==========================
  Future<Student?> recupererParId(int id) async {
    return await _repository.recupererParId(id);
  }

  /// ==========================
  /// Modifier un étudiant
  /// ==========================
  Future<int> modifier(Student student) async {
    return await _repository.modifier(student);
  }

  /// ==========================
  /// Supprimer un étudiant
  /// ==========================
  Future<int> supprimer(int id) async {
    return await _repository.supprimer(id);
  }
}
