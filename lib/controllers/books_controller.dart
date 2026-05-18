import '../core/services/supabase_service.dart';
import '../models/bukuModel.dart';

class BukuController {

  Future<List<bukuModel>> getBooks() async {

    final response = await SupabaseService.client
        .from('buku')
        .select();

    return response
        .map<bukuModel>(
          (json) => bukuModel.fromJson(json),
    ).toList();
  }
}