class ProfileModel {
  String nama;
  String summary;
  List<String> skills;
  List<String> experiences;
  List<String> education;
  String? imagePath; // ✅ tambah ini

  ProfileModel({
    this.nama = "",
    this.summary = "",
    this.skills = const [],
    this.experiences = const [],
    this.education = const [],
    this.imagePath,
  });
}