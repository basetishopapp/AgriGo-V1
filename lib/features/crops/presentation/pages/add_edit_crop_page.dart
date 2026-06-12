import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../shared/providers/user_profile_provider.dart';
import '../../domain/entities/crop.dart';
import '../../domain/repositories/crop_repository.dart';
import '../providers/crop_provider.dart';

class AddEditCropPage extends ConsumerStatefulWidget {
  final String? cropId;

  const AddEditCropPage({
    super.key,
    this.cropId,
  });

  @override
  ConsumerState<AddEditCropPage> createState() => _AddEditCropPageState();
}

class _AddEditCropPageState extends ConsumerState<AddEditCropPage> {
  final _formKey = GlobalKey<FormState>();

  final _cropTypeController = TextEditingController();
  final _fieldLocationController = TextEditingController();
  final _quantityController = TextEditingController();
  final _notesController = TextEditingController();

  DateTime _plantingDate = DateTime.now();
  DateTime? _harvestDate;

  String _status = 'Growing';

  bool _isLoading = false;
  bool _isEdit = false;

  Crop? _existing;

  final _statuses = [
    'Planted',
    'Growing',
    'Harvested',
  ];

  @override
  void initState() {
    super.initState();

    _isEdit = widget.cropId != null && widget.cropId!.isNotEmpty;
  }

  void _populateIfEdit(List<Crop> crops) {
    if (_isEdit && _existing == null) {
      final match = crops.where(
        (crop) => crop.id == widget.cropId,
      );

      if (match.isNotEmpty) {
        _existing = match.first;

        _cropTypeController.text = _existing!.cropType;

        _fieldLocationController.text = _existing!.fieldLocation;

        _quantityController.text = _existing!.quantity.toString();

        _notesController.text = _existing!.notes;

        _plantingDate = _existing!.plantingDate;

        _harvestDate = _existing!.harvestDate;

        _status = _existing!.status;
      }
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final uid = ref.read(userProfileProvider).value?.uid;

    if (uid == null) return;

    setState(() => _isLoading = true);

    try {
      final repo = getIt<CropRepository>();

      final crop = Crop(
        id: _isEdit ? widget.cropId! : '',
        cropType: _cropTypeController.text.trim(),
        plantingDate: _plantingDate,
        harvestDate: _harvestDate,
        fieldLocation: _fieldLocationController.text.trim(),
        quantity: double.tryParse(
              _quantityController.text.trim(),
            ) ??
            0,
        status: _status,
        notes: _notesController.text.trim(),
        createdAt: _isEdit ? _existing!.createdAt : DateTime.now(),
      );

      if (_isEdit) {
        await repo.updateCrop(
          uid,
          crop,
        );
      } else {
        await repo.addCrop(
          uid,
          crop,
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _isEdit ? 'Crop updated successfully' : 'Crop added successfully',
            ),
          ),
        );

        context.pop();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Error: $e',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(
          () => _isLoading = false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cropsAsync = ref.watch(cropsStreamProvider);

    cropsAsync.whenData(
      (crops) => _populateIfEdit(crops),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEdit ? 'Edit Crop' : 'Add Crop',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _cropTypeController,
                decoration: const InputDecoration(
                  labelText: 'Crop Type',
                  prefixIcon: Icon(Icons.grass),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }

                  return null;
                },
              ),
              const SizedBox(
                height: 16,
              ),
              TextFormField(
                controller: _fieldLocationController,
                decoration: const InputDecoration(
                  labelText: 'Field Location',
                  prefixIcon: Icon(Icons.place),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }

                  return null;
                },
              ),
              const SizedBox(
                height: 16,
              ),
              TextFormField(
                controller: _quantityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Quantity (ha)',
                  prefixIcon: Icon(
                    Icons.scale,
                  ),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(
                height: 16,
              ),
              DropdownButtonFormField<String>(
                initialValue: _status,
                decoration: const InputDecoration(
                  labelText: 'Status',
                  prefixIcon: Icon(Icons.flag),
                  border: OutlineInputBorder(),
                ),
                items: _statuses
                    .map(
                      (status) => DropdownMenuItem(
                        value: status,
                        child: Text(
                          status,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(
                    () => _status = value!,
                  );
                },
              ),
              const SizedBox(
                height: 16,
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.calendar_today,
                  color: Color(
                    0xFF10B981,
                  ),
                ),
                title: const Text(
                  'Planting Date',
                ),
                subtitle: Text(
                  DateFormat.yMMMd().format(
                    _plantingDate,
                  ),
                ),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _plantingDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2100),
                  );

                  if (picked != null) {
                    setState(
                      () => _plantingDate = picked,
                    );
                  }
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.event,
                  color: Color(
                    0xFF10B981,
                  ),
                ),
                title: const Text(
                  'Harvest Date',
                ),
                subtitle: Text(
                  _harvestDate == null
                      ? 'Not set'
                      : DateFormat.yMMMd().format(
                          _harvestDate!,
                        ),
                ),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _harvestDate ?? DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2100),
                  );

                  if (picked != null) {
                    setState(
                      () => _harvestDate = picked,
                    );
                  }
                },
              ),
              const SizedBox(
                height: 16,
              ),
              TextFormField(
                controller: _notesController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Notes',
                  prefixIcon: Icon(Icons.notes),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(
                height: 32,
              ),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(
                      0xFF10B981,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        16,
                      ),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          _isEdit ? 'Update Crop' : 'Save Crop',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
