import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nimbus_weather_app/constants/routes.dart';
import 'package:nimbus_weather_app/controllers/api_controller.dart';
import 'package:nimbus_weather_app/controllers/auth_controller.dart';
import 'package:nimbus_weather_app/controllers/settings_controller.dart';
import 'package:nimbus_weather_app/utils/app_utils.dart';
import 'package:nimbus_weather_app/views/detailed_city.dart';
import 'package:nimbus_weather_app/views/explore_screen.dart';
import 'package:nimbus_weather_app/views/main_screen.dart';
import 'package:nimbus_weather_app/views/login.dart';
import 'package:nimbus_weather_app/views/register.dart';
import 'package:nimbus_weather_app/views/splash_screen.dart';

void main() async {
  final utils = Get.put(AppUtils(), permanent: true);
  await utils.initPrefs();
  Get.put(ApiController(), permanent: true);
  Get.put(AuthController(), permanent: true);
  Get.put(SettingsController(), permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: AppRoutes.splash,
      getPages: [
        GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
        GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
        GetPage(name: AppRoutes.register, page: () => const RegisterScreen()),
        GetPage(name: AppRoutes.main, page: () => const MainScreen()),
        GetPage(
          name: AppRoutes.detailedCity,
          page: () {
            final arguments = Get.arguments;

            if (arguments == null) {
              return const ExploreScreen();
            }

            return DetailedCity(city: arguments['city']);
          },
        ),
      ],
      debugShowCheckedModeBanner: false,
    );
  }
}
