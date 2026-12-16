# USMA Debug and Feature Demonstration Report

## 1. How to run the debug file

Open PowerShell in the project folder:

```powershell
cd "C:\Users\Lenovo\Desktop\USMA\USMA"
Set-ExecutionPolicy -Scope Process Bypass
.\tools\usma_debug.ps1 -Full -BuildWeb -ReportPath "docs\debug-output.txt"
```

The script checks the project structure, required assets, Firebase and Cloud Function files, SQLite support, Dart analysis, automated tests, and the production web build. `PASS` means the code or check is present and passed. `WARN` means the check could not run in the current machine environment. `FAIL` means the check found a missing file or a failed command.

For a quick source-only check:

```powershell
.\tools\usma_debug.ps1
```

## 2. Executive status

USMA is a Flutter application with a responsive Flutter Web frontend and a Firebase-backed application architecture. The project has two operating modes:

- **Demo mode:** deterministic in-memory repositories and mock government providers. This is the safe mode for a presentation.
- **Live mode:** Firebase Authentication, Firestore, Firebase Storage, and callable Cloud Functions are selected through `DATA_MODE=live`. Government APIs still require approved credentials and live adapters.

Important honesty labels for a demonstration:

| Area | Current status | What the evaluator should see |
|---|---|---|
| Web landing page | Implemented | Public USMA website at the web root |
| Scholarship catalog | Implemented from bundled JSON | Five MoTA scheme records are loaded from `assets/data/schemes.json` |
| Eligibility | Implemented | Pure Dart rule engine returns eligible, conditionally eligible, ineligible, or incomplete profile |
| Dashboard and application flow | Implemented in demo mode | Seeded student/application data is clearly marked as demo/simulated |
| Document vault | Implemented | File validation and SHA-256 integrity check; Firebase Storage in live mode |
| DigiLocker and government verification | Simulated in demo mode | Mock providers return deterministic data; real endpoints need credentials |
| DBT tracking | Simulated | Stage-by-stage PFMS/bank timeline is demo data unless a live backend is configured |
| Chatbot | Implemented as offline FAQ; optional AI | FAQ works without a key; Gemini mode requires `GEMINI_API_KEY` |
| Multilingual UI | Implemented | English, Hindi, and Odia strings are wired through app locale state |
| SQLite | Implemented for IO platforms | `sqflite` local cache initializes on Android/iOS/desktop; web uses a compatible fallback |
| Push notifications | Roadmap | Dependency exists, but FCM event wiring is not yet claimed as working |

## 3. How scholarship information is extracted

The scholarship catalog is not scraped from a live website at runtime. It is bundled as a versioned, reviewable JSON data source:

```text
assets/data/schemes.json
        |
        | Flutter rootBundle.loadString()
        v
SchemeCatalog
        |
        | json.decode() + MotaSchemeModel.fromMap()
        v
AssetSchemesRepository
        |
        | Riverpod FutureProvider
        v
Scholarship screens and eligibility engine
```

The catalog stores the scheme name, target education level, income limit, eligibility criteria, benefits, application route, FAQs, and verification notes. `SchemeCatalog` caches the parsed list in memory so repeated screen visits do not repeatedly decode the asset.

The five modeled MoTA schemes are:

1. Pre-Matric Scholarship for ST Students
2. Post-Matric Scholarship for ST Students
3. National Scholarship / Top Class Education for ST Students
4. National Fellowship for ST Students
5. National Overseas Scholarship for ST Students

The source attribution and update metadata are stored in the JSON catalog. This design makes the data auditable and prevents an unreliable network response from changing eligibility during a student session.

## 4. How eligibility is calculated

`MoTAEligibilityEngine` receives a student profile, existing awards, and the parsed scheme list. For each scheme it checks:

1. Profile completeness: category, family income, and education level.
2. Existing active/sanctioned/disbursed scholarship conflict.
3. Scheduled Tribe or PVTG community eligibility.
4. Scheme income ceiling.
5. Scheme-specific education and institution rules.
6. Required document completeness.

It returns a structured evaluation containing passed criteria, failed criteria, missing documents, missing profile fields, pending actions, rule counts, and a recommendation. The UI uses that structured result to show a human-readable status instead of simply showing a yes/no answer.

## 5. How each major feature works

### Authentication and routing

`auth_repository.dart` provides demo and Firebase implementations. `app_router.dart` observes the current user and redirects signed-out users to login. Demo login creates a simulated session; live mode uses Firebase Phone Auth.

### Dashboard

`DashboardScreen` combines Riverpod providers for applications, disbursements, documents, deficiencies, schemes, and the current user. In demo mode those providers return seeded records. In live mode repositories query Firebase for the signed-in user.

### Applications

The application state machine moves through draft, submitted, institute verified, state approved, sanctioned, and disbursed states. The uniqueness guard prevents duplicate active applications for the same scholarship.

### Documents

`DocumentUploadService` validates PDF/JPG/PNG extensions and the 2 MB size limit, computes SHA-256 over the file bytes, builds a document model, then delegates storage to the injected repository. In live mode the repository uploads bytes to Firebase Storage and stores the resulting download URL. SHA-256 is an integrity hash, not encryption.

### Verification

The Flutter verification layer has deterministic mock providers for DigiLocker, UIDAI eKYC, AISHE, UDISE+, APAAR, UGC-NTA, NSP, PFMS, and State e-District. The Cloud Function `verifyDocumentOrField` authenticates the caller, routes the verification request, and sends mismatches or upstream errors to a manual-review queue instead of silently blocking the student.

### DBT tracking

The disbursement model represents transaction status, PFMS status, batch numbers, dates, and payment stages. Current demo records are simulated; real PFMS integration requires an approved server-side integration and must never be trusted from the client.

### Chatbot

The offline FAQ engine loads `assets/faq/faq.json`, classifies the question using keywords and context, and returns a localized answer. Gemini is optional and only activates when a build-time API key is provided.

### Local database

`LocalDatabase` uses conditional imports. IO platforms use SQLite through `sqflite` and create `usma_local.db` with an `app_cache` table. Flutter Web uses `local_database_stub.dart` so the web build remains compatible; it provides the same cache API in memory. This is a local cache, not the system of record for scholarship approvals or DBT payments.

## 6. Presentation demo script

1. Open the deployed website and show the landing page.
2. Select **Check eligibility** to show the eligibility workflow.
3. Continue as the simulated demo student and point out the `SIMULATED`/demo labels.
4. Open scholarship schemes and show the five catalog entries.
5. Open eligibility and change income, education level, or category to demonstrate different rule outcomes.
6. Open Documents and explain PDF/JPG/PNG validation plus SHA-256 integrity checking.
7. Open DBT tracking and explain that the visible timeline is a demo PFMS state model.
8. Open the chatbot and ask a question about income limits; show that the offline FAQ answers without an AI key.
9. Run `tools\usma_debug.ps1 -Full -BuildWeb` and show the final PASS/WARN/FAIL summary.

## 7. What is not claimed as fully live

Do not present the mock government adapters, demo DBT records, simulated DigiLocker sync, or optional FAQ/Gemini fallback as live government integrations. The code intentionally labels these boundaries so a reviewer can distinguish implemented application logic from integrations that need official credentials, contracts, and production testing.
