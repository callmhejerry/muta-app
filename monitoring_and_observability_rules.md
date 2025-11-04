# MONITORING AND OBSERVABILITY RULES

**Purpose:**
This document tells an AI-assisted coding agent exactly how to implement monitoring and observability in the Flutter app using **Sentry** (primary) and optional Crashlytics for parity. It defines required behaviors, coding patterns, configuration, privacy rules, tests, and acceptance criteria so implementations are consistent, safe, and production-ready.

---

## 1. High-level goals
- Capture high-value signals: crashes, handled exceptions, network failures, performance traces (startup, important flows), and contextual breadcrumbs.  
- Keep logs structured and queryable (key/value extras).  
- Avoid sending raw PII or secrets. Sanitize and/or hash identifiers.  
- Make instrumentation environment-aware (dev / staging / prod) and CI-friendly.  
- Provide traceability between mobile and backend via correlation IDs.

---

## 2. Configuration & initialization (required)
- Use `Sentry` as primary provider. Initialize Sentry at app startup in `main()` using `SentryFlutter.init(...)`.
- Read `FLAVOR` and `SENTRY_DSN` from `--dart-define` (CI will inject production DSN). Default `FLAVOR` to `dev`.
- Only enable Sentry fully in `prod`. In `staging` enable sampled events (lower volume), and in `dev` disable or keep minimal logging.
- Add `appVersion` and `buildNumber` to the Sentry `release` and `environment` fields.
- Ensure `FlutterError.onError` and `PlatformDispatcher.instance.onError` funnel into Sentry and the local logger.

**CI note:** use GitHub Actions / CI to inject `--dart-define=SENTRY_DSN=***` and `--dart-define=FLAVOR=prod` for release builds. Do NOT hardcode DSNs.

---

## 3. AppLogger contract (required)
- Provide a single `AppLogger` abstraction the app uses (levels: `d`, `i`, `w`, `e`).
- `AppLogger` must:  
  - Merge `globalMeta` (appVersion, flavor, device info) with call-local `meta`.  
  - Sanitize `meta` (mask/hash emails, phones, tokens).  
  - Attach `meta` to Sentry events via `scope.setExtra(key, value)` or `scope.setTag(key, value)` where appropriate.  
  - Convert structured meta into Crashlytics custom keys if Crashlytics enabled.  
  - Be asynchronous where it performs network calls (Sentry capture); do not block UI.

---

## 4. PII & sanitization rules (mandatory)
- Never send raw PII or auth tokens. Keys containing `email`, `phone`, `token`, `password`, `ssn`, `card` must be masked or hashed before sending.
- For identifiers (userId, sessionId), send a deterministic hash (HMAC-SHA256) if possible; the HMAC key is provided by CI via `--dart-define=LOG_KEY` or agent should use a one-way mask if secret not available.
- Truncate large strings over 1000 characters and do not include full request/response bodies by default.
- On doubt, redact.

---

## 5. Network instrumentation (required)
- Instrument every outgoing request with a network interceptor/wrapper. Supported implementations: `Dio` interceptor (preferred) and `http.BaseClient` wrapper (fallback).
- The interceptor must:  
  - Generate `X-Request-Id` (UUID v4) and set both `X-Request-Id` and `X-Correlation-Id` headers.  
  - Record `startTime` and compute `durationMs`.  
  - Capture: `method`, `endpoint` (path only), `status`, `durationMs`, `requestId`, `retryCount`, `cached` flag.  
  - Store a small sanitized `requestSample` and `responseSample` (truncate to 1000 chars). Only include bodies for errors or when sampled.  
  - Emit a Sentry breadcrumb for request start and response/error with the above meta.  
  - Log the meta to `AppLogger` (level `i` for success, `e` for error).  
- Ensure backend echoes `X-Request-Id` so SRE can join frontend/backend traces.

---

## 6. Performance tracing (required)
- Use Sentry Performance to create transactions/spans for:  
  - Cold app startup (app launch → first meaningful frame).  
  - Major user flows: login, checkout, file upload, heavy sync.  
  - Long-running async operations (image processing, large JSON parsing).  
- Start a transaction at flow start and finish it at flow end; attach relevant `meta` and `requestId` values to the transaction.
- Sample spans in staging; in prod sample to control cost but always capture spans for errors.

---

## 7. Breadcrumbs & contextual data (required)
- Add Sentry breadcrumbs for:  
  - Navigation (enter/exit key screens).  
  - Network requests (start, response, error).  
  - User actions (tap critical buttons like "purchase").  
  - Feature flag changes and experiment assignments.  
- Use `scope.setTag` for small frequently-queried attributes (e.g., `flavor`, `appVersion`, `os`, `deviceModel`) and `scope.setExtra` for more verbose structured metadata.

---

## 8. Sampling & volume control (required)
- Implement a config-driven sampling policy:  
  - Prod: `tracesSampleRate` default 0.05 (5%) or lower; always capture if error.  
  - Staging: 0.2 (20%) to get more data.  
  - Dev: 0.0 or 0.01.  
- Provide a runtime toggle (via remote config / dart-define) for emergency increased sampling.

---

## 9. Alerts, dashboards & SLOs (required)
Agent must add a README section and a recommended alert list (copyable). Minimum alerts to create:  
- Crash-free users drop > 3% (24h).  
- New top crash > 10 occurrences/hour.  
- API error rate > 5% for 15 minutes for key endpoints (login/checkout).  
- P95 latency for checkout/login increases > 2× baseline for 30 minutes.  

