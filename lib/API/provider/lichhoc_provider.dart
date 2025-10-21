import 'package:hrm/API/api_config/http_util.dart';
import 'package:hrm/API/url_helper.dart';

abstract class ILichHocProvider {
  Future<dynamic> getLichHoc({required String id});
}

class LichHocProviderAPI implements ILichHocProvider {
  LichHocProviderAPI();
  @override
  Future<dynamic> getLichHoc({required String id}) async {
    final urlEndPoint = "${URLHelper.lichHoc}?Id=$id";
    return await HttpUtil().get(urlEndPoint);
  }
}
