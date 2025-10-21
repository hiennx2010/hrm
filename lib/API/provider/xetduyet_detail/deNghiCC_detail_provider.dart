import 'package:hrm/API/api_config/http_util.dart';
import 'package:hrm/API/url_helper.dart';

abstract class IDeNghiCCdtProvider {
  Future<dynamic> getDeNghiCCdt({required int id});
}

class DeNghiCCdtProviderAPI implements IDeNghiCCdtProvider {
  DeNghiCCdtProviderAPI();

  @override
  Future<dynamic> getDeNghiCCdt({required int id}) async {
    final urlEndPoint = "${URLHelper.xetDuyetDetail}?Id=$id";

    return await HttpUtil().get(urlEndPoint);
  }
}
