import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/profile_model.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  final ProfileModel profile;
  final Function(ProfileModel) onSave;

  const BerandaPage({
    super.key,
    required this.profile,
    required this.onSave,
  });

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final namaController = TextEditingController();
  final summaryController = TextEditingController();

  final skillController = TextEditingController();
  final expController = TextEditingController();
  final eduController = TextEditingController();

  List<String> skills = [];
  List<String> experiences = [];
  List<String> education = [];

  @override
  void initState() {
    super.initState();

    // isi ulang data
    namaController.text = widget.profile.nama;
    summaryController.text = widget.profile.summary;
    skills = List.from(widget.profile.skills);
    experiences = List.from(widget.profile.experiences);
    education = List.from(widget.profile.education);
  }

  // 🔥 tambah item list
  void addItem(List<String> list, TextEditingController controller) {
    if (controller.text.trim().isNotEmpty) {
      setState(() {
        list.add(controller.text.trim());
        controller.clear();
      });
    }
  }

  // 🔥 widget input list
  Widget buildInputList(
      String title, TextEditingController controller, List<String> list) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                decoration: InputDecoration(hintText: "Tambah $title"),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => addItem(list, controller),
            )
          ],
        ),
        Wrap(
          spacing: 8,
          children: list.map((e) {
            return Chip(
              label: Text(e),
              onDeleted: () => setState(() => list.remove(e)),
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  // 🔥 dialog form
  void showFormDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Input CV"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: namaController,
                  decoration: const InputDecoration(labelText: "Nama"),
                ),
                TextField(
                  controller: summaryController,
                  decoration: const InputDecoration(labelText: "Summary"),
                ),
                const SizedBox(height: 10),
                buildInputList("Skills", skillController, skills),
                buildInputList("Experience", expController, experiences),
                buildInputList("Education", eduController, education),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Batal"),
            ),
            ElevatedButton(
              onPressed: () {
                if (namaController.text.trim().isEmpty) {
                  CherryToast.error(
                    title: const Text("Nama wajib diisi"),
                  ).show(context);
                  return;
                }

                widget.onSave(
                  ProfileModel(
                    nama: namaController.text.trim(),
                    summary: summaryController.text.trim(),
                    skills: skills,
                    experiences: experiences,
                    education: education,
                  ),
                );

                CherryToast.success(
                  title: const Text("CV berhasil disimpan"),
                ).show(context);

                Navigator.pop(context);
              },
              child: const Text("Simpan"),
            )
          ],
        );
      },
    );
  }

  // 🔥 RESET TOTAL (BONUS)
  void resetData() {
    setState(() {
      namaController.clear();
      summaryController.clear();
      skillController.clear();
      expController.clear();
      eduController.clear();

      skills.clear();
      experiences.clear();
      education.clear();
    });

    widget.onSave(ProfileModel());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 4"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // SUBMIT
            InkWell(
              onTap: showFormDialog,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text("Submit",
                    style: TextStyle(color: Colors.white)),
              ),
            ),

            const SizedBox(height: 12),

            // DELETE (FIXED 🔥)
            InkWell(
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  assetImagepath: AnimatedImage.warning,
                  buttonsColor: Colors.red,
                  title: AlertTitleText("Yakin hapus data?"),
                  content: AlertContentText(
                      "Semua data CV akan dihapus!"),
                  onConfirmButtonPressed: (ctx) {
                    resetData(); // 🔥 pakai function reset

                    CherryToast.success(
                      title: const Text("Data berhasil dihapus"),
                    ).show(context);

                    Navigator.pop(context);
                  },
                );
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text("Delete",
                    style: TextStyle(color: Colors.white)),
              ),
            ),

            const SizedBox(height: 12),

            // SHOW DIALOG
            InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Info"),
                    content: const Text("Ini dialog biasa"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Tutup"),
                      )
                    ],
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text("Show Dialog",
                    style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}