import '../SourcesResponse/Source.dart';

/// source : {"id":"wired","name":"Wired"}
/// author : "Matthew Korfhage"
/// title : "Why the Ratio Four Series Two Is What I Use to Test New Coffees"
/// description : "A new generation of home machines has made good old drip coffee a place for connoisseurs. For more than a year, the Ratio Four is the source of my morning cup."
/// url : "https://www.wired.com/story/ratio-four-drip-coffee-java-base/"
/// urlToImage : "https://media.wired.com/photos/69ab835464d7eed1bd30d871/191:100/w_1280,c_limit/Drip%20Coffee%20Was%20My%20First%20Taste%20of%20Adulthood.%20The%20Ratio%20Four%20Brewer%20Offers%20It%20Pure.png"
/// publishedAt : "2026-03-07T22:35:00Z"
/// content : "Coffee is the original office biohack and the nations most popular productivity tool. As we lose sleep to the changeover to daylight saving time, the caffeine-addicted WIRED Reviews team is writing a… [+3366 chars]"

class Article {
  Article({
      this.source, 
      this.author, 
      this.title, 
      this.description, 
      this.url, 
      this.urlToImage, 
      this.publishedAt, 
      this.content,});

  Article.fromJson(dynamic json) {
    source = json['source'] != null ? Source.fromJson(json['source']) : null;
    author = json['author'];
    title = json['title'];
    description = json['description'];
    url = json['url'];
    urlToImage = json['urlToImage'];
    publishedAt = json['publishedAt'];
    content = json['content'];
  }
  Source? source;
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  String? publishedAt;
  String? content;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (source != null) {
      map['source'] = source?.toJson();
    }
    map['author'] = author;
    map['title'] = title;
    map['description'] = description;
    map['url'] = url;
    map['urlToImage'] = urlToImage;
    map['publishedAt'] = publishedAt;
    map['content'] = content;
    return map;
  }

}