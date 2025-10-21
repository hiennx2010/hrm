import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  var userName = ''.obs;
  var password = ''.obs;
  var passwordVisible = true.obs;
  var userNameError = RxnString();
  var passwordError = RxnString();

  bool isValidateInfo() {
    bool isValid = true;
    if (userName.value.trim().isEmpty) {
      userNameError.value = "Mã đăng nhập không được để trống";
      isValid = false;
    } else {
      userNameError.value = null;
    }

    if (password.value.trim().isEmpty) {
      passwordError.value = "Mật khẩu không được để trống";
      isValid = false;
    } else {
      passwordError.value = null;
    }

    return isValid;
  }

  void togglePassword() {
    passwordVisible.value = !passwordVisible.value;
    update();
  }

  bool getPasswordVisible() {
    return passwordVisible.value;
  }

  void clearPassword() {
    password.value = '';
  }

  void setErrors() {
    if (userName.value.trim().isEmpty) {
      userNameError.value = "Mã đăng nhập không được để trống";
    }
    if (password.value.trim().isEmpty) {
      passwordError.value = "Mật khẩu không được để trống";
    }
  }
}

class TokenController extends GetxController {
  var fcmToken = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadTokenFromSharedPrefs();
  }

  Future<void> setToken(String token) async {
    fcmToken.value = token;
    await saveTokenToSharedPrefs(token);
  }

  String? getToken() {
    return fcmToken.value.isNotEmpty ? fcmToken.value : null;
  }

  Future<void> saveTokenToSharedPrefs(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('fcmToken', token);
  }

  Future<void> loadTokenFromSharedPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final savedToken = prefs.getString('fcmToken');
    if (savedToken != null) {
      fcmToken.value = savedToken;
    }
  }

  Future<void> clearToken() async {
    fcmToken.value = '';
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('fcmToken');
  }
}
