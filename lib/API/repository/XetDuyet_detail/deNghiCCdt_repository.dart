import 'package:hrm/API/provider/xetduyet_detail/deNghiCC_detail_provider.dart';
import 'package:hrm/model/XetDuyetDetail/deNghiCC_detail_model.dart';

abstract class IDeNghiCCdtRepository {
  Future<DeNghiCc?> getDeNghiCCdt({required int id});
}

class DeNghiCCdtRepository implements IDeNghiCCdtRepository {
  final IDeNghiCCdtProvider provider;

  DeNghiCCdtRepository({required this.provider});

  @override
  Future<DeNghiCc?> getDeNghiCCdt({required int id}) async {
    try {
      final response = await provider.getDeNghiCCdt(id: id);
      if (response != null) {
        if (response is Map<String, dynamic>) {
          return DeNghiCc.fromJson(response);
        } else {
          throw Exception('Invalid response format');
        }
      }
    } catch (e) {
      print('Lỗi trong quá trình gọi API: $e');
      return null;
    }
  }
}
