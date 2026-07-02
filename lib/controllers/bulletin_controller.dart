import '../models/bulletin.dart';
import '../repositories/bulletin_repository.dart';

class BulletinController {
  final BulletinRepository _repository = BulletinRepository();

  /// ==========================
  /// Ajouter un bulletin
  /// ==========================
  Future<int> ajouter(Bulletin bulletin) async {
    return await _repository.ajouter(bulletin);
  }

  /// ==========================
  /// Récupérer tous les bulletins
  /// ==========================
  Future<List<Bulletin>> recupererTous() async {
    return await _repository.recupererTous();
  }

  /// ==========================
  /// Récupérer un bulletin par son id
  /// ==========================
  Future<Bulletin?> recupererParId(int id) async {
    return await _repository.recupererParId(id);
  }

  /// ==========================
  /// Modifier un bulletin
  /// ==========================
  Future<int> modifier(Bulletin bulletin) async {
    return await _repository.modifier(bulletin);
  }

  /// ==========================
  /// Supprimer un bulletin
  /// ==========================
  Future<int> supprimer(int id) async {
    return await _repository.supprimer(id);
  }
}