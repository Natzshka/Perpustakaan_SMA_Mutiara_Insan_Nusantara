import 'detailPeminjamanModel.dart';

class peminjamanModel {

  final int idPeminjaman;
  final String namaSiswa;
  final String kelas;
  final String tanggalPinjam;
  final String tanggalJatuhTempo;
  final String status;
  final String idAdmin;

  final List<detailPeminjamanModel>
  detailPeminjaman;

  peminjamanModel({

    required this.idPeminjaman,
    required this.namaSiswa,
    required this.kelas,
    required this.tanggalPinjam,
    required this.tanggalJatuhTempo,
    required this.status,
    required this.idAdmin,
    required this.detailPeminjaman,
  });

  factory peminjamanModel.fromJson(
      Map<String, dynamic> json) {

    return peminjamanModel(

      idPeminjaman:
      json['id_peminjaman'],

      namaSiswa:
      json['nama_siswa'].toString(),

      kelas:
      json['kelas'].toString(),

      tanggalPinjam:
      json['tanggal_pinjam'].toString(),

      tanggalJatuhTempo:
      json['tanggal_jatuh_tempo']
          .toString(),

      status:
      json['status'].toString(),

      idAdmin:
      json['id_admin'].toString(),

      detailPeminjaman:

      (json['detail_peminjaman']
      as List<dynamic>? ?? [])

          .map(
            (item) =>
            detailPeminjamanModel
                .fromJson(item),
      ).toList(),
    );
  }
}