import 'package:flutter/material.dart';

import 'saved_data.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Items')),
      body: savedInternships.isEmpty && savedWorkshops.isEmpty
          ? const Center(child: Text('No saved items'))
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [
                if (savedInternships.isNotEmpty) ...[
                  const _SectionLabel('Internships'),
                  ...savedInternships.map(
                    (item) => _SavedTile(
                      icon: Icons.work_outline,
                      title: item['title'] ?? 'Untitled',
                      subtitle:
                          '${item['company'] ?? ''} / ${item['location'] ?? ''}',
                      onRemove: () => _removeSaved(savedInternships, item),
                    ),
                  ),
                ],
                if (savedWorkshops.isNotEmpty) ...[
                  const _SectionLabel('Workshops'),
                  ...savedWorkshops.map(
                    (item) => _SavedTile(
                      icon: Icons.school_outlined,
                      title: item['title'] ?? 'Untitled',
                      subtitle:
                          '${item['org'] ?? item['instructor'] ?? ''} / ${item['date'] ?? ''}',
                      onRemove: () => _removeSaved(savedWorkshops, item),
                    ),
                  ),
                ],
              ],
            ),
    );
  }

  void _removeSaved(
    List<Map<String, dynamic>> source,
    Map<String, dynamic> item,
  ) {
    setState(() {
      source.remove(item);
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Removed')));
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 12, 4, 8),
      child: Text(
        label,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
      ),
    );
  }
}

class _SavedTile extends StatelessWidget {
  const _SavedTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onRemove,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.red),
          onPressed: onRemove,
        ),
      ),
    );
  }
}
