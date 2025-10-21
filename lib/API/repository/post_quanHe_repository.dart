import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:hrm/API/repository/login_repository.dart';
import 'package:hrm/common/app_colors.dart';
import 'package:hrm/widgets/dialog_thanhcong.dart';
import 'package:hrm/widgets/dialog_thatbai.dart';

Future<void> postQuanHe({
  required BuildContext context, // Thêm tham số context
  required String quanHe,
  required String hoTen,
  required String ngaySinh,
  required String diaChi,
  required String ngheNghiep,
  required String maSoThue,
  required String soCmt,
  required String ngayCmt,
  required String noiCmt,
}) async {
  final AuthService authService = AuthService();
  final maFromPrefs = await authService.ma;
  final String apiUrl = 'https://apihrm.pmcweb.vn/api/NhanSuQH/Update';
  final uri = Uri.parse(
      '$apiUrl?Ma=$maFromPrefs&QuanHe=$quanHe&HoTen=$hoTen&NgaySinh=$ngaySinh&DiaChi=$diaChi&NgheNghiep=$ngheNghiep&Cmt=$soCmt&NgayCmt=$ngayCmt&NoiCmt=$noiCmt&MaSoThue=$maSoThue');

  print('Request URL: $uri');

  final response = await http.post(
    uri,
    headers: {
      'accept': '*/*',
    },
  );

  final jsonResponse = json.decode(response.body);
  final String message = jsonResponse['message'] ?? 'Lỗi kết nối đến server';

  if (response.statusCode == 200) {
    Navigator.of(context).pop(); // Đóng dialog nếu có

    Get.dialog(
      thongBaoDialog(
        text: message,
      ),
    );
    print('Status: ${jsonResponse['status']}');
  } else {
    if (response.statusCode == 400) {
      Get.dialog(
        thongBaoDialog2(text: message),
      );
    } else if (response.statusCode == 500) {
      Get.dialog(
        thongBaoDialog2(text: message),
      );
    }

    print('Request failed with status: ${response.statusCode}.');
    print('Error response: ${response.body}');
  }
}
