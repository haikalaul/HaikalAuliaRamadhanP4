import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_application_1/model/profile_model.dart';

class ProfilePage extends StatefulWidget {
  final ProfileModel profile;

  const ProfilePage({super.key, required this.profile});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ImagePicker picker = ImagePicker();
  String? imagePath;

  @override
  void initState() {
    super.initState();
    imagePath = widget.profile.imagePath;
  }

  Future<void> pickImage() async {
    final XFile? image =
        await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        imagePath = image.path;
        widget.profile.imagePath = image.path; // simpan ke model
      });
    }
  }

  Widget buildSection(String title, Widget child) {
    return Card(
      margin: const EdgeInsets.all(12),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }

  Widget buildList(List<String> data) {
    if (data.isEmpty) {
      return const Text("Belum ada data",
          style: TextStyle(color: Colors.grey));
    }
    return Column(
      children: data
          .map((e) => ListTile(
                leading: const Icon(Icons.check_circle_outline),
                title: Text(e),
              ))
          .toList(),
    );
  }

  Widget buildSkills(List<String> skills) {
    if (skills.isEmpty) {
      return const Text("Belum ada skill",
          style: TextStyle(color: Colors.grey));
    }
    return Wrap(
      spacing: 8,
      children: skills.map((e) => Chip(label: Text(e))).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.profile;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🔥 HEADER LinkedIn Style
            Stack(
              children: [
                Container(
                  height: 150,
                  width: double.infinity,
                  color: Colors.blueAccent,
                ),
                Positioned(
                  top: 90,
                  left: 20,
                  child: GestureDetector(
                    onTap: pickImage,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.white,
                      backgroundImage: imagePath != null
                          ? FileImage(File(imagePath!))
                          : null,
                      child: imagePath == null
                          ? const Icon(Icons.camera_alt, size: 40)
                          : null,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 60),

            // 🔥 Nama & Summary
            Text(
              profile.nama.isEmpty
                  ? "Nama belum diisi"
                  : profile.nama,
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            Text(
              profile.summary.isEmpty
                  ? "Summary belum diisi"
                  : profile.summary,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 10),

            // 🔥 Section
            buildSection("Skills", buildSkills(profile.skills)),
            buildSection("Experience", buildList(profile.experiences)),
            buildSection("Education", buildList(profile.education)),
          ],
        ),
      ),
    );
  }
}