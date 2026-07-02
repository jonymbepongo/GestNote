import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/user_controller.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_textfield.dart';
import '../../models/user.dart';

class UserFormPage extends StatefulWidget {
  final User? utilisateur;

  const UserFormPage({
    super.key,
    this.utilisateur,
  });

  @override
  State<UserFormPage> createState() => _UserFormPageState();
}

class _UserFormPageState extends State<UserFormPage> {
  final UserController controller = UserController();

  final TextEditingController nomController = TextEditingController();
  final TextEditingController prenomController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool get modification => widget.utilisateur != null;

  @override
  void initState() {
    super.initState();

    if (modification) {
      nomController.text = widget.utilisateur!.nom;
      prenomController.text = widget.utilisateur!.prenom;
      emailController.text = widget.utilisateur!.email;
      passwordController.text = widget.utilisateur!.motDePasse;
    }
  }

  Future<void> enregistrer() async {
    User utilisateur = User(
      id: modification ? widget.utilisateur!.id : null,
      nom: nomController.text.trim(),
      prenom: prenomController.text.trim(),
      email: emailController.text.trim(),
      motDePasse: passwordController.text.trim(),
    );

    if (modification) {
      await controller.modifier(utilisateur);

      Get.snackbar(
        "Succès",
        "Utilisateur modifié.",
      );
    } else {
      await controller.ajouter(utilisateur);

      Get.snackbar(
        "Succès",
        "Utilisateur ajouté.",
      );
    }

    Get.back();
  }

  @override
  void dispose() {
    nomController.dispose();
    prenomController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        title: Text(
          modification
              ? "Modifier utilisateur"
              : "Ajouter utilisateur",
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            CustomTextField(
              controller: nomController,
              label: "Nom",
              icon: Icons.person,
            ),

            CustomTextField(
              controller: prenomController,
              label: "Prénom",
              icon: Icons.person_outline,
            ),

            CustomTextField(
              controller: emailController,
              label: "Email",
              icon: Icons.email,
              keyboardType: TextInputType.emailAddress,
            ),

            CustomTextField(
              controller: passwordController,
              label: "Mot de passe",
              icon: Icons.lock,
              obscureText: true,
            ),

            const SizedBox(height: 20),

            CustomButton(
              texte: modification ? "Modifier" : "Enregistrer",
              icone: modification ? Icons.edit : Icons.save,
              onPressed: enregistrer,
            ),
          ],
        ),
      ),
    );
  }
}