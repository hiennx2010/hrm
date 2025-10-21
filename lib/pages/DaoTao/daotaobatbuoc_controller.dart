import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:hrm/API/provider/daotaobatbuoc_provider.dart';
import 'package:hrm/API/repository/daoTaoBatBuoc_repository.dart';
import 'package:hrm/API/repository/login_repository.dart';
import 'package:hrm/model/daotaobatbuoc_model.dart';

class DaoTaoBatBuocController extends GetxController
    with StateMixin<DaoTaoBatBuoc> {
  RefreshController refreshController =
      RefreshController(initialRefresh: false);
  DaoTaoBatBuoc? contentDisplay;
  DaoTaoBatBuoc? originalContentDisplay;
  int pageIndex = 1;
  int pageSize = 10;
  late String ma;
  final DaoTaoBatBuocRepository _daoTaoBatBuocRepository =
      DaoTaoBatBuocRepository(
          provider: DaoTaoBatBuocProviderAPI(AuthService()));

  @override
  void onInit() {
    super.onInit();
    fetchMaAndListContent();
  }

  Future<void> fetchMaAndListContent() async {
    final authService = Get.find<AuthService>();
    ma = (await authService.ma) ?? '';
    if (ma.isNotEmpty) {
      fetchListContent();
    } else {
      change(null, status: RxStatus.error('Không lấy được mã người dùng'));
    }
  }

  void fetchListContent({bool isLoadMore = false}) async {
    if (!isLoadMore) {
      pageIndex = 1;
      contentDisplay = null;
      refreshController.resetNoData();
    }

    final result = await _daoTaoBatBuocRepository.getDaoTaoBatBuoc(
      pageSize: pageSize,
      pageIndex: pageIndex,
      ma: ma,
    );

    print('Kết quả API: $result');

    if (result != null) {
      if (isLoadMore) {
        contentDisplay?.data?.addAll(result.data ?? []);
      } else {
        contentDisplay = result;
        originalContentDisplay = result;
      }

      refreshController.loadComplete();
      pageIndex += 1;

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
