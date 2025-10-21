// import 'dart:async';

// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:hrm/API/repository/login_repository.dart';
// import 'package:hrm/Splash.dart';
// import 'package:hrm/common/router.dart';
// import 'package:hrm/handle_notification_route.dart';
// import 'package:hrm/main_controller.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';
// import 'package:hrm/pages/Home/home_controller.dart';
// import 'package:hrm/pages/login/login_controller.dart';
// import 'dart:io' show Platform, exit;

// String? initialNotificationType;

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   if (Firebase.apps.isEmpty) {
//     final FirebaseOptions firebaseOptions = (Platform.isIOS || Platform.isMacOS)
//         ? const FirebaseOptions(
//             apiKey: 'AIzaSyCAYT6ri4dd5HPHXfgeoNEajvVpf61ddxg',
//             appId: '1:1020659991482:ios:bc27a707c9a387e8789383',
//             messagingSenderId: '1020659991482',
//             projectId: 'hrm-pmc',
//             storageBucket: 'hrm-pmc.appspot.com',
//             databaseURL: 'https://hrm-pmc.firebaseio.com/',
//           )
//         : const FirebaseOptions(
//             apiKey: 'AIzaSyDVrIA-hJ-5j7PbvbzaeOf4u8LyBsiO2oo',
//             appId: '1:1020659991482:android:24b84c9fbad0b5aa789383',
//             messagingSenderId: '1020659991482',
//             projectId: 'hrm-pmc',
//             storageBucket: 'hrm-pmc.appspot.com',
//             databaseURL: 'https://hrm-pmc.firebaseio.com/',
//           );

//     await Firebase.initializeApp(
//       name: "hrm-pmc",
//       options: firebaseOptions,
//     );
//   }

//   FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

//   SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]);

//   RemoteMessage? initialMessage =
//       await FirebaseMessaging.instance.getInitialMessage();
//   if (initialMessage != null && initialMessage.data.isNotEmpty) {
//     initialNotificationType = initialMessage.data['notificationType'];
//   }

//   AuthService authService = await Get.put(AuthService()).init();
//   Get.put(TokenController());
//   Get.put(HomeController());
//   final bool isLoggedIn = authService.isLoggedIn.value;

//   await init();

//   runApp(MyApp(isLoggedIn: isLoggedIn));
// }

// Future<void> init() async {
//   FirebaseMessaging messaging = FirebaseMessaging.instance;
//   NotificationSettings settings = await messaging.requestPermission(
//     alert: true,
//     badge: true,
//     sound: true,
//   );

//   FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//     if (message.notification != null) {
//       _showInteractiveSnackbar(
//         title: message.notification!.title,
//         body: message.notification!.body,
//         notificationType: message.data['notificationType'],
//       );
//     }
//   });

//   String? pendingNotificationType;
//   FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//     if (message.data.isNotEmpty) {
//       final notificationType = message.data['notificationType'];
//       if (notificationType != null) {
//         handleNotificationRoute(notificationType);
//       }
//     }
//   });
// }

// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();
//   print('Handling a background message: ${message.messageId}');
// }

// void _showInteractiveSnackbar(
//     {String? title, String? body, String? notificationType}) {
//   Get.snackbar(
//     title ?? 'Thông báo',
//     body ?? '',
//     snackPosition: SnackPosition.TOP,
//     duration: const Duration(seconds: 3),
//     colorText: Colors.black,
//     backgroundColor: Colors.white,
//     icon: Padding(
//       padding: EdgeInsets.symmetric(horizontal: 8.0.w),
//       child: Image.asset(
//         'assets/images/icon_app2.jpg',
//         width: 32.w,
//         height: 32.w,
//         fit: BoxFit.cover,
//       ),
//     ),
//     onTap: (_) {
//       if (notificationType != null) {
//         handleNotificationRoute(notificationType);
//       }
//     },
//   );
// }

// class MyApp extends StatefulWidget {
//   final bool isLoggedIn;
//   const MyApp({Key? key, required this.isLoggedIn}) : super(key: key);
//   @override
//   _MyAppState createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
//   DateTime? _backgroundTime;

//   @override
//   void initState() {
//     super.initState();
//     _navigateToInitialScreen();
//     WidgetsBinding.instance.addObserver(this);
//   }

//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     super.dispose();
//   }

//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     switch (state) {
//       case AppLifecycleState.paused:
//         _backgroundTime = DateTime.now();
//         break;
//       case AppLifecycleState.resumed:
//         _checkBackgroundDuration();
//         break;
//       default:
//         break;
//     }
//   }

//   void _checkBackgroundDuration() {
//     if (_backgroundTime != null) {
//       final now = DateTime.now();
//       final difference = now.difference(_backgroundTime!).inMinutes;
//       if (difference >= 30) {
//         _reloadApp();
//       }
//     }
//   }

//   void _reloadApp() {
//     Get.offAll(() => SplashScreen());
//   }

//   void _navigateToInitialScreen() {
//     if (initialNotificationType != null) {
//       handleNotificationRoute(initialNotificationType!);
//       initialNotificationType = null;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     ScreenUtil.init(
//       context,
//       designSize: const Size(360, 690),
//     );

//     Get.put(MainController());
//     Get.put(AuthService());

//     return GestureDetector(
//       child: GetMaterialApp(
//         debugShowCheckedModeBanner: false,
//         getPages: RouterPage.routers,
//         home: SplashScreen(),
//         supportedLocales: const [
//           Locale('en', 'US'),
//           Locale('vi', 'VN'),
//         ],
//         locale: const Locale('en', 'US'),
//         localizationsDelegates: const [
//           GlobalMaterialLocalizations.delegate,
//           GlobalWidgetsLocalizations.delegate,
//         ],
//       ),
//     );
//   }
// }









// // import 'dart:async';

// // import 'package:firebase_core/firebase_core.dart';
// // import 'package:firebase_messaging/firebase_messaging.dart';
// // import 'package:flutter/cupertino.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:get/get.dart';
// // import 'package:hrm/API/repository/login_repository.dart';
// // import 'package:hrm/Splash.dart';
// // import 'package:hrm/common/router.dart';
// // import 'package:hrm/main_controller.dart';
// // import 'package:flutter_localizations/flutter_localizations.dart';
// // import 'package:hrm/notification_service.dart';
// // import 'package:hrm/pages/Home/home_controller.dart';
// // import 'package:hrm/pages/login/login_controller.dart';
// // import 'dart:io' show Platform, exit;

// // String? initialNotificationType;

// // Future<void> main() async {
// //   WidgetsFlutterBinding.ensureInitialized();
// //   await Firebase.initializeApp();

// //   FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

// //   await NotificationService
// //       .initializeNotification(); // Khởi tạo Awesome Notifications

// //   RemoteMessage? initialMessage =
// //       await FirebaseMessaging.instance.getInitialMessage();
// //   if (initialMessage != null && initialMessage.data.isNotEmpty) {
// //     initialNotificationType = initialMessage.data['notificationType'];
// //   }

// //   AuthService authService = await Get.put(AuthService()).init();
// //   Get.put(TokenController());
// //   Get.put(HomeController());
// //   final bool isLoggedIn = authService.isLoggedIn.value;

// //   runApp(MyApp(isLoggedIn: isLoggedIn));
// // }

// // Future<void> init() async {
// //   FirebaseMessaging messaging = FirebaseMessaging.instance;
// //   await messaging.requestPermission(
// //     alert: true,
// //     badge: true,
// //     sound: true,
// //   );

// //   FirebaseMessaging.onMessage.listen((RemoteMessage message) {
// //     if (message.notification != null) {
// //       NotificationService.showNotification(
// //         title: message.notification!.title ?? 'Thông báo',
// //         body: message.notification!.body ?? '',
// //         payload:
// //             message.data.map((key, value) => MapEntry(key, value.toString())),
// //       );
// //     }
// //   });

// //   FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
// //     if (message.data.isNotEmpty) {
// //       final notificationType = message.data['notificationType'];
// //       if (notificationType != null) {
// //         handleNotificationRoute(notificationType);
// //       }
// //     }
// //   });
// // }

// // Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
// //   await Firebase.initializeApp();
// //   NotificationService.showNotification(
// //     title: message.notification?.title ?? 'Thông báo',
// //     body: message.notification?.body ?? '',
// //     payload: message.data.map((key, value) => MapEntry(key, value.toString())),
// //   );
// // }

// // void _showInteractiveSnackbar(
// //     {String? title, String? body, String? notificationType}) {
// //   Get.snackbar(
// //     title ?? 'Thông báo',
// //     body ?? '',
// //     snackPosition: SnackPosition.TOP,
// //     duration: const Duration(seconds: 3),
// //     colorText: Colors.black,
// //     backgroundColor: Colors.white,
// //     icon: Padding(
// //       padding: EdgeInsets.symmetric(horizontal: 8.0.w),
// //       child: Image.asset(
// //         'assets/images/icon_app2.jpg',
// //         width: 32.w,
// //         height: 32.w,
// //         fit: BoxFit.cover,
// //       ),
// //     ),
// //     onTap: (_) {
// //       if (notificationType != null) {
// //         handleNotificationRoute(notificationType);
// //       }
// //     },
// //   );
// // }

// // class MyApp extends StatefulWidget {
// //   final bool isLoggedIn;
// //   const MyApp({Key? key, required this.isLoggedIn}) : super(key: key);
// //   @override
// //   _MyAppState createState() => _MyAppState();
// // }

// // class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
// //   DateTime? _backgroundTime;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _navigateToInitialScreen();
// //     WidgetsBinding.instance.addObserver(this);
// //   }

// //   @override
// //   void dispose() {
// //     WidgetsBinding.instance.removeObserver(this);
// //     super.dispose();
// //   }

// //   @override
// //   void didChangeAppLifecycleState(AppLifecycleState state) {
// //     switch (state) {
// //       case AppLifecycleState.paused:
// //         _backgroundTime = DateTime.now();
// //         break;
// //       case AppLifecycleState.resumed:
// //         _checkBackgroundDuration();
// //         break;
// //       default:
// //         break;
// //     }
// //   }

// //   void _checkBackgroundDuration() {
// //     if (_backgroundTime != null) {
// //       final now = DateTime.now();
// //       final difference = now.difference(_backgroundTime!).inMinutes;
// //       if (difference >= 30) {
// //         _reloadApp();
// //       }
// //     }
// //   }

// //   void _reloadApp() {
// //     Get.offAll(() => SplashScreen());
// //   }

// //   void _navigateToInitialScreen() {
// //     if (initialNotificationType != null) {
// //       handleNotificationRoute(initialNotificationType!);
// //       initialNotificationType = null;
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     ScreenUtil.init(
// //       context,
// //       designSize: const Size(360, 690),
// //     );

// //     Get.put(MainController());
// //     Get.put(AuthService());

// //     return GestureDetector(
// //       child: GetMaterialApp(
// //         debugShowCheckedModeBanner: false,
// //         getPages: RouterPage.routers,
// //         home: SplashScreen(),
// //         supportedLocales: const [
// //           Locale('en', 'US'),
// //           Locale('vi', 'VN'),
// //         ],
// //         locale: const Locale('en', 'US'),
// //         localizationsDelegates: const [
// //           GlobalMaterialLocalizations.delegate,
// //           GlobalWidgetsLocalizations.delegate,
// //         ],
// //       ),
// //     );
// //   }
// // }
