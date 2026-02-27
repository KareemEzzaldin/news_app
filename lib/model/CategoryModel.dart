import 'dart:ui';

class CategoryModel {
  String id;
  String image ;
  String title;
  Color background;
  CategoryModel({required this.id, required this.image, required this.title, required this.background});
  static  List<CategoryModel> categories = [
    CategoryModel(id: "sports", title: "Sports", image: "sports.png", background: const Color(0xffC91C22)),
    CategoryModel(id: "general", title: "General", image: "Politics.png", background: const Color(0xff003E90)),
    CategoryModel(id: "health", title: "Health", image: "health.png", background: const Color(0xffED1E79)),
    CategoryModel(id: "business", title: "Business", image: "bussines.png", background: const Color(0xffCF7E48)),
    CategoryModel(id: "technology", title: "Technology", image: "environment.png", background: const Color(0xff4882CF)),
    CategoryModel(id: "science", title: "Science", image: "science.png", background: const Color(0xffF2D352)),
  ];
}