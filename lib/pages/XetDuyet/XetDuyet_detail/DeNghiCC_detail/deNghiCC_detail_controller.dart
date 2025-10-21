import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:hrm/API/provider/xetduyet_detail/deNghiCC_detail_provider.dart';
import 'package:hrm/API/repository/XetDuyet_detail/deNghiCCdt_repository.dart';
import 'package:hrm/model/XetDuyetDetail/deNghiCC_detail_model.dart';

class DeNghiCCdtController extends GetxController with StateMixin<DeNghiCc> {
  RefreshController refreshController =
      RefreshController(initialRefresh: false);
  DeNghiCc? contentDisplay;
  late int id;
  final DeNghiCCdtRepository _deNghiCCdtRepository =
      DeNghiCCdtRepository(provider: DeNghiCCdtProviderAPI());

  @override
  void onInit() {
    super.onInit();
    fetchListContent();
  }

  void fetchListContent({bool isLoadMore = false}) async {
    if (!isLoadMore) {
      contentDisplay = null;
      refreshController.resetNoData();
    }

    try {
      final result = await _deNghiCCdtRepository.getDeNghiCCdt(id: id);

      if (result != null) {
        if (isLoadMore) {
        } else {
          contentDisplay = result;
        }

        refreshController.loadComplete();

        if (contentDisplay == null) {
          change(null, status: RxStatus.empty());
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
    } catch (e) {
      print("Error fetching content: $e");
      change(null, status: RxStatus.error("Lỗi khi tải dữ liệu"));
    }
  }

  void onRefresh() async {
    fetchListContent();
    refreshController.refreshCompleted();
  }

  void onLoading() async {
    fetchListContent(isLoadMore: true);
    refreshController.loadComplete();
  }
}
