import 'package:flutter/material.dart';
import 'data.dart';

class SavedPage extends StatefulWidget {
  final VoidCallback onRefresh;
  const SavedPage({super.key, required this.onRefresh});

  @override
  State<SavedPage> createState() => _SavedPageState();
}

class _SavedPageState extends State<SavedPage> {
  @override
  Widget build(BuildContext context) {
    final saved = allEvents.where((e) => e['fav'] == true).toList();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 18, 20, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Events',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: navyColor),
                ),
                Icon(Icons.menu, color: navyColor, size: 30),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: saved.length,
              itemBuilder: (context, i) {
                final item = saved[i];
                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: lightCardColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(sampleImg, width: 100, height: 105, fit: BoxFit.cover),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          item['title'].toString(),
                          style: const TextStyle(color: navyColor, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Column(
                        children: [
                          InkWell(
                            onTap: () {
                              setState(() => item['fav'] = false);
                              widget.onRefresh();
                            },
                            child: const Icon(Icons.favorite, color: navyColor),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            "${item['month']}\n${item['day']}",
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: navyColor, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}