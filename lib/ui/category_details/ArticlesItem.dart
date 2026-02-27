import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/model/ArticleModel.dart';
import 'package:timeago/timeago.dart' as timeago;

class ArticlesItem extends StatelessWidget {
  final ArticleModel articleModel;
  ArticlesItem({super.key, required this.articleModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.network(
          articleModel.image,
          width: double.infinity,
          height: 232.h,
          fit: BoxFit.cover,
        ),
        Text(articleModel.source),
        Text(articleModel.title),
        Align(
          alignment: Alignment.centerRight,
          child: Text(timeago.format(articleModel.date)),
        ),
      ],
    );
  }
}
