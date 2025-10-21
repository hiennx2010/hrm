import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl/intl.dart';
import 'package:hrm/common/app_colors.dart';
import 'package:hrm/common/format_date.dart';
import 'package:http/http.dart' as http;
import 'package:hrm/widgets/dialog_thanhcong.dart';
import 'package:hrm/widgets/dialog_thatbai.dart';

class DeNghiItemView extends StatefulWidget {
  final String? ngay;
  final String? noiDung;
  final double? soTien;
  final String? thoiGian;
  final String? lyDo;
  final String? tenTinhTrang;
  final String? tenNs;
  final String? tenDv;
  final String? tenPb;
  final String? ten;
  final int? id;
  final String? caLamViec;
  final int? loai;
  final int? tinhTrang;
  final int? cap;
  final Function(int)? onDismissed;
  final Function? onReload;

  const DeNghiItemView({
    Key? key,
    this.ngay,
    this.lyDo,
    this.id,
    this.tinhTrang,
    this.noiDung,
    this.soTien,
    this.thoiGian,
    this.tenTinhTrang,
    this.tenNs,
    this.tenDv,
    this.tenPb,
    this.caLamViec,
    this.loai,
    this.ten,
    this.cap,
    this.onDismissed,
    this.onReload,
  }) : super(key: key);

  @override
  _DeNghiItemViewState createState() => _DeNghiItemViewState();
}

class _DeNghiItemViewState extends State<DeNghiItemView> {
  bool _isExpanded = false;
  bool _isDismissed = false;
  double _offset = 0.0;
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

