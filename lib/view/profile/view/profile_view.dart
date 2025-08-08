import 'package:evencir_task/utils/app_colors.dart';
import 'package:evencir_task/utils/app_icons.dart';
import 'package:evencir_task/utils/app_text_styles.dart';
import 'package:evencir_task/utils/ui_gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            20.ph,
            Center(
              child: Text(
                "Mitt konto",
                style: AppTextStyles.getPlayfair(24.sp, 6.weight),
              ),
            ),
            34.ph,
            Container(
              width: Get.width,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Row(
                children: [
                  Container(
                    width: 62.w,
                    height: 62.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.bottomBarColor,
                    ),
                  ),
                  15.pw,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Muhammad Hammad",
                        style: AppTextStyles.getPoppins(
                          14.sp,
                          6.weight,
                          AppColors.whiteColor,
                        ),
                      ),
                      Text(
                        "mirzahammad149@gmail.com",
                        style: AppTextStyles.getPoppins(
                          10.sp,
                          4.weight,
                          AppColors.whiteColor,
                        ),
                      ),
                      Text(
                        "07XXXXXXXX",
                        style: AppTextStyles.getPoppins(
                          10.sp,
                          4.weight,
                          AppColors.whiteColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            60.ph,
            _buildProfileOptionRow(
              iconPath: AppIcons.settingsIcon,
              title: 'Kontoinstallningar',
            ),
            25.ph,
            _buildProfileOptionRow(
              iconPath: AppIcons.orderIcon,
              title: 'Mina betalmetoder',
            ),
            25.ph,
            _buildProfileOptionRow(
              iconPath: AppIcons.supportIcon,
              title: 'Support',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOptionRow({
    required String iconPath,
    required String title,
  }) {
    return Row(
      children: [
        SvgPicture.asset(iconPath),
        20.pw,
        Text(title, style: AppTextStyles.getPoppins(14.sp, 4.weight)),
      ],
    ).paddingSymmetric(horizontal: 20);
  }
}
