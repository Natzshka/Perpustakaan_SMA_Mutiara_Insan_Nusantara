class logKunjunganModel {

  final int idKunjungan;
  final String tanggalKunjungan;
  final String jamMasuk;
  final String namaSiswa;
  final String kelas;
  final String keperluan;
  final String idAdmin;

  logKunjunganModel({
    required this.idKunjungan,
    required this.tanggalKunjungan,
    required this.jamMasuk,
    required this.namaSiswa,
    required this.kelas,
    required this.keperluan,
    required this.idAdmin,
  });

  factory logKunjunganModel.fromJson(
      Map<String, dynamic> json,
      ) {

    return logKunjunganModel(
      idKunjungan: json['id_kunjungan'],
      tanggalKunjungan: json['tanggal_kunjungan'].toString(),
      jamMasuk: json['jam_masuk'].toString(),
      namaSiswa: json['nama_siswa'].toString(),
      kelas: json['kelas'].toString(),
      keperluan: json['keperluan'].toString(),
      idAdmin: json['id_admin'].toString(),
    );
  }
}