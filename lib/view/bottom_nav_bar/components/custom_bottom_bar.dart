import 'package:evencir_task/utils/app_colors.dart';
import 'package:evencir_task/utils/app_text_styles.dart';
import 'package:evencir_task/utils/ui_gaps.dart';
import 'package:evencir_task/view/bottom_nav_bar/controller/bottom_bar_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';

class CustomNavigationBarItem extends StatelessWidget {
  String? label;
  int? index;
  String? icon;

  CustomNavigationBarItem({this.label, this.index, this.icon});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BottomBarController>();

    return InkWell(
      onTap: () {
        if (controller.tabIndex.value != index) {
          controller.changeTabIndex(index!);
        }
      },
      child: Obx(
        () => Container(
          decoration: BoxDecoration(
            color:
                controller.tabIndex.value == index
                    ? AppColors.bottomBarColor.withValues(alpha: 0.05)
                    : AppColors.primaryColor,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              10.ph,
              SvgPicture.asset(icon!, height: 25, color: AppColors.whiteColor),

              Text(
                label.toString(),
                style: AppTextStyles.getPoppins(
                  10.sp,
                  4.weight,
                  AppColors.whiteColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
