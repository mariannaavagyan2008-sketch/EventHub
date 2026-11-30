import 'package:flutter/material.dart';
import 'data.dart';

class EventDetailPage extends StatefulWidget {
  final Map<String, dynamic> event;
  const EventDetailPage({super.key, required this.event});

  @override
  State<EventDetailPage> createState() => _EventDetailPageState();
}

class _EventDetailPageState extends State<EventDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Events', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: navyColor)),
                Icon(Icons.menu, color: navyColor, size: 30),
              ],
            ),
            InkWell(
              onTap: () => Navigator.pop(context),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Text('Back to home', style: TextStyle(color: navyColor)),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: lightCardColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(sampleImg, height: 180, width: double.infinity, fit: BoxFit.cover),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.event['title'].toString(),
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: navyColor),
                        ),
                      ),
                      Text(
                        "${widget.event['month']}\n${widget.event['day']}",
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: navyColor),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text('About Event', style: TextStyle(fontStyle: FontStyle.italic, color: navyColor)),
                  const SizedBox(height: 6),
                  Text(widget.event['about'].toString(), style: const TextStyle(color: navyColor)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('📍 ${widget.event['location']}', style: const TextStyle(color: navyColor)),
                      InkWell(
                        onTap: () => setState(() => widget.event['fav'] = !(widget.event['fav'] == true)),
                        child: Icon(
                          widget.event['fav'] == true ? Icons.favorite : Icons.favorite_border,
                          color: navyColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}