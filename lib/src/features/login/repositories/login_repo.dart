import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wabiz/src/features/login/model/login_model.dart';
import 'package:wabiz/src/features/login/services/login_api.dart';
import 'package:wabiz/src/features/login/services/login_api_service.dart';
import 'package:wabiz/src/shared/model/response_model.dart';

part 'login_repo.g.dart';

class LoginRepo {
  LoginApiClient loginService;

  LoginRepo(this.loginService);

  Future<ResponseModel> signUp(LoginModel body) async {
    final result = await loginService.signUp(body);
    return result;
  }

  Future<ResponseModel?> signIn(LoginModel body) async {
    final result = await loginService.signIn(body);
    if (result.response.statusCode == 204) {
      return null;
    } else {
      return ResponseModel.fromJson(result.data);
    }
  }

  Future<ResponseModel> checkEmail(LoginModel body) async {
    final result = await loginService.checkEmail(body);
    return result;
  }
}

@Riverpod(keepAlive: true)
LoginRepo loginRepo(ref) {
  final service = ref.watch(loginApiClientProvider);

  return LoginRepo(service);
}