Define SLOs for key flows (example):  
- `/login` success rate >= 99.5% (30d rolling).  
- 99% crash-free users (7d rolling).

---

## 10. Testing & verification (required)
- Unit tests: logger sanitization logic and `withMeta` merging must be unit tested.  
- Integration tests: instrument a smoke test build that triggers a test error and verify it reaches Sentry with expected extras (use a staging DSN).  
- Manual QA: verify Sentry shows breadcrumbs for a reproduced crash that includes network breadcrumb and `requestId`.

---

## 11. Developer ergonomics & usage patterns (required)
- Always use `AppLogger` — do not `print` directly.  
- Use `AppLogger.withMeta(...)` when instrumenting a screen or a complex flow so all logs in the scope carry that meta.  
- Standardize metadata keys: `requestId`, `correlationId`, `userId` (hashed), `screen`, `endpoint`, `durationMs`, `status`, `appVersion`, `flavor`, `os`, `deviceModel`.

---

## 12. PR / commit acceptance criteria for monitoring changes (required)
Every PR that modifies or adds instrumentation must include:  
- A short description of what was added and why.  
- Unit tests for sanitization and logger merging.  
- Screenshots or a short video showing a test event in Sentry (staging DSN) with correct extras.  
- `--dart-define` notes for CI (what variables to set).  
- A CHANGELOG entry under `Observability` category.

---

## 13. Security & compliance (mandatory)
- Confirm with legal/privacy before sending any unique national identifiers or personal financial data.  
- Retention: set event/attachment retention according to company's policy.  
- Ensure DSNs and secrets are stored in CI secrets manager and never committed.

---

## 14. Optional: Crashlytics parity (recommended)
- If Crashlytics is used in parallel: set Crashlytics custom keys from sanitized meta for each important log.  
- Keep Sentry as primary for traces & rich context; Crashlytics as secondary for release-specific crash reports if desired.

---

## 15. Example checklist for the agent (executable)
- [ ] Add `SentryFlutter` init to `main()` and wire `FlutterError.onError` + `PlatformDispatcher.instance.onError`.  
- [ ] Implement `AppLogger` per contract and unit tests for sanitization.  
- [ ] Add `Dio` interceptor or `http.BaseClient` wrapper with requestId and breadcrumbs.  
- [ ] Add Sentry performance transactions for startup and one major flow (e.g., login).  
- [ ] Add runtime sampling config via dart-define / remote config.  
- [ ] Add README section with recommended alerts and SLOs.  
- [ ] Provide a staging smoke test and demonstrate an event in Sentry.

---

## 16. Where to put artifacts
- Code: `lib/core/observability/` (or similar), with `app_logger.dart`, `sentry_init.dart`, `dio_observability_interceptor.dart`.  
- Tests: `test/observability/` for sanitization and integration smoke test helpers.  
- Docs: add this file to repo root as `MONITORING_AND_OBSERVABILITY_RULES.md` and add a short summary to `README.md` under Observability.

---

If anything here is unclear, the agent should default to "safer": redact more rather than less, sample more conservatively, and require an explicit configuration change to widen sampling or add additional keys.


---

## 17. Log Key — definition, format & usage

**Purpose:** Provide a standard, lightweight tag attached to logs, breadcrumbs, and Sentry events so agents and developers can filter and group observability data consistently.

**Definition & format**
- A `log_key` is a short lowercase string using `snake_case` (max 32 chars) composed of `module` or `feature` and optionally an environment suffix. Examples: `api_call`, `auth_event`, `checkout_prod`, `network_staging`.
- Allowed characters: `a-z`, `0-9`, and `_`.

**Where to set**
- Default value is provided at module initialization (e.g., interceptor, auth service). Example: `ObservabilityDioInterceptor(logKey: 'api_call')`.
- Agents must also include a global app-level key in `globalMeta` (e.g., `app_log_key: 'student_app'`) to identify the app/build.

**How to attach**
- Add `log_key` as a Sentry tag: `scope.setTag('log_key', 'api_call')` for fast filtering.  
- Also add `log_key` as a breadcrumb `category` and include it in structured `meta` so it appears in Crashlytics if used.

**Usage rules (agent enforcement)**
- Each module must pick a single `log_key` and reuse it for all logs and breadcrumbs originating from that module.  
- Do not use a dynamic free-text `log_key` (no user-entered values).  
- `log_key` must never contain PII or secrets.

**CI / runtime configuration**
- Optionally allow overriding or prefixing via `--dart-define=LOG_KEY_PREFIX=teamA_` for multi-app mono-repo setups.  
- The agent should read `LOG_KEY_PREFIX` at init and apply it to module keys if present (e.g., `teamA_api_call`).

**Examples**
```dart
// At interceptor init
final dio = Dio();
dio.interceptors.add(ObservabilityDioInterceptor(logKey: 'api_call', enableSentry: true));

// When logging
Sentry.configureScope((scope) {
  scope.setTag('log_key', 'api_call');
});
AppLogger.i('Request completed', {'endpoint': '/login', 'log_key': 'api_call'});
```

**PR checks**
- New instrumentation PRs must include the `log_key` chosen and a short justification in the PR description.  
- CI lint can check `log_key` length and allowed characters if desired.

---

_End of rules._

