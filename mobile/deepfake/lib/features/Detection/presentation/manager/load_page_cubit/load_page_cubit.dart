import 'package:deepfake/features/Detection/presentation/manager/load_page_cubit/load_page_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';



class LoadPageCubit extends Cubit<LoadPageStates> {
  LoadPageCubit() : super(InitialLoading());

  void setLoading(bool isLoading) {
    emit(isLoading ? Loading() : InitialLoading());
  }
}