  String formatDate2(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) {
      return '';
    }
    try {
      final DateTime date = DateTime.parse(dateStr);
      return DateFormat('HH:mm dd/MM/yyyy').format(date);
    } catch (e) {
      return dateStr;
    }
  }

  String getHinhThuc(int? loai) {
    switch (loai) {
      case 0:
        return 'Toàn bộ ca';
      case 1:
        return 'Chấm vào ca';
      case 2:
        return 'Chấm ra ca';
      default:
        return '';
    }
  }

  Future<http.Response> _cancelDeNghi(int id) async {
    final response = await http.delete(
      Uri.parse('https://apihrm.pmcweb.vn/api/NhanSuDN/Delete?Id=$id'),
      headers: {
        'accept': '*/*',
        'content-type': 'application/json',
      },
    );

    print('Status Code: ${response.statusCode}');
    print('Response Body: ${response.body}');

    return response;
  }

  void _showCancelDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: Text('Xác nhận'),
          content: Text('Bạn có chắc chắn muốn hủy đề nghị không?'),
          actions: <Widget>[
            CupertinoDialogAction(
              child: const Text('Hủy',
                  style: TextStyle(color: AppColors.approved)),
              onPressed: () {
                setState(() {
                  _offset = 0;
                });
                Navigator.of(context).pop();
              },
            ),
            CupertinoDialogAction(
              child: const Text('Xác nhận',
                  style: TextStyle(color: AppColors.blueVNPT)),
              onPressed: () async {
                Navigator.of(context).pop();
                final response = await _cancelDeNghi(widget.id!);

                if (response.statusCode == 200) {
                  Get.dialog(
                    thongBaoDialog(
                      text: 'Huỷ đề nghị thành công.',
                    ),
                  );
                  setState(() {
                    _isDismissed = true;
                    _offset = 0;
                  });
                  widget.onDismissed?.call(widget.id!);
                  widget.onReload?.call();
                } else {
                  final errorMessage = json.decode(response.body)['message'] ??
                      'Có lỗi từ server.';
                  print('Error Message: $errorMessage');
                  Get.dialog(
                    thongBaoDialog2(
                      text: errorMessage,
                    ),
                  );
                  setState(() {
                    _isDismissed = true;
                    _offset = 0;
                  });
                }
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Color tinhTrangColor;
    String tinhTrangText;
    String cap;
    bool isChecked;
    switch (widget.cap) {
      case 1:
        cap = 'công ty';
      case 2:
        cap = 'đơn vị';
      case 3:
        cap = 'phòng ban';
      default:
        cap = '';
    }
    switch (widget.tinhTrang) {
      case 0:
        tinhTrangColor = Colors.grey;
        tinhTrangText = 'Chờ duyệt $cap';
        isChecked = true;
        break;
      case 1:
        tinhTrangColor = Colors.green;
        tinhTrangText = 'Đã duyệt';
        isChecked = false;
        break;
      case 2:
        tinhTrangColor = Colors.red;
        tinhTrangText = 'Không duyệt';
        isChecked = false;
        break;
      default:
        tinhTrangColor = Colors.red;
        tinhTrangText = 'Không xác định';
        isChecked = false;
    }

    bool isYeuCauChinhChamCong =
        widget.ten?.toLowerCase() == 'yêu cầu chỉnh chấm công';

    return GestureDetector(
      onHorizontalDragUpdate: isChecked
          ? (details) {
              setState(() {
                _offset += details.delta.dx;
                if (_offset < -100) {
                  _offset = -100;
                }
              });
            }
          : null,
      onHorizontalDragEnd: isChecked
          ? (details) {
              if (_offset < -1) {
                _showCancelDialog();
              } else {
                setState(() {
                  _offset = 0;
                });
              }
            }
          : null,
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              color: _offset < -100 ? Colors.red : Colors.transparent,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: const Icon(Icons.delete, color: Colors.red),
            ),
          ),
          Transform.translate(
            offset: Offset(_offset, 0),
            child: Container(
              color: Colors.white,
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 6,
                        child: Container(
                          padding: EdgeInsets.only(left: 10.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.ten ?? '',
                                style: TextStyle(
                                  fontFamily: 'Arimo',
                                  color: AppColors.approved,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 5.h),
                              Row(
                                children: [
                                  Text(
                                    'Nội dung: ',
                                    style: TextStyle(
                                      fontFamily: 'Arimo',
                                      color: Colors.black,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      widget.noiDung ?? '',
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
                              if (isYeuCauChinhChamCong)
                                Row(
                                  children: [
                                    Text(
                                      'Ca: ',
                                      style: TextStyle(
                                        fontFamily: 'Arimo',
                                        color: Colors.black,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        widget.caLamViec ?? '',
                                        style: TextStyle(
                                          fontFamily: 'Arimo',
                                          color: Colors.black,
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              if (isYeuCauChinhChamCong) SizedBox(height: 5.h),
                              if (isYeuCauChinhChamCong)
                                Row(
                                  children: [
                                    Text(
                                      'Hình thức: ',
                                      style: TextStyle(
                                        fontFamily: 'Arimo',
                                        color: Colors.black,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        getHinhThuc(widget.loai),
                                        style: TextStyle(
                                          fontFamily: 'Arimo',
                                          color: Colors.black,
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              if (!isYeuCauChinhChamCong)
                                Row(
                                  children: [
                                    Text(
                                      'Lý do: ',
                                      style: TextStyle(
                                        fontFamily: 'Arimo',
                                        color: Colors.black,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        widget.lyDo ?? '',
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
                                      formatDate(widget.thoiGian),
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
                            ],
                          ),
                        ),
                      ),
                      const Spacer(),
                      Expanded(
                        flex: 4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              padding: const EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                color: tinhTrangColor.withOpacity(0.1),
                                border: Border.all(
                                  color: tinhTrangColor,
                                ),
                                borderRadius: BorderRadius.circular(5.0),
                              ),
                              child: Center(
                                child: Text(
                                  tinhTrangText,
                                  style: TextStyle(
                                    color: tinhTrangColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Container(
                              padding: EdgeInsets.only(left: 10.w),
                              child: Text(
                                formatDate2(widget.ngay),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                      color: Colors.black,
                                      fontSize: 12,
                                      height: 1.4,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(
                    color: Colors.grey,
                    thickness: 0.5,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
