import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'core/bindings/controller_binder.dart';
import 'core/localization/app_localizations.dart';
import 'core/utils/theme/theme.dart';
import 'routes/app_routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: AppRoute.getSplashScreen(),
          getPages: AppRoute.routes,
          initialBinding: ControllerBinder(),
          translations: AppLocalizations(),
          locale: const Locale("en", "US"),
          fallbackLocale: const Locale("en", "US"),
          themeMode: ThemeMode.light,
          theme: AppTheme.lightTheme,
          builder: (context, widget) {
            final easyLoading = EasyLoading.init()(context, widget);
            final mq = MediaQuery.of(context);
            return MediaQuery(
              data: mq.copyWith(
                textScaler: const TextScaler.linear(1.0),
                platformBrightness: Brightness.light,
              ),
              child: easyLoading,
            );
          },
        );
      },
    );
  }
}
