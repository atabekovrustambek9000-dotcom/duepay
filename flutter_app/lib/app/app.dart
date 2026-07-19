import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:xanzu/app/bindings/initial_bindings.dart';
import 'package:xanzu/app/routes/routes.dart';
import 'package:xanzu/app/routes/routes_handler.dart';

import '../presentation/no_internet/controller/connectivity_controller.dart';
import '../presentation/no_internet/view/no_internet_screen.dart';
import '../utils/constants/app_colors.dart';
import '../utils/constants/app_strings.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appName,
      theme: ThemeData(
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: CupertinoPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          },
        ),
        colorScheme: .fromSeed(seedColor: AppColors.background),
        useMaterial3: true,
        fontFamily: 'Outfit',
      ),
      initialBinding: InitialBindings(),
      getPages: routesHandler,
      initialRoute: BaseRoute.splash,
      builder: (context, child) {
        return Overlay(
          initialEntries: [
            OverlayEntry(
              builder: (context) => ScreenUtilInit(
                designSize: const Size(375, 812),
                minTextAdapt: true,
                splitScreenMode: true,
                child: GetX<ConnectivityController>(
                  builder: (controller) {
                    return Stack(
                      children: [
                        child!,
                        if (controller.isOffline.value)
                          const NoInternetScreen(),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
