import '../core/services/supabase_service.dart';
import '../models/bukuModel.dart';

class BukuController {

  /// SHOW ALL BOOKS
  Future<List<bukuModel>> getBooks() async {

    final response = await SupabaseService.client
        .from('buku')
        .select();

    return response
        .map<bukuModel>(
          (json) => bukuModel.fromJson(json),
    ).toList();
  }

  /// ADD BOOK
  Future<String> addBook({

    required String judulBuku,
    required String pengarang,
    required String penerbit,
    required String isbn,
    required String stokTotal,
    required String idAdmin,

  }) async {

    try {

      await SupabaseService.client
          .from('buku')
          .insert({

        'judul_buku': judulBuku,
        'pengarang': pengarang,
        'penerbit': penerbit,
        'isbn': isbn,

        'stok_total': stokTotal,

        /// awalnya stok tersedia = stok total
        'stok_tersedia': stokTotal,

        'id_admin': idAdmin,
      });

      return 'success';

    } catch (e) {

      return e.toString();
    }
  }

  /// UPDATE BOOK
  Future<String> updateBook({

    required int idBuku,

    required String judulBuku,
    required String pengarang,
    required String penerbit,
    required String isbn,
    required String stokTotal,

  }) async {

    try {

      await SupabaseService.client
          .from('buku')
          .update({

        'judul_buku': judulBuku,
        'pengarang': pengarang,
        'penerbit': penerbit,
        'isbn': isbn,
        'stok_total': stokTotal,

      })
          .eq('id_buku', idBuku);

      return 'success';

    } catch (e) {

      return e.toString();
    }
  }

  /// DELETE BOOK
  Future<void> deleteBook(
      int idBuku,
      ) async {

    await SupabaseService.client
        .from('buku')
        .delete()
        .eq('id_buku', idBuku);
  }
}