import 'package:flutter/material.dart';
import 'data.dart';

class SearchPage extends StatefulWidget {
  final VoidCallback onRefresh;
  const SearchPage({super.key, required this.onRefresh});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final results = query.trim().isEmpty
        ? []
        : allEvents
        .where((e) => e['title'].toString().toLowerCase().contains(query.toLowerCase()))
        .toList();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Search',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: navyColor),
            ),
            const SizedBox(height: 14),
            TextField(
              onChanged: (val) => setState(() => query = val),
              decoration: InputDecoration(
                hintText: 'Search by name',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(0xFFE0E0E0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: results.length,
                itemBuilder: (context, i) {
                  final item = results[i];
                  return Card(
                    color: lightCardColor,
                    child: ListTile(
                      leading: Image.asset(sampleImg, width: 50, height: 50, fit: BoxFit.cover),
                      title: Text(item['title'].toString(), style: const TextStyle(color: navyColor)),
                      subtitle: Text("${item['month']} ${item['day']}"),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}