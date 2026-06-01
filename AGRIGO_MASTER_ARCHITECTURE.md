# AgriGo: The Official Engineering Handbook & Master Architecture

**Version:** 1.0  
**Status:** Approved  
**Author:** Chief Software Architect  
**Platform:** Android, iOS, Offline-Rural Environments  

---

## 1. PRODUCT VISION

### Overview
AgriGo is an AI-powered, mobile-first farm management ecosystem designed specifically for the unique challenges of the African agricultural landscape. It transforms traditional farming into a data-driven enterprise.

### Mission
To empower African farmers with high-tech tools that are accessible, resilient to poor connectivity, and simplified for maximum impact on food security and farmer prosperity.

### The African-First Philosophy
*   **Offline-First:** Rural Africa suffers from intermittent data. AgriGo treats the local database (Hive) as the primary source of truth, with the cloud (Firestore) as the secondary synchronization layer.
*   **Mobile-First Design:** Optimized for mid-range Android devices common in local markets, focusing on battery efficiency and low data consumption.
*   **AI-Powered:** Bringing world-class computer vision to the field to detect diseases and pests without requiring a resident expert.
*   **Problem Solving:** Solving the "pen and paper" problem, reducing livestock loss, improving crop yields, and professionalizing farm financial records for better loan eligibility.

---

## 2. CORE APP FEATURES

*   **Authentication:** Multi-method secure access (Email, Google) with persistent sessions.
*   **Dashboard:** High-level KPI overview of farm health, inventory, and finances.
*   **Livestock Management:** Digital tagging, health tracking, vaccination schedules, and breeding logs.
*   **Crop Management:** Field mapping, planting cycles, harvest forecasting, and input tracking (fertilizers/seeds).
*   **Tasks & Workers:** Labor management, task assignment, and daily operation schedules.
*   **Finance:** Income/Expense ledger, automated profit/loss statements, and asset valuation.
*   **Farm Health:** Unified incident reporting and history.
*   **Disease & Pest Scanner:** AI computer vision tools for instant diagnosis via the device camera.
*   **Reports & Analytics:** PDF exportable reports and visual data trends.
*   **Notifications:** Push alerts for vaccinations, low stock, or high-priority tasks.
*   **Premium Features:** Advanced AI insights and multi-farm support.
*   **Subscription System:** Integrated billing for Pro features.

---

## 3. FREE VS PREMIUM PLAN

| Feature | FREE PLAN | PREMIUM PLAN |
| :--- | :--- | :--- |
| **Livestock** | Basic records (up to 50) | Unlimited records |
| **Crops** | Basic planting logs | Advanced growth tracking |
| **Tasks** | Personal task list | Full Worker assignment system |
| **AI Scanning** | 3 scans per month | Unlimited disease/pest scans |
| **Analytics** | Basic stats | Full financial forecasting & KPIs |
| **Sync** | On-demand sync | Real-time cloud backups |
| **Support** | Community support | Priority veterinary/expert AI help |
| **Multi-Farm** | Single farm only | Unlimited farms |

---

## 4. TECH STACK

*   **Flutter:** Cross-platform UI consistency and high performance.
*   **Firebase Auth:** Enterprise-grade security and identity management.
*   **Cloud Firestore:** Real-time NoSQL database for global sync.
*   **Firebase Storage:** Secure hosting for farm images and scan reports.
*   **Cloud Functions:** Secure server-side logic and AI API orchestration.
*   **Hive:** High-speed local NoSQL storage for sub-second offline performance.
*   **Riverpod:** Robust, testable state management and dependency injection.
*   **Go Router:** Declarative, deep-link ready navigation.
*   **AI APIs:** Integration with Google Gemini Vision and specialized agricultural models.

---

## 5. FLUTTER FOLDER STRUCTURE (ENTERPRISE ARCHITECTURE)

```
lib/
├── app/                # App-level config, routing, and main entry
├── core/               # Shared constants, themes, errors, and DI
├── features/           # Independent feature modules (Clean Architecture)
│   ├── auth/           # Login, Signup, Password Reset
│   ├── dashboard/      # Overview, KPIs, Charts
│   ├── livestock/      # Animal records, Breeding, Vaccines
│   ├── crops/          # Fields, Planting, Harvest
│   ├── finance/        # Ledger, Transactions, Profit/Loss
│   ├── tasks/          # Scheduling, Assignments
│   ├── workers/        # Worker profiles, Attendance
│   ├── scanner/        # AI Camera, Image Processing
│   ├── farm_health/    # Incident tracking, Diagnostics
│   ├── premium/        # Subscriptions, Paywalls
│   └── settings/       # User profile, Language, Preferences
├── models/             # Cross-feature data models (e.g., SyncOperation)
├── services/           # Global infrastructure (SyncService, Connectivity)
├── providers/          # Global state (UserProvider, ConnectivityProvider)
├── widgets/            # Reusable UI components (AppButton, AppCard)
└── utils/              # Helper functions, formatters, and validators
```

---

## 6. FIRESTORE DATABASE STRUCTURE

### `users` (Collection)
```json
{
  "uid": "user_123",
  "email": "farmer@example.com",
  "fullName": "Kofi Mensah",
  "farmName": "Aburi Highlands Farm",
  "plan": "premium",
  "createdAt": "2024-01-01T10:00:00Z"
}
```

### `farms` (Collection)
```json
{
  "id": "farm_001",
  "ownerId": "user_123",
  "location": {"lat": -1.286, "lng": 36.817},
  "size": 15.5,
  "type": "mixed"
}
```

### `livestock` (Collection) -> `farmId` (Doc) -> `animals` (Sub-collection)
### `crops` (Collection) -> `farmId` (Doc) -> `fields` (Sub-collection)
### `transactions`, `tasks`, `workers`, `subscriptions` (Root Collections)

---

## 7. AUTHENTICATION ARCHITECTURE
*   **Flow:** Splash Screen -> Auth Check -> (Login/Signup) or Dashboard.
*   **Persistence:** Tokens stored securely to avoid frequent logins.
*   **RBAC (Role-Based Access Control):** Admin (Farm Owner), Manager, and Worker roles enforced via Firestore Security Rules.

---

## 8. OFFLINE-FIRST ARCHITECTURE
1.  **Read:** App checks Hive cache first.
2.  **Write:** App writes to Hive + appends a `SyncOperation` to the `sync_queue` box.
3.  **Sync Service:** A background listener monitors connectivity. When online, it pushes the `sync_queue` to Firestore in order.
4.  **Conflict Resolution:** Last-Write-Wins (LWW) based on timestamps.

---

## 9. DASHBOARD SYSTEM
*   **Dynamic KPIs:** Real-time totals for livestock, active crop cycles, and overdue tasks.
*   **Financial Pulse:** Bar charts for weekly income vs. expenses.
*   **Alert Hub:** Critical notifications (e.g., "Vaccination Overdue", "Pest Risk High").

---

## 10. AI SYSTEM ARCHITECTURE
1.  **Capture:** User takes image via `scanner` module.
2.  **Upload:** Image uploaded to Firebase Storage.
3.  **Analyze:** Cloud Function triggers AI API (Gemini Vision) with a specialized prompt.
4.  **Result:** Diagnosis and "Action Steps" saved to `diseaseReports` and displayed to user.

---

## 11. SUBSCRIPTION SYSTEM
*   **Billing:** Integration with PayFast (South Africa) and Mobile Money (Regional).
*   **Gating:** `UserProvider` checks `plan` field in Firestore to enable/disable UI elements.

---

## 12. UI/UX DESIGN SYSTEM
*   **Aesthetic:** Clean "Nature Green" (#2E7D32) branding.
*   **Usability:** Large touch targets (min 48dp), high-contrast text, and iconography for semi-literate accessibility.
*   **Speed:** Minimal transitions, fast-loading lists.

---

## 13. SECURITY BEST PRACTICES
*   **Firestore Rules:** `allow read, write: if request.auth.uid == resource.data.ownerId`.
*   **App Check:** Prevents unauthorized API access.
*   **Validation:** All inputs sanitized via `validators.dart`.

---

## 14. STATE MANAGEMENT
*   **Riverpod:** Using `StateNotifier` for logic and `Provider` for data streams.
*   **Separation:** UI (View) -> Controller (State) -> Repository (Data) -> DataSource (Source).

---

## 15. DEVELOPMENT PHASES
*   **Phase 1:** Auth, Dashboard, Core Livestock/Crops.
*   **Phase 2:** Finance, Workers, Tasks, Offline Sync.
*   **Phase 3:** AI Scanning, Premium Subscriptions.
*   **Phase 4:** Marketplace, Loans, and Enterprise Scale.

---

## 16. DEPLOYMENT STRATEGY
*   **CI/CD:** GitHub Actions for automated testing and Firebase App Distribution.
*   **Stores:** Staged rollout (Internal -> Beta -> Production).

---

## 17. FUTURE SCALING
*   **Internationalization (i18n):** Support for Zulu, Xhosa, Swahili, and French.
*   **Enterprise:** Sub-accounts for large commercial farms with multiple locations.

---

## 18. CODING STANDARDS
*   **Naming:** PascalCase for Classes, camelCase for variables/functions.
*   **Files:** `feature_name_layer.dart` (e.g., `auth_repository_impl.dart`).
*   **Error Handling:** Use `Either<Failure, Success>` for functional error handling.

---

## 19. FINAL ENGINEERING RECOMMENDATIONS
*   **Performance:** Use `const` constructors everywhere. Avoid heavy logic in `build()` methods.
*   **Sync:** Keep `SyncOperation` payloads small to minimize data usage.
*   **Architecture:** Never bypass the Repository layer to access DataSources.

---
*AgriGo Handbook - Authorized for Internal Use Only*
