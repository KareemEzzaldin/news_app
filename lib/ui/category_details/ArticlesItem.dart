import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/model/ArticleModel.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../model/ArticlesResponse/Article.dart';

class ArticlesItem extends StatelessWidget {
  // final ArticleModel articleModel;
  final Article article;
  ArticlesItem({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image.network(
        //   article.urlToImage??"",
        //   width: double.infinity,
        //   height: 232.h,
        //   fit: BoxFit.cover,
        // ),
      CachedNetworkImage(
      imageUrl: article.urlToImage??"",
      width: double.infinity,
      height: 232.h,
      fit: BoxFit.cover,
      placeholder: (context, url) => Center(child: CircularProgressIndicator(),),
      errorWidget: (context, url, error) => Center(child: Icon(Icons.error, size: 40.sp,),),
    ),
        Text(article.source?.name??""),
        Text(article.description??""),
        Align(
          alignment: Alignment.centerRight,
          // child: Text(timeago.format(articleModel.date)),
          child: Text(timeago.format(DateTime.parse(article.publishedAt??""))),
        ),
      ],
    );
  }
}
