import '../models/auth_credentials.dart';

class AuthController {
  AuthCredentials credentials = AuthCredentials();

  bool login() {
    return credentials.email.isNotEmpty && credentials.password.isNotEmpty;
  }

  bool signup() {
    return credentials.fullName.isNotEmpty &&
        credentials.email.isNotEmpty &&
        credentials.password.isNotEmpty &&
        credentials.password == credentials.confirmPassword;
  }
}
