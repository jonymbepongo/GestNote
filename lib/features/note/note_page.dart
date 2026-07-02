import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../controllers/course_controller.dart';
import '../../controllers/note_controller.dart';
import '../../models/course.dart';
import '../../models/note.dart';
import '../../models/student.dart';

class NotePage extends StatefulWidget {
  final Student? etudiant;

  const NotePage({
    super.key,
    required this.etudiant,
  });

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  final CourseController courseController = CourseController();
  final NoteController noteController = NoteController();

  List<Course> cours = [];
  Map<int, TextEditingController> notesControllers = {};

  double totalPondere = 0;
  int totalCoef = 0;
  double moyenne = 0;

  @override
  void initState() {
    super.initState();
    chargerCours();
  }

  Future<void> chargerCours() async {
    cours = await courseController.recupererTous();

    for (var c in cours) {
      notesControllers[c.id!] = TextEditingController();
    }

    final idEtudiant = widget.etudiant?.id;

    if (idEtudiant != null) {
      final notes = await noteController.recupererParEtudiant(idEtudiant);
      final notesParCours = <int, Note>{};

      for (final note in notes) {
        notesParCours[note.idCours] = note;
      }

      for (final c in cours) {
        final noteExistante = notesParCours[c.id];

        if (noteExistante != null) {
          notesControllers[c.id!]!.text = noteExistante.note.toString();
        }
      }

      calculer();
    }

    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    for (final controller in notesControllers.values) {
      controller.dispose();
    }

    super.dispose();
  }

  void calculer() {
    totalPondere = 0;
    totalCoef = 0;

    for (var c in cours) {
      final note = double.tryParse(notesControllers[c.id!]!.text) ?? 0;

      totalPondere += note * c.ponderation;
      totalCoef += c.ponderation.toInt();
    }

    moyenne = totalCoef == 0 ? 0 : totalPondere / totalCoef;

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> sauvegarderNotes() async {
    final idEtudiant = widget.etudiant?.id;

    if (idEtudiant == null) {
      Get.snackbar(
        "Erreur",
        "Aucun etudiant selectionne.",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    calculer();

    for (var c in cours) {
      final note = double.tryParse(notesControllers[c.id!]!.text) ?? 0;

      final noteEtudiant = Note(
        idEtudiant: idEtudiant,
        idCours: c.id!,
        note: note,
        totalNote: totalPondere.toInt(),
        moyenne: moyenne,
      );

      await noteController.enregistrerOuModifier(noteEtudiant);
    }

    Get.snackbar(
      "Succes",
      "Notes enregistrees.",
      snackPosition: SnackPosition.BOTTOM,
    );

    Get.defaultDialog(
      title: "Bulletin",
      middleText: "Voulez-vous imprimer automatiquement le bulletin ?",
      textConfirm: "Oui",
      textCancel: "Non",
      onConfirm: () {
        Get.back();
        imprimerBulletin();
      },
      onCancel: () {
        Get.back();
      },
    );
  }

  Future<void> imprimerBulletin() async {
    calculer();

    await Printing.layoutPdf(
      name: "bulletin_${widget.etudiant?.nom ?? 'etudiant'}.pdf",
      onLayout: (format) => _genererBulletinPdf(format),
    );
  }

  Future<Uint8List> _genererBulletinPdf(PdfPageFormat format) async {
    final document = pw.Document();

    document.addPage(
      pw.Page(
        pageFormat: format,
        margin: const pw.EdgeInsets.all(24),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.stretch,
            children: [
              pw.Container(
                padding: const pw.EdgeInsets.all(15),
                color: PdfColors.lightBlue100,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text("Nom : ${widget.etudiant?.nom ?? ''}"),
                    pw.Text("Prenom : ${widget.etudiant?.prenom ?? ''}"),
                    pw.Text("Promotion : ${widget.etudiant?.promotion ?? ''}"),
                  ],
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Table(
                border: pw.TableBorder.all(
                  color: PdfColors.grey600,
                  width: 1,
                ),
                columnWidths: const {
                  0: pw.FlexColumnWidth(3),
                  1: pw.FlexColumnWidth(2),
                  2: pw.FlexColumnWidth(2),
                },
                children: [
                  pw.TableRow(
                    decoration: const pw.BoxDecoration(
                      color: PdfColors.lightBlue200,
                    ),
                    children: [
                      _pdfCell("Intitule", isHeader: true),
                      _pdfCell("Ponderation", isHeader: true),
                      _pdfCell("Notes", isHeader: true),
                    ],
                  ),
                  ...cours.map((c) {
                    return pw.TableRow(
                      children: [
                        _pdfCell(c.intitule),
                        _pdfCell(c.ponderation.toString()),
                        _pdfCell(notesControllers[c.id!]?.text ?? ""),
                      ],
                    );
                  }),
                ],
              ),
              pw.Spacer(),
              pw.Container(
                padding: const pw.EdgeInsets.all(15),
                color: PdfColors.grey200,
                child: pw.Column(
                  children: [
                    pw.Text("Total pondere : $totalPondere"),
                    pw.Text("Total coef : $totalCoef"),
                    pw.Text(
                      "Moyenne : ${moyenne.toStringAsFixed(2)}",
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );

    return document.save();
  }

  pw.Widget _pdfCell(String value, {bool isHeader = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(8),
      child: pw.Text(
        value,
        style: pw.TextStyle(
          fontWeight: isHeader ? pw.FontWeight.bold : pw.FontWeight.normal,
          color: isHeader ? PdfColors.blue900 : PdfColors.black,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Saisie des notes"),
        actions: [
          IconButton(
            tooltip: "Imprimer bulletin",
            icon: const Icon(Icons.print),
            onPressed: imprimerBulletin,
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            color: Colors.blue.withValues(alpha: 0.1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Nom : ${widget.etudiant?.nom ?? ''}"),
                Text("Prenom : ${widget.etudiant?.prenom ?? ''}"),
                Text("Promotion : ${widget.etudiant?.promotion ?? ''}"),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Table(
                border: TableBorder.all(
                  color: Colors.grey.shade500,
                ),
                columnWidths: const {
                  0: FlexColumnWidth(3),
                  1: FlexColumnWidth(2),
                  2: FlexColumnWidth(2),
                },
                children: [
                  const TableRow(
                    decoration: BoxDecoration(
                      color: Colors.lightBlueAccent,
                    ),
                    children: [
                      _TableHeaderCell("Intitule"),
                      _TableHeaderCell("Ponderation"),
                      _TableHeaderCell("Notes"),
                    ],
                  ),
                  ...cours.map((c) {
                    return TableRow(
                      children: [
                        _TableTextCell(c.intitule),
                        _TableTextCell(c.ponderation.toString()),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: TextField(
                            controller: notesControllers[c.id!],
                            keyboardType: TextInputType.number,
                            onChanged: (value) => calculer(),
                            decoration: const InputDecoration(
                              hintText: "Note",
                              border: InputBorder.none,
                              isDense: true,
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            color: Colors.grey.shade200,
            child: Column(
              children: [
                Text("Total pondere : $totalPondere"),
                Text("Total coef : $totalCoef"),
                Text(
                  "Moyenne : ${moyenne.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: sauvegarderNotes,
              icon: const Icon(Icons.save),
              label: const Text("Sauvegarder les notes"),
            ),
          ),
        ],
      ),
    );
  }
}

class _TableHeaderCell extends StatelessWidget {
  final String text;

  const _TableHeaderCell(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _TableTextCell extends StatelessWidget {
  final String text;

  const _TableTextCell(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Text(text),
    );
  }
}
