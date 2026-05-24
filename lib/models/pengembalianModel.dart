class pengembalianModel {

  final int idPengembalian;
  final int idPeminjaman;
  final int idDetail;

  final String tanggalKembali;
  final String keterangan;
  final String idAdmin;

  /// RELASI
  final String namaSiswa;
  final String judulBuku;

  pengembalianModel({

    required this.idPengembalian,
    required this.idPeminjaman,
    required this.idDetail,

    required this.tanggalKembali,
    required this.keterangan,
    required this.idAdmin,

    required this.namaSiswa,
    required this.judulBuku,
  });

  factory pengembalianModel.fromJson(
      Map<String, dynamic> json
      ) {

    return pengembalianModel(

      idPengembalian:
      json['id_pengembalian'],

      idPeminjaman:
      json['id_peminjaman'],

      idDetail:
      json['id_detail'],

      tanggalKembali:
      json['tanggal_kembali']
          .toString(),

      keterangan:
      json['keterangan']
          .toString(),

      idAdmin:
      json['id_admin']
          .toString(),

      /// RELASI
      namaSiswa:
      json['peminjaman']
      ['nama_siswa']
          .toString(),

      judulBuku:
      json['detail_peminjaman']
      ['buku']
      ['judul_buku']
          .toString(),
    );
  }
}