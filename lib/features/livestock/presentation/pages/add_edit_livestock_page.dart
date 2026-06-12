import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/di/service_locator.dart';
import '../../domain/entities/livestock.dart';
import '../../domain/repositories/livestock_repository.dart';
import '../providers/livestock_provider.dart';
import '../../../../shared/providers/user_profile_provider.dart';

class AddEditLivestockPage extends ConsumerStatefulWidget {
  final String? livestockId;
  const AddEditLivestockPage({super.key, this.livestockId});

  @override
  ConsumerState<AddEditLivestockPage> createState() =>
      _AddEditLivestockPageState();
}

class _AddEditLivestockPageState extends ConsumerState<AddEditLivestockPage> {
  final _formKey = GlobalKey<FormState>();
  final _animalIdController = TextEditingController();
  final _breedController = TextEditingController();
  final _weightController = TextEditingController();
  final _notesController = TextEditingController();

  String _type = 'Cattle';
  String _gender = 'Female';
  String _healthStatus = 'Healthy';
  DateTime _birthDate = DateTime.now();
  List<VaccinationRecord> _vaccinations = [];
  bool _isLoading = false;
  bool _isEdit = false;
  Livestock? _existing;

  final _types = ['Cattle', 'Sheep', 'Goat', 'Pig', 'Poultry', 'Other'];
  final _healthStatuses = ['Healthy', 'Sick', 'Under Treatment', 'Quarantined'];

  @override
  void initState() {
    super.initState();
    _isEdit = widget.livestockId != null && widget.livestockId!.isNotEmpty;
  }

  void _populateIfEdit(List<Livestock> animals) {
    if (_isEdit && _existing == null) {
      final match = animals.where((a) => a.id == widget.livestockId);
      if (match.isNotEmpty) {
        _existing = match.first;
        _animalIdController.text = _existing!.animalId;
        _breedController.text = _existing!.breed;
        _weightController.text = _existing!.weight.toString();
        _notesController.text = _existing!.notes;
        _type = _existing!.type;
        _gender = _existing!.gender;
        _healthStatus = _existing!.healthStatus;
        _birthDate = _existing!.birthDate;
        _vaccinations = List.from(_existing!.vaccinationRecords);
      }
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final uid = ref.read(userProfileProvider).value?.uid;
    if (uid == null) return;

    setState(() => _isLoading = true);
    try {
      final repo = getIt<LivestockRepository>();
      final animal = Livestock(
        id: _isEdit ? widget.livestockId! : '',
        animalId: _animalIdController.text.trim(),
        type: _type,
        breed: _breedController.text.trim(),
        gender: _gender,
        birthDate: _birthDate,
        weight: double.tryParse(_weightController.text.trim()) ?? 0.0,
        healthStatus: _healthStatus,
        vaccinationRecords: _vaccinations,
        notes: _notesController.text.trim(),
        createdAt: _isEdit ? _existing!.createdAt : DateTime.now(),
      );

      if (_isEdit) {
        await repo.updateLivestock(uid, animal);
      } else {
        await repo.addLivestock(uid, animal);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(_isEdit ? 'Animal updated!' : 'Animal added!')),
        );
        context.pop();
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _addVaccination() {
    final nameController = TextEditingController();
    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Add Vaccination Record'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Vaccine Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                title: const Text('Date Administered'),
                subtitle: Text(DateFormat.yMMMd().format(selectedDate)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: ctx,
                    initialDate: selectedDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime.now(),
                  );
                  if (picked != null)
                    setDialogState(() => selectedDate = picked);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.trim().isNotEmpty) {
                  setState(() {
                    _vaccinations.add(VaccinationRecord(
                      name: nameController.text.trim(),
                      dateAdministered: selectedDate,
                    ));
                  });
                  Navigator.pop(ctx);
                }
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Populate form if editing
    final livestockAsync = ref.watch(livestockStreamProvider);
    livestockAsync.whenData((animals) => _populateIfEdit(animals));

    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? 'Edit Animal' : 'Add Animal')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _animalIdController,
                decoration: const InputDecoration(
                    labelText: 'Animal Tag / ID',
                    prefixIcon: Icon(Icons.tag),
                    border: OutlineInputBorder()),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _type,
                decoration: const InputDecoration(
                    labelText: 'Type',
                    prefixIcon: Icon(Icons.category),
                    border: OutlineInputBorder()),
                items: _types
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (v) => setState(() => _type = v!),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _breedController,
                decoration: const InputDecoration(
                    labelText: 'Breed',
                    prefixIcon: Icon(Icons.pets),
                    border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _gender,
                decoration: const InputDecoration(
                    labelText: 'Gender',
                    prefixIcon: Icon(Icons.wc),
                    border: OutlineInputBorder()),
                items: ['Male', 'Female']
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (v) => setState(() => _gender = v!),
              ),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading:
                    const Icon(Icons.calendar_today, color: Color(0xFF10B981)),
                title: const Text('Birth Date'),
                subtitle: Text(DateFormat.yMMMd().format(_birthDate)),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _birthDate,
                    firstDate: DateTime(2010),
                    lastDate: DateTime.now(),
                  );
                  if (picked != null) setState(() => _birthDate = picked);
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _weightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                    labelText: 'Weight (kg)',
                    prefixIcon: Icon(Icons.monitor_weight),
                    border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _healthStatus,
                decoration: const InputDecoration(
                    labelText: 'Health Status',
                    prefixIcon: Icon(Icons.health_and_safety),
                    border: OutlineInputBorder()),
                items: _healthStatuses
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => setState(() => _healthStatus = v!),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _notesController,
                maxLines: 3,
                decoration: const InputDecoration(
                    labelText: 'Notes',
                    prefixIcon: Icon(Icons.notes),
                    border: OutlineInputBorder()),
              ),
              const SizedBox(height: 24),

              // Vaccination records
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Vaccination Records',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  TextButton.icon(
                    onPressed: _addVaccination,
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Add'),
                  ),
                ],
              ),
              if (_vaccinations.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Text('No vaccination records yet',
                      style: TextStyle(color: Colors.grey)),
                )
              else
                ..._vaccinations.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final vax = entry.value;
                  return ListTile(
                    dense: true,
                    leading:
                        const Icon(Icons.vaccines, color: Color(0xFF10B981)),
                    title: Text(vax.name,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle:
                        Text(DateFormat.yMMMd().format(vax.dateAdministered)),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline,
                          color: Colors.red, size: 20),
                      onPressed: () =>
                          setState(() => _vaccinations.removeAt(idx)),
                    ),
                  );
                }),

              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF10B981),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                              strokeWidth: 2.5, color: Colors.white))
                      : Text(_isEdit ? 'Update Animal' : 'Save Animal',
                          style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                              color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
