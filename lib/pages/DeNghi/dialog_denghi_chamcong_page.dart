import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:hrm/API/provider/calamdate_provider.dart';
import 'package:hrm/API/repository/calamdate_repository.dart';
import 'package:hrm/API/repository/login_repository.dart';
import 'package:hrm/common/app_colors.dart';
import 'package:hrm/pages/DeNghi/denghi_controller.dart';
import 'package:hrm/widgets/dialog_thanhcong.dart';
import 'package:hrm/widgets/dialog_thatbai.dart';

class DeNghiChamCongDialog extends StatefulWidget {
  final TextEditingController dateController;

  DeNghiChamCongDialog({
    required this.dateController,
  });

  @override
  _DeNghiChamCongDialogState createState() => _DeNghiChamCongDialogState();
}

class _DeNghiChamCongDialogState extends State<DeNghiChamCongDialog> {
  final TextEditingController _noiDungController = TextEditingController();
  final TextEditingController _lyDoController = TextEditingController();
  bool _thoiGianError = false;
  bool _noiDungError = false;
  bool isSending = false;
  String? _caLamInfo;
  String? _selectedCaMa;
  int _selectedLoai = 0;

  @override
  void initState() {
    super.initState();
  }

  Future<void> _fetchCaLamDate(String ngay) async {
    try {
      String formattedDate = DateFormat('yyyy/MM/dd').format(
        DateFormat('dd/MM/yyyy').parse(ngay),
      );

      final repository = CaLamDateRepository(
        provider: CaLamDateProviderAPI(AuthService()),
      );
      final caLamDate = await repository.getCaLamDate(ngay: formattedDate);

      setState(() {
        if (caLamDate != null) {
          _selectedCaMa = caLamDate.ma;
          _caLamInfo = 'Ca: ${caLamDate.ten ?? ''}';
        } else {
          _selectedCaMa = null;
          _caLamInfo = 'Không tìm thấy ca làm.';
        }
      });
    } catch (error) {
      setState(() {
        _caLamInfo = 'Lỗi kết nối: $error';
      });
    }
  }

  @override
  void dispose() {
    _lyDoController.dispose();
    super.dispose();
  }

