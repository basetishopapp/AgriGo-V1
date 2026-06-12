import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import 'package:agrigo/shared/providers/user_profile_provider.dart';

class FarmSettingsPage extends ConsumerStatefulWidget {
  const FarmSettingsPage({Key? key}) : super(key: key);

  @override
  ConsumerState<FarmSettingsPage> createState() => _FarmSettingsPageState();
}

class _AddOnOnboardingData {
  // temp class or fields
}

class _FarmSettingsPageState extends ConsumerState<FarmSettingsPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _farmNameController;
  late TextEditingController _phoneController;
  String _province = 'Gauteng';
  String _farmingType = 'Mixed';
  bool _isLoading = false;
  bool _isInitialized = false;

  final List<String> _provinces = [
    'Gauteng',
    'Western Cape',
    'KwaZulu-Natal',
    'Eastern Cape',
    'Free State',
    'Limpopo',
    'Mpumalanga',
    'North West',
    'Northern Cape'
  ];

  final List<String> _farmingTypes = ['Livestock', 'Crops', 'Mixed', 'Other'];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _farmNameController = TextEditingController();
    _phoneController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _farmNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _saveSettings(String uid) async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      await FirebaseFirestore.instance.collection('users').doc(uid).update({
        'fullName': _nameController.text.trim(),
        'farmName': _farmNameController.text.trim(),
        'phone': _phoneController.text.trim(),
        'province': _province,
        'farmingType': _farmingType,
        'onboardingComplete': true,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Farm profile updated successfully!')),
      );
      if (mounted) context.pop();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to update profile: $e')),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final userProfileAsync = ref.watch(userProfileProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Farm Profile Settings')),
      body: userProfileAsync.when(
        data: (profile) {
          if (profile == null) {
            return const Center(child: Text('Not logged in'));
          }

          if (!_isInitialized) {
            _nameController.text = profile.fullName;
            _farmNameController.text = profile.farmName ?? '';
            _phoneController.text = profile.phone ?? '';
            if (_provinces.contains(profile.province)) {
              _province = profile.province!;
            }
            if (_farmingTypes.contains(profile.farmingType)) {
              _farmingType = profile.farmingType!;
            }
            _isInitialized = true;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Update Farm Profile',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary),
                  ),
                  const Text('Keep your contact and farm details up to date.'),
                  const SizedBox(height: 24),
                  AppTextField(
                    label: 'Farmer Name',
                    controller: _nameController,
                    prefixIcon: Icons.person_outline,
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Please enter name'
                        : null,
                  ),
                  AppTextField(
                    label: 'Phone Number',
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    prefixIcon: Icons.phone_outlined,
                  ),
                  AppTextField(
                    label: 'Farm Name',
                    controller: _farmNameController,
                    prefixIcon: Icons.agriculture_outlined,
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Please enter farm name'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: _province,
                    decoration: const InputDecoration(
                      labelText: 'Province',
                      prefixIcon: Icon(Icons.map_outlined),
                      border: OutlineInputBorder(),
                    ),
                    items: _provinces
                        .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => _province = val);
                    },
                  ),
                  const SizedBox(height: 20),
                  DropdownButtonFormField<String>(
                    initialValue: _farmingType,
                    decoration: const InputDecoration(
                      labelText: 'Farming Type',
                      prefixIcon: Icon(Icons.category_outlined),
                      border: OutlineInputBorder(),
                    ),
                    items: _farmingTypes
                        .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => _farmingType = val);
                    },
                  ),
                  const SizedBox(height: 32),
                  AppButton(
                    text: 'Save Details',
                    onPressed: () => _saveSettings(profile.uid),
                    isLoading: _isLoading,
                  ),
                ],
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
