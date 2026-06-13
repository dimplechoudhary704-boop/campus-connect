import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'saved_data.dart';
import 'workshop_detail.dart';

class WorkshopScreen extends StatefulWidget {
  const WorkshopScreen({super.key});

  @override
  State<WorkshopScreen> createState() => _WorkshopScreenState();
}

class _WorkshopScreenState extends State<WorkshopScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Workshops')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('workshops').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Error loading workshops'));
          }

          final data = snapshot.data!.docs;
          if (data.isEmpty) {
            return const Center(child: Text('No workshops found'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data[index].data() as Map<String, dynamic>;
              final isSaved = savedWorkshops.contains(item);
              return Card(
                elevation: 2,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WorkshopDetail(data: item),
                      ),
                    );
                  },
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFF9333EA),
                    child: Icon(Icons.school_outlined, color: Colors.white),
                  ),
                  title: Text(
                    item['title'] ?? '',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text(
                    '${item['company'] ?? item['instructor'] ?? ''} / ${item['date'] ?? ''}',
                  ),
                  trailing: Wrap(
                    spacing: 8,
                    children: [
                      IconButton(
                        icon: Icon(
                          isSaved ? Icons.bookmark : Icons.bookmark_border,
                          color: isSaved ? const Color(0xFF9333EA) : null,
                        ),
                        onPressed: () {
                          setState(() {
                            if (isSaved) {
                              savedWorkshops.remove(item);
                            } else {
                              savedWorkshops.add(item);
                            }
                          });
                        },
                      ),
                      FilledButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Registered successfully'),
                            ),
                          );
                        },
                        child: const Text('Register'),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
