import '../models/user.dart';
import '../repositories/auth_repository.dart';
import '../repositories/user_repository.dart';

class AuthController {
  final UserRepository _repository = UserRepository();
  final AuthRepository _authRepository = AuthRepository();

  /// ==========================
  /// Inscription
  /// ==========================
  Future<bool> inscrire(User user) async {
    try {
      // Vérifier si l'email existe déjà
      User? utilisateur = await _repository.recupererParEmail(user.email);

      if (utilisateur != null) {
        return false;
      }

      await _repository.ajouter(user);

      return true;
    } catch (e) {
      return false;
    }
  }

  /// ==========================
  /// Connexion
  /// ==========================
  Future<User?> connecter(
    String email,
    String motDePasse,
  ) async {
    try {
      User? utilisateur = await _repository.recupererParEmail(email);

      if (utilisateur == null) {
        return null;
      }

      if (utilisateur.motDePasse != motDePasse) {
        return null;
      }

      if (utilisateur.id != null) {
        await _authRepository.definirUtilisateurConnecte(utilisateur.id!);
      }

      return utilisateur;
    } catch (e) {
      return null;
    }
  }

  /// ==========================
  /// Etat de connexion
  /// ==========================
  Future<User?> authState() async {
    try {
      return await _authRepository.authState();
    } catch (e) {
      return null;
    }
  }

  /// ==========================
  /// Déconnexion
  /// ==========================
  Future<void> deconnexion() async {
    await _authRepository.deconnexion();
  }
}
