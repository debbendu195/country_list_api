import 'package:country_list_api/models/country.dart';
import 'package:http/http.dart' as http;

class AppService {
  static const String baseUrl = 'https://countrylist.teamrabbil.com';

  static Future<List<Country>> fatchCountry() async{
    final response = await http.get(Uri.parse('$baseUrl/api/country-list'));
    print('Status Code: ${response.statusCode}');
    if(response.statusCode == 200){
      print('response: ${(response.body)}');
      return Country.fromJsonList(response.body);
    }else{
      throw Exception('Failed');
    }
  }

  static Future<List<Country>> searchCountry(String query) async{
    final response = await http.get(Uri.parse('$baseUrl/api/country-search?name=query'));
    if(response.statusCode == 200){
      print('response: ${(response.body)}');
      return Country.fromJsonList(response.body);
    }else{
      throw Exception('Failed');
    }
  }

}