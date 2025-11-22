import 'package:flutter/material.dart';
import 'dart:math'; // Для пошуку max
import '../data/city_data.dart';
import '../models/city.dart';
import '../widgets/city_card.dart';
import '../widgets/new_item.dart';

class CityListScreen extends StatefulWidget {
  const CityListScreen({super.key});

  @override
  State<CityListScreen> createState() => _CityListScreenState();
}

class _CityListScreenState extends State<CityListScreen> {
  // Метод додавання / редагування
  void _openCityOverlay({City? cityToEdit, int? index}) async {
    final result = await showModalBottomSheet<City>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => NewItem(city: cityToEdit),
    );

    if (result != null) {
      setState(() {
        if (cityToEdit == null) {
          // Додаємо нове
          cityList.add(result);
        } else {
          // Редагуємо існуюче
          if (index != null) {
            cityList[index] = result;
          }
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. Сортування списку (від найбільшого до найменшого)
    cityList.sort((a, b) => b.population.compareTo(a.population));

    // 2. Пошук максимуму для кольору
    final int maxPopulation = cityList.isEmpty
        ? 0
        : cityList.map((e) => e.population).reduce(max);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Список міст'),
        actions: [
          IconButton(
            onPressed: () => _openCityOverlay(),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: cityList.isEmpty
          ? const Center(child: Text('Список порожній. Додайте місто!'))
          : ListView.builder(
              itemCount: cityList.length,
              itemBuilder: (context, index) {
                final city = cityList[index];
                final isLargest = city.population == maxPopulation;

                return Dismissible(
                  key: ValueKey(city), // Використовуємо об'єкт або унікальне ID
                  background: Container(
                    color: Colors.red.shade100,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(
                      Icons.delete,
                      color: Colors.red,
                      size: 30,
                    ),
                  ),
                  direction: DismissDirection.endToStart,
                  onDismissed: (direction) {
                    final removedCity = city;

                    // Видаляємо
                    setState(() {
                      cityList.removeAt(index);
                    });

                    // Показуємо SnackBar з Undo
                    ScaffoldMessenger.of(context).clearSnackBars();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${removedCity.name} видалено'),
                        duration: const Duration(seconds: 3),
                        action: SnackBarAction(
                          label: 'UNDO',
                          onPressed: () {
                            setState(() {
                              cityList.insert(index, removedCity);
                            });
                          },
                        ),
                      ),
                    );
                  },
                  child: InkWell(
                    // Редагування при натисканні
                    onTap: () =>
                        _openCityOverlay(cityToEdit: city, index: index),
                    child: CityCard(city: city, isLargest: isLargest),
                  ),
                );
              },
            ),
    );
  }
}
