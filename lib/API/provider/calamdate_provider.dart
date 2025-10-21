import 'package:hrm/API/api_config/http_util.dart';
import 'package:hrm/API/repository/login_repository.dart';
import 'package:hrm/API/url_helper.dart';

abstract class ICaLamDateProvider {
  Future<dynamic> getCaLamDate({required String ngay});
}

class CaLamDateProviderAPI implements ICaLamDateProvider {
  final AuthService authService;

  CaLamDateProviderAPI(this.authService);

  @override
  Future<dynamic> getCaLamDate({required String ngay}) async {
    final maFromPrefs = await authService.ma;

    final urlEndPoint = "${URLHelper.caLamDate}?Ngay=$ngay&Ma=$maFromPrefs";

    return await HttpUtil().get(urlEndPoint);
  }
}
