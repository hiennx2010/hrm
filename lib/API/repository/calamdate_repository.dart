import 'package:hrm/API/provider/calamdate_provider.dart';
import 'package:hrm/model/ca_lam_date_model.dart';

abstract class ICaLamDateRepository {
  Future<CaLamDate?> getCaLamDate({required String ngay});
}

class CaLamDateRepository implements ICaLamDateRepository {
  final ICaLamDateProvider provider;

  CaLamDateRepository({required this.provider});

  @override
  Future<CaLamDate?> getCaLamDate({required String ngay}) async {
    try {
      final response = await provider.getCaLamDate(ngay: ngay);
      if (response != null) {
        if (response is Map<String, dynamic>) {
          return CaLamDate.fromJson(response);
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
