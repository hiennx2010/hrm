import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:hrm/API/provider/lichhoc_provider.dart';
import 'package:hrm/API/repository/lichhoc_repository.dart';
import 'package:hrm/model/lichhoc_model.dart';

class LichHocController extends GetxController with StateMixin<LichHoc> {
  RefreshController refreshController =
      RefreshController(initialRefresh: false);
  LichHoc? contentDisplay;
  LichHoc? originalContentDisplay;
  late String id;

  var filterTinhTrang = ''.obs;
  final LichHocRepository _lichHocRepository =
      LichHocRepository(provider: LichHocProviderAPI());
  LichHocController({required this.id});

  @override
  void onInit() {
    super.onInit();
    fetchMaAndListContent();
  }

  Future<void> fetchMaAndListContent() async {
    if (id.isNotEmpty) {
      fetchListContent();
    } else {
      change(null, status: RxStatus.error('Không lấy được mã người dùng'));
    }
  }

  void fetchListContent({bool isLoadMore = false}) async {
    if (!isLoadMore) {
      contentDisplay = null;
      refreshController.resetNoData();
    }

    final result = await _lichHocRepository.getLichHoc(
      id: id,
    );

    print('Kết quả API: $result');

    if (result != null) {
      if (isLoadMore) {
        contentDisplay?.data?.addAll(result.data ?? []);
      } else {
        contentDisplay = result;
        originalContentDisplay = result;
      }
      if (filterTinhTrang.value.isNotEmpty) {
        contentDisplay = LichHoc(
          data: result.data
              ?.where(
                  (item) => item.tinhTrang.toString() == filterTinhTrang.value)
              .toList(),
          pageSize: result.pageSize,
          pageIndex: result.pageIndex,
          totalRecords: result.totalRecords,
          totalPages: result.totalPages,
        );
      } else {
        contentDisplay = result;
      }

      refreshController.loadComplete();

      if (contentDisplay!.data!.isEmpty) {
        change(contentDisplay, status: RxStatus.empty());
      } else {
        change(contentDisplay, status: RxStatus.success());
      }
    } else {
      if (isLoadMore) {
        refreshController.loadNoData();
      } else {
        change(null, status: RxStatus.empty());
      }
    }
  }
}
