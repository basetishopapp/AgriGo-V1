import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:uuid/uuid.dart';
import '../../domain/repositories/finance_repository.dart';
import '../../domain/entities/transaction.dart';

class AddTransactionPage extends StatefulWidget {
  const AddTransactionPage({super.key});

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  final _title = TextEditingController();
  final _amount = TextEditingController();
  final _note = TextEditingController();

  String _category = 'General';
  TransactionType _type = TransactionType.income;

  @override
  Widget build(BuildContext context) {
    final user = GetIt.I<FirebaseAuth>().currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Add Transaction')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
                controller: _title,
                decoration: const InputDecoration(labelText: 'Title')),
            TextField(
                controller: _amount,
                decoration: const InputDecoration(labelText: 'Amount')),
            TextField(
                controller: _note,
                decoration: const InputDecoration(labelText: 'Note')),
            DropdownButton<TransactionType>(
              value: _type,
              items: const [
                DropdownMenuItem(
                    value: TransactionType.income, child: Text('Income')),
                DropdownMenuItem(
                    value: TransactionType.expense, child: Text('Expense')),
              ],
              onChanged: (v) => setState(() => _type = v!),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (user == null) return;

                final tx = FinanceTransaction(
                  id: const Uuid().v4(),
                  title: _title.text,
                  amount: double.tryParse(_amount.text) ?? 0,
                  type: _type,
                  category: _category,
                  note: _note.text,
                  createdAt: DateTime.now(),
                );

                final actions = GetIt.I<FinanceRepository>();

                actions.addTransaction(user.uid, tx);

                Navigator.pop(context);
              },
              child: const Text('Save'),
            )
          ],
        ),
      ),
    );
  }
}
