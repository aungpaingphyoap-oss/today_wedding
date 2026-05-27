import '../../core/constants/app_constants.dart';

class AuthRepository {
  bool _isAdminLoggedIn = false;

  bool get isAdminLoggedIn => _isAdminLoggedIn;

  bool loginAdmin(String email, String password) {
    if (email == AppConstants.adminEmail &&
        password == AppConstants.adminPassword) {
      _isAdminLoggedIn = true;
      return true;
    }
    return false;
  }

  void logoutAdmin() {
    _isAdminLoggedIn = false;
  }
}
