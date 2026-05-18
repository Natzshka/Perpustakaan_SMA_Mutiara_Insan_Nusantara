import '../core/services/supabase_service.dart';

class AuthService {

  Future<Map<String, dynamic>?> login({

    required String username,
    required String password,

  }) async {

    final response =
    await SupabaseService.client
        .from('admin')
        .select()
        .eq('username', username)
        .eq('password', password)
        .maybeSingle();

    return response;
  }
}