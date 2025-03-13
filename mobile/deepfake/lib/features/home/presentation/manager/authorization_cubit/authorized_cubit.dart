import 'package:bloc/bloc.dart';
import 'package:deepfake/core/repos/auth_repo/auth_repo.dart';
import 'package:meta/meta.dart';

part 'authorized_state.dart';

class AuthorizedCubit extends Cubit<AuthorizedState> {
  AuthorizedCubit(this.authRepo) : super(AuthorizedInitial());
  final AuthRepo authRepo;


  Future <void> checkAuth({required String targetRoute}) async {
    emit(AuthorizedLoading());
    final isAuthorized = await authRepo.isAuthorized();
    if (isAuthorized) {
      emit(Authorized(
        targetRoute: targetRoute,
      ));
    } else {
      emit(NotAuthorized());
    }
  }
}
