import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/student_controller.dart';
import '../../models/student.dart';
import '../note/note_page.dart';
import 'student_form_page.dart';

class EtudiantPage extends StatefulWidget {
  const EtudiantPage({super.key});

  @override
  State<EtudiantPage> createState() => _EtudiantPageState();
}

class _EtudiantPageState extends State<EtudiantPage> {
  final StudentController controller = StudentController();

  List<Student> etudiants = [];

  @override
  void initState() {
    super.initState();
    chargerEtudiants();
  }

  Future<void> chargerEtudiants() async {
    etudiants = await controller.recupererTous();

    setState(() {});
  }

  Future<void> supprimerEtudiant(int id) async {
    Get.defaultDialog(
      title: "Suppression",
      middleText: "Voulez-vous supprimer cet étudiant ?",
      textConfirm: "Oui",
      textCancel: "Non",
      confirmTextColor: Colors.white,
      onConfirm: () async {
        Get.back();

        await controller.supprimer(id);

        Get.snackbar(
          "Succès",
          "Étudiant supprimé.",
          snackPosition: SnackPosition.BOTTOM,
        );

        chargerEtudiants();
      },
    );
  }

  void menu(String valeur, Student etudiant) async {
    switch (valeur) {
      case "modifier":
        await Get.to(
          () => EtudiantFormPage(
            etudiant: etudiant,
          ),
        );

        chargerEtudiants();
        break;

      case "supprimer":
        supprimerEtudiant(etudiant.id!);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestion des étudiants"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Get.to(
            () => const EtudiantFormPage(),
          );

          chargerEtudiants();
        },
        child: const Icon(Icons.add),
      ),
      body: etudiants.isEmpty
          ? const Center(
              child: Text(
                "Aucun étudiant enregistré",
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: etudiants.length,
              itemBuilder: (context, index) {
                final etudiant = etudiants[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  elevation: 3,
                  child: ListTile(
                    onTap: () => Get.to(
                      () => NotePage(
                        etudiant: etudiant,
                      ),
                    ),
                    leading: CircleAvatar(
                      backgroundColor:
                          Colors.blue.withValues(alpha: 0.4),
                      child: const Icon(
                        Icons.school,
                        color: Colors.blue,
                      ),
                    ),
                    title: Text(
                      "${etudiant.nom} ${etudiant.prenom}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(etudiant.promotion),
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) =>
                          menu(value, etudiant),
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
