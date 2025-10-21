import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:hrm/bottom_menu.dart';
import 'package:hrm/common/router.dart';
import 'package:hrm/pages/DaoTao/daotao_page.dart';
import 'package:hrm/pages/DeNghi/denghi_page.dart';
import 'package:hrm/pages/DoiCa/doica_page.dart';
import 'package:hrm/pages/HoSo/DanhMucHoSo/QuanHe/quanhe_page.dart';
import 'package:hrm/pages/HoSo/DanhMucHoSo/infomation_page.dart';
import 'package:hrm/pages/Home/home_controller.dart';
import 'package:hrm/pages/NghiPhep/nghiphep_page.dart';
import 'package:hrm/pages/ThongBao/thongbao_page.dart';
import 'package:hrm/pages/XetDuyet/xetduyet_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService extends GetxService {
  static const String baseUrl = 'https://apihrm.pmcweb.vn/api/Auth';

  var isLoggedIn = false.obs;
  String? pendingNotificationType;
  int statusCode = 0;

  Future<bool> login(String ma, String password) async {
    String upperCaseMa = ma.toUpperCase();
    final response = await http.post(
      Uri.parse('$baseUrl/Login'),
      headers: <String, String>{
        'Content-Type': 'application/json',
      },
      body: jsonEncode(<String, String>{
        'ma': ma,
        'matKhau': password,
      }),
    );
    statusCode = response.statusCode;
    print('Mã trạng thái: $statusCode');

    if (response.statusCode == 200) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', response.body);
      await prefs.setString('ma', ma);
      await prefs.setString('matKhau', password);
      isLoggedIn.value = true;

      Get.find<HomeController>().fetchUserInfo();
      return true;
    } else {
      print('Đăng nhập không thành công: ${response.body}');
      return false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('ma');
    await prefs.remove('matKhau');
    isLoggedIn.value = false;
  }

  Future<String?> get ma async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('ma');
  }

  Future<String?> get token async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future<AuthService> init() async {
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = prefs.containsKey('ma');
    return this;
  }

  void processPendingNotification() {
    if (pendingNotificationType != null) {
      handleNotificationRoute(pendingNotificationType!);
      pendingNotificationType = null;
    }
  }

  Widget handleNotificationRoute(String notificationType) {
    switch (notificationType) {
      case 'Chung':
        return MainPage();
      case 'DaoTao':
        return const DaoTaoPage();
      case 'NghiPhep':
        return const NghiPhepPage();
      case 'DeNghi':
        return const DeNghiPage();
      case 'NhanSu':
        return const MyInformation();
      case 'QuanHe':
        return QuanHePage();
      case 'XetDuyet':
        return const XetDuyetPage();
      case 'DoiCa':
        return const DoiCaPage();
      default:
        return ThongBaoPage();
    }
  }
}
