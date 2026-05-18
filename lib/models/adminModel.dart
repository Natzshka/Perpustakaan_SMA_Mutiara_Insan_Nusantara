class AdminModel {

  final String idAdmin;
  final String username;
  final String nama;

  AdminModel({
    required this.idAdmin,
    required this.username,
    required this.nama,
  });

  factory AdminModel.fromJson(
      Map<String, dynamic> json,
      ) {

    return AdminModel(
      idAdmin: json['id_admin'].toString(),
      username: json['username'].toString(),
      nama: json['nama'].toString(),
    );
  }
}