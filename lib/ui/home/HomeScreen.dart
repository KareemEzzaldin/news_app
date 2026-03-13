import 'package:flutter/material.dart';
import 'package:news_app/model/ArticlesResponse/ArticlesResponse.dart';
import 'package:news_app/remote/APIManger.dart';
import 'package:news_app/ui/categories_widget/CategoriesWidget.dart';
import 'package:news_app/ui/category_details/ArticlesItem.dart';
import 'package:news_app/ui/category_details/CategoryDetailsWidget.dart';
import 'package:news_app/ui/home/CustomDrawer.dart';
import 'package:news_app/ui/settings_widget/SettingsWidget.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "HomeScreen";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSearching = false;
  String searchQuery = '';
  TextEditingController searchController = TextEditingController();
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
        appBar: isSearching ? buildSearchAppBar() : buildNormalAppBar(),
        body: isSearching
        ? buildSearchResults()
        : selectedWidget,
      ),
    );
  }

  Widget buildSearchResults() {
    if (searchQuery.trim().isEmpty) {
      return const Center(
        child: Text('Search for News', style: TextStyle(fontSize: 18)),
      );
    }

    return FutureBuilder<ArticlesResponse?>(
      future: ApiManger.searchArticles(searchQuery),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: Colors.green));
        } else if (snapshot.hasError) {
          return const Center(child: Text('Error'));
        }

        if (snapshot.data?.status != 'ok') {
          return Center(child: Text(snapshot.data?.message ?? 'Error'));
        }

        var articlesList = snapshot.data?.articles ?? [];

        if (articlesList.isEmpty) {
          return const Center(child: Text('No News Found'));
        }

        return ListView.builder(
          itemCount: articlesList.length,
          itemBuilder: (context, index) {
            return ArticlesItem(article: articlesList[index]);
          },
        );
      },
    );
  }

  PreferredSizeWidget buildNormalAppBar() {
    return AppBar(
      title: const Text('News App'),
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: IconButton(
            icon: const Icon(Icons.search, size: 30),
            onPressed: () {
              setState(() {
                isSearching = true;
              });
            },
          ),
        ),
      ],
    );
  }

  PreferredSizeWidget buildSearchAppBar() {
    return AppBar(
      automaticallyImplyLeading: false,
      title: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
        ),
        child: TextField(
          controller: searchController,
          onChanged: (value) {
            setState(() {
              searchQuery = value;
            });
          },
          decoration: InputDecoration(
            hintText: 'Search Article',
            hintStyle: TextStyle(color: Colors.green.withOpacity(0.5)),
            border: InputBorder.none,
            prefixIcon: IconButton(
              icon: const Icon(Icons.close, color: Colors.green),
              onPressed: () {
                setState(() {
                  isSearching = false;
                  searchQuery = '';
                  searchController.clear();
                });
              },
            ),
            suffixIcon: const Icon(Icons.search, color: Colors.green),
          ),
        ),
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
  showCatigoryDetailsWidget(String category){
    setState(() {
      selectedWidget = CategoryDetailsWidget(category: category,);
    });
  }
}

enum DrawerItem{
  CATEGORIES,
  SETTINGS
}
