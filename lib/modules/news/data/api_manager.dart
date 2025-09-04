import 'dart:convert';

import 'package:http/http.dart' as http;

import 'models/news_response.dart';

class ApiManager {
  static final String _baseUrl = "https://newsapi.org/v2/";
  static final String _apiKey = "adeec9cc49654e94b646694d29d11ab2";

  static Future<List<Source>> getSources(String category) async {
    // Uri url = Uri.https("newsapi.org","v2/top-headlines/sources",{
    //   "apiKey":"adeec9cc49654e94b646694d29d11ab2",
    //   "category":"general"
    // });

    try{
      List<Source> sources = [];
      Uri url = Uri.parse("${_baseUrl}top-headlines/sources?apiKey=$_apiKey&category=$category");
      var response = await http.get(url);
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        var sourcesData = data["sources"];
        for (var e in sourcesData) {
          sources.add(Source.fromJson(e));
        }
        return sources;
      } else {
        return [];
      }
    }catch(e,s){
      print(s);
      throw e;
    }

  }

  static Future<List<Articles>> getNews(String sourceId) async {
    // Uri url = Uri.https("newsapi.org","v2/top-headlines/sources",{
    //   "apiKey":"adeec9cc49654e94b646694d29d11ab2",
    //   "category":"general"
    // });

    try{
      Uri url = Uri.parse("${_baseUrl}everything?apiKey=$_apiKey&sources=$sourceId");
      var response = await http.get(url);
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        NewsResponse newsResponse = NewsResponse.fromJson(data);
        return newsResponse.articles??[];
      } else {
        return [];
      }
    }catch(e,s){
      print(s);
      throw e;
    }

  }



}






// class Source {
//   String? id;
//   String? name;
//
//   Source({this.id, this.name});
//
//   Source.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     name = json['name'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['name'] = this.name;
//     return data;
//   }
// }
