import 'package:evencir_task/utils/app_colors.dart';
import 'package:evencir_task/utils/app_images.dart';
import 'package:evencir_task/utils/app_text_styles.dart';
import 'package:evencir_task/utils/ui_gaps.dart';
import 'package:evencir_task/view/splash/controller/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SplashController>();
    return SafeArea(
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppImages.splashBg),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            children: [
              40.ph,
              Text(
                'My Store',
                style: AppTextStyles.getPlayfair(50.sp, 4.weight),
              ),
              Spacer(),

              Text(
                "Valkommen",
                style: AppTextStyles.getPoppins(
                  14.sp,
                  6.weight,
                  AppColors.whiteColor,
                ),
              ),
              10.ph,
              Text(
                "Hos ass kan du baka tid has nastan alla Sveriges salonger och motagningar. Baka frisor, massage, skonhetsbehandingar, friskvard och mycket mer.",
                textAlign: TextAlign.center,
                style: AppTextStyles.getPoppins(
                  12.sp,
                  4.weight,
                  AppColors.whiteColor,
                ),
              ),

              130.ph,
            ],
          ).paddingSymmetric(horizontal: 40),
        ),
      ),
    );
  }
}
