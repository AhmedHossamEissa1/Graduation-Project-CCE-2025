import 'package:deepfake/core/dependency_injection/service_locator.dart';
import 'package:deepfake/core/services/database_service.dart';
import 'package:deepfake/core/utils/back_end_endpoints.dart';
import 'package:dio/dio.dart';

class PostgerlService implements DatabaseService {
  @override
  Future<String> uploadAudio(
      {required String path,
      required FormData fromData,
      required bool withMusic}) async {
    await Future.delayed(const Duration(seconds: 3));

    return "test function working";
    Response response;
    if (!withMusic) {
      response = await getIt.get<Dio>().post(
            "${BackEndEndpoints.baseUrl}/${BackEndEndpoints.uploadAudio}",
            data: fromData,
            options: Options(
              headers: {"Content-Type": "multipart/form-data"},
            ),
          );
    } else {
      response = await getIt.get<Dio>().post(
            "${BackEndEndpoints.baseUrl}/${BackEndEndpoints.uploadMusic}",
            data: fromData,
            options: Options(
              headers: {"Content-Type": "multipart/form-data"},
            ),
          );
    }
    // return response.data.toString();
    return "test function working";
  }
}
