# SHADOW — AI-Powered Digital Fraud Intelligence

> **Detect. Understand. Prevent.**

[![Flutter](https://img.shields.io/badge/Flutter-3.50.3-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.14.3-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Serverpod](https://img.shields.io/badge/Serverpod-4.2.0-DC143C)](https://serverpod.dev)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Embedded%20%2F%20Managed-336791?logo=postgresql&logoColor=white)](https://www.postgresql.org)
[![Gemini AI](https://img.shields.io/badge/Gemini%20API-gemini--3.5--flash--lite-8E75B2)](https://ai.google.dev)

**SHADOW** is a full-stack, bilingual (**English** & **Hindi**) digital fraud intelligence platform built with **Flutter**, **Serverpod 4**, **PostgreSQL**, and the **Google Gemini API**. It helps users inspect suspicious SMS, WhatsApp messages, and URLs, understand red flags in plain language, track community-reported scams, and take immediate recovery action using verified Indian cybercrime reporting channels.

Repository: [github.com/Himanshu123-creater/SHADOW](https://github.com/Himanshu123-creater/SHADOW)

---

## Table of Contents

- [Problem Statement & Objectives](#problem-statement--objectives)
- [Key Features](#key-features)
- [Technology Stack](#technology-stack)
- [System Architecture](#system-architecture)
- [Repository Structure](#repository-structure)
- [Prerequisites](#prerequisites)
- [Local Setup & Installation](#local-setup--installation)
- [API Configuration (`SHADOW_API_URL`)](#api-configuration-shadow_api_url)
- [Testing & Verification](#testing--verification)
- [Security, Authentication & Privacy](#security-authentication--privacy)
- [Development & Deployment Status](#development--deployment-status)
- [Responsible AI & Safety Disclaimers](#responsible-ai--safety-disclaimers)
- [India Cyber-Fraud Emergency Reporting](#india-cyber-fraud-emergency-reporting)

---

## Problem Statement & Objectives

### The Real-World Problem
Digital payment adoption and mobile messaging have led to a surge in social-engineering fraud—including fake bank KYC suspension SMS messages, UPI collect/QR traps, remote-access app scams, fake Telegram/job task schemes, and "digital arrest" impersonation calls. Victims often struggle to:
1. Identify subtle linguistic urgency or deceptive URL structures before clicking or sharing OTPs.
2. Access clear, bilingual (**English / Hindi**) explanations of *why* a message or link is risky.
3. Know the exact emergency steps and evidence needed when reporting fraud in India.

### Objectives & Proposed Solution
SHADOW addresses these gaps with a unified, dark cybersecurity command-center experience (**Crimson Red + Deep Black** theme with responsive Desktop, Tablet, and Mobile layouts):
- **Server-Side AI Inspection:** Uses Google Gemini (`gemini-3.5-flash-lite`) strictly on the Serverpod backend to return structured, advisory risk assessments (`LOW`, `MEDIUM`, `HIGH`), scam categories, warning signs, explanations, and safety actions in English or Hindi.
- **Persistent PostgreSQL Intelligence:** Stores user-scoped scan history, community scam reports, and isolated benchmark evaluations in PostgreSQL.
- **Actionable Recovery Guidance:** Provides an interactive, bilingual Scam Response Assistant tailored to 8 real-world scam scenarios with India's official reporting channels (`1930`, `cybercrime.gov.in`, `112`, `sancharsaathi.gov.in`).

---

## Key Features

| Module | Description | Backend / Storage |
| :--- | :--- | :--- |
| **1. Dashboard** | Command center displaying real-time PostgreSQL scan totals, risk distribution chart, latest benchmark accuracy/F1 summary, sanitized recent scan activity (without raw message text), and recent community reports. | `DashboardEndpoint` (`scam_scan_record`, `community_report`, `benchmark_run`) |
| **2. AI Scam Scanner** | Analyzes suspicious SMS, WhatsApp, or email text with an animated radar scanner (`CyberRadarScanner`), English/Hindi toggle, sample prompts, risk gauge, detected warning signs, and recommended safety actions. | `ScamEndpoint.analyzeScam` → `GeminiScamAnalyzer` → PostgreSQL |
| **3. Link Inspector** | Inspects URLs without opening them—rendering scheme, host, and path breakdown alongside server-side Gemini phishing analysis in English or Hindi. | `ScamEndpoint.analyzeScam` (`scanType: 'link'`) → PostgreSQL |
| **4. Community Intelligence** | Category-filtered feed of community-submitted scam patterns (`UPI / Payment`, `Banking / KYC`, `Phishing Link`, `Job / Task Scam`, `Impersonation`) with live PostgreSQL statistics and authenticated report submission. | `CommunityEndpoint` (`community_report`) |
| **5. Scam Response Assistant** | Interactive bilingual (`EN` / `HI`) recovery platform featuring India Emergency Actions (`1930`, `112`, `cybercrime.gov.in`, `sancharsaathi.gov.in`), 8 smart scam triage scenarios, an 8-item interactive Evidence Checklist, and checkable Personalized Recovery Playbooks. | Client-side verified guidance (`ResponseAssistantData`) |
| **6. Scan History** | User-scoped PostgreSQL log of past message and link scans with type filters (`All`, `Messages`, `Links`), detail inspection sheet, refresh, and user-scoped clear. | `ScamEndpoint.getScanHistory`, `ScamEndpoint.clearScanHistory` |
| **7. Testing Lab** | Admin-restricted evaluation console to run labeled scam test suites sequentially with rate-limit pacing and exponential-backoff retries (`1s, 2s, 4s`), computing evaluated accuracy, completion rate, precision, recall, F1 score, FP/FN, category charts, and EN vs HI comparison—completely isolated from `scam_scan_record`. | `BenchmarkEndpoint` (`benchmark_run`, `benchmark_case_result`) |

---

## Technology Stack

- **Frontend:** Flutter `3.50.3` & Dart `3.14.3` (Material 3, responsive Desktop sidebar / Tablet `NavigationRail` / Mobile bottom navigation, custom `CyberWallpaper` `CustomPainter`, `serverpod_flutter`, `serverpod_auth_idp_flutter`)
- **Backend:** Serverpod `4.2.0` (Dart RPC endpoints, `serverpod_auth_idp_server` JWT + Email IDP authentication, `SlidingWindowRateLimiter`)
- **Database:** PostgreSQL (`serverpod_embedded_postgres` for local development & integration tests; managed PostgreSQL with SSL for staging/production)
- **AI Engine:** Google Gemini API (`gemini-3.5-flash-lite`) via server-side HTTPS REST with structured JSON schema output

---

## System Architecture

```mermaid
flowchart TD
    UI["Flutter App (shadow_app)<br/>Web / Desktop / Mobile"] -->|Serverpod RPC + Auth| Auth["Serverpod Auth<br/>(EmailIdp & JWT)"]
    UI -->|Authenticated RPC| ScamEP["ScamEndpoint"]
    UI -->|Authenticated RPC| DashEP["DashboardEndpoint"]
    UI -->|Public Read / Auth Write| CommEP["CommunityEndpoint"]
    UI -->|Admin Key Protected| BenchEP["BenchmarkEndpoint"]

    ScamEP -->|Rate Limit + Prompt| Gemini["GeminiScamAnalyzer<br/>(gemini-3.5-flash-lite)"]
    BenchEP -->|Sequential + Retries| Gemini
    Gemini -->|HTTPS x-goog-api-key| GoogleAI["Google Gemini API"]

    ScamEP -->|User-Scoped R/W| PG[("PostgreSQL Database")]
    DashEP -->|Sanitized Aggregates| PG
    CommEP -->|Reports & Stats| PG
    BenchEP -->|Isolated Benchmark Tables| PG
```

---

## Repository Structure

```text
SHADOW/
├── .gitignore                                  # Root ignore rules (secrets, .serverpod, build, .dart_tool)
├── README.md                                   # Project documentation
├── shadow_app/                                 # Main Flutter frontend application
│   ├── lib/
│   │   ├── data/
│   │   │   ├── benchmark_cases.dart            # Labeled EN/HI benchmark suites for Testing Lab
│   │   │   └── response_assistant_data.dart    # Bilingual 8-scenario playbooks & evidence checklist
│   │   ├── models/
│   │   │   └── shadow_models.dart              # Client-side view models & Serverpod mappers
│   │   ├── screens/
│   │   │   ├── community_screen.dart           # Community Intelligence feed & submission dialog
│   │   │   ├── dashboard_screen.dart           # Command center, charts & PostgreSQL telemetry
│   │   │   ├── link_inspector_screen.dart      # URL inspection & structure breakdown
│   │   │   ├── response_assistant_screen.dart  # Bilingual Scam Response Assistant
│   │   │   ├── scam_scanner_screen.dart        # AI Scam Scanner (SMS/WhatsApp)
│   │   │   ├── scan_history_screen.dart        # User-scoped scan history log
│   │   │   └── testing_lab_screen.dart         # Admin Testing Lab UI
│   │   ├── services/
│   │   │   └── shadow_api_service.dart         # Serverpod client gateway, auth & state management
│   │   ├── theme/
│   │   │   └── shadow_theme.dart               # Crimson Red + Deep Black design tokens
│   │   ├── utils/
│   │   │   └── external_link_launcher*.dart    # Safe portal / tel: launcher (web + stub)
│   │   ├── widgets/
│   │   │   ├── cyber_wallpaper.dart            # Live animated crimson particle/grid CustomPainter
│   │   │   ├── shadow_shell.dart               # Responsive navigation shell & auth controls
│   │   │   └── shadow_widgets.dart             # Glassmorphic cards, radar scanner & charts
│   │   └── main.dart                           # App entry point
│   ├── test/
│   │   └── widget_test.dart                    # Desktop, Mobile, Tablet & Reduced Motion widget tests
│   └── pubspec.yaml
└── shadow_backend/                             # Serverpod 4.2.0 workspace
    ├── pubspec.yaml                            # Dart workspace definition
    ├── shadow_backend_client/                  # Generated Serverpod Dart client package
    ├── shadow_backend_flutter/                 # Generated Serverpod starter Flutter package (workspace member)
    └── shadow_backend_server/                  # Serverpod server, models, migrations & tests
        ├── bin/main.dart                       # Server entry point
        ├── config/
        │   ├── development.yaml                # Local embedded PostgreSQL config (port 8090)
        │   ├── test.yaml                       # Dynamic-port embedded test PostgreSQL config
        │   ├── staging.yaml                    # Staging template (placeholder hosts)
        │   ├── production.yaml                 # Production template (placeholder hosts, SSL enabled)
        │   └── passwords.yaml                  # Local secrets file (gitignored, not committed)
        ├── lib/
        │   ├── server.dart                     # Serverpod initialization & auth setup
        │   └── src/
        │       ├── auth/                       # EmailIdpEndpoint & JwtRefreshEndpoint
        │       ├── community/                  # CommunityReport model, CommunityStatistics & endpoint
        │       ├── dashboard/                  # DashboardSummary, RecentScanSummary & endpoint
        │       ├── scam/                       # ScamScanRecord, GeminiScamAnalyzer & ScamEndpoint
        │       ├── security/                   # SlidingWindowRateLimiter
        │       └── testing/                    # BenchmarkRun, BenchmarkCaseResult & BenchmarkEndpoint
        ├── migrations/                         # PostgreSQL schema migrations
        └── test/integration/                   # Serverpod integration tests (withServerpod)
```

---

## Prerequisites

- **Flutter SDK:** `>= 3.50.x` (includes Dart `3.14.x`)
- **Serverpod CLI:** `4.2.0` (`dart pub global activate serverpod_cli`)
- **Google Chrome** (for running/testing Flutter Web)
- **Google Gemini API Key** (for live AI scam analysis on the backend)
- *(No separate PostgreSQL or Docker installation is required for local development; Serverpod `4.2.0` bundles `serverpod_embedded_postgres`.)*

---

## Local Setup & Installation

### 1. Clone the Repository
```powershell
git clone https://github.com/Himanshu123-creater/SHADOW.git
cd SHADOW
```

### 2. Backend Setup & Database Migrations
Navigate to the Serverpod server directory:
```powershell
cd shadow_backend\shadow_backend_server
dart pub get
```

Configure your local server secrets in `shadow_backend\shadow_backend_server\config\passwords.yaml` (gitignored) under `development:`:
```yaml
development:
  # ...existing generated database/JWT keys...
  geminiApiKey: 'YOUR_GEMINI_API_KEY'
  # Optional: protect Testing Lab in development mode
  # testingLabKey: 'YOUR_ADMIN_TESTING_KEY'
```
*(Alternatively, set the `GEMINI_API_KEY` and `SHADOW_TESTING_LAB_KEY` environment variables.)*

If you modify any `.spy.yaml` models or endpoints, regenerate Serverpod code and migrations:
```powershell
serverpod generate
serverpod create-migration
```

Apply all PostgreSQL migrations and start the Serverpod server:
```powershell
# Apply migrations and exit (optional verification step)
dart bin/main.dart --role maintenance --apply-migrations

# Start the API server (port 8080) and embedded PostgreSQL (port 8090)
dart bin/main.dart --apply-migrations
```

### 3. Flutter Frontend Setup & Execution
Open a new terminal in `shadow_app`:
```powershell
cd shadow_app
flutter pub get
flutter run -d chrome
```

To build a release web bundle:
```powershell
flutter build web
```

---

## API Configuration (`SHADOW_API_URL`)

The Flutter client reads the backend URL from the `SHADOW_API_URL` compile-time Dart define in [shadow_api_service.dart](file:///C:/Users/Himanshu/Documents/SHADOW/shadow_app/lib/services/shadow_api_service.dart), defaulting to `http://localhost:8080/`:

```powershell
# Local development (default)
flutter run -d chrome

# Custom or remote Serverpod endpoint
flutter run -d chrome --dart-define=SHADOW_API_URL=https://api.yourdomain.com/
flutter build web --dart-define=SHADOW_API_URL=https://api.yourdomain.com/
```

---

## Testing & Verification

### Backend Integration Tests (`shadow_backend_server`)
Uses Serverpod's `withServerpod` harness with embedded PostgreSQL and mocked Gemini HTTP clients (no live Gemini quota consumed):
```powershell
cd shadow_backend\shadow_backend_server
dart test
```
Covers:
- `scam_endpoint_test.dart` — unauthenticated blocking, input validation, missing API key handling, per-user scan history isolation, cross-user deletion protection, and per-user rate limiting.
- `community_endpoint_test.dart` — unauthenticated `submitReport` blocking, input validation, PostgreSQL persistence, category filtering, lookup by ID, statistics, and rate limiting.
- `dashboard_endpoint_test.dart` — unauthenticated blocking, user-scoped counts, and sanitized `RecentScanSummary` serialization (verifying raw `inputText` is excluded).
- `benchmark_endpoint_test.dart` — HTTP `503` and `429` retries, permanent HTTP `400` non-retry, exhausted retries, separated classification accuracy vs completion rate, and isolation from `scam_scan_record`.
- `greeting_endpoint_test.dart` — starter endpoint smoke test.

### Frontend Static Analysis, Widget Tests & Web Build (`shadow_app`)
```powershell
cd shadow_app
flutter analyze
flutter test
flutter build web
```
Covers:
- Desktop (`1280x800`), Mobile (`390x844`), and Tablet (`768x1024`) responsive layouts across all 7 screens.
- Reduced-motion preference (`MediaQueryData(disableAnimations: true)`) for `CyberWallpaper`.
- Interactive flows for AI Scam Scanner, Link Inspector, Community Intelligence submission, bilingual Scam Response Assistant (`EN` / `HI`), Scan History, and Testing Lab.

---

## Security, Authentication & Privacy

- **Server-Only API Keys:** `GEMINI_API_KEY` is read exclusively on the server via `session.passwords['geminiApiKey']` or `Platform.environment['GEMINI_API_KEY']` and sent in the `x-goog-api-key` header. Zero API keys or secrets exist in `shadow_app`.
- **Authentication:** `ScamEndpoint` and `DashboardEndpoint` enforce `requireLogin => true` via Serverpod JWT + `EmailIdpEndpoint`. `CommunityEndpoint.submitReport` requires an authenticated `userIdentifier`.
- **User-Scoped Data Isolation:** `scam_scan_record` stores `userId`; `getScanHistory` and `clearScanHistory` filter strictly by the authenticated user's ID.
- **Dashboard Sanitization:** `DashboardSummary.recentScans` returns `RecentScanSummary` (category, type, risk level, language, timestamp) and never serializes raw `inputText`.
- **Rate Limiting:** `SlidingWindowRateLimiter` limits `ScamEndpoint.analyzeScam` (15 requests/minute/user) and `CommunityEndpoint.submitReport` (5 reports/5 minutes/user).
- **Testing Lab Access Control:** `BenchmarkEndpoint` blocks `production` and `staging` unless `testingLabKey` / `SHADOW_TESTING_LAB_KEY` is configured and matched.
- **Secret Hygiene:** Root and server `.gitignore` files exclude `passwords.yaml`, `.env`, `.serverpod/`, `build/`, `.dart_tool/`, and database files.

---

## Development & Deployment Status

- **Completed Locally:**
  - Full-stack Flutter frontend (`shadow_app`) with Crimson Red + Deep Black theme and live `CyberWallpaper`.
  - Serverpod `4.2.0` backend (`shadow_backend_server`) with PostgreSQL migrations, Gemini AI integration, P0 authentication/isolation/rate-limiting, Community Intelligence persistence, real-time Dashboard telemetry, and isolated Testing Lab.
  - Automated backend integration tests (`17/17` passing) and Flutter widget tests (`4/4` passing) + `flutter analyze` and `flutter build web`.
- **Pending for Production Deployment:**
  - **Serverpod Cloud deployment has not been completed yet.**
  - Before deploying publicly, replace `examplepod.com` placeholders in `production.yaml` / `staging.yaml`, configure `allowedOrigins` and `authCookie`, supply production secrets via Serverpod Cloud Secrets, add moderation (`status` filtering) for community reports, and back `SlidingWindowRateLimiter` with Redis for multi-instance deployments.

---

## Responsible AI & Safety Disclaimers

- **Advisory Only:** SHADOW's Gemini AI analysis is strictly advisory and **cannot guarantee 100% certainty**. Absence of detected indicators does not prove a message or URL is safe.
- **No Financial Recovery Guarantees:** The Scam Response Assistant provides structured guidance only and cannot guarantee recovery of lost funds.
- **Never Share Credentials:** SHADOW will **never** ask you to enter an OTP, UPI PIN, netbanking password, CVV, or full card number.

---

## India Cyber-Fraud Emergency Reporting

If you are in India and suspect or experience digital fraud:

| Channel | Purpose | Contact / Portal |
| :--- | :--- | :--- |
| **National Cyber Crime Helpline** | Report financial cyber fraud immediately (24x7) and contact your bank's official fraud desk to freeze compromised accounts/cards/UPI | **Dial `1930`** |
| **National Cyber Crime Reporting Portal** | File formal online cybercrime complaints with transaction IDs and screenshots | **[cybercrime.gov.in](https://cybercrime.gov.in)** |
| **National Emergency Number** | Immediate physical danger or urgent police assistance | **Dial `112`** |
| **Sanchar Saathi — Chakshu** | Report suspected fraud calls, SMS, and WhatsApp communications | **[sancharsaathi.gov.in](https://sancharsaathi.gov.in)** |
