import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_app/ui/home/HomeScreen.dart';

class CustomDrawer extends StatelessWidget {
  void Function(DrawerItem) onPress;
  CustomDrawer({super.key, required this.onPress});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          alignment: Alignment.center,
          padding: REdgeInsets.symmetric(vertical: 43),
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary
          ),
            child: Text("News App !", style: Theme.of(context).textTheme.headlineMedium,)
        ),
        SizedBox(height: 29.h,),
        InkWell(
          onTap: () {
            onPress(DrawerItem.CATEGORIES);
          },
          child: Padding(
            padding: REdgeInsets.only(left: 16), // screen util package ( For Responsive ) 
            child: Row(
              children: [
                SvgPicture.asset(
                  "assets/images/list_icon.svg",
                  height:21.44.h ,
                  width: 24.5.w,
                ),
                SizedBox(width: 16.w,),
                Text("Categories", style: Theme.of(context).textTheme.titleMedium,)
              ],
            ),
          ),
        ),
        SizedBox(height: 23.h,),
        InkWell(
          onTap: () {
            // Show Settings screen
            onPress(DrawerItem.SETTINGS);
          },
          child: Padding(
            padding: REdgeInsets.only(left: 16), // screen util package ( For Responsive )
            child: Row(
              children: [
                SvgPicture.asset(
                  "assets/images/setting_icon.svg",
                  height:26.88.h ,
                  width: 26.88.w,
                ),
                SizedBox(width: 16.w,),
                Text("Settings", style: Theme.of(context).textTheme.titleMedium,)
              ],
            ),
          ),
        ),
      ],
    );
  }
}
