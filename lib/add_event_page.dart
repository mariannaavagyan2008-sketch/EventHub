import 'package:flutter/material.dart';
import 'data.dart';

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {
  final nameCtrl = TextEditingController();
  final aboutCtrl = TextEditingController();
  final dateCtrl = TextEditingController(text: 'AUG 31');

  void saveEvent() {
    if (nameCtrl.text.trim().isEmpty) return;

    final parts = dateCtrl.text.trim().split(' ');
    allEvents.add({
      'title': nameCtrl.text.trim(),
      'month': parts.isNotEmpty ? parts[0].toUpperCase() : 'AUG',
      'day': parts.length > 1 ? parts[1] : '31',
      'type': 'Seminar',
      'location': 'Yerevan',
      'about': aboutCtrl.text.trim().isEmpty ? 'New event' : aboutCtrl.text.trim(),
      'fav': false,
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Your Event',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: navyColor),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: navyColor),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text('Add your even title', style: TextStyle(fontSize: 16, color: navyColor)),
            const SizedBox(height: 16),
            Container(
              height: 140,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: lightCardColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('Add image', style: TextStyle(color: navyColor)),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: nameCtrl,
              decoration: InputDecoration(
                hintText: 'Event name',
                filled: true,
                fillColor: const Color(0xFFE5E8EC),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: aboutCtrl,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'About event',
                filled: true,
                fillColor: const Color(0xFFE5E8EC),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: dateCtrl,
              decoration: InputDecoration(
                hintText: 'Choose event date',
                suffixIcon: const Icon(Icons.calendar_today, color: navyColor),
                filled: true,
                fillColor: const Color(0xFFE5E8EC),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 44,
              child: ElevatedButton(
                onPressed: saveEvent,
                style: ElevatedButton.styleFrom(
                  backgroundColor: navyColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('Add event'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}