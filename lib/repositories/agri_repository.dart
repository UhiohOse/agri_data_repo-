import '../models/agri_record.dart';

class AgriRepository {
  final List<AgriRecord> _records = [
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
  ];

  List<AgriRecord> getAll() => List.unmodifiable(_records);

  void add(AgriRecord record) {
    _records.insert(0, record);
  }

  void deleteById(String id) {
    _records.removeWhere((item) => item.id == id);
  }
}
