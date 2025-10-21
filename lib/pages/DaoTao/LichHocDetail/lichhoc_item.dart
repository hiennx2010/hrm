import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:hrm/common/app_colors.dart';

class LichHocItemView extends StatefulWidget {
  final String? ngay;
  final int? id;
  final String? thoiGian;
  final String? moTa;
  final String? taiLieu;
  final String? tinhTrang;

  LichHocItemView({
    Key? key,
    this.ngay,
    this.id,
    this.thoiGian,
    this.moTa,
    this.taiLieu,
    this.tinhTrang,
  }) : super(key: key);

  @override
  _LichHocItemViewState createState() => _LichHocItemViewState();
}

class _LichHocItemViewState extends State<LichHocItemView> {
  bool _isExpanded = false;

  String formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) {
      return '';
    }
    try {
      final DateTime date = DateTime.parse(dateStr);
      return DateFormat('dd/MM/yyyy').format(date);
    } catch (e) {
      return dateStr;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      margin: EdgeInsets.symmetric(vertical: 5.0.h, horizontal: 8.w),
      child: Column(
        children: [
          SizedBox(height: 3.h),
          Row(
            children: [
              Text(
                'Ngày: ',
                style: TextStyle(
                  fontFamily: 'Arimo',
                  color: Colors.black,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Expanded(
                child: Text(
                  formatDate(
                    widget.ngay ?? '',
                  ),
                  style: TextStyle(
                    fontFamily: 'Arimo',
                    color: Colors.black,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.normal,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 5.h),
          Row(
            children: [
              Text(
                'Thời gian: ',
                style: TextStyle(
                  fontFamily: 'Arimo',
                  color: Colors.black,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Expanded(
                child: Text(
                  widget.thoiGian ?? '',
                  style: TextStyle(
                    fontFamily: 'Arimo',
                    color: Colors.black,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.normal,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 5.h),
          Row(
            children: [
              Text(
                'Mô tả: ',
                style: TextStyle(
                  fontFamily: 'Arimo',
                  color: Colors.black,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Expanded(
                child: Text(
                  widget.moTa ?? '',
                  style: TextStyle(
                    fontFamily: 'Arimo',
                    color: Colors.black,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.normal,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 5.h),
          Row(
            children: [
              Text(
                'Tài liệu: ',
                style: TextStyle(
                  fontFamily: 'Arimo',
                  color: Colors.black,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Expanded(
                child: Text(
                  widget.taiLieu ?? '',
                  style: TextStyle(
                    fontFamily: 'Arimo',
                    color: Colors.black,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.normal,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 5.h),
          Row(
            children: [
              Text(
                'Tình trạng: ',
                style: TextStyle(
                  fontFamily: 'Arimo',
                  color: Colors.black,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Expanded(
                child: Text(
                  widget.tinhTrang ?? '',
                  style: TextStyle(
                    fontFamily: 'Arimo',
                    color: Colors.black,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.normal,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 5.h),
          // Nét đứt cuối cùng
          Divider(
            height: 1.0,
            thickness: 1.0,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}
