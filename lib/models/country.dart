import 'dart:convert';

class Country {
  final int id;
  final String name;
  final String capital;
  final String short_description;
  final String flag;

  Country({
    required this.id,
    required this.name,
    required this.capital,
    required this.short_description,
    required this.flag
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
        id: json['id'],
        name: json['name'],
        capital: json['capital'],
        short_description: json['short_description'],
        flag: json['flag'],
    );
  }

  static List<Country> fromJsonList(String jsonString){
    final List<dynamic> data = json.decode(jsonString);
    return data.map((country) => Country.fromJson(country)).toList();
  }

}
