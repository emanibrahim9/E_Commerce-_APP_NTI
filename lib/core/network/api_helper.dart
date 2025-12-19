import 'package:dio/dio.dart';
import '../local/local_data.dart';
import 'api_response.dart';
import 'end_points.dart';

class APIHelper {
  static final APIHelper _apiHelper = APIHelper._internal();
  factory APIHelper() => _apiHelper;
  APIHelper._internal();

  Dio dio = Dio(
    BaseOptions(
      baseUrl: EndPoints.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

 
  Future<ApiResponse> getRequest({
    required String endPoint,
    bool isAuthorized = true,
  }) async {
    try {
      final response = await dio.get(
        endPoint,
        options: Options(
          headers: {
            if (isAuthorized)
              "Authorization": "Bearer ${LocalData.accessToken}",
          },
        ),
      );
      return ApiResponse.fromResponse(response);
    } catch (e) {
      return ApiResponse.fromError(e);
    }
  }

  Future<ApiResponse> postRequest({
    required String endPoint,
    dynamic data,
    bool isAuthorized = true,
    bool isFormData = false,
  }) async {
    try {
      final response = await dio.post(
        endPoint,
        data: isFormData ? FormData.fromMap(data) : data,
        options: Options(
          headers: {
            if (isAuthorized)
              "Authorization": "Bearer ${LocalData.accessToken}",
          },
        ),
      );
      return ApiResponse.fromResponse(response);
    } catch (e) {
      return ApiResponse.fromError(e);
    }
  }

  Future<ApiResponse> putRequest({
    required String endPoint,
    dynamic data,
    bool isAuthorized = true,
    bool isFormData = false,
  }) async {
    try {
      final response = await dio.put(
        endPoint,
        data: isFormData ? FormData.fromMap(data) : data,
        options: Options(
          headers: {
            if (isAuthorized)
              "Authorization": "Bearer ${LocalData.accessToken}",
          },
        ),
      );
      return ApiResponse.fromResponse(response);
    } catch (e) {
      return ApiResponse.fromError(e);
    }
  }

  Future<ApiResponse> deleteRequest({
    required String endPoint,
    bool isAuthorized = true,
  }) async {
    try {
      final response = await dio.delete(
        endPoint,
        options: Options(
          headers: {
            if (isAuthorized)
              "Authorization": "Bearer ${LocalData.accessToken}",
          },
        ),
      );
      return ApiResponse.fromResponse(response);
    } catch (e) {
      return ApiResponse.fromError(e);
    }
  }
}
