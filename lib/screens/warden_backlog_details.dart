import 'package:flutter/material.dart';

class WardenBacklogDetails extends StatelessWidget {
  const WardenBacklogDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Backlog Details'),
        backgroundColor: Colors.teal,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _BacklogCard(
            name: 'Arjun Kumar',
            semester: '5',
            backlogs: 2,
          ),
          _BacklogCard(
            name: 'Sneha Raj',
            semester: '3',
            backlogs: 1,
          ),
          _BacklogCard(
            name: 'Rahul Das',
            semester: '7',
            backlogs: 3,
          ),
        ],
      ),
    );
  }
}

class _BacklogCard extends StatelessWidget {
  final String name;
  final String semester;
  final int backlogs;

  const _BacklogCard({
    required this.name,
    required this.semester,
    required this.backlogs,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text('Semester: $semester'),
            Text('Number of Backlogs: $backlogs'),
          ],
        ),
      ),
    );
  }
}
