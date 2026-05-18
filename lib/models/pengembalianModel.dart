class pengembalianModel{
  final int idPengembalian;
  final int idPeminjaman;
  final String tanggalKembali;
  final String keterangan;
  final String idAdmin;

  pengembalianModel({
    required this.idPengembalian,
    required this.idPeminjaman,
    required this.tanggalKembali,
    required this.keterangan,
    required this.idAdmin,
  });

  factory pengembalianModel.fromJson(
      Map<String, dynamic> json
      ){
    
    return pengembalianModel(
      idPengembalian: json['id_pengembalian'],
      idPeminjaman: json['id_peminjaman'],
      tanggalKembali: json['tanggal_kembali'].toString(),
      keterangan: json['keterangan'].toString(),
      idAdmin: json['id_admin'].toString(),
    );
  }

}