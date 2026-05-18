import '../core/services/supabase_service.dart';
import '../models/logKunjunganModel.dart';

class VisitController {

  /// GET ALL
  Future<List<logKunjunganModel>> getVisitsToday() async {
    try {
      final now = DateTime.now();

      final today =
          "${now.year.toString().padLeft(4, '0')}-"
          "${now.month.toString().padLeft(2, '0')}-"
          "${now.day.toString().padLeft(2, '0')}";

      final response = await SupabaseService.client
          .from('log_kunjungan')
          .select()
          .eq('tanggal_kunjungan', today)
          .order('id_kunjungan', ascending: false);

      return response
          .map<logKunjunganModel>(
            (json) => logKunjunganModel.fromJson(json),
      )
          .toList();

    } catch (e) {
      print(e);
      return [];
    }
  }

  Future<List<logKunjunganModel>> getVisitsByDate(String date) async {
    final response = await SupabaseService.client
        .from('log_kunjungan')
        .select()
        .eq('tanggal_kunjungan', date)
        .order('id_kunjungan', ascending: false);

    return response
        .map<logKunjunganModel>(
          (json) => logKunjunganModel.fromJson(json),
    )
        .toList();
  }

  /// INSERT
  Future<String> addVisit({

    required String namaSiswa,
    required String kelas,
    required String keperluan,
    required String idAdmin,

  }) async {

    try {

      final now = DateTime.now();

      await SupabaseService.client
          .from('log_kunjungan')
          .insert({

        'tanggal_kunjungan':
        now.toString().split(' ')[0],

        'jam_masuk':
            '${now.hour.toString().padLeft(2, '0')}:'
            '${now.minute.toString().padLeft(2, '0')}:'
            '${now.second.toString().padLeft(2, '0')}',

        'nama_siswa': namaSiswa,

        'kelas': kelas,

        'keperluan': keperluan,

        'id_admin': idAdmin,
      });

      return 'success';

    } catch (e) {

      return e.toString();
    }
  }

  /// UPDATE
  Future<String> updateVisit({

    required int idKunjungan,
    required String namaSiswa,
    required String kelas,
    required String keperluan,

  }) async {

    try {

      await SupabaseService.client
          .from('log_kunjungan')
          .update({

        'nama_siswa': namaSiswa,

        'kelas': kelas,

        'keperluan': keperluan,

      })
          .eq(
        'id_kunjungan',
        idKunjungan,
      );

      return 'success';

    } catch (e) {

      return e.toString();
    }
  }

  /// DELETE
  Future<void> deleteVisit(
      int idKunjungan,
      ) async {

    await SupabaseService.client
        .from('log_kunjungan')
        .delete()
        .eq(
      'id_kunjungan',
      idKunjungan,
    );
  }
}