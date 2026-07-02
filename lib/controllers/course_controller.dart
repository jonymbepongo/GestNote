import '../models/course.dart';
import '../repositories/cours_repository.dart';

class CourseController {
  final CourseRepository _repository = CourseRepository();

  /// ==========================
  /// Ajouter un cours
  /// ==========================
  Future<int> ajouter(Course course) async {
    return await _repository.ajouter(course);
  }

  /// ==========================
  /// Récupérer tous les cours
  /// ==========================
  Future<List<Course>> recupererTous() async {
    return await _repository.recupererTous();
  }

  Future<int> nombreCours() async {
    final cours = await _repository.recupererTous();
    return cours.length;
  }

  /// ==========================
  /// Récupérer un cours par son id
  /// ==========================
  Future<Course?> recupererParId(int id) async {
    return await _repository.recupererParId(id);
  }

  /// ==========================
  /// Modifier un cours
  /// ==========================
  Future<int> modifier(Course course) async {
    return await _repository.modifier(course);
  }

  /// ==========================
  /// Supprimer un cours
  /// ==========================
  Future<int> supprimer(int id) async {
    return await _repository.supprimer(id);
  }
}
