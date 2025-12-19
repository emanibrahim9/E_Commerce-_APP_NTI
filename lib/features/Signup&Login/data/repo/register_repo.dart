import 'package:dartz/dartz.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/end_points.dart';

class RegisterRepo {
  static final RegisterRepo _instance = RegisterRepo._internal();
  factory RegisterRepo() => _instance;
  RegisterRepo._internal();

  final APIHelper apiHelper = APIHelper();

  Future<Either<String, String>> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
  }) async {
    if (password != confirmPassword) {
      return const Left("Passwords do not match");
    }

    try {
      final ApiResponse response = await apiHelper.postRequest(
        endPoint: EndPoints.register,
        isAuthorized: false,
        isFormData: true,  
        data: {
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
        },
      );

      if (response.status) {
        return Right(response.message);
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(ApiResponse.fromError(e).message);
    }
  }
}
