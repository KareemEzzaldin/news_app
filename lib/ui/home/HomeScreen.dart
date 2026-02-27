import 'package:flutter/material.dart';
import 'package:news_app/ui/categories_widget/CategoriesWidget.dart';
import 'package:news_app/ui/category_details/CategoryDetailsWidget.dart';
import 'package:news_app/ui/home/CustomDrawer.dart';
import 'package:news_app/ui/settings_widget/SettingsWidget.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "HomeScreen";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Widget selectedWidget;
  @override
  void initState() {
    super.initState();
    // TODO: implement initState
    selectedWidget = CategoriesWidget(onPress: showCatigoryDetailsWidget,) ;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white ,
          image: DecorationImage(image: AssetImage("assets/images/background.png"),
          fit: BoxFit.fill,
        )
      ),
      child: Scaffold(
        drawer: Drawer(
          child: CustomDrawer(
            onPress: selectedDrawerItem,
          ),
        ),
        appBar: AppBar(
          title: Text("News App"),
        ),
        body: selectedWidget,
      ),
    );
  }

  selectedDrawerItem(DrawerItem value){
    switch(value){
      case DrawerItem.CATEGORIES:{
        setState(() {
          selectedWidget = CategoriesWidget(
            onPress: showCatigoryDetailsWidget,
          );
        });
        Navigator.pop(context);
      }
          // TODO: Handle this case.
        throw UnimplementedError();
      case DrawerItem.SETTINGS:{
        setState(() {
          selectedWidget = SettingsWidget();
        });
        Navigator.pop(context);
      }
        // TODO: Handle this case.
        throw UnimplementedError();
    }
  }
  showCatigoryDetailsWidget(){
    setState(() {
      selectedWidget = CategoryDetailsWidget();
    });
  }
}
enum DrawerItem{
  CATEGORIES,
  SETTINGS
}
