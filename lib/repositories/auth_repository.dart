import 'package:get_storage/get_storage.dart';

import '../models/user.dart';
import 'user_repository.dart';

class AuthRepository {
  static const String _utilisateurConnecteKey = 'utilisateur_connecte_id';

  final GetStorage _stockage = GetStorage();
  final UserRepository _userRepository = UserRepository();

  Future<void> definirUtilisateurConnecte(int userId) async {
    await _stockage.write(_utilisateurConnecteKey, userId);
  }

  Future<User?> authState() async {
    final int? userId = _stockage.read<int>(_utilisateurConnecteKey);

    if (userId == null) {
      return null;
    }

    final User? utilisateur = await _userRepository.recupererParId(userId);

    if (utilisateur == null) {
      await _stockage.remove(_utilisateurConnecteKey);
    }

    return utilisateur;
  }

  Future<void> deconnexion() async {
    await _stockage.remove(_utilisateurConnecteKey);
  }
}
