import '../core/services/supabase_service.dart';
import '../models/peminjamanModel.dart';
import '../models/bukuModel.dart';

class BorrowController {

  /// GET ALL
  Future<List<peminjamanModel>>
  getBorrows() async {

    try {

      final response =
      await SupabaseService.client
          .from('peminjaman')
          .select('''
          *,
          detail_peminjaman (
            *,
            buku (
              judul_buku
            )
          )
        ''')
          .order(
        'id_peminjaman',
        ascending: false,
      );

      return response
          .map<peminjamanModel>(
            (json) =>
            peminjamanModel.fromJson(json),
      ).toList();

    } catch (e) {

      print(e.toString());

      return [];
    }
  }

  Future<String> addBorrowTransaction({

    required String namaSiswa,
    required String kelas,
    required String tanggalPinjam,
    required String tanggalJatuhTempo,
    required String status,
    required String idAdmin,

    required List<bukuModel> selectedBooks,

  }) async {

    try {

      /// INSERT PEMINJAMAN
      final peminjaman =
      await SupabaseService.client
          .from('peminjaman')
          .insert({

        'nama_siswa': namaSiswa,

        'kelas': kelas,

        'tanggal_pinjam':
        tanggalPinjam,

        'tanggal_jatuh_tempo':
        tanggalJatuhTempo,

        'status': status,

        'id_admin': idAdmin,

      })
          .select()
          .single();

      final int idPeminjaman =
      peminjaman['id_peminjaman'];

      /// INSERT DETAIL PEMINJAMAN
      for (final book in selectedBooks) {

        await SupabaseService.client
            .from('detail_peminjaman')
            .insert({

          'id_peminjaman':
          idPeminjaman,

          'id_buku':
          book.idBuku,

          'status': 'Dipinjam',

          'jumlah': 1,
        });

        /// KURANGI STOK
        await SupabaseService.client
            .from('buku')
            .update({

          'stok_tersedia':
          book.stokTersedia - 1,

        })
            .eq(
          'id_buku',
          book.idBuku,
        );
      }

      return 'success';

    } catch (e) {

      return e.toString();
    }
  }

  /// ADD BORROW
  Future<String> addBorrow({

    required String namaSiswa,
    required String kelas,
    required String tanggalPinjam,
    required String tanggalJatuhTempo,
    required String status,
    required String idAdmin,

  }) async {

    try {

      await SupabaseService.client
          .from('peminjaman')
          .insert({

        'nama_siswa': namaSiswa,

        'kelas': kelas,

        'tanggal_pinjam': tanggalPinjam,

        'tanggal_jatuh_tempo':
        tanggalJatuhTempo,

        'status': status,

        'id_admin': idAdmin,
      });

      return 'success';

    } catch (e) {

      print(e);

      return e.toString();
    }
  }

  /// UPDATE
  Future<String> updateBorrowTransaction({

    required int idPeminjaman,

    required String namaSiswa,

    required String kelas,

    required String tanggalPinjam,

    required String tanggalJatuhTempo,

    required List<bukuModel> selectedBooks,

  }) async {

    try {

      /// UPDATE PEMINJAMAN
      await SupabaseService.client

          .from('peminjaman')

          .update({

        'nama_siswa': namaSiswa,

        'kelas': kelas,

        'tanggal_pinjam': tanggalPinjam,

        'tanggal_jatuh_tempo':
        tanggalJatuhTempo,

      })

          .eq(
        'id_peminjaman',
        idPeminjaman,
      );

      /// HAPUS DETAIL LAMA
      await SupabaseService.client

          .from('detail_peminjaman')

          .delete()

          .eq(
        'id_peminjaman',
        idPeminjaman,
      );

      /// INSERT DETAIL BARU
      for (var book in selectedBooks) {

        await SupabaseService.client

            .from('detail_peminjaman')

            .insert({

          'id_peminjaman':
          idPeminjaman,

          'id_buku':
          book.idBuku,

          'status':
          'Dipinjam',

          'jumlah': 1,
        });
      }

      return 'success';

    } catch (e) {

      return e.toString();
    }
  }
}