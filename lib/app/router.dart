import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// Auth
import '../features/auth/presentation/pages/splash_page.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/auth/presentation/pages/signup_page.dart';
import '../features/auth/presentation/pages/forgot_password_page.dart';

// Main
import '../shared/presentation/pages/main_layout.dart';

// Workers
import '../features/workers/presentation/pages/worker_list_page.dart';
import '../features/workers/presentation/pages/add_worker_page.dart';
import '../features/workers/domain/entities/worker.dart';

// Livestock
import '../features/livestock/presentation/pages/add_edit_livestock_page.dart';
import '../features/livestock/presentation/pages/livestock_detail_page.dart';

// Crops
import '../features/crops/presentation/pages/add_edit_crop_page.dart';

// Tasks
import '../features/tasks/presentation/pages/add_task_page.dart';

// Finance
import '../features/finance/presentation/pages/add_transaction_page.dart';
import '../features/finance/presentation/pages/transaction_list_page.dart';

// Settings
import '../features/settings/presentation/pages/farm_settings_page.dart';
import '../features/settings/presentation/pages/reports_page.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      // ───────────────────────── AUTH ─────────────────────────
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),

      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),

      GoRoute(
        path: '/signup',
        name: 'signup',
        builder: (context, state) => const SignupPage(),
      ),

      GoRoute(
        path: '/forgot-password',
        name: 'forgot-password',
        builder: (context, state) => const ForgotPasswordPage(),
      ),

      // ───────────────────────── MAIN ─────────────────────────
      GoRoute(
        path: '/dashboard',
        name: 'dashboard',
        builder: (context, state) => const MainLayout(),
      ),

      // ───────────────────────── WORKERS ─────────────────────────
      GoRoute(
        path: '/workers',
        name: 'workers',
        builder: (context, state) => const WorkerListPage(),
        routes: [
          GoRoute(
            path: 'add',
            name: 'add-worker',
            builder: (context, state) => const AddWorkerPage(),
          ),
          GoRoute(
            path: 'edit',
            name: 'edit-worker',
            builder: (context, state) {
              final worker = state.extra as Worker;
              return AddWorkerPage(worker: worker);
            },
          ),
        ],
      ),

      // ───────────────────────── LIVESTOCK ─────────────────────────
      GoRoute(
        path: '/livestock/add',
        name: 'add-livestock',
        builder: (context, state) => const AddEditLivestockPage(),
      ),

      GoRoute(
        path: '/livestock/edit',
        name: 'edit-livestock',
        builder: (context, state) {
          final id = state.uri.queryParameters['id'] ?? '';
          return AddEditLivestockPage(livestockId: id);
        },
      ),

      GoRoute(
        path: '/livestock/:id',
        name: 'livestock-detail',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return LivestockDetailPage(livestockId: id);
        },
      ),

      // ───────────────────────── CROPS ─────────────────────────
      GoRoute(
        path: '/crops/add',
        name: 'add-crop',
        builder: (context, state) => const AddEditCropPage(),
      ),

      GoRoute(
        path: '/crops/edit',
        name: 'edit-crop',
        builder: (context, state) {
          final id = state.uri.queryParameters['id'] ?? '';
          return AddEditCropPage(cropId: id);
        },
      ),

      // ───────────────────────── TASKS ─────────────────────────
      GoRoute(
        path: '/tasks/add',
        name: 'add-task',
        builder: (context, state) => const AddTaskPage(),
      ),

      // ───────────────────────── FINANCE ─────────────────────────
      GoRoute(
        path: '/finance',
        name: 'finance',
        builder: (context, state) => const TransactionListPage(),
      ),

      GoRoute(
        path: '/finance/add',
        name: 'add-transaction',
        builder: (context, state) => const AddTransactionPage(),
      ),

      // ───────────────────────── SETTINGS ─────────────────────────
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const FarmSettingsPage(),
      ),

      GoRoute(
        path: '/reports',
        name: 'reports',
        builder: (context, state) => const ReportsPage(),
      ),
    ],

    // ───────────────────────── ERROR PAGE ─────────────────────────
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page not found: ${state.error}'),
      ),
    ),
  );
});
