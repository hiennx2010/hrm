import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:hrm/API/provider/xetduyet_detail/deNghiCC_detail_provider.dart';
import 'package:hrm/API/repository/XetDuyet_detail/dangKyNghidt_repository.dart';
import 'package:hrm/model/XetDuyetDetail/dangKyNghi_detail_model.dart';

class DangKyNghidtController extends GetxController
    with StateMixin<List<DangKyNghiDetail>> {
  RefreshController refreshController =
      RefreshController(initialRefresh: false);
  List<DangKyNghiDetail>? contentDisplay;
  late int id;
  final DangKyNghidtRepository _dangKyNghidtRepository =
      DangKyNghidtRepository(provider: DeNghiCCdtProviderAPI());

  @override
  void onInit() {
    super.onInit();
    fetchListContent();
  }

  void fetchListContent({bool isLoadMore = false}) async {
    print("Fetching content, isLoadMore: $isLoadMore, ID: $id");
    if (!isLoadMore) {
      contentDisplay = null;
      refreshController.resetNoData();
    }

    try {
      final result = await _dangKyNghidtRepository.getDangKyNghidt(id: id);
      print("API result: $result");

      if (result != null && result.isNotEmpty) {
        if (isLoadMore) {
          contentDisplay?.addAll(result);
        } else {
          contentDisplay = result;
        }
        refreshController.loadComplete();
        change(contentDisplay, status: RxStatus.success());
      } else {
        print("No content found");
        change(null, status: RxStatus.empty());
      }
    } catch (e) {
      print("Error during fetch: $e");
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
