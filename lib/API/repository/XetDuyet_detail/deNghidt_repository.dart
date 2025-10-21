import 'package:hrm/API/provider/xetduyet_detail/deNghiCC_detail_provider.dart';
import 'package:hrm/model/XetDuyetDetail/deNghi_detail_model.dart';

abstract class IDeNghidtRepository {
  Future<DeNghiDetail?> getDeNghidt({required int id});
}

class DeNghidtRepository implements IDeNghidtRepository {
  final IDeNghiCCdtProvider provider;

  DeNghidtRepository({required this.provider});

  @override
  Future<DeNghiDetail?> getDeNghidt({required int id}) async {
    try {
      final response = await provider.getDeNghiCCdt(id: id);
      if (response != null) {
        if (response is Map<String, dynamic>) {
          return DeNghiDetail.fromJson(response);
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
