import 'package:cached_network_image/cached_network_image.dart';
import 'package:country_list_api/models/country.dart';
import 'package:flutter/material.dart';

class CountryItem extends StatelessWidget {
  const CountryItem({super.key, required this.country});

  final Country country;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: ListTile(
        contentPadding: EdgeInsets.all(12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
              imageUrl: country.flag,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
            placeholder: (context, url) => CircularProgressIndicator(),
            // errorWidget: (context, url) => Icon(Icons.flag, size: 40,),
          ),
        ),
        title: Text(country.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(country.capital),
            Text(country.short_description),
          ],
        ),

      ),
    );
  }
}
