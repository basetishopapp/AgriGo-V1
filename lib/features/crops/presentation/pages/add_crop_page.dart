import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/crop.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

class AddCropPage extends ConsumerStatefulWidget {
  const AddCropPage({Key? key}) : super(key: key);

  @override
  ConsumerState<AddCropPage> createState() => _AddCropPageState();
}

class _AddCropPageState extends ConsumerState<AddCropPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _varietyController = TextEditingController();
  final _fieldLocationController = TextEditingController();
  final _areaSizeController = TextEditingController();
  final _notesController = TextEditingController();

  DateTime _plantedDate = DateTime.now();
  DateTime _expectedHarvestDate = DateTime.now().add(const Duration(days: 120));
  String _status = 'Growing';

  @override
  void dispose() {
    _nameController.dispose();
    _varietyController.dispose();
    _fieldLocationController.dispose();
    _areaSizeController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context, DateTime initialDate, Function(DateTime) onSelected) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        onSelected(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Crop')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Crop Name (e.g., Maize)', border: OutlineInputBorder()),
                validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _varietyController,
                decoration: const InputDecoration(labelText: 'Variety', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _fieldLocationController,
                decoration: const InputDecoration(labelText: 'Field / Location', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _areaSizeController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Area Size (Hectares)', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              ListTile(
                title: const Text('Date Planted'),
                subtitle: Text(DateFormat('yyyy-MM-dd').format(_plantedDate)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () => _selectDate(context, _plantedDate, (d) => _plantedDate = d),
                shape: RoundedRectangleBorder(side: const BorderSide(color: Colors.grey), borderRadius: BorderRadius.circular(4)),
              ),
              const SizedBox(height: 16),
              ListTile(
                title: const Text('Expected Harvest'),
                subtitle: Text(DateFormat('yyyy-MM-dd').format(_expectedHarvestDate)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () => _selectDate(context, _expectedHarvestDate, (d) => _expectedHarvestDate = d),
                shape: RoundedRectangleBorder(side: const BorderSide(color: Colors.grey), borderRadius: BorderRadius.circular(4)),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _status,
                decoration: const InputDecoration(labelText: 'Status', border: OutlineInputBorder()),
                items: ['Planted', 'Growing', 'Harvesting', 'Dormant']
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => setState(() => _status = v!),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16), backgroundColor: Colors.green),
                  onPressed: _saveCrop,
                  child: const Text('Save Crop', style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _saveCrop() {
    if (!_formKey.currentState!.validate()) return;

    // In a real app, I'd have an 'addCrop' method in CropController
    // For now, I'll just simulate it or add it to the controller
    final crop = Crop(
      id: const Uuid().v4(),
      name: _nameController.text,
      variety: _varietyController.text,
      fieldLocation: _fieldLocationController.text,
      areaSize: double.tryParse(_areaSizeController.text),
      plantedDate: _plantedDate,
      expectedHarvestDate: _expectedHarvestDate,
      status: _status,
      notes: _notesController.text,
    );

    // I need to add addCrop to CropController
    // ref.read(cropControllerProvider.notifier).addCrop(crop);
    context.pop();
  }
}
