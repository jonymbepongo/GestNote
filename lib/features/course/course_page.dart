import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/course_controller.dart';
import '../../models/course.dart';
import 'course_form_page.dart';

class CoursPage extends StatefulWidget {
  const CoursPage({super.key});

  @override
  State<CoursPage> createState() => _CoursPageState();
}

class _CoursPageState extends State<CoursPage> {
  final CourseController controller = CourseController();

  List<Course> cours = [];

  @override
  void initState() {
    super.initState();
    chargerCours();
  }

  Future<void> chargerCours() async {
    cours = await controller.recupererTous();
    setState(() {});
  }

  Future<void> supprimerCours(int id) async {
    Get.defaultDialog(
      title: "Suppression",
      middleText: "Voulez-vous supprimer ce cours ?",
      textConfirm: "Oui",
      textCancel: "Non",
      confirmTextColor: Colors.white,
      onConfirm: () async {
        Get.back();

        await controller.supprimer(id);

        Get.snackbar(
          "Succès",
          "Cours supprimé.",
          snackPosition: SnackPosition.BOTTOM,
        );

        chargerCours();
      },
    );
  }

  void menu(String valeur, Course coursSelectionne) async {
    switch (valeur) {
      case "modifier":
        await Get.to(
          () => CoursFormPage(
            cours: coursSelectionne,
          ),
        );

        chargerCours();
        break;

      case "supprimer":
        supprimerCours(coursSelectionne.id!);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestion des cours"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Get.to(
            () => const CoursFormPage(),
          );

          chargerCours();
        },
        child: const Icon(Icons.add),
      ),
      body: cours.isEmpty
          ? const Center(
              child: Text(
                "Aucun cours enregistré",
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: cours.length,
              itemBuilder: (context, index) {
                final c = cours[index];

                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor:
                          Colors.blue.withValues(alpha: 0.4),
                      child: const Icon(
                        Icons.menu_book,
                        color: Colors.blue,
                      ),
                    ),
                    title: Text(
                      c.intitule,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      "Coefficient : ${c.ponderation}",
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) =>
                          menu(value, c),
                      itemBuilder: (context) => const [
                        PopupMenuItem(
                          value: "modifier",
                          child: Row(
                            children: [
                              Icon(Icons.edit),
                              SizedBox(width: 10),
                              Text("Modifier"),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: "supprimer",
                          child: Row(
                            children: [
                              Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                              SizedBox(width: 10),
                              Text("Supprimer"),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}