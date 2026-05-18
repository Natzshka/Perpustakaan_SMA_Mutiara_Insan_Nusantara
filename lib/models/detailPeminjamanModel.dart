class detailPeminjamanModel {
  final int idDetail;
  final int idPeminjaman;
  final int idBuku;
  final String status;
  final int jumlah;

  detailPeminjamanModel({
    required this.idDetail,
    required this.idPeminjaman,
    required this.idBuku,
    required this.status,
    required this.jumlah,
  });

  factory detailPeminjamanModel.fromJson(
      Map<String, dynamic> json
      ){

    return detailPeminjamanModel(
      idDetail: json['id_detail'],
      idPeminjaman: json['id_peminjaman'],
      idBuku: json['id_buku'],
      status: json['status'].toString(),
      jumlah: json['jumlah'],
    );
  }

}