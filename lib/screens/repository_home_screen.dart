import 'package:material_ui/material_ui.dart';

import '../models/agri_record.dart';
import '../repositories/agri_repository.dart';
import 'add_record_screen.dart';
import 'record_detail_screen.dart';

class RepositoryHomeScreen extends StatefulWidget {
  final AgriRepository repository;

  const RepositoryHomeScreen({super.key, required this.repository});

  @override
  State<RepositoryHomeScreen> createState() => _RepositoryHomeScreenState();
}

class _RepositoryHomeScreenState extends State<RepositoryHomeScreen> {
  String _query = '';
  String? _selectedCrop;

  Future<void> _openAdd() async {
    final record = await Navigator.push<AgriRecord>(
      context,
      MaterialPageRoute(builder: (_) => const AddRecordScreen()),
    );
    if (record == null || !mounted) return;

    final exists = widget.repository.getAll().any(
      (r) => r.id.toLowerCase() == record.id.toLowerCase(),
    );

    if (exists) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('ID ${record.id} already exists. Not saved.')),
      );
      return;
    }

    setState(() => widget.repository.add(record));
  }

  Future<void> _openDetail(AgriRecord record) async {
    final deletedId = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => RecordDetailScreen(record: record)),
    );
    if (deletedId == null || !mounted) return;

    setState(() {
      widget.repository.deleteById(deletedId);
      final cropStillExists = widget.repository.getAll().any(
        (r) => r.cropType == _selectedCrop,
      );
      if (!cropStillExists) _selectedCrop = null;
    });
  }

  Widget _summaryCard(String label, String value) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Text(value, style: Theme.of(context).textTheme.titleLarge),
              Text(label, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final all = widget.repository.getAll();
    final crops = all.map((r) => r.cropType).toSet().toList()..sort();
    final average = all.isEmpty
        ? 0.0
        : all.fold<double>(0, (sum, r) => sum + r.yieldKgPerHectare) /
              all.length;

    final query = _query.trim().toLowerCase();
    final visible = all.where((r) {
      final matchesCrop = _selectedCrop == null || r.cropType == _selectedCrop;
      final text = '${r.id} ${r.title} ${r.cropType} ${r.location}'
          .toLowerCase();
      return matchesCrop && text.contains(query);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Agricultural Data Repository')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAdd,
        icon: const Icon(Icons.add),
        label: const Text('Add record'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
        children: [
          Row(
            children: [
              _summaryCard('Records', '${all.length}'),
              _summaryCard('Crops', '${crops.length}'),
              _summaryCard('Avg kg/ha', average.toStringAsFixed(0)),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            decoration: const InputDecoration(
              labelText: 'Search records',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              FilterChip(
                label: const Text('All'),
                selected: _selectedCrop == null,
                onSelected: (_) => setState(() => _selectedCrop = null),
              ),
              for (final crop in crops)
                FilterChip(
                  label: Text(crop),
                  selected: _selectedCrop == crop,
                  onSelected: (_) => setState(() => _selectedCrop = crop),
                ),
            ],
          ),
          const SizedBox(height: 12),
          if (visible.isEmpty)
            const Center(child: Text('No records found'))
          else
            for (final record in visible)
              Card(
                child: ListTile(
                  title: Text(record.title),
                  subtitle: Text('${record.cropType} • ${record.location}'),
                  trailing: Text('${record.yieldKgPerHectare} kg/ha'),
                  onTap: () => _openDetail(record),
                ),
              ),
        ],
      ),
    );
  }
}
