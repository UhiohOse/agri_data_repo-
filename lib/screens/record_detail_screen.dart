import 'package:material_ui/material_ui.dart';

import '../models/agri_record.dart';

class RecordDetailScreen extends StatelessWidget {
  final AgriRecord record;

  const RecordDetailScreen({super.key, required this.record});

  Future<void> _delete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete record?'),
        content: Text('"${record.title}" will be removed.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      Navigator.pop(context, record.id);
    }
  }

  Widget _row(String label, String value) =>
      ListTile(title: Text(label), subtitle: Text(value));

  @override
  Widget build(BuildContext context) {
    final date = record.recordedAt.toLocal().toString().split('.').first;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Record Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            tooltip: 'Delete',
            onPressed: () => _delete(context),
          ),
        ],
      ),
      body: ListView(
        children: [
          _row('Record ID', record.id),
          _row('Title', record.title),
          _row('Crop type', record.cropType),
          _row('Location', record.location),
          _row('Yield', '${record.yieldKgPerHectare} kg/ha'),
          _row('Soil condition', record.soilCondition),
          _row('Source', record.source),
          _row('Recorded at', date),
        ],
      ),
    );
  }
}
