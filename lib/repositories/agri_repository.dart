import 'package:hive_ce_flutter/hive_ce_flutter.dart';

import '../models/agri_record.dart';

class AgriRepository {
  AgriRepository._(this._box);

  final Box<Map> _box;

  static Future<AgriRepository> open() async {
    await Hive.initFlutter();
    final repository = AgriRepository._(await Hive.openBox<Map>('records'));

    // Add the sample records on the first run only
    final settings = await Hive.openBox('settings');
    if (settings.get('seeded') != true) {
      repository.add(
        AgriRecord(
          id: 'AGR-001',
          title: 'Cassava Plot Baseline',
          cropType: 'Cassava',
          location: 'Edo South',
          yieldKgPerHectare: 14200,
          soilCondition: 'Loamy, moderate moisture',
          source: 'Field Survey',
          recordedAt: DateTime(2026, 11, 14),
        ),
      );
      repository.add(
        AgriRecord(
          id: 'AGR-002',
          title: 'Maize Intercrop Trial',
          cropType: 'Maize',
          location: 'Ogun West',
          yieldKgPerHectare: 3850,
          soilCondition: 'Sandy loam, NPK applied',
          source: 'Extension Officer',
          recordedAt: DateTime(2026, 12, 3),
        ),
      );
      await settings.put('seeded', true);
    }
    return repository;
  }

  List<AgriRecord> getAll() {
    final records = _box.values
        .map(
          (m) => AgriRecord(
            id: m['id'] as String,
            title: m['title'] as String,
            cropType: m['cropType'] as String,
            location: m['location'] as String,
            yieldKgPerHectare: (m['yield'] as num).toDouble(),
            soilCondition: m['soil'] as String,
            source: m['source'] as String,
            recordedAt: DateTime.parse(m['recordedAt'] as String),
          ),
        )
        .toList();
    records.sort((a, b) => b.recordedAt.compareTo(a.recordedAt));
    return records;
  }

  void add(AgriRecord record) {
    _box.add({
      'id': record.id,
      'title': record.title,
      'cropType': record.cropType,
      'location': record.location,
      'yield': record.yieldKgPerHectare,
      'soil': record.soilCondition,
      'source': record.source,
      'recordedAt': record.recordedAt.toIso8601String(),
    });
  }

  void deleteById(String id) {
    final keys = _box.keys.where((k) => _box.get(k)?['id'] == id).toList();
    _box.deleteAll(keys);
  }
}
