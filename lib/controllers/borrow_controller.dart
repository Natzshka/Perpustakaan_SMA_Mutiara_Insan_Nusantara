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

  Future<String> returnBook({

    required int idDetail,
    required int idBuku,
    required int idPeminjaman,
    required String? idAdmin,

  }) async {

    try {

      /// UPDATE STATUS DETAIL
      await SupabaseService.client
          .from('detail_peminjaman')
          .update({
        'status': 'Dikembalikan',
      })
          .eq('id_detail', idDetail);

      /// INSERT HISTORI
      await SupabaseService.client

          .from('pengembalian')

          .insert({

        'id_peminjaman':
        idPeminjaman,

        'id_detail':
        idDetail,

        'tanggal_kembali':
        DateTime.now()
            .toIso8601String(),

        'keterangan':
        'Selesai',

        'id_admin':
        idAdmin,
      });

      /// AMBIL STOK SEKARANG
      final buku = await SupabaseService.client
          .from('buku')
          .select('stok_tersedia')
          .eq('id_buku', idBuku)
          .single();

      final stok = buku['stok_tersedia'];

      /// TAMBAH STOK
      await SupabaseService.client
          .from('buku')
          .update({
        'stok_tersedia': stok + 1,
      })
          .eq('id_buku', idBuku);

      return 'success';

    } catch (e) {

      print('RETURN BOOK ERROR: $e');

      return e.toString();
    }
  }

  Future<void> updateBorrowStatus(
      int idPeminjaman,
      ) async {

    try {

      /// AMBIL DETAIL PEMINJAMAN
      final details =
      await SupabaseService.client

          .from('detail_peminjaman')

          .select('status')

          .eq(
        'id_peminjaman',
        idPeminjaman,
      );

      final totalBooks =
          details.length;

      final returnedBooks =
          details.where(
                (item) =>
            item['status'] ==
                'Dikembalikan',
          ).length;

      String status;

      if (returnedBooks == 0) {

        status = 'Dipinjam';

      } else if (
      returnedBooks < totalBooks
      ) {

        status =
        'Dikembalikan sebagian';

      } else {

        status =
        'Dikembalikan semua';
      }

      /// UPDATE STATUS PEMINJAMAN
      await SupabaseService.client

          .from('peminjaman')

          .update({
        'status': status,
      })

          .eq(
        'id_peminjaman',
        idPeminjaman,
      );

    } catch (e) {

      print(e.toString());
    }
  }
}