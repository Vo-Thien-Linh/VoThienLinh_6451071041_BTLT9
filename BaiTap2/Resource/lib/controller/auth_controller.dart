import 'package:firebase_auth/firebase_auth.dart';
import '../data/services/auth_service.dart';

class AuthController {
  final AuthService _authService = AuthService();

  // Tra ve user hien tai
  User? getCurrentUser() {
    return _authService.currentUser;
  }

  // Xu ly dang nhap va tra ve message loi (neu co)
  Future<String?> loginUser(String email, String password) async {
    try {
      if (email.isEmpty || password.isEmpty)
        return 'Vui lòng nhập đầy đủ thông tin';
      await _authService.signIn(email.trim(), password);
      return null; // Dang nhap thanh cong
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  // Xu ly dang ky
  Future<String?> registerUser(String email, String password) async {
    try {
      if (email.isEmpty || password.isEmpty)
        return 'Vui lòng nhập đầy đủ thông tin';
      await _authService.signUp(email.trim(), password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  // Xu ly dang xuat
  Future<void> logoutUser() async {
    await _authService.signOut();
  }
}
