import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/model/ArticleModel.dart';
import 'package:news_app/model/ArticlesResponse/Article.dart';
import 'package:news_app/style/AppStyle.dart';
import 'package:news_app/ui/ArticlesWidget/ArticleWidget.dart';

class ArticlesScreen extends StatelessWidget {
  static const String taskScreen = "ArticlesScreen";
  final Article article;
  ArticlesScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        image: DecorationImage(image: AssetImage("assets/images/background.png"), fit: BoxFit.fill),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: Text("News App"),
        ),
        body: Padding(
          padding: EdgeInsetsGeometry.directional(top: 29.5.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Articlewidget(article: article)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
