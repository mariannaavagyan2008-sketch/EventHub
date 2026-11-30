import 'package:flutter/material.dart';
import 'data.dart';
import 'event_detail_page.dart';
import 'add_event_page.dart';

class EventsPage extends StatefulWidget {
  final VoidCallback onRefresh;
  const EventsPage({super.key, required this.onRefresh});

  @override
  State<EventsPage> createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {
  String filter = 'All';
  final filters = ['All', 'Seminar', 'Exhibition'];

  @override
  Widget build(BuildContext context) {
    final list = filter == 'All'
        ? allEvents
        : allEvents.where((e) => e['type'] == filter).toList();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Events',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: navyColor),
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const AddEventPage()),
                        );
                        setState(() {});
                        widget.onRefresh();
                      },
                      icon: const CircleAvatar(
                        radius: 14,
                        backgroundColor: navyColor,
                        child: Icon(Icons.add, color: Colors.white, size: 18),
                      ),
                    ),
                    const Icon(Icons.menu, color: navyColor, size: 30),
                  ],
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: filters.map((f) {
                final active = filter == f;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ElevatedButton(
                    onPressed: () => setState(() => filter = f),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: active ? Colors.white : navyColor,
                      foregroundColor: active ? navyColor : Colors.white,
                      elevation: 0,
                      side: const BorderSide(color: navyColor, width: 1.5),
                      shape: const StadiumBorder(),
                    ),
                    child: Text(f, style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: list.length,
              itemBuilder: (context, i) {
                final item = list[i];
                return GestureDetector(
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => EventDetailPage(event: item)),
                    );
                    setState(() {});
                    widget.onRefresh();
                  },
                  child: Container(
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
                            style: const TextStyle(
                              color: navyColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                        Column(
                          children: [
                            InkWell(
                              onTap: () {
                                setState(() => item['fav'] = !(item['fav'] == true));
                                widget.onRefresh();
                              },
                              child: Icon(
                                item['fav'] == true ? Icons.favorite : Icons.favorite_border,
                                color: navyColor,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              "${item['month']}\n${item['day']}",
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: navyColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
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