import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/model/ArticlesResponse/ArticlesResponse.dart';
import 'package:news_app/model/SourcesResponse/SourcesResponse.dart';
import 'package:news_app/remote/Constants.dart';

class ApiManger{

  static Future<SourcesResponses?> getSources(String category) async{
    try{
      // https://newsapi.org/v2/top-headlines/sources?category=business&apiKey=4dc6856282ca477eb72b4ce0f556f644
      Uri url = Uri.https(baseURL,sourcesEndPoint,{
        "category" : category,
        "apiKey" : apiKey
      });
      var response = await http.get(url);
      // from json to string (jsonEncode)
      // from string to json (jsonDecode)
      Map<String, dynamic> json = jsonDecode(response.body);
      SourcesResponses sourcesResponses = SourcesResponses.fromJson(json);
      return sourcesResponses;
    }
    catch(error){
      print(error.toString());
    }
  }
  static Future<ArticlesResponse?>getArticles(String sourceID) async{
    //   https://newsapi.org/v2/everything?apiKey=4dc6856282ca477eb72b4ce0f556f644&sources=wired
    try{
      Uri url = Uri.https(baseURL,articlesEndPoint,{
        "apiKey" : apiKey,
        "sources" : sourceID
      });
      var response = await http.get(url);
      Map<String,dynamic> json = jsonDecode(response.body);
      var articleResponse = ArticlesResponse.fromJson(json);
      return articleResponse;
    }
    catch(error){
      print(error);
    }
  }
  static Future<ArticlesResponse?>searchArticles(String query) async{
    //   https://newsapi.org/v2/everything?apiKey=4dc6856282ca477eb72b4ce0f556f644&sources=wired
    try{
      Uri url = Uri.https(baseURL,articlesEndPoint,{
        "apiKey" : apiKey,
        "q" : query,
      });
      var response = await http.get(url);
      Map<String,dynamic> json = jsonDecode(response.body);
      var articleSearchResponse = ArticlesResponse.fromJson(json);
      return articleSearchResponse;
    }
    catch(error){
      print(error);
    }
  }
}