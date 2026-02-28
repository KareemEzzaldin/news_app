import 'dart:math';

import 'package:flutter/material.dart';
import 'package:news_app/ui/category_details/ArticlesList.dart';

class CategoryDetailsWidget extends StatelessWidget {
  CategoryDetailsWidget({super.key});
  List<String> sources = [
    "BBC",
    "CBC",
    "WIZZELNEWS",
  ];
  @override
  Widget build(BuildContext context) {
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
                  child: Text(sources, style: TextStyle(fontSize: 15),),
                ),
              )).toList(),
            ),
            Expanded(
              child: TabBarView(
                children: sources.map((sources) => ArticlesList()).toList(),
              ),
            )
          ],
        ),
      ),
    );
  }
}
