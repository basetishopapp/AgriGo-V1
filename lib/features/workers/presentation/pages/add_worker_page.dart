import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/worker.dart';
import '../providers/worker_providers.dart';

class AddWorkerPage extends ConsumerStatefulWidget {
  final Worker? worker;

  const AddWorkerPage({super.key, this.worker});

  @override
  ConsumerState<AddWorkerPage> createState() => _AddWorkerPageState();
}

class _AddWorkerPageState extends ConsumerState<AddWorkerPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _dailyController = TextEditingController();
  final _monthlyController = TextEditingController();

  String _role = 'Laborer';
  bool _isActive = true;

  @override
  void initState() {
    super.initState();

    final worker = widget.worker;

    if (worker != null) {
      _nameController.text = worker.fullName;
      _phoneController.text = worker.phoneNumber;
      _dailyController.text = worker.dailyWage.toString();
      _monthlyController.text = worker.monthlyWage.toString();

      _role = worker.role;
      _isActive = worker.isActive;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _dailyController.dispose();
    _monthlyController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.worker != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEdit ? 'Edit Worker' : 'Add Worker',
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a name';
                }

                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _role,
              decoration: const InputDecoration(
                labelText: 'Role',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Manager',
                  child: Text('Manager'),
                ),
                DropdownMenuItem(
                  value: 'Laborer',
                  child: Text('Laborer'),
                ),
                DropdownMenuItem(
                  value: 'Vet',
                  child: Text('Vet'),
                ),
                DropdownMenuItem(
                  value: 'Driver',
                  child: Text('Driver'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _role = value;
                  });
                }
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _dailyController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Daily Wage (R)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _monthlyController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Monthly Wage (R)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Active Worker'),
              value: _isActive,
              onChanged: (value) {
                setState(() {
                  _isActive = value;
                });
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _saveWorker,
              child: Text(
                isEdit ? 'Update Worker' : 'Save Worker',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveWorker() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final worker = Worker(
      id: widget.worker?.id ?? '',
      fullName: _nameController.text.trim(),
      role: _role,
      phoneNumber: _phoneController.text.trim(),
      dailyWage: double.tryParse(_dailyController.text.trim()) ?? 0,
      monthlyWage: double.tryParse(_monthlyController.text.trim()) ?? 0,
      isActive: _isActive,
      attendance: widget.worker?.attendance ?? [],
      joinedDate: widget.worker?.joinedDate ?? DateTime.now(),
      createdAt: widget.worker?.createdAt ?? DateTime.now(),
    );

    final actions = ref.read(workerActionsProvider);

    if (widget.worker == null) {
      await actions.addWorker(worker);
    } else {
      await actions.updateWorker(worker);
    }

    if (mounted) {
      context.pop();
    }
  }
}
