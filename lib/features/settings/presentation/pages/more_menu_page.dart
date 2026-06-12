import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:agrigo/shared/providers/user_profile_provider.dart';

class MoreMenuPage extends ConsumerWidget {
  const MoreMenuPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userProfileAsync = ref.watch(userProfileProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'More Options',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: userProfileAsync.when(
        data: (profile) {
          if (profile == null) {
            return const Center(child: Text('Not logged in'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Farmer profile card
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  color: Colors.green.shade50,
                  elevation: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: AppColors.primary,
                          child: Text(
                            profile.fullName.substring(0, 1).toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                profile.fullName,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              Text(
                                profile.email,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  '${profile.plan.toUpperCase()} PLAN',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'FARM MANAGEMENT',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textSecondary,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 12),

                // Farm Management options
                _buildMenuCard(
                  context: context,
                  items: [
                    _MenuItem(
                      icon: Icons.people_outline,
                      title: 'Worker Management',
                      subtitle: 'Track attendance, wages & task assignments',
                      route: '/workers',
                    ),
                    _MenuItem(
                      icon: Icons.account_balance_wallet_outlined,
                      title: 'Financial Tracker',
                      subtitle: 'Record income, expenses & view cashflow',
                      route: '/finance',
                    ),
                    _MenuItem(
                      icon: Icons.assessment_outlined,
                      title: 'Reports Center',
                      subtitle: 'Generate and export PDF & Excel sheets',
                      route: '/reports',
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Text(
                  'SYSTEM & SUPPORT',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textSecondary,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 12),

                // Settings options
                _buildMenuCard(
                  context: context,
                  items: [
                    _MenuItem(
                      icon: Icons.settings_outlined,
                      title: 'Farm Settings',
                      subtitle: 'Update farm name, province, and farming type',
                      route: '/settings',
                    ),
                    _MenuItem(
                      icon: Icons.logout,
                      title: 'Sign Out',
                      subtitle: 'Sign out from AgriGo securely',
                      onTap: () {
                        _showLogoutDialog(context, ref);
                      },
                      textColor: AppColors.error,
                      iconColor: AppColors.error,
                    ),
                  ],
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
      ),
    );
  }

  Widget _buildMenuCard({
    required BuildContext context,
    required List<_MenuItem> items,
  }) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        separatorBuilder: (_, __) =>
            Divider(height: 1, color: Colors.grey.shade200),
        itemBuilder: (context, idx) {
          final item = items[idx];
          return ListTile(
            leading: Icon(
              item.icon,
              color: item.iconColor ?? AppColors.primary,
            ),
            title: Text(
              item.title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: item.textColor ?? AppColors.textPrimary,
              ),
            ),
            subtitle: Text(item.subtitle),
            trailing: const Icon(Icons.chevron_right, size: 20),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            onTap: () {
              if (item.onTap != null) {
                item.onTap!();
              } else if (item.route != null) {
                context.push(item.route!);
              }
            },
          );
        },
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Logout'),
        content: const Text(
            'Are you sure you want to sign out from AgriGo? All your cached records will remain safe.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(authControllerProvider.notifier).logout();
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final String? route;
  final VoidCallback? onTap;
  final Color? textColor;
  final Color? iconColor;

  _MenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.route,
    this.onTap,
    this.textColor,
    this.iconColor,
  });
}
