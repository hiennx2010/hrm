import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hrm/pages/DeNghi/dialog_denghi_chamcong_page.dart';
import 'package:hrm/pages/DeNghi/dialog_denghi_page.dart';

class LoaiDeNghiDialog extends StatefulWidget {
  @override
  _LoaiDeNghiDialogState createState() => _LoaiDeNghiDialogState();
}

class _LoaiDeNghiDialogState extends State<LoaiDeNghiDialog> {
  final TextEditingController _dateController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8.h),
              GestureDetector(
                onTap: () {
                  Navigator.of(Get.context!).pop();
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (BuildContext context) {
                      return DeNghiChamCongDialog(
                        dateController: _dateController,
                      );
                    },
                  );
                },
                child: Container(
                    height: 40.h,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12.0, vertical: 1.0),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey, width: 0.5),
                      borderRadius: BorderRadius.circular(10.0.r),
                      color: Colors.white,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: FaIcon(FontAwesomeIcons.calendarDays,
                              color: Colors.blue, size: 16.sp),
                        ),
                        Expanded(
                            flex: 8,
                            child: Text('Đề nghị chỉnh chấm công',
                                style: TextStyle(
                                    fontFamily: 'Arimo',
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.bold)))
                      ],
                    )),
              ),
              SizedBox(height: 12.h),
              GestureDetector(
                onTap: () {
                  Navigator.of(Get.context!).pop();

                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (BuildContext context) {
                      return DeNghiDialog(
                        dateController: _dateController,
                      );
                    },
                  );
                },
                child: Container(
                    height: 40.h,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12.0, vertical: 1.0),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey, width: 0.5),
                      borderRadius: BorderRadius.circular(10.0.r),
                      color: Colors.white,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: FaIcon(FontAwesomeIcons.calendarDays,
                              color: Colors.blue, size: 16.sp),
                        ),
                        Expanded(
                            flex: 8,
                            child: Text('Đề nghị khác',
                                style: TextStyle(
                                    fontFamily: 'Arimo',
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.bold)))
                      ],
                    )),
              ),
              SizedBox(height: 12.h),
            ],
          ),
        ),
      ),
    );
  }
}
