// import 'package:awesome_notifications/awesome_notifications.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:hrm/common/router.dart';

// class NotificationService {
//   static Future<void> initializeNotification() async {
//     await AwesomeNotifications().initialize(
//       null,
//       [
//         NotificationChannel(
//           channelKey: 'high_importance_channel',
//           channelName: 'Thông báo quan trọng',
//           channelDescription: 'Kênh thông báo quan trọng',
//           defaultColor: Colors.blue,
//           importance: NotificationImportance.Max,
//           channelShowBadge: true,
//           onlyAlertOnce: true,
//           playSound: true,
//           criticalAlerts: true,
//         ),
//       ],
//       debug: true,
//     );

//     bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
//     if (!isAllowed) {
//       await AwesomeNotifications().requestPermissionToSendNotifications();
//     }

//     AwesomeNotifications().setListeners(
//       onActionReceivedMethod: _onActionReceivedMethod,
//     );
//   }

//   static Future<void> showNotification({
//     required String title,
//     required String body,
//     Map<String, String>? payload,
//   }) async {
//     await AwesomeNotifications().createNotification(
//       content: NotificationContent(
//         id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
//         channelKey: 'high_importance_channel',
//         title: title,
//         body: body,
//         payload: payload,
//       ),
//     );
//   }

//   static Future<void> _onActionReceivedMethod(
//       ReceivedAction receivedAction) async {
//     final notificationType = receivedAction.payload?['notificationType'];
//     if (notificationType != null) {
//       handleNotificationRoute(notificationType);
//     }
//   }
// }

// void handleNotificationRoute(String notificationType) {
//   switch (notificationType) {
//     case 'Chung':
//       Get.toNamed(ERouter.mainPage.name);
//       break;
//     case 'DaoTao':
//       Get.toNamed(ERouter.daotao.name);
//       break;
//     case 'NghiPhep':
//       Get.toNamed(ERouter.nghiPhep.name);
//       break;
//     case 'DeNghi':
//       Get.toNamed(ERouter.denghi.name);
//       break;
//     case 'NhanSu':
//       Get.toNamed(ERouter.information.name);
//       break;
//     case 'QuanHe':
//       Get.toNamed(ERouter.quanhe.name);
//       break;
//     case 'XetDuyet':
//       Get.toNamed(ERouter.xetduyet.name);
//       break;
//     case 'DoiCa':
//       Get.toNamed(ERouter.doica.name);
//       break;
//     default:
//       Get.toNamed(ERouter.thongbao.name);
//   }
// }
