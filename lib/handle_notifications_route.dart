import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hrm/common/router.dart';

void handleNotificationRoute(String notificationType) {
  switch (notificationType) {
    case 'Chung':
      Get.toNamed(ERouter.mainPage.name);
      break;
    case 'DaoTao':
      Get.toNamed(ERouter.daotao.name);
      break;
    case 'NghiPhep':
      Get.toNamed(ERouter.nghiPhep.name);
      break;
    case 'DeNghi':
      Get.toNamed(ERouter.denghi.name);
      break;
    case 'NhanSu':
      Get.toNamed(ERouter.information.name);
      break;
    case 'QuanHe':
      Get.toNamed(ERouter.quanhe.name);
      break;
    case 'XetDuyet':
      Get.toNamed(ERouter.xetduyet.name);
      break;
    case 'DoiCa':
      Get.toNamed(ERouter.doica.name);
      break;
    default:
      Get.toNamed(ERouter.thongbao.name);
  }
}
