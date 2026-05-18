import '../core/services/supabase_service.dart';
import '../models/adminModel.dart';

class AdminController {

  Future<AdminModel?> getAdmin(
      String username,
      ) async {

    try {

      //print('Loading admin data for username: $username',);

      final response =
      await SupabaseService.client
          .from('admin')
          .select()
          .eq('username', username)
          .maybeSingle();

      //print(response);

      if(response == null) {
        print('Data admin tidak ditemukan');
        return null;
      }

      return AdminModel.fromJson(response);

    } catch (e) {

      print('ERROR ADMIN: $e');
      return null;
    }
  }
}