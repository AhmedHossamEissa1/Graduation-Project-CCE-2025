// import 'dart:developer';
// import 'package:cookie_jar/cookie_jar.dart';
// import 'package:deepfake/core/dependency_injection/service_locator.dart';
// import 'package:deepfake/core/utils/back_end_endpoints.dart';
// import 'package:deepfake/features/Detection/presentation/manager/old_data_cubit/old_data_states.dart';
// import 'package:dio_cookie_manager/dio_cookie_manager.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:dio/dio.dart';
// import 'package:path_provider/path_provider.dart';

// class UserAudioCubit extends Cubit<UserAudioState> {
//   final Dio _dio = Dio();
//   late PersistCookieJar _cookieJar;

//   UserAudioCubit() : super(UserAudioState.initial()) {
//     Future.microtask(() => _initializeDio().then((_) => fetchUserAudios()));
//   }

//   Future<void> _initializeDio() async {
//     try {
//       final dir = await getApplicationDocumentsDirectory();
//       _cookieJar = getIt<PersistCookieJar>(param1: FileStorage(dir.path));

//       _dio
//         ..options.baseUrl = BackEndEndpoints.baseUrl
//         ..interceptors.add(CookieManager(_cookieJar))
//         ..options.connectTimeout = const Duration(seconds: 15)
//         ..options.receiveTimeout = const Duration(seconds: 15)
//         ..options.validateStatus = (status) => status! < 500;

//       log("🍪 Dio initialized with cookie management");
//       await _verifySessionCookies();
//     } catch (e) {
//       log("❌ Dio initialization error: $e");
//       emit(state.copyWith(errorMessage: 'Connection initialization failed'));
//     }
//   }

//   Future<void> _verifySessionCookies() async {
//     final cookies = await _cookieJar.loadForRequest(Uri.parse(BackEndEndpoints.baseUrl));
//     if (cookies.isEmpty) {
//       log("⚠️ No session cookies found - user might be unauthenticated");
//     } else {
//       log("🔐 Existing cookies: ${cookies.map((c) => "${c.name}=${c.value}").join('; ')}");
//     }
//   }

//   Future<void> fetchUserAudios() async {
//     try {
//       emit(state.copyWith(isLoading: true, errorMessage: null, audios: []));
//       final cookies = await _cookieJar.loadForRequest(Uri.parse(BackEndEndpoints.baseUrl));

//       final response = await _dio.get(
//         '/userDataWithAudio',
//         options: Options(
//           headers: {
//             'Cookie': cookies.map((c) => "${c.name}=${c.value}").join('; '),
//             'Accept': 'application/json',
//           },
//           validateStatus: (status) => true,
//         ),
//       );

//       log("📡 /userDataWithAudio status: ${response.statusCode}");

//       if (response.statusCode == 200 && response.data is List) {
//         emit(state.copyWith(audios: List<Map<String, dynamic>>.from(response.data)));
//       } else if (response.statusCode == 401) {
//         emit(state.copyWith(errorMessage: 'Unauthorized. Please login again.'));
//       } else {
//         emit(state.copyWith(errorMessage: 'Server error: ${response.statusCode}'));
//       }
//     } catch (e) {
//       log("❌ Fetch error: $e");
//       emit(state.copyWith(errorMessage: 'Failed to fetch audios'));
//     } finally {
//       emit(state.copyWith(isLoading: false));
//     }
//   }

//   @override
//   Future<void> close() async {
//     log("🚪 Closing UserAudioCubit");
//     _dio.close();
//     return super.close();
//   }
// }
