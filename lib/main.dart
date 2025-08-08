import 'package:evencir_task/bindings/screen_bindings.dart';
import 'package:evencir_task/utils/app_routes.dart';
import 'package:evencir_task/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 800),
      minTextAdapt: true,
      builder: (_, child) {
        return GetMaterialApp(
          title: 'EvenCIR',
          initialBinding: ScreenBindings(),
          initialRoute: AppRoutes.splashView,
          getPages: AppRoutes.routes,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primaryColor,
            ),
          ),
        );
      },
    );
  }
}
