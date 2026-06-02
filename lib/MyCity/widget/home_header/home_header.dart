import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile_app/components/image_placeholder.dart';
import 'package:mobile_app/config/base_config.dart';
import 'package:mobile_app/widgets/big_text.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final o = MediaQuery.of(context).orientation;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              customBorder: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  Image.asset(
                    BaseConfig.CHHATISGARH_LOGO,
                    fit: BoxFit.contain,
                    height: o == Orientation.portrait ? 35.h : 25.h,
                    width: o == Orientation.portrait ? 35.h : 25.h,
                  ),
                  SizedBox(width: 8.w),
                  InterText(
                    text: BaseConfig.HEADER,
                    fontWeight: FontWeight.w700,
                    size: o == Orientation.portrait ? 12.sp : 6.sp,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
            // const Icon(
            //   Icons.notifications_outlined,
            //   size: 30,
            // ),
            ImagePlaceHolder(
              radius: 20.r,
              iconSize: 30,
              height: 155.h,
              width: 155.w,
              padding: EdgeInsets.zero,
              iconColor: BaseConfig.greyColor1,
            ),
          ],
        ),
      ],
    );
  }
}
