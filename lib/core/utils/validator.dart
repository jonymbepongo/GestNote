class Validator {
  Validator._();

  static String? champObligatoire(String? valeur) {
    if (valeur == null || valeur.trim().isEmpty) {
      return "Ce champ est obligatoire";
    }
    return null;
  }

  static String? email(String? valeur) {
    if (valeur == null || valeur.trim().isEmpty) {
      return "Veuillez saisir votre email";
    }

    if (!valeur.contains("@") || !valeur.contains(".")) {
      return "Adresse email invalide";
    }

    return null;
  }

  static String? motDePasse(String? valeur) {
    if (valeur == null || valeur.isEmpty) {
      return "Veuillez saisir votre mot de passe";
    }

    if (valeur.length < 6) {
      return "Le mot de passe doit contenir au moins 6 caractères";
    }

    return null;
  }

  static String? nombre(String? valeur) {
    if (valeur == null || valeur.trim().isEmpty) {
      return "Veuillez saisir une valeur";
    }

    if (double.tryParse(valeur) == null) {
      return "Veuillez saisir un nombre valide";
    }

    return null;
  }

  static String? telephone(String? valeur) {
    if (valeur == null || valeur.trim().isEmpty) {
      return "Veuillez saisir un numéro";
    }

    if (valeur.length < 10) {
      return "Numéro de téléphone invalide";
    }

    return null;
  }
}