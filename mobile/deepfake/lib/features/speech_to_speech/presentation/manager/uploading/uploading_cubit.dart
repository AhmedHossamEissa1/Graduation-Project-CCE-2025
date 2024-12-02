import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'uploading_state.dart';

class UploadingCubit extends Cubit<UploadingState> {
  UploadingCubit() : super(UploadingInitial());
}
