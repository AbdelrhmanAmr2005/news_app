import 'dart:convert';

import 'package:flutter_application_1/api/api_constance.dart';
import 'package:flutter_application_1/api/end_points.dart';
import 'package:flutter_application_1/model/news_response.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/model/SourceResponse.dart';

class ApiManager {
  static Future<SourceResponse> getSources() async {
    Uri url = Uri.https(ApiConstance.baseUrl, EndPoints.sourceApi, {
      "apiKey": ApiConstance.apiKey,
    });
    try {
      var response = await http.get(url);
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return SourceResponse.fromJson(json);
    } catch (e) {
      throw e;
    }
  }

  static Future<NewsResponse?> getNewsBySourceId(String sourceId) async {
    Uri url = Uri.https(ApiConstance.baseUrl, EndPoints.newsApi, {
      'apiKey': ApiConstance.apiKey,
      'sources': sourceId,
    });
    try {
      var response = await http.get(url);
      var resposeBody = response.body;
      var json = jsonDecode(resposeBody);
      return NewsResponse.fromJson(json);
    } catch (e) {
      throw e;
    }
  }

  /*
https://newsapi.org/v2/everything?q=bitcoin&apiKey=2c76b3ef50b940589045cb35d3ff9a2d
*/
}
