import 'package:flutter/material.dart';
import 'package:news_app/model/ArticleModel.dart';
import 'package:news_app/remote/APIManger.dart';
import 'package:news_app/ui/ArticlesWidget/ArticlesScreen.dart';
import 'package:news_app/ui/category_details/ArticlesItem.dart';

import '../../model/ArticlesResponse/Article.dart';

class ArticlesList extends StatefulWidget {
  String sourceID;
  ArticlesList(this.sourceID);

  @override
  State<ArticlesList> createState() => _ArticlesListState();
}

class _ArticlesListState extends State<ArticlesList> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: ApiManger.getArticles(widget.sourceID),
        builder: (context, snapshot) {
          if(snapshot.connectionState==ConnectionState.waiting){
            return Center(child: CircularProgressIndicator(),);
          }
          if(snapshot.hasError){
            return Column(
              children: [
                Text(snapshot.error?.toString()??""),
                ElevatedButton(
                    onPressed: () {
                      setState(() {
                        
                      });
                    }
                    , child: Text("Try Again")),
              ],
            );
          }
          var response = snapshot.data;
          if(response?.status=="error"){
            return Column(
              children: [
                Text(response?.message??""),
                ElevatedButton(
                    onPressed:() {
                      setState(() {
                        
                      });
                    } , 
                    child: Text("Try Again"))
              ],
            );
          }
          List<Article> articles = response?.articles??[];
          return ListView.separated(
            // itemBuilder: (context, index) => ArticlesItem(articleModel: ArticleModel.articles[index]),
            itemBuilder: (context, index) => InkWell(
              child: ArticlesItem(article: articles[index]),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => ArticlesScreen(article: articles[index]),));
              },
            ),
            separatorBuilder: (context, index) => Divider(),
            itemCount: articles.length,
          );
        },
    );
  }
}

