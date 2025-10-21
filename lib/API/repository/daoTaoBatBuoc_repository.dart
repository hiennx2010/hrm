import 'package:hrm/API/provider/daotaobatbuoc_provider.dart';
import 'package:hrm/model/daotaobatbuoc_model.dart';

abstract class IDaoTaoBatBuocRepository {
  Future<DaoTaoBatBuoc?> getDaoTaoBatBuoc({
    required int pageSize,
    required int pageIndex,
    required String ma,
  });
}

class DaoTaoBatBuocRepository implements IDaoTaoBatBuocRepository {
  final IDaoTaoBatBuocProvider provider;
  DaoTaoBatBuocRepository({
    required this.provider,
  });
  @override
  Future<DaoTaoBatBuoc?> getDaoTaoBatBuoc({
    required String ma,
    required int pageSize,
    required int pageIndex,
  }) async {
    try {
      final response = await provider.getDaoTaoBatBuoc(
          ma: ma, pageSize: pageSize, pageIndex: pageIndex);
      if (response != null) {
        if (response is Map<String, dynamic>) {
          return DaoTaoBatBuoc.fromJson(response);
        } else {
          throw Exception('Invalid response format');
        }
      }
    } catch (onError) {
      print('Error during API call: $onError');
      return null;
    }
    return null;
  }
}
