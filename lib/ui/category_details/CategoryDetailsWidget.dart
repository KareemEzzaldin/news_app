import 'dart:math';

import 'package:flutter/material.dart';
import 'package:news_app/model/SourcesResponse/Source.dart';
import 'package:news_app/remote/APIManger.dart';
import 'package:news_app/ui/category_details/ArticlesList.dart';

class CategoryDetailsWidget extends StatefulWidget {
  String category;
  CategoryDetailsWidget({super.key, required this.category});

  @override
  State<CategoryDetailsWidget> createState() => _CategoryDetailsWidgetState();
}

class _CategoryDetailsWidgetState extends State<CategoryDetailsWidget> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: ApiManger.getSources(widget.category),
      builder: (context, snapshot) {
        if(snapshot.connectionState==ConnectionState.waiting){
          return Center(child: CircularProgressIndicator(),);
        }
        if(snapshot.hasError){
          return Column(
            children: [
              Text(snapshot.error.toString()),
              ElevatedButton(onPressed: () {
                setState(() {

                });
              },child: Text("Try Again"))
            ],
          );
        }
        var response = snapshot.data;
        if(response?.status=="error"){
          return Column(
            children: [
              Text(response?.message??""),
              ElevatedButton(
                  onPressed: () {
                    setState(() {

                    });
                  },
                  child: Text("Try Again")),
            ],
          );
        }
        List<Source> sources = response?.sources??[];
        return DefaultTabController(
          length: sources.length,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                TabBar(
                  isScrollable: true,
                  indicator: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(25.5),
                  ),
                  labelColor:  Colors.white,
                  dividerHeight: 0,
                  unselectedLabelColor: Theme.of(context).colorScheme.primary,
                  tabs: sources.map((sources) => Tab(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25.5),
                          border: Border.all(color: Theme.of(context).colorScheme.primary)
                      ),
                      child: Text(sources?.name??"", style: TextStyle(fontSize: 15),),
                    ),
                  )).toList(),
                ),
                Expanded(
                  child: TabBarView(
                    children: sources.map((sources) => ArticlesList(sources.id??"")).toList(),
                  ),
                )
              ],
            ),
          ),
        );;
      },
    );
  }
}
