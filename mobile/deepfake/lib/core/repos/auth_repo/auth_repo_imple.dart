import 'package:deepfake/core/repos/auth_repo/auth_repo.dart';
import 'package:deepfake/core/services/check_auth_service.dart';
import 'package:deepfake/core/utils/entities/user_entity.dart';

class AuthRepoImple implements AuthRepo {
  final CheckAuthService checkAuthService;
  AuthRepoImple({required this.checkAuthService});
  @override
  Future<UserEntity> isAuthorized() async {
    final UserEntity userData = await checkAuthService.checkAuth();
    return userData;
  }
}
