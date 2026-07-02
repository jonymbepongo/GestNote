import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/student_controller.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_textfield.dart';
import '../../models/student.dart';

class EtudiantFormPage extends StatefulWidget {
  final Student? etudiant;

  const EtudiantFormPage({
    super.key,
    this.etudiant,
  });

  @override
  State<EtudiantFormPage> createState() => _EtudiantFormPageState();
}

class _EtudiantFormPageState extends State<EtudiantFormPage> {
  final StudentController controller = StudentController();

  final TextEditingController nomController = TextEditingController();
  final TextEditingController prenomController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController telephoneController = TextEditingController();

  final List<String> promotions = [
    "L1 Info",
    "L2 Info",
    "L3 Info",
    "L1 Sc",
    "L2 Sc",
    "L3 Sc",
    "L1 AGRH",
    "L2 AGRH",
    "L3 AGRH",
    "L1 Secrétariat",
    "L2 Secrétariat",
    "L3 Secrétariat",
  ];

  String? promotionSelectionnee;

  bool get modification => widget.etudiant != null;

  @override
  void initState() {
    super.initState();

    if (modification) {
      nomController.text = widget.etudiant!.nom;
      prenomController.text = widget.etudiant!.prenom;
      emailController.text = widget.etudiant!.email;
      telephoneController.text = widget.etudiant!.telephone;
      promotionSelectionnee = widget.etudiant!.promotion;
    } else {
      promotionSelectionnee = promotions.first;
    }
  }

  Future<void> enregistrer() async {
    Student etudiant = Student(
      id: modification ? widget.etudiant!.id : null,
      nom: nomController.text.trim(),
      prenom: prenomController.text.trim(),
      promotion: promotionSelectionnee!,
      email: emailController.text.trim(),
      telephone: telephoneController.text.trim(),
    );

    if (modification) {
      await controller.modifier(etudiant);

      Get.snackbar(
        "Succès",
        "Étudiant modifié avec succès.",
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      await controller.ajouter(etudiant);

      Get.snackbar(
        "Succès",
        "Étudiant ajouté avec succès.",
        snackPosition: SnackPosition.BOTTOM,
      );
    }

    Get.back(result: true);
  }

  @override
  void dispose() {
    nomController.dispose();
    prenomController.dispose();
    emailController.dispose();
    telephoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          modification
              ? "Modifier un étudiant"
              : "Ajouter un étudiant",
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

            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: promotionSelectionnee,
              decoration: InputDecoration(
                labelText: "Promotion",
                prefixIcon: const Icon(Icons.school),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              items: promotions.map((promotion) {
                return DropdownMenuItem(
                  value: promotion,
                  child: Text(promotion),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  promotionSelectionnee = value;
                });
              },
            ),

            const SizedBox(height: 15),

            CustomTextField(
              controller: emailController,
              label: "Email",
              icon: Icons.email,
              keyboardType: TextInputType.emailAddress,
            ),

            CustomTextField(
              controller: telephoneController,
              label: "Téléphone",
              icon: Icons.phone,
              keyboardType: TextInputType.phone,
            ),

            const SizedBox(height: 25),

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
