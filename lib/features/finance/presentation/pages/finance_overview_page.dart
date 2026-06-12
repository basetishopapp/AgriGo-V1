import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/finance_providers.dart';
import '../../domain/entities/transaction.dart';
import 'add_transaction_page.dart';

class FinanceOverviewPage extends ConsumerWidget {
  const FinanceOverviewPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final financeAsync = ref.watch(financeStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Finance Overview')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTransactionPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: financeAsync.when(
        data: (transactions) {
          final income = transactions
              .where((t) => t.type == TransactionType.income)
              .fold(0.0, (a, b) => a + b.amount);

          final expense = transactions
              .where((t) => t.type == TransactionType.expense)
              .fold(0.0, (a, b) => a + b.amount);

          final profit = income - expense;

          return Column(
            children: [
              const SizedBox(height: 16),
              _buildCard('Income', income, Colors.green),
              _buildCard('Expenses', expense, Colors.red),
              _buildCard('Net Profit', profit,
                  profit >= 0 ? Colors.green : Colors.red),
              const SizedBox(height: 12),
              const Divider(),
              Expanded(
                child: ListView.builder(
                  itemCount: transactions.length,
                  itemBuilder: (context, i) {
                    final t = transactions[i];

                    return ListTile(
                      title: Text(t.title),
                      subtitle: Text(t.category),
                      trailing: Text(
                        'R ${t.amount}',
                        style: TextStyle(
                          color: t.type == TransactionType.income
                              ? Colors.green
                              : Colors.red,
                        ),
                      ),
                    );
                  },
                ),
              )
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }

  Widget _buildCard(String title, double value, Color color) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: ListTile(
        title: Text(title),
        trailing: Text(
          'R ${value.toStringAsFixed(2)}',
          style: TextStyle(color: color, fontSize: 18),
        ),
      ),
    );
  }
}
