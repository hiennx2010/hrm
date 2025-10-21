import 'package:hrm/API/api_config/http_util.dart';
import 'package:hrm/API/repository/login_repository.dart';
import 'package:hrm/API/url_helper.dart';

abstract class IDaoTaoBatBuocProvider {
  Future<dynamic> getDaoTaoBatBuoc(
      {required int pageSize, required int pageIndex, required String ma});
}

class DaoTaoBatBuocProviderAPI implements IDaoTaoBatBuocProvider {
  final AuthService authService;

  DaoTaoBatBuocProviderAPI(this.authService);
  @override
  Future<dynamic> getDaoTaoBatBuoc(
      {required int pageSize,
      required int pageIndex,
      required String ma}) async {
    final maFromPrefs = await authService.ma;

    final urlEndPoint =
        "${URLHelper.DM_DaoTao2}?pageSize=$pageSize&pageIndex=$pageIndex&Ma=$maFromPrefs";
    return await HttpUtil().get(urlEndPoint);
  }
}