  Future<void> sendRequest() async {
    if (isSending) return;
    BuildContext? dialogContext;

    showDialog(
      context: Get.context!,
      barrierDismissible: false,
      builder: (BuildContext context) {
        dialogContext = context;
        return const Center(
          child: CircularProgressIndicator(color: AppColors.blueVNPT),
        );
      },
    );
    setState(() {
      isSending = true;
    });

    try {
      String ma = await AuthService().ma ?? '';

      String thoiGian = DateFormat('yyyy/MM/dd').format(
        DateFormat('dd/MM/yyyy').parse(widget.dateController.text),
      );

      String noiDung = _noiDungController.text;

      setState(() {
        _thoiGianError = thoiGian.isEmpty;
        _noiDungError = noiDung.isEmpty;
      });

      if (_noiDungError) {
        Navigator.pop(dialogContext!);

        Get.dialog(
            thongBaoDialog2(text: 'Vui lòng nhập nội dung trước khi gửi'));
        return;
      }
      if (_thoiGianError) {
        Navigator.pop(dialogContext!);

        Get.dialog(
          thongBaoDialog2(text: 'Vui lòng chọn ngày trước khi gửi'),
        );
        return;
      }

      if (_selectedCaMa == null) {
        Navigator.pop(dialogContext!);

        Get.dialog(
          thongBaoDialog2(text: 'Vui lòng chọn ca làm trước khi gửi'),
        );
        return;
      }

      final url = Uri.parse(
          'https://apihrm.pmcweb.vn/api/NhanSuDN/Create?XetDuyet=ChamCong&Ma=$ma&ThoiGian=$thoiGian&Ca=$_selectedCaMa&Loai=$_selectedLoai&NoiDung=$noiDung');

      final response = await http.post(
        url,
        headers: {
          'Accept': '*/*',
          'Content-Type': 'application/json',
        },
      );

      print('Request URL: $url');
      Navigator.pop(dialogContext!);

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        Navigator.of(context).pop();
        Get.dialog(
          thongBaoDialog(
            text: responseData['message'] ?? 'Thêm mới thành công',
          ),
        );
      } else {
        final responseData = json.decode(response.body);
        Get.dialog(
          thongBaoDialog2(
            text: responseData['message'] ?? 'Thêm mới thất bại',
          ),
        );
      }
    } catch (e) {
      Navigator.pop(dialogContext!);

      print('Có lỗi xảy ra: $e');
      Get.dialog(
        thongBaoDialog2(
          text: 'Mã lỗi: $e',
        ),
      );
    } finally {
      Get.find<DeNghiController>().fetchListContent();

      setState(() {
        isSending = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8.h),
              Text(
                'Thời gian',
                style: TextStyle(
                  fontFamily: 'Arimo',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6.h),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () async {
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2101),
                        locale: const Locale('vi', 'VN'),
                        builder: (BuildContext context, Widget? child) {
                          return Theme(
                            data: ThemeData.light(),
                            child: child!,
                          );
                        },
                      );
                      if (pickedDate != null) {
                        String formattedDate =
                            DateFormat('dd/MM/yyyy').format(pickedDate);
                        setState(() {
                          widget.dateController.text = formattedDate;
                          _thoiGianError = false;
                          _caLamInfo = null;
                        });
                        await _fetchCaLamDate(formattedDate);
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12.0, vertical: 1.0),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: _thoiGianError ? Colors.red : Colors.grey,
                          width: 0.5,
                        ),
                        borderRadius: BorderRadius.circular(10.0.r),
                        color: Colors.white,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 9,
                            child: TextField(
                              controller: widget.dateController,
                              style: TextStyle(
                                fontFamily: 'Arimo',
                                color: Colors.black,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.normal,
                              ),
                              enabled: false,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintStyle: TextStyle(
                                  color: Colors.grey[600],
                                  fontFamily: 'Arimo',
                                ),
                              ),
                            ),
                          ),
                          const Expanded(
                            flex: 1,
                            child: FaIcon(FontAwesomeIcons.calendar,
                                color: AppColors.blueVNPT),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (_thoiGianError)
                    Padding(
                      padding: const EdgeInsets.only(top: 5.0),
                      child: Text(
                        'Vui lòng nhập thời gian.',
                        style: TextStyle(color: Colors.red, fontSize: 12.sp),
                      ),
                    ),
                  if (_caLamInfo != null)
                    Padding(
                      padding: EdgeInsets.only(top: 12.h),
                      child: Text(
                        _caLamInfo!,
                        style: TextStyle(
                          fontFamily: 'Arimo',
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(height: 12.h),
              Text(
                'Hình thức',
                style: TextStyle(
                  fontFamily: 'Arimo',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6.h),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: _selectedLoai == 0,
                        activeColor: AppColors.blueVNPT,
                        onChanged: (bool? value) {
                          if (value == true) {
                            setState(() {
                              _selectedLoai = 0;
                            });
                          }
                        },
                      ),
                      Text(
                        'Toàn bộ ca',
                        style: TextStyle(fontFamily: 'Arimo', fontSize: 12.sp),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Checkbox(
                        value: _selectedLoai == 1,
                        activeColor: AppColors.blueVNPT,
                        onChanged: (bool? value) {
                          if (value == true) {
                            setState(() {
                              _selectedLoai = 1;
                            });
                          }
                        },
                      ),
                      Text(
                        'Chấm vào ca',
                        style: TextStyle(fontFamily: 'Arimo', fontSize: 12.sp),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Checkbox(
                        value: _selectedLoai == 2,
                        activeColor: AppColors.blueVNPT,
                        onChanged: (bool? value) {
                          if (value == true) {
                            setState(() {
                              _selectedLoai = 2;
                            });
                          }
                        },
                      ),
                      Text(
                        'Chấm ra ca',
                        style: TextStyle(fontFamily: 'Arimo', fontSize: 12.sp),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Text(
                'Nội dung',
                style: TextStyle(
                  fontFamily: 'Arimo',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6.h),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12.0, vertical: 1.0),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: _noiDungError ? Colors.red : Colors.grey,
                        width: 0.5,
                      ),
                      borderRadius: BorderRadius.circular(10.0.r),
                      color: Colors.white,
                    ),
                    child: TextField(
                      controller: _noiDungController,
                      style: TextStyle(
                        fontFamily: 'Arimo',
                        fontSize: 12.sp,
                        fontWeight: FontWeight.normal,
                      ),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Nhập nội dung...',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                          fontFamily: 'Arimo',
                          fontSize: 12.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 18.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 4,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.black, width: 0.7),
                        borderRadius: BorderRadius.circular(10.0.r),
                      ),
                      child: CupertinoButton(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.0.r),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text(
                          'Quay lại',
                          style: TextStyle(
                            fontFamily: 'Arimo',
                            color: Colors.black,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Expanded(
                    flex: 4,
                    child: CupertinoButton(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      color: AppColors.blueVNPT,
                      borderRadius: BorderRadius.circular(10.0),
                      onPressed: isSending
                          ? null
                          : () async {
                              if (widget.dateController.text.isEmpty) {
                                Get.dialog(
                                  thongBaoDialog2(
                                      text: 'Vui lòng chọn thời gian đề nghị'),
                                );
                                setState(() {
                                  isSending = false;
                                });
                                return;
                              } else {
                                await sendRequest();
                              }
                            },
                      child: Text(
                        'Xác nhận',
                        style: TextStyle(
                          fontFamily: 'Arimo',
                          fontSize: 14.sp,
                          fontWeight: FontWeight.normal,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
