import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hrm/common/app_colors.dart';
import 'package:hrm/common/format_date.dart';
import 'package:hrm/model/XetDuyetDetail/dangKyNghi_detail_model.dart';
import 'package:hrm/pages/XetDuyet/XetDuyet_detail/DangKyNghi_detail/dangKyNghi_detail_controller.dart';
import 'package:hrm/pages/XetDuyet/put_xetduyet.dart';
import 'package:hrm/widgets/dialog_thatbai.dart';

class DangKyNghidtDialog extends StatelessWidget {
  final int id;

  DangKyNghidtDialog({required this.id, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final DangKyNghidtController controller = Get.put(DangKyNghidtController());
    controller.id = id;
    controller.fetchListContent();

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Container(
        padding: EdgeInsets.all(10.0.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5.r),
        ),
        child: controller.obx(
          (content) => content != null
              ? SingleChildScrollView(child: _buildContent(context, content))
              : const Center(
                  child: Text("Không có dữ liệu",
                      style: TextStyle(color: Colors.black))),
          onLoading: const Center(child: CircularProgressIndicator()),
          onError: (error) => Center(child: Text("Lỗi tải dữ liệu: $error")),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, List<DangKyNghiDetail> content) {
    final double totalSoLuong = content.fold<double>(
      0,
      (previousValue, element) => previousValue + (element.soLuong ?? 0),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle(context),
        SizedBox(height: 5.h),
        _buildRow(
          icon: Icons.event_busy,
          title: "Số lượng: ",
          content: "$totalSoLuong",
        ),
        SizedBox(height: 10.h),
        ...content.map((item) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  double containerWidth = constraints.maxWidth.isFinite
                      ? constraints.maxWidth
                      : 100.0;
                  return Dash(
                    direction: Axis.horizontal,
                    dashLength: 5.0,
                    dashColor: Colors.grey,
                    dashThickness: 1.0,
                    dashGap: 3.0,
                    length: containerWidth,
                  );
                },
              ),
              SizedBox(height: 10.h),
              _buildRow(
                icon: Icons.schedule,
                title: "Ngày: ",
                content: formatDate(item.ngay ?? ""),
              ),
              SizedBox(height: 5.h),
              _buildRow(
                icon: Icons.text_snippet,
                title: "Ca nghỉ: ",
                content: item.caNghi ?? "",
              ),
              SizedBox(height: 10.h),
            ],
          );
        }).toList(),
        _buildActionButtons(context),
      ],
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            'Đăng ký nghỉ chi tiết',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14.sp,
              fontFamily: 'Arimo',
              color: AppColors.blueVNPT,
            ),
          ),
        ),
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: const Icon(
            Icons.close,
            color: Colors.grey,
          ),
        )
      ],
    );
  }

  Widget _buildRow(
      {required IconData icon,
      required String title,
      required String content}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16.sp, color: Colors.black),
        SizedBox(width: 5.w),
        Expanded(
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: title,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontFamily: 'Arimo',
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                TextSpan(
                  text: content,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontFamily: 'Arimo',
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildActionButton(
          context,
          label: 'Không Duyệt',
          color: const Color.fromRGBO(246, 183, 183, 1),
          textColor: const Color.fromRGBO(230, 98, 107, 1),
          onTap: () =>
              {Navigator.of(context).pop(), _showInputDialog(context, id)},
        ),
        SizedBox(width: 20.w),
        _buildActionButton(
          context,
          label: 'Duyệt',
          color: const Color.fromRGBO(173, 236, 193, 1),
          textColor: const Color.fromRGBO(62, 199, 97, 1.0),
          onTap: () => {
            Navigator.of(context).pop(),
            _showConfirmDialog(context, 'duyệt')
          },
        ),
      ],
    );
  }

  Widget _buildActionButton(BuildContext context,
      {required String label,
      required Color color,
      required Color textColor,
      required VoidCallback onTap}) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(5),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: textColor,
                fontSize: 12.sp,
                fontFamily: 'Arimo',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showConfirmDialog(BuildContext context, String action) {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return CupertinoAlertDialog(
          title: Text(
              action == 'duyệt' ? 'Xác nhận duyệt ' : 'Xác nhận không duyệt'),
          content: Text('Bạn có chắc chắn muốn $action không?'),
          actions: [
            CupertinoDialogAction(
              child: Text('Hủy'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            CupertinoDialogAction(
              child: Text('Xác nhận'),
              onPressed: () {
                Navigator.of(context).pop();
                if (action == 'duyệt') {
                  confirmDuyet(id);
                }
              },
            ),
          ],
        );
      },
    );
  }

  void _showInputDialog(BuildContext context, int id) {
    TextEditingController _noiDungController = TextEditingController();

    showCupertinoDialog(
      context: context,
      builder: (context) {
        return CupertinoAlertDialog(
          title: Text('Nhập lý do từ chối'),
          content: CupertinoTextField(
            controller: _noiDungController,
            placeholder: 'Nhập lý do...',
            maxLines: 3,
          ),
          actions: [
            CupertinoDialogAction(
              child: Text('Hủy'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            CupertinoDialogAction(
              child: Text('Xác nhận'),
              onPressed: () {
                String noiDung = _noiDungController.text.trim();
                if (noiDung.isNotEmpty) {
                  confirmKhongDuyet(id, noiDung);
                  Navigator.of(context).pop();
                } else {
                  Get.dialog(
                      thongBaoDialog2(text: 'Lý do không được để trống.'));
                }
              },
            ),
          ],
        );
      },
    );
  }
}
