import 'package:dio/dio.dart';

abstract class DatabaseService {
  Future<String> uploadAudio(
      {required String path,
      required FormData formData,
      required bool withMusic,
      required String character_id});
}
