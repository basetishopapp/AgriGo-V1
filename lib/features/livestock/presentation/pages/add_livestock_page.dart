import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/livestock.dart';
import '../controllers/livestock_controller.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

class AddLivestockPage extends ConsumerStatefulWidget {
  const AddLivestockPage({Key? key}) : super(key: key);

  @override
  ConsumerState<AddLivestockPage> createState() => _AddLivestockPageState();
}

class _AddLivestockPageState extends ConsumerState<AddLivestockPage> {
  final _formKey = GlobalKey<FormState>();
  final _tagIdController = TextEditingController();
  final _breedController = TextEditingController();
  final _weightController = TextEditingController();
  final _notesController = TextEditingController();
  final _salePriceController = TextEditingController();

  String _species = 'Cattle';
  String _gender = 'Female';
  String _healthStatus = 'Healthy';
  DateTime _dateOfBirth = DateTime.now().subtract(const Duration(days: 365));
  DateTime _lastVaccination = DateTime.now();
  bool _isPregnant = false;
  DateTime? _expectedDelivery;
  bool _isForSale = false;

  @override
  void dispose() {
    _tagIdController.dispose();
    _breedController.dispose();
    _weightController.dispose();
    _notesController.dispose();
    _salePriceController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context, DateTime initialDate, Function(DateTime) onSelected) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 365)),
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
      appBar: AppBar(
        title: const Text('Add Livestock'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _tagIdController,
                decoration: const InputDecoration(labelText: 'Tag ID / Name', border: OutlineInputBorder()),
                validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _species,
                decoration: const InputDecoration(labelText: 'Species', border: OutlineInputBorder()),
                items: ['Cattle', 'Sheep', 'Goat', 'Pig', 'Poultry']
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => setState(() => _species = v!),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _breedController,
                decoration: const InputDecoration(labelText: 'Breed', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _gender,
                      decoration: const InputDecoration(labelText: 'Gender', border: OutlineInputBorder()),
                      items: ['Male', 'Female'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                      onChanged: (v) => setState(() => _gender = v!),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _weightController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Weight (kg)', border: OutlineInputBorder()),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ListTile(
                title: const Text('Date of Birth'),
                subtitle: Text(DateFormat('yyyy-MM-dd').format(_dateOfBirth)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () => _selectDate(context, _dateOfBirth, (d) => _dateOfBirth = d),
                shape: RoundedRectangleBorder(side: const BorderSide(color: Colors.grey), borderRadius: BorderRadius.circular(4)),
              ),
              const SizedBox(height: 16),
              ListTile(
                title: const Text('Last Vaccination'),
                subtitle: Text(DateFormat('yyyy-MM-dd').format(_lastVaccination)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () => _selectDate(context, _lastVaccination, (d) => _lastVaccination = d),
                shape: RoundedRectangleBorder(side: const BorderSide(color: Colors.grey), borderRadius: BorderRadius.circular(4)),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _healthStatus,
                decoration: const InputDecoration(labelText: 'Health Status', border: OutlineInputBorder()),
                items: ['Healthy', 'Sick', 'Quarantined', 'Injured']
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => setState(() => _healthStatus = v!),
              ),
              const SizedBox(height: 24),
              const Divider(),
              const Text('Reproduction & Sales', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              SwitchListTile(
                title: const Text('Is Pregnant?'),
                value: _isPregnant,
                onChanged: _gender == 'Female' ? (v) => setState(() => _isPregnant = v) : null,
              ),
              if (_isPregnant)
                ListTile(
                  title: const Text('Expected Delivery Date'),
                  subtitle: Text(_expectedDelivery == null ? 'Not set' : DateFormat('yyyy-MM-dd').format(_expectedDelivery!)),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () => _selectDate(context, DateTime.now().add(const Duration(days: 30)), (d) => _expectedDelivery = d),
                ),
              SwitchListTile(
                title: const Text('For Sale?'),
                value: _isForSale,
                onChanged: (v) => setState(() => _isForSale = v),
              ),
              if (_isForSale)
                TextFormField(
                  controller: _salePriceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Sale Price (R)', border: OutlineInputBorder()),
                ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16), backgroundColor: Colors.green),
                  onPressed: _saveLivestock,
                  child: const Text('Save Animal', style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }

  void _saveLivestock() {
    if (!_formKey.currentState!.validate()) return;

    final livestock = Livestock(
      id: const Uuid().v4(),
      tagId: _tagIdController.text,
      species: _species,
      breed: _breedController.text,
      gender: _gender,
      dateOfBirth: _dateOfBirth,
      healthStatus: _healthStatus,
      weight: double.tryParse(_weightController.text),
      lastVaccinationDate: _lastVaccination,
      isPregnant: _isPregnant,
      expectedDeliveryDate: _expectedDelivery,
      isForSale: _isForSale,
      salePrice: double.tryParse(_salePriceController.text),
      notes: _notesController.text,
    );

    ref.read(livestockControllerProvider.notifier).addLivestock(livestock).then((_) {
      context.pop();
    });
  }
}
