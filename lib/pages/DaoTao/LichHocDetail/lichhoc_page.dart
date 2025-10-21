import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:hrm/pages/DaoTao/LichHocDetail/lichhoc_controller.dart';
import 'package:hrm/pages/DaoTao/LichHocDetail/lichhoc_item.dart';
import 'package:hrm/widgets/component/back_button_widget.dart';
import 'package:hrm/widgets/component/title_appbar_widget.dart';
import 'package:hrm/widgets/empty_data_widget.dart';

class LichHoc extends StatefulWidget {
  final String tenLopDt;
  final int id;

  const LichHoc({Key? key, required this.tenLopDt, required this.id})
      : super(key: key);

  @override
  State<LichHoc> createState() => _LichHocState();
}

class _LichHocState extends State<LichHoc> {
  late final LichHocController controller2;

  void _reloadData() {
    controller2.fetchListContent();
  }

  @override
  void initState() {
    super.initState();
    controller2 = Get.put(LichHocController(id: widget.id.toString()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: const BackButtonWidget(),
          backgroundColor: Colors.white,
          centerTitle: false,
          elevation: 0,
          title: TitleAppBarWidget(title: "Lớp ${widget.tenLopDt}"),
        ),
        body: Container(
          color: Colors.white,
          child: Column(
            children: [
              SizedBox(height: 5.h),
              Expanded(
                child: controller2.obx(
                  (contentDisplay) {
                    return SmartRefresher(
                      controller: controller2.refreshController,
                      enablePullDown: true,
                      enablePullUp: false,
                      onRefresh: () async {
                        controller2.fetchListContent();
                        controller2.refreshController.refreshCompleted();
                      },
                      onLoading: () async {
                        controller2.fetchListContent(isLoadMore: true);
                        controller2.refreshController.loadComplete();
                      },
                      child: ListView.builder(
                        itemCount: contentDisplay?.data?.length ?? 0,
                        itemBuilder: (context, index) {
                          final item = contentDisplay?.data?[index];
                          return GestureDetector(
                            child: LichHocItemView(
                              ngay: item?.ngay ?? '',
                              tinhTrang: item?.tinhTrang,
                              thoiGian: item?.thoiGian,
                              moTa: item?.moTa ?? '',
                              taiLieu: item?.taiLieu ?? '',
                            ),
                          );
                        },
                      ),
                    );
                  },
                  onEmpty: EmptyDataWidget(
                    onReloadData: _reloadData,
                  ),
                  onError: (error) =>
                      Center(child: Text('Có lỗi xảy ra: $error')),
                ),
              ),
            ],
          ),
        ));
  }
}
