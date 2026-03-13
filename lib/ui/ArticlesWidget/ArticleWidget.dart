import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:url_launcher/url_launcher.dart';
import '../../model/ArticlesResponse/Article.dart';

class Articlewidget extends StatelessWidget {
  Article article;
  Articlewidget({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
            CachedNetworkImage(
              imageUrl:article.urlToImage??"",
              width: 412.w,
              height: 232.5.h,
              placeholder: (context, url) => Center(child: CircularProgressIndicator(),),
              errorWidget: (context, url, error) => Center(child: Icon(Icons.error, size: 40.sp,),),
            ),
          ],
        ),
        SizedBox(height: 30,),
        Padding(
          padding: EdgeInsetsGeometry.only(left: 15),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "${article.source?.name??""}*",
              style: TextStyle(fontWeight: FontWeight.w400, fontSize: 12, color: Colors.grey),
            ),
          ),
        ),
        SizedBox(height: 10,),
        Padding(
          padding: EdgeInsetsGeometry.only(left: 15, right: 8),
          child: Text(
            article.description??"",
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15),
          ),
        ),
        SizedBox(height: 30,),
        Padding(
          padding: EdgeInsetsGeometry.only(right: 8),
          child: Align(
            alignment: AlignmentGeometry.centerRight,
            child: Text(
              timeago.format(DateTime.parse(article.publishedAt??"")),
              style: TextStyle(fontSize: 15),
            ),
          ),
        ),
        SizedBox(height: 40,),
        Card(
          elevation: 4,
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8), // Adds a little space outside the card
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Makes the column only as tall as its children
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. The cleaned preview text
                Text(
                  (article.content ?? "No content available.")
                      .replaceAll(RegExp(r'\s*\[\+\d+\s*chars\]'), '...'),
                  style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 15),
                ),

                const SizedBox(height: 10),

                // 2. The button to read the rest
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () async {
                      if (article.url == null || article.url!.isEmpty) return;

                      final Uri url = Uri.parse(article.url!);
                      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
                        debugPrint('Could not launch $url');
                      }
                    },
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("View full article"),
                        SizedBox(width: 5),
                        Icon(Icons.arrow_forward_ios, size: 14),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
