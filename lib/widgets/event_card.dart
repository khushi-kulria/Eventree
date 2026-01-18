import 'package:flutter/material.dart';

class EventCard extends StatelessWidget {
  final String title;
  final String venue;
  final String time;
  final String attendees;

  const EventCard({
    super.key,
    required this.title,
    required this.venue,
    required this.time,
    required this.attendees,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 140,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Icon(Icons.image, size: 40),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.location_on, size: 16),
                const SizedBox(width: 4),
                Text(venue),
                const Spacer(),
                const Icon(Icons.schedule, size: 16),
                const SizedBox(width: 4),
                Text(time),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Text(
                  attendees,
                  style: const TextStyle(color: Colors.grey),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('RSVP'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
