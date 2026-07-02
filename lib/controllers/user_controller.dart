import '../models/user.dart';
import '../repositories/user_repository.dart';

class UserController {
  final UserRepository _repository = UserRepository();

  /// ==========================
  /// Ajouter un utilisateur
  /// ==========================
  Future<int> ajouter(User user) async {
    return await _repository.ajouter(user);
  }

  /// ==========================
  /// Récupérer tous les utilisateurs
  /// ==========================
  Future<List<User>> recupererTous() async {
    return await _repository.recupererTous();
  }

  /// ==========================
  /// Récupérer un utilisateur par son id
  /// ==========================
  Future<User?> recupererParId(int id) async {
    return await _repository.recupererParId(id);
  }

  /// ==========================
  /// Modifier un utilisateur
  /// ==========================
  Future<int> modifier(User user) async {
    return await _repository.modifier(user);
  }

  /// ==========================
  /// Supprimer un utilisateur
  /// ==========================
  Future<int> supprimer(int id) async {
    return await _repository.supprimer(id);
  }
}