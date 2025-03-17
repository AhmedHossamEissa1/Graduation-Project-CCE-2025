import 'package:bloc/bloc.dart';
import 'package:deepfake/core/repos/auth_repo/auth_repo.dart';
import 'package:deepfake/core/utils/entities/user_entity.dart';
import 'package:meta/meta.dart';

part 'authorized_state.dart';

class AuthorizedCubit extends Cubit<AuthorizedState> {
  AuthorizedCubit(this.authRepo) : super(AuthorizedInitial());
  final AuthRepo authRepo;

  Future<void> checkAuth({required String targetRoute}) async {
    emit(AuthorizedLoading());
    final userData = await authRepo.isAuthorized();
    if (userData.authorizedMessage == "Authorized" && userData.id != -1) {
      emit(Authorized(
        userData: userData,
        targetRoute: targetRoute,
      ));
    } else {
      emit(NotAuthorized());
    }
  }
}
