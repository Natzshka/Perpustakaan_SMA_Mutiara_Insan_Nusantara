import '../services/auth_service.dart';
import '../core/session.dart';

class AuthController {

  final AuthService _authService =
  AuthService();

  Future<String> login({

    required String username,
    required String password,

  }) async {

    if(username.isEmpty || password.isEmpty) {

      return 'Semua field wajib diisi';
    }

    try {

      final response =
      await _authService.login(

        username: username,
        password: password,
      );

      if(response != null) {

        /// SIMPAN SESSION
        Session.idAdmin =
        response['id_admin'];

        Session.username =
        response['username'];

        Session.nama =
        response['nama'];

        return 'success';

      } else {

        return 'Username atau password salah';
      }

    } catch (e) {

      return 'Error: $e';
    }
  }
}