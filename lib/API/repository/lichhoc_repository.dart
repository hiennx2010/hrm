import 'package:hrm/API/provider/lichhoc_provider.dart';
import 'package:hrm/model/lichhoc_model.dart';

abstract class ILichHocRepository {
  Future<LichHoc?> getLichHoc({
    required String id,
  });
}

class LichHocRepository implements ILichHocRepository {
  final ILichHocProvider provider;
  LichHocRepository({
    required this.provider,
  });
  @override
  Future<LichHoc?> getLichHoc({
    required String id,
  }) async {
    try {
      final response = await provider.getLichHoc(id: id);
      if (response != null) {
        if (response is Map<String, dynamic>) {
          return LichHoc.fromJson(response);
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
