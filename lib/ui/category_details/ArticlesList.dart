import 'package:flutter/material.dart';
import 'package:news_app/model/ArticleModel.dart';
import 'package:news_app/ui/category_details/ArticlesItem.dart';

class ArticlesList extends StatelessWidget {
  const ArticlesList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        itemBuilder: (context, index) => ArticlesItem(articleModel: ArticleModel.articles[index]),
        separatorBuilder: (context, index) => Divider(),
        itemCount: ArticleModel.articles.length,
    );
  }
}
