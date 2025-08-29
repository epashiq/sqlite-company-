import 'package:flutter/material.dart';

class FruitSelectorScreen extends StatefulWidget {
  const FruitSelectorScreen({super.key});

  @override
  State<FruitSelectorScreen> createState() => _FruitSelectorScreenState();
}

class _FruitSelectorScreenState extends State<FruitSelectorScreen> {
  String? selectedFruit;

  final Map<String, String> fruitImage = {
    'Apple':
        'https://tse3.mm.bing.net/th/id/OIP.XdI0fUNuABSlWKCG9WPgVgHaE-?pid=Api&P=0&h=180',
    'Grape':
        'https://tse1.mm.bing.net/th/id/OIP.PAUjlKEng0p2gl8xseFyPgHaHY?pid=Api&P=0&h=180',
    'Orange': 'https://syncwithnature.in/wp-content/uploads/2020/11/orange.png',
  };
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 224, 217, 215),
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: const Text('Seleac a fruit'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20)),
                    labelText: 'Please select a fruit'),
                items: fruitImage.keys.map((fr) {
                  return DropdownMenuItem<String>(
                    value: fr,
                    child: Text(fr),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedFruit = value;
                  });
                }),
            const SizedBox(
              height: 50,
            ),
            if (selectedFruit != null)
              Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      fruitImage[selectedFruit]!,
                      height: 300,
                      width: 300,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              )
          ],
        ),
      ),
    );
  }
}
