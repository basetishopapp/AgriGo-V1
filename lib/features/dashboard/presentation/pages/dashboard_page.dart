import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../livestock/presentation/providers/livestock_provider.dart';
import '../../../crops/presentation/providers/crop_provider.dart';
import '../../../tasks/presentation/providers/task_provider.dart';
import '../../../finance/domain/entities/transaction.dart';
import '../../../workers/presentation/providers/worker_providers.dart';
import '../../../../shared/providers/user_profile_provider.dart';
import '../../../finance/presentation/providers/finance_providers.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userProfileProvider);
    final livestockAsync = ref.watch(livestockStreamProvider);
    final cropsAsync = ref.watch(cropsStreamProvider);
    final tasksAsync = ref.watch(tasksStreamProvider);
    final transactionsAsync = ref.watch(financeStreamProvider);
    final workersAsync = ref.watch(workersStreamProvider);

    final userName = userAsync.value?.fullName ?? 'Farmer';
    final farmName = userAsync.value?.farmName ?? 'My Farm';

    // Compute metrics
    final livestockCount = livestockAsync.value?.length ?? 0;
    final cropsCount = cropsAsync.value?.length ?? 0;
    final workerCount = workersAsync.value?.length ?? 0;

    final allTasks = tasksAsync.value ?? [];
    final activeTasks = allTasks.where((t) => t.status != 'Completed').toList();
    final upcomingTasks = activeTasks.take(5).toList();

    final allTransactions = transactionsAsync.value ?? [];
    final now = DateTime.now();
    final monthlyTx = allTransactions
        .where(
          (tx) =>
              tx.createdAt.month == now.month && tx.createdAt.year == now.year,
        )
        .toList();

    double monthlyIncome = 0;
    double monthlyExpense = 0;
    for (final tx in monthlyTx) {
      if (tx.type == TransactionType.income) {
        monthlyIncome += tx.amount;
      } else {
        monthlyExpense += tx.amount;
      }
    }
    final profit = monthlyIncome - monthlyExpense;

    final currencyFormat = NumberFormat.currency(symbol: 'R', decimalDigits: 0);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hi, $userName 👋',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            Text(
              farmName,
              style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w400),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => context.push('/settings'),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(livestockStreamProvider);
          ref.invalidate(cropsStreamProvider);
          ref.invalidate(tasksStreamProvider);
          ref.invalidate(financeStreamProvider);
          ref.invalidate(workersStreamProvider);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── KPI Cards ──
              const Text(
                'Farm Overview',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.55,
                children: [
                  _KpiCard(
                    title: 'Livestock',
                    value: '$livestockCount',
                    icon: Icons.pets,
                    color: const Color(0xFFEF4444),
                    bgColor: const Color(0xFFFEE2E2),
                  ),
                  _KpiCard(
                    title: 'Crops',
                    value: '$cropsCount',
                    icon: Icons.grass,
                    color: const Color(0xFF22C55E),
                    bgColor: const Color(0xFFDCFCE7),
                  ),
                  _KpiCard(
                    title: 'Active Tasks',
                    value: '${activeTasks.length}',
                    icon: Icons.task_alt,
                    color: const Color(0xFF3B82F6),
                    bgColor: const Color(0xFFDBEAFE),
                  ),
                  _KpiCard(
                    title: 'Workers',
                    value: '$workerCount',
                    icon: Icons.people,
                    color: const Color(0xFFA855F7),
                    bgColor: const Color(0xFFF3E8FF),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // ── Financial Summary ──
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: Colors.grey.shade200),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'This Month',
                            style: TextStyle(
                                fontSize: 15, fontWeight: FontWeight.w700),
                          ),
                          TextButton(
                            onPressed: () => context.push('/finance'),
                            child: const Text('View All'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _FinanceTile(
                              label: 'Income',
                              value: currencyFormat.format(monthlyIncome),
                              color: const Color(0xFF22C55E),
                              icon: Icons.arrow_downward,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _FinanceTile(
                              label: 'Expenses',
                              value: currencyFormat.format(monthlyExpense),
                              color: const Color(0xFFEF4444),
                              icon: Icons.arrow_upward,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: profit >= 0
                              ? const Color(0xFFDCFCE7)
                              : const Color(0xFFFEE2E2),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              profit >= 0
                                  ? Icons.trending_up
                                  : Icons.trending_down,
                              color: profit >= 0
                                  ? const Color(0xFF22C55E)
                                  : const Color(0xFFEF4444),
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Net: ${currencyFormat.format(profit)}',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: profit >= 0
                                    ? const Color(0xFF16A34A)
                                    : const Color(0xFFDC2626),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // ── Quick Actions ──
              const Text(
                'Quick Actions',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 90,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _QuickAction(
                      icon: Icons.pets,
                      label: 'Add Animal',
                      color: const Color(0xFFEF4444),
                      onTap: () => context.push('/livestock/add'),
                    ),
                    _QuickAction(
                      icon: Icons.grass,
                      label: 'Add Crop',
                      color: const Color(0xFF22C55E),
                      onTap: () => context.push('/crops/add'),
                    ),
                    _QuickAction(
                      icon: Icons.task_alt,
                      label: 'New Task',
                      color: const Color(0xFF3B82F6),
                      onTap: () => context.push('/tasks/add'),
                    ),
                    _QuickAction(
                      icon: Icons.account_balance_wallet,
                      label: 'Record',
                      color: const Color(0xFFF59E0B),
                      onTap: () => context.push('/finance/add'),
                    ),
                    _QuickAction(
                      icon: Icons.assessment,
                      label: 'Reports',
                      color: const Color(0xFFA855F7),
                      onTap: () => context.push('/reports'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // ── Upcoming Tasks ──
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Upcoming Tasks',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                  ),
                  if (allTasks.isNotEmpty)
                    TextButton(
                      onPressed: () {},
                      child: const Text('See All'),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              if (upcomingTasks.isEmpty)
                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: Colors.grey.shade200),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(Icons.check_circle_outline,
                              size: 48, color: Color(0xFF10B981)),
                          SizedBox(height: 12),
                          Text('All caught up!',
                              style: TextStyle(fontWeight: FontWeight.w600)),
                          Text('No pending tasks for now',
                              style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                  ),
                )
              else
                ...upcomingTasks.map(
                  (task) => Card(
                    elevation: 0,
                    margin: const EdgeInsets.only(bottom: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(color: Colors.grey.shade200),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 4),
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: _priorityColor(task.priority)
                              .withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.flag,
                          color: _priorityColor(task.priority),
                          size: 20,
                        ),
                      ),
                      title: Text(
                        task.title,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        'Due: ${DateFormat.yMMMd().format(task.dueDate)}',
                        style: TextStyle(
                            fontSize: 12, color: Colors.grey.shade600),
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color:
                              _statusColor(task.status).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          task.status,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: _statusColor(task.status),
                          ),
                        ),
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

  Color _priorityColor(String priority) {
    switch (priority) {
      case 'High':
        return const Color(0xFFEF4444);
      case 'Medium':
        return const Color(0xFFF59E0B);
      default:
        return const Color(0xFF3B82F6);
    }
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Completed':
        return const Color(0xFF22C55E);
      case 'In Progress':
        return const Color(0xFF3B82F6);
      default:
        return const Color(0xFFF59E0B);
    }
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final Color bgColor;

  const _KpiCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.w800),
                ),
                Text(
                  title,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FinanceTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _FinanceTile({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: 4),
              Text(label,
                  style: TextStyle(
                      fontSize: 12, color: color, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.w800, color: color),
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: 80,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: color.withValues(alpha: 0.2)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                    fontSize: 11, fontWeight: FontWeight.w600, color: color),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
