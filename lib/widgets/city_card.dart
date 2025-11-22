import 'package:flutter/material.dart';
import '../models/city.dart';

class CityCard extends StatelessWidget {
  final City city;
  final bool isLargest;

  const CityCard({super.key, required this.city, required this.isLargest});

  @override
  Widget build(BuildContext context) {
    return Card(
      // Умовне форматування: найбільше місто - зелене
      color: isLargest ? Colors.green.shade100 : Colors.white,
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isLargest ? Colors.green : Colors.grey.shade300,
          child: Icon(
            Icons.location_city,
            color: isLargest ? Colors.white : Colors.grey.shade700,
          ),
        ),
        title: Text(
          city.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Text(city.country),
        trailing: Text(
          '${city.population}',
          style: TextStyle(
            color: isLargest ? Colors.green.shade800 : Colors.black,
            fontWeight: isLargest ? FontWeight.bold : FontWeight.normal,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
