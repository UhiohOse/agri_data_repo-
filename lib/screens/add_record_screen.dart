import 'package:material_ui/material_ui.dart';

import '../models/agri_record.dart';

class AddRecordScreen extends StatefulWidget {
  const AddRecordScreen({super.key});

  @override
  State<AddRecordScreen> createState() => _AddRecordScreenState();
}

class _AddRecordScreenState extends State<AddRecordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _id = TextEditingController();
  final _title = TextEditingController();
  final _cropType = TextEditingController();
  final _location = TextEditingController();
  final _yield = TextEditingController();
  final _soil = TextEditingController();
  final _source = TextEditingController();

  @override
  void dispose() {
    for (final c in [
      _id,
      _title,
      _cropType,
      _location,
      _yield,
      _soil,
      _source,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _required(String? value) =>
      (value == null || value.trim().isEmpty) ? 'This field is required' : null;

  String? _validYield(String? value) {
    final number = double.tryParse(value?.trim() ?? '');
    if (number == null || !number.isFinite || number < 0) {
      return 'Enter a valid number (0 or more)';
    }
    return null;
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pop(
      context,
      AgriRecord(
        id: _id.text.trim(),
        title: _title.text.trim(),
        cropType: _cropType.text.trim(),
        location: _location.text.trim(),
        yieldKgPerHectare: double.parse(_yield.text.trim()),
        soilCondition: _soil.text.trim(),
        source: _source.text.trim(),
        recordedAt: DateTime.now(),
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    String? Function(String?)? validator,
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: validator ?? _required,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Record')),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _field(_id, 'Record ID'),
              _field(_title, 'Title'),
              _field(_cropType, 'Crop type'),
              _field(_location, 'Location'),
              _field(
                _yield,
                'Yield (kg/ha)',
                validator: _validYield,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
              _field(_soil, 'Soil condition'),
              _field(_source, 'Source'),
              FilledButton(onPressed: _save, child: const Text('Save record')),
            ],
          ),
        ),
      ),
    );
  }
}
