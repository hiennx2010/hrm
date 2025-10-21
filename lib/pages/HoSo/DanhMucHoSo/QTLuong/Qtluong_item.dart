import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hrm/common/app_constant.dart';
import 'package:hrm/common/format_date.dart';
import 'package:hrm/widgets/cot_hoso_widget.dart';

class QtluongItemView extends StatelessWidget {
  final String? soHd;
  final String? ngayQd;
  final double? mucLuong;
  final double? hsl;
  final double? pcAnTrua;
  final double? pcDienThoai;
  final double? pcXangXe;
  final double? luongNET;
  final double? luongCb;

  const QtluongItemView({
    Key? key,
    this.soHd,
    this.ngayQd,
    this.mucLuong,
    this.hsl,
    this.pcAnTrua,
    this.pcDienThoai,
    this.pcXangXe,
    this.luongNET,
    this.luongCb,
  }) : super(key: key);

  double get thuongNSLD {
    return (mucLuong ?? 0) -
        (luongCb ?? 0) -
        (pcAnTrua ?? 0) -
        (pcXangXe ?? 0) -
        (pcDienThoai ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: AppConstant.getScreenSizeWidth(context) * 0.03,
        ),
        Container(
          width: AppConstant.getScreenSizeWidth(context) * 0.9,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: Offset(0, 3),
                )
              ]),
          child: Column(
            children: [
              SizedBox(
                height: AppConstant.getScreenSizeHeight(context) * 0.01,
              ),
              RowHoSo(text1: 'Số HĐ', text2: (soHd ?? '')),
              SizedBox(
                height: AppConstant.getScreenSizeHeight(context) * 0.01,
              ),
              RowHoSo(
                  text1: 'Ngày QĐ', text2: formatDate(ngayQd.toString()) ?? ''),
              SizedBox(
                height: AppConstant.getScreenSizeHeight(context) * 0.01,
              ),
              RowHoSo(text1: 'Mức lương', text2: formatCurrency(mucLuong)),
              SizedBox(
                height: AppConstant.getScreenSizeHeight(context) * 0.01,
              ),
              RowHoSo(text1: 'Hệ số lương', text2: hsl?.toString() ?? ""),
              SizedBox(
                height: AppConstant.getScreenSizeHeight(context) * 0.01,
              ),
              RowHoSo(text1: 'PC ăn trưa', text2: formatCurrency(pcAnTrua)),
              SizedBox(
                height: AppConstant.getScreenSizeHeight(context) * 0.01,
              ),
              RowHoSo(
                  text1: 'PC điện thoại', text2: formatCurrency(pcDienThoai)),
              SizedBox(
                height: AppConstant.getScreenSizeHeight(context) * 0.01,
              ),
              RowHoSo(text1: 'PC xăng xe', text2: formatCurrency(pcXangXe)),
              SizedBox(
                height: AppConstant.getScreenSizeHeight(context) * 0.01,
              ),
              RowHoSo(
                  text1: 'Lương thực nhận', text2: formatCurrency(luongNET)),
              SizedBox(
                height: AppConstant.getScreenSizeHeight(context) * 0.01,
              ),
              RowHoSo(text1: 'Lương cơ bản', text2: formatCurrency(luongCb)),
              SizedBox(
                height: AppConstant.getScreenSizeHeight(context) * 0.01,
              ),
              RowHoSo(text1: 'Thưởng NSLD', text2: formatCurrency(thuongNSLD)),
              SizedBox(
                height: AppConstant.getScreenSizeHeight(context) * 0.01,
              ),
            ],
          ),
        )
      ],
    );
  }
}
