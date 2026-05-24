import '../core/services/supabase_service.dart';
import '../models/pengembalianModel.dart';

class ReturnHistoryController {

  Future<List<pengembalianModel>>
  getHistories() async {

    try {

      final response =
      await SupabaseService.client

          .from('pengembalian')

          .select('''
          *,
          peminjaman (
            nama_siswa
          ),
          detail_peminjaman (
            buku (
              judul_buku
            )
          )
        ''')

          .order(
        'tanggal_kembali',
        ascending: false,
      );

      return response
          .map<pengembalianModel>(
            (json) =>
            pengembalianModel.fromJson(json),
      ).toList();

    } catch (e) {

      print(e.toString());

      return [];
    }
  }
}