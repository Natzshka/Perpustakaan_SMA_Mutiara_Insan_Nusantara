class bukuModel {
  final int idBuku;
  final String judulBuku;
  final String pengarang;
  final String penerbit;
  final String isbn;
  final String stokTotal;
  final String stokTersedia;
  final String tanggalInput;
  final String idAdmin;

  bukuModel({
    required this.idBuku,
    required this.judulBuku,
    required this.pengarang,
    required this.penerbit,
    required this.isbn,
    required this.stokTotal,
    required this.stokTersedia,
    required this.tanggalInput,
    required this.idAdmin,
  });

  factory bukuModel.fromJson(
      Map<String, dynamic> json
      ){

    return bukuModel(
      idBuku: json['id_buku'],
      judulBuku: json['judul_buku'].toString(),
      pengarang: json['pengarang'].toString(),
      penerbit: json['penerbit'].toString(),
      isbn: json['isbn'].toString(),
      stokTotal: json['stok_total'],
      stokTersedia: json['stok_tersedia'],
      tanggalInput: json['tanggal_input'].toString(),
      idAdmin: json['id_admin'],
    );
  }

}