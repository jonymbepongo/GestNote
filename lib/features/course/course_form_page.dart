import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/course_controller.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_textfield.dart';
import '../../models/course.dart';

class CoursFormPage extends StatefulWidget {
  final Course? cours;

  const CoursFormPage({
    super.key,
    this.cours,
  });

  @override
  State<CoursFormPage> createState() => _CoursFormPageState();
}

class _CoursFormPageState extends State<CoursFormPage> {
  final CourseController controller = CourseController();

  final TextEditingController nomController = TextEditingController();
  final TextEditingController coefficientController =
      TextEditingController();

  bool get modification => widget.cours != null;

  @override
  void initState() {
    super.initState();

    if (modification) {
      nomController.text = widget.cours!.intitule;
      coefficientController.text =
          widget.cours!.ponderation.toString();
    }
  }

  Future<void> enregistrer() async {
    Course cours = Course(
      id: modification ? widget.cours!.id : null,
      intitule: nomController.text.trim(),
      ponderation: double.tryParse(
            coefficientController.text.trim(),
          ) ??
          0,
    );

    if (modification) {
      await controller.modifier(cours);

      Get.snackbar(
        "Succès",
        "Cours modifié avec succès.",
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      await controller.ajouter(cours);

      Get.snackbar(
        "Succès",
        "Cours ajouté avec succès.",
        snackPosition: SnackPosition.BOTTOM,
      );
    }

    Get.back(result: true);
  }

  @override
  void dispose() {
    nomController.dispose();
    coefficientController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          modification
              ? "Modifier un cours"
              : "Ajouter un cours",
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            CustomTextField(
              controller: nomController,
              label: "Nom du cours",
              icon: Icons.menu_book,
            ),

            CustomTextField(
              controller: coefficientController,
              label: "Coefficient",
              icon: Icons.calculate,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 25),

            CustomButton(
              texte: modification
                  ? "Modifier"
                  : "Enregistrer",
              icone: modification
                  ? Icons.edit
                  : Icons.save,
              onPressed: enregistrer,
            ),
          ],
        ),
      ),
    );
  }
}
