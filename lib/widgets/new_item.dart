import 'package:flutter/material.dart';
import '../models/city.dart';

class NewItem extends StatefulWidget {
  const NewItem({super.key, this.city});

  final City? city;

  @override
  State<NewItem> createState() => _NewItemState();
}

class _NewItemState extends State<NewItem> {
  final _nameController = TextEditingController();
  final _populationController = TextEditingController();

  String _selectedCountry = 'Україна';

  @override
  void initState() {
    super.initState();
    if (widget.city != null) {
      _nameController.text = widget.city!.name;
      _populationController.text = widget.city!.population.toString();
      _selectedCountry = widget.city!.country;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _populationController.dispose();
    super.dispose();
  }

  void _saveItem() {
    if (_nameController.text.isEmpty || _populationController.text.isEmpty)
      return;

    final enteredCity = City(
      name: _nameController.text,
      country: _selectedCountry,
      population: int.tryParse(_populationController.text) ?? 0,
    );

    Navigator.of(context).pop(enteredCity);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Назва міста'),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _populationController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Населення'),
                ),
              ),
              const SizedBox(width: 16),
              DropdownButton<String>(
                value: _selectedCountry,
                items: ['Україна', 'США', 'Японія', 'Німеччина', 'Франція']
                    .map(
                      (country) => DropdownMenuItem(
                        value: country,
                        child: Text(country),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCountry = value!;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Скасувати'),
              ),
              ElevatedButton(
                onPressed: _saveItem,
                child: Text(widget.city == null ? 'Додати' : 'Зберегти'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
