# AgriGo Architecture Plan

**Version:** 1.0  
**Last Updated:** May 25, 2026  
**Phase:** MVP (Phase 1)

---

## Table of Contents

1. [Overview](#overview)
2. [Tech Stack](#tech-stack)
3. [App Structure](#app-structure)
4. [Firestore Schema](#firestore-schema)
5. [Data Models](#data-models)
6. [Navigation Flow](#navigation-flow)
7. [Offline Sync Architecture](#offline-sync-architecture)
8. [MVP Scope](#mvp-scope)

---

## Overview

**AgriGo** is a mobile-first farm operating system for African farmers built with Flutter and Firebase.

**Core Philosophy:**
- Simple > Complex
- Speed > Perfection
- Offline-first
- Farmer-friendly UX
- MVP launch in 4 weeks

---

## Tech Stack

### Frontend
- **Framework:** Flutter 3.x
- **State Management:** Riverpod (recommended for offline + Firestore)
- **Local Database:** Hive + Drift (for offline sync)
- **Networking:** Dio + Retrofit
- **Analytics:** Firebase Analytics
- **Crash Reporting:** Firebase Crashlytics

### Backend
- **Database:** Firestore
- **Authentication:** Firebase Auth
- **File Storage:** Cloud Storage
- **Functions:** Cloud Functions
- **Messaging:** Firebase Cloud Messaging
- **AI Layer:** OpenAI / Gemini Vision APIs

### Web (Admin Portal - Phase 2+)
- **Framework:** Next.js
- **Database:** Firestore (same as app)
- **Auth:** Firebase Auth

---

## App Structure

```
agrigo/
├── lib/
│   ├── main.dart
│   ├── config/
│   │   ├── app_config.dart
│   │   ├── firestore_config.dart
│   │   ├── hive_config.dart
│   │   └── environment.dart
│   │
│   ├── core/
│   │   ├── constants/
│   │   │   ├── app_constants.dart
│   │   │   └── api_endpoints.dart
│   │   ├── errors/
│   │   │   ├── exceptions.dart
│   │   │   └── failure.dart
│   │   ├── utils/
│   │   │   ├── validators.dart
│   │   │   ├── formatters.dart
│   │   │   ├── logger.dart
│   │   │   └── extensions.dart
│   │   ├── theme/
│   │   │   ├── app_theme.dart
│   │   │   ├── colors.dart
│   │   │   └── text_styles.dart
│   │   └── di/
│   │       └── service_locator.dart
│   │
│   ├── features/
│   │   ├── auth/
│   │   │   ├── data/
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── auth_remote_datasource.dart
│   │   │   │   │   └── auth_local_datasource.dart
│   │   │   │   ├── models/
│   │   │   │   │   └── user_model.dart
│   │   │   │   └── repositories/
│   │   │   │       └── auth_repository_impl.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── user.dart
│   │   │   │   ├── repositories/
│   │   │   │   │   └── auth_repository.dart
│   │   │   │   └── usecases/
│   │   │   │       ├── login_usecase.dart
│   │   │   │       ├── signup_usecase.dart
│   │   │   │       └── logout_usecase.dart
│   │   │   └── presentation/
│   │   │       ├── controllers/
│   │   │       │   └── auth_controller.dart
│   │   │       ├── pages/
│   │   │       │   ├── login_page.dart
│   │   │       │   └── signup_page.dart
│   │   │       └── widgets/
│   │   │           └── auth_form.dart
│   │   │
│   │   ├── dashboard/
│   │   │   ├── data/
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── dashboard_remote_datasource.dart
│   │   │   │   │   └── dashboard_local_datasource.dart
│   │   │   │   ├── models/
│   │   │   │   │   └── dashboard_model.dart
│   │   │   │   └── repositories/
│   │   │   │       └── dashboard_repository_impl.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── dashboard_stats.dart
│   │   │   │   ├── repositories/
│   │   │   │   │   └── dashboard_repository.dart
│   │   │   │   └── usecases/
│   │   │   │       └── get_dashboard_stats_usecase.dart
│   │   │   └── presentation/
│   │   │       ├── controllers/
│   │   │       │   └── dashboard_controller.dart
│   │   │       ├── pages/
│   │   │       │   └── dashboard_page.dart
│   │   │       └── widgets/
│   │   │           ├── stats_card.dart
│   │   │           ├── alerts_section.dart
│   │   │           └── pending_tasks.dart
│   │   │
│   │   ├── livestock/
│   │   │   ├── data/
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── livestock_remote_datasource.dart
│   │   │   │   │   └── livestock_local_datasource.dart
│   │   │   │   ├── models/
│   │   │   │   │   ├── livestock_model.dart
│   │   │   │   │   └── breeding_model.dart
│   │   │   │   └── repositories/
│   │   │   │       └── livestock_repository_impl.dart
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── livestock.dart
│   │   │   │   │   └── breeding_record.dart
│   │   │   │   ├── repositories/
│   │   │   │   │   └── livestock_repository.dart
│   │   │   │   └── usecases/
│   │   │   │       ├── add_livestock_usecase.dart
│   │   │   │       ├── get_livestock_usecase.dart
│   │   │   │       └── update_livestock_usecase.dart
│   │   │   └── presentation/
│   │   │       ├── controllers/
│   │   │       │   └── livestock_controller.dart
│   │   │       ├── pages/
│   │   │       │   ├── livestock_list_page.dart
│   │   │       │   ├── livestock_detail_page.dart
│   │   │       │   └── add_livestock_page.dart
│   │   │       └── widgets/
│   │   │           ├── livestock_card.dart
│   │   │           └── livestock_form.dart
│   │   │
│   │   ├── crops/
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   │
│   │   ├── tasks/
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   │
│   │   ├── transactions/
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   │
│   │   ├── farm_health/
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   │
│   │   ├── bulk_upload/
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   │
│   │   └── subscription/
│   │       ├── data/
│   │       ├── domain/
│   │       └── presentation/
│   │
│   ├── shared/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   ├── hive_datasource.dart
│   │   │   │   └── firestore_datasource.dart
│   │   │   ├── models/
│   │   │   │   └── sync_queue_model.dart
│   │   │   └── repositories/
│   │   │       └── sync_repository.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── sync_record.dart
│   │   │   └── repositories/
│   │   │       └── sync_repository.dart
│   │   ├── presentation/
│   │   │   ├── widgets/
│   │   │   │   ├── app_bar.dart
│   │   │   │   ├── bottom_nav.dart
│   │   │   │   ├── loading_overlay.dart
│   │   │   │   └── error_widget.dart
│   │   │   └── pages/
│   │   │       └── splash_page.dart
│   │   └── services/
│   │       ├── sync_service.dart
│   │       ├── offline_service.dart
│   │       ├── notification_service.dart
│   │       └── analytics_service.dart
│   │
│   └── app/
│       ├── app.dart
│       └── router.dart
│
├── test/
│   ├── features/
│   ├── shared/
│   └── core/
│
├── assets/
│   ├── images/
│   ├── icons/
│   └── fonts/
│
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
└── README.md
```

---

## Firestore Schema

### Collections Structure

```
users/
├── {uid}/
│   ├── email: string
│   ├── fullName: string
│   ├── phone: string
│   ├── farmName: string
│   ├── location: geo point
│   ├── role: enum (farmer, admin, veterinarian)
│   ├── language: string
│   ├── profileImage: string (Cloud Storage URL)
│   ├── createdAt: timestamp
│   ├── updatedAt: timestamp
│   ├── isActive: boolean
│   ├── offlineData: map (for offline sync tracking)
│   └── lastSyncAt: timestamp

farms/
├── {farmId}/
│   ├── userId: string (reference)
│   ├── name: string
│   ├── location: geo point
│   ├── size: number (acres)
│   ├── type: enum (commercial, emerging, communal, mixed, subsistence)
│   ├── createdAt: timestamp
│   ├── updatedAt: timestamp
│   └── deletedAt: timestamp (soft delete)

livestock/
├── {farmId}/
│   ├── animals/
│   │   ├── {livestockId}/
│   │   │   ├── type: enum (cow, bull, goat, sheep, pig, etc.)
│   │   │   ├── breed: string
│   │   │   ├── tag: string (unique identifier)
│   │   │   ├── age: number (months)
│   │   │   ├── weight: number (kg)
│   │   │   ├── dateOfBirth: timestamp
│   │   │   ├── gender: enum (male, female)
│   │   │   ├── status: enum (healthy, sick, injured, dead, sold)
│   │   │   ├── acquisitionCost: number
│   │   │   ├── currentValue: number
│   │   │   ├── notes: string
│   │   │   ├── createdAt: timestamp
│   │   │   ├── updatedAt: timestamp
│   │   │   └── deletedAt: timestamp
│   │   │
│   │   └── vaccinations/{vaccinationId}/
│   │       ├── livestockId: string
│   │       ├── name: string
│   │       ├── date: timestamp
│   │       ├── nextDueDate: timestamp
│   │       ├── veterinarian: string
│   │       ├── notes: string
│   │       └── createdAt: timestamp

crops/
├── {farmId}/
│   ├── fields/
│   │   ├── {fieldId}/
│   │   │   ├── name: string
│   │   │   ├── size: number (acres)
│   │   │   ├── crop: string
│   │   │   ├── plantedDate: timestamp
│   │   │   ├── expectedHarvestDate: timestamp
│   │   │   ├── harvestedDate: timestamp
│   │   │   ├── yield: number (kg/units)
│   │   │   ├── expectedYield: number
│   │   │   ├── cost: number
│   │   │   ├── revenue: number
│   │   │   ├── status: enum (planning, planted, growing, ready, harvested)
│   │   │   ├── notes: string
│   │   │   ├── location: geo point
│   │   │   ├── createdAt: timestamp
│   │   │   ├── updatedAt: timestamp
│   │   │   └── deletedAt: timestamp
│   │   │
│   │   └── activities/{activityId}/
│   │       ├── fieldId: string
│   │       ├── type: enum (planting, spraying, irrigation, fertilizing, weeding, harvesting)
│   │       ├── date: timestamp
│   │       ├── description: string
│   │       ├── cost: number
│   │       └── createdAt: timestamp

tasks/
├── {farmId}/
│   ├── {taskId}/
│   │   ├── title: string
│   │   ├── description: string
│   │   ├── category: enum (feeding, spraying, maintenance, harvesting, cleaning, medicine, other)
│   │   ├── assignedTo: string (user reference)
│   │   ├── dueDate: timestamp
│   │   ├── priority: enum (low, medium, high, urgent)
│   │   ├── status: enum (pending, in_progress, completed, cancelled)
│   │   ├── completedAt: timestamp
│   │   ├── notes: string
│   │   ├── createdAt: timestamp
│   │   ├── updatedAt: timestamp
│   │   └── deletedAt: timestamp

transactions/
├── {farmId}/
│   ├── {transactionId}/
│   │   ├── type: enum (income, expense)
│   │   ├── category: enum (livestock_sale, crop_sale, feed, medicine, wages, diesel, etc.)
│   │   ├── amount: number
│   │   ├── description: string
│   │   ├── date: timestamp
│   │   ├── paymentMethod: enum (cash, bank_transfer, check)
│   │   ├── notes: string
│   │   ├── attachmentUrl: string (Cloud Storage)
│   │   ├── createdAt: timestamp
│   │   ├── updatedAt: timestamp
│   │   └── deletedAt: timestamp

farm_health/
├── {farmId}/
│   ├── incidents/
│   │   ├── {incidentId}/
│   │   │   ├── type: enum (crop_disease, pest, animal_disease, environmental)
│   │   │   ├── severity: enum (low, medium, high, critical)
│   │   │   ├── title: string
│   │   │   ├── description: string
│   │   │   ├── affectedResource: string (crop_field_id or livestock_id)
│   │   │   ├── symptoms: array
│   │   │   ├── dateIdentified: timestamp
│   │   │   ├── treatment: string
│   │   │   ├── status: enum (identified, treating, resolved, recurring)
│   │   │   ├── imageUrl: string (Cloud Storage)
│   │   │   ├── aiDiagnosis: map (from Gemini Vision API)
│   │   │   ├── createdAt: timestamp
│   │   │   └── updatedAt: timestamp

bulk_uploads/
├── {farmId}/
│   ├── {uploadId}/
│   │   ├── type: enum (livestock, crops, tasks, transactions, workers)
│   │   ├── fileName: string
│   │   ├── fileSize: number
│   │   ├── recordsCount: number
│   │   ├── successCount: number
│   │   ├── errorCount: number
│   │   ├── status: enum (uploading, processing, completed, failed)
│   │   ├── errors: array
│   │   ├── processedAt: timestamp
│   │   ├── createdAt: timestamp
│   │   └── createdBy: string (user reference)

userPlans/
├── {uid}/
│   ├── planType: enum (free, premium)
│   ├── status: enum (active, cancelled, expired)
│   ├── startDate: timestamp
│   ├── endDate: timestamp
│   ├── autoRenew: boolean
│   ├── paymentMethod: enum (payfast, google_play, apple_app_store)
│   ├── transactionId: string
│   ├── amount: number
│   ├── currency: string
│   ├── cancellationDate: timestamp
│   ├── cancellationReason: string
│   └── updatedAt: timestamp

sync_queue/
├── {userId}/
│   ├── {queueId}/
│   │   ├── action: enum (create, update, delete)
│   │   ├── collection: string
│   │   ├── documentId: string
│   │   ├── data: map
│   │   ├── status: enum (pending, synced, failed)
│   │   ├── attempts: number
│   │   ├── lastAttemptAt: timestamp
│   │   └── createdAt: timestamp
```

---

## Data Models

### Core Entities (Domain Layer)

```dart
// User
class User {
  final String uid;
  final String email;
  final String fullName;
  final String phone;
  final String farmName;
  final GeoPoint location;
  final UserRole role;
  final String language;
  final String profileImage;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;
}

// Livestock
class Livestock {
  final String id;
  final String farmId;
  final LivestockType type;
  final String breed;
  final String tag;
  final int ageInMonths;
  final double weight;
  final DateTime dateOfBirth;
  final Gender gender;
  final LivestockStatus status;
  final double acquisitionCost;
  final double currentValue;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;
}

// Crop Field
class CropField {
  final String id;
  final String farmId;
  final String name;
  final double sizeInAcres;
  final String crop;
  final DateTime plantedDate;
  final DateTime expectedHarvestDate;
  final DateTime? harvestedDate;
  final double? yield;
  final double expectedYield;
  final double cost;
  final double revenue;
  final CropStatus status;
  final String notes;
  final GeoPoint location;
  final DateTime createdAt;
  final DateTime updatedAt;
}

// Task
class Task {
  final String id;
  final String farmId;
  final String title;
  final String description;
  final TaskCategory category;
  final String assignedTo;
  final DateTime dueDate;
  final Priority priority;
  final TaskStatus status;
  final DateTime? completedAt;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;
}

// Transaction
class Transaction {
  final String id;
  final String farmId;
  final TransactionType type;
  final TransactionCategory category;
  final double amount;
  final String description;
  final DateTime date;
  final PaymentMethod paymentMethod;
  final String notes;
  final String? attachmentUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
}

// Farm Health Incident
class HealthIncident {
  final String id;
  final String farmId;
  final IncidentType type;
  final Severity severity;
  final String title;
  final String description;
  final String affectedResource;
  final List<String> symptoms;
  final DateTime dateIdentified;
  final String treatment;
  final IncidentStatus status;
  final String? imageUrl;
  final Map<String, dynamic>? aiDiagnosis;
  final DateTime createdAt;
  final DateTime updatedAt;
}

// Subscription Plan
class UserPlan {
  final String uid;
  final PlanType planType;
  final PlanStatus status;
  final DateTime startDate;
  final DateTime endDate;
  final bool autoRenew;
  final PaymentMethod paymentMethod;
  final String transactionId;
  final double amount;
  final String currency;
  final DateTime? cancellationDate;
  final String? cancellationReason;
  final DateTime updatedAt;
}

// Dashboard Stats
class DashboardStats {
  final int livestockCount;
  final int totalCrops;
  final double farmValue;
  final double monthlyIncome;
  final double monthlyExpenses;
  final int pendingTasks;
  final int activeAlerts;
  final int diseaseIncidents;
  final Map<String, double> stockValue;
  final Map<String, double> cropValue;
  final DateTime lastUpdated;
}
```

---

## Navigation Flow

### App Navigation Structure

```
AppRouter
├── SplashPage (initial route)
│   └── Check auth status
│       ├── → LoginPage (no user)
│       ├── → SignupPage (new user)
│       └── → MainApp (authenticated)
│
├── Auth Routes
│   ├── LoginPage
│   │   └── → MainApp (on success)
│   ├── SignupPage
│   │   └── → MainApp (on success)
│   └── ResetPasswordPage
│
└── MainApp (Authenticated)
    ├── BottomNavigationBar
    │   ├── DashboardPage (default)
    │   ├── LivestockPage
    │   ├── CropsPage
    │   ├── TasksPage
    │   ├── MorePage
    │   └── ProfilePage
    │
    ├── Dashboard Routes
    │   ├── DashboardPage
    │   ├── AlertDetailPage
    │   └── StatsDetailPage
    │
    ├── Livestock Routes
    │   ├── LivestockListPage
    │   ├── LivestockDetailPage
    │   ├── AddLivestockPage
    │   ├── EditLivestockPage
    │   ├── VaccinationHistoryPage
    │   └── BreedingRecordsPage
    │
    ├── Crops Routes
    │   ├── CropListPage
    │   ├── CropDetailPage
    │   ├── AddCropPage
    │   ├── EditCropPage
    │   └── ActivitiesPage
    │
    ├── Tasks Routes
    │   ├── TaskListPage
    │   ├── TaskDetailPage
    │   ├── AddTaskPage
    │   ├── EditTaskPage
    │   └── CompletedTasksPage
    │
    ├── Farm Health Routes
    │   ├── FarmHealthCenterPage
    │   ├── IncidentListPage
    │   ├── IncidentDetailPage
    │   ├── CropScanPage
    │   ├── PestControlPage
    │   ├── AnimalDiseaseReportPage
    │   └── BulkUploadPage
    │
    ├── Transactions Routes
    │   ├── TransactionListPage
    │   ├── TransactionDetailPage
    │   ├── AddTransactionPage
    │   ├── EditTransactionPage
    │   └── ReportsPage
    │
    ├── Subscription Routes
    │   ├── SubscriptionPage
    │   ├── PlanDetailsPage
    │   ├── CheckoutPage
    │   └── ReceiptPage
    │
    └── Profile Routes
        ├── ProfilePage
        ├── SettingsPage
        ├── LanguageSelectPage
        ├── HelpSupportPage
        ├── AboutPage
        └── LogoutPage
```

---

## Offline Sync Architecture

### Offline-First Data Flow

```
┌─────────────────────────────────────────────────────────┐
│                    Flutter App                           │
├─────────────────────────────────────────────────────────┤
│                                                           │
│  ┌──────────────────┐     ┌──────────────────┐          │
│  │  Presentation    │     │   Controllers    │          │
│  │   (UI Layer)     │────▶│  (Riverpod)      │          │
│  └──────────────────┘     └────────┬─────────┘          │
│                                    │                     │
│  ┌──────────────────────────────────▼──────────────┐    │
│  │  Repository Layer (Abstraction)                 │    │
│  │  - Handles offline/online transparently        │    │
│  └───────┬───────────────────────────────┬────────┘    │
│          │                               │              │
│  ┌───────▼─────────────┐    ┌───────────▼────────┐     │
│  │  Local DataSource   │    │  Remote DataSource │     │
│  │  (Hive + Drift)     │    │  (Firestore)       │     │
│  └───────┬─────────────┘    └────┬───────────────┘     │
│          │                       │                      │
│  ┌───────▼──────────────────────▼─────┐                │
│  │    Sync Service / Offline Manager   │                │
│  │  - Manages sync queue               │                │
│  │  - Handles conflicts                │                │
│  │  - Retry logic                      │                │
│  └───────┬──────────────────────────┬──┘                │
│          │                          │                   │
│  ┌───────▼──────┐          ┌────────▼───────┐           │
│  │  Local DB    │          │  Firestore     │           │
│  │ (Hive/Drift) │          │  (Remote)      │           │
│  └──────────────┘          └────────────────┘           │
│                                                           │
│  ┌────────────────────────────────────────────────────┐ │
│  │  Connectivity Listener (Connectivity Package)    │ │
│  │  - Detects online/offline status                 │ │
│  │  - Triggers sync when back online                │ │
│  └────────────────────────────────────────────────────┘ │
│                                                           │
└─────────────────────────────────────────────────────────┘
```

### Sync Queue Model

```dart
class SyncRecord {
  final String id;
  final String userId;
  final SyncAction action; // create, update, delete
  final String collection;
  final String documentId;
  final Map<String, dynamic> data;
  final SyncStatus status; // pending, synced, failed
  final int attempts;
  final DateTime lastAttemptAt;
  final DateTime createdAt;
}

enum SyncAction { create, update, delete }
enum SyncStatus { pending, synced, failed }
```

### Offline Sync Flow

1. **User Creates/Updates Data (Offline)**
   - Data saved to Hive (local)
   - Record added to Sync Queue (Hive)
   - UI updates immediately (optimistic)

2. **Connectivity Detected**
   - Sync Service checks Sync Queue
   - Processes all pending records
   - Sends to Firestore

3. **Sync Processing**
   - Batches changes for efficiency
   - Handles conflicts (last-write-wins)
   - Retries failed records (up to 3 times)
   - Updates sync status

4. **Completion**
   - Removes synced records from queue
   - Updates timestamps
   - Broadcasts sync complete event

### Conflict Resolution
- **Last-Write-Wins:** Server timestamp determines priority
- **Field-Level Merge:** Non-conflicting fields merged
- **Manual Resolution:** Critical conflicts flagged for user review

---

## MVP Scope

### Phase 1 (MVP) - Launch in 4 Weeks

**Include:**
✅ User Authentication (sign up, login, logout)
✅ Dashboard with summary stats
✅ Livestock management (add, view, list, basic health)
✅ Crop management (add, view, list, activities)
✅ Task management (create, assign, track)
✅ Transaction tracking (income/expenses)
✅ Farm Health Center (unified health incidents)
✅ Bulk CSV upload (livestock, crops, transactions)
✅ Offline sync (basic)
✅ Subscription system (free/premium)
✅ Firebase Auth
✅ Error handling & logging
✅ Basic analytics
✅ Push notifications (basic)

**Exclude (Phase 2+):**
❌ AI crop scanning
❌ AI disease detection
❌ Advanced analytics
❌ PDF report generation
❌ Payroll system
❌ Field maps
❌ Maintenance reminders
❌ Marketplace
❌ Veterinary services
❌ Financing integration
❌ Insurance integration

---

## Development Milestones

| Week | Focus | Deliverables |
|------|-------|--------------|
| Week 1 | Setup & Architecture | Project initialized, auth working, basic structure |
| Week 2 | Core Features | Dashboard, livestock, crops, tasks |
| Week 3 | Transactions & Health | Transaction tracking, farm health center, bulk upload |
| Week 4 | Polish & Beta | Offline sync, subscription, testing, closed beta (20-50 farmers) |

---

## Technical Decisions

| Decision | Rationale |
|----------|-----------|
| **Riverpod** for state | Freezed + async support, works great with Firestore + offline |
| **Hive** for local | Simple, fast, no setup, perfect for offline |
| **Drift** for complex sync | Better for relational data during sync queue management |
| **Firebase** backend | Fast setup, great for startups, scales easily |
| **Clean Architecture** | Testable, maintainable, feature-focused |
| **Bottom nav** for main routes | Farmer-friendly, simple navigation |
| **Last-write-wins** for sync | Simple conflict resolution, works for farm data |

---

## Next Steps

1. Initialize Flutter project with this structure
2. Set up Firebase configuration
3. Implement authentication
4. Build dashboard
5. Add livestock module
6. Continue with remaining features

