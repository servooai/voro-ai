import 'package:voro_ai/core/constants/app_enums.dart';
import 'package:voro_ai/models/user_model.dart';
import 'package:voro_ai/services/mock_data_service.dart';

class MockAuthService {
  bool _isSignedIn = false;
  UserModel? _currentUser;

  bool get isSignedIn => _isSignedIn;
  bool get isAuthenticated => _isSignedIn;
  UserModel? get currentUser => _currentUser;

  Future<UserModel> signIn(AuthMethod method) async {
    await Future.delayed(const Duration(milliseconds: 1500));

    _currentUser = MockDataService.getMockUser();
    _isSignedIn = true;

    return _currentUser!;
  }

  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 500));

    _isSignedIn = false;
    _currentUser = null;
  }
}




