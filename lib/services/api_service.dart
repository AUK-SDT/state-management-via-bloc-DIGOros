import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/deal.dart';

class ApiService {
  static const String baseUrl = 'https://www.cheapshark.com/api/1.0';

  /// Fetches top deals for Steam (storeID=1)
  Future<List<Deal>> fetchTopSteamDeals({String? sortBy}) async {
    try {
      String url = '$baseUrl/deals?storeID=1';
      if (sortBy != null) {
        url += '&sortBy=$sortBy';
      }

      final response = await http.get(
        Uri.parse(url),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Deal.fromJson(json)).toList();
      } else {
        // Handle API errors by returning an empty list
        return [];
      }
    } catch (e) {
      // Handle exceptions by returning an empty list
      return [];
    }
  }

  /// Searches deals by title for Steam (storeID=1)
  Future<List<Deal>> searchDeals(String query) async {
    if (query.isEmpty) {
      return [];
    }

    try {
      final url = Uri.parse('$baseUrl/deals').replace(queryParameters: {
        'storeID': '1',
        'title': query,
      });

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Deal.fromJson(json)).toList();
      } else {
        // Handle API errors by returning an empty list
        return [];
      }
    } catch (e) {
      // Handle exceptions by returning an empty list
      return [];
    }
  }
}
