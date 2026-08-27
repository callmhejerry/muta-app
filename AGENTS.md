# AGENTS.md — Project Rules for AI Coding Agents

## Project Overview
- Flutter app using **Feature-first Clean Architecture**
- State management: **flutter_bloc** (Cubit preferred for simple cases, Bloc for complex event-driven flows)
- Navigation: **go_router** with **typed routes** (go_router_builder or typed GoRoute)
- Models / Entities: **Freezed** + **json_serializable**
- Dependency injection: **get_it** + **injectable** (or pure constructor injection)
- Testing: unit + bloc_test + widget + integration tests required for every feature

## Architecture Rules (Strict)

### Folder Structure (Feature-first)
lib/
core/                     # shared utilities, theme, errors, network, di
features/
<feature_name>/
data/
datasources/
models/             # Freezed DTOs (*.freezed.dart, *.g.dart)
repositories/       # implementations
domain/
entities/           # Freezed pure entities
repositories/       # abstract interfaces
usecases/
presentation/
bloc/ or cubit/
pages/
widgets/
<feature_name>.dart   # barrel file


### Dependency Rule
- `presentation` → `domain` ← `data`
- Domain layer must have **zero** Flutter, Dio, or external package imports (except freezed/equatable if needed).
- Never put business logic in widgets or pages.
- Never call repositories directly from UI — always go through UseCases (or at least through Bloc/Cubit).

### State Management
- Prefer **Cubit** for simple state.
- Use **Bloc** when you have clear events and complex transitions.
- Always use `Equatable` / Freezed for states and events.
- Emit new state objects — never mutate.
- Use `BlocProvider` / `MultiBlocProvider` at the correct scope. Prefer feature-level providers.
- Never use `BuildContext` across async gaps without checking `mounted` / `context.mounted`.

### Navigation
- Use **typed GoRouter** routes only.
- Define routes in a central router file + feature route modules.
- Never use raw string paths in code.
- Handle deep links and auth redirects properly.

### Models & Serialization
- All entities and DTOs must be Freezed classes.
- Separate domain entities from data models when they differ.
- Use `fromJson` / `toJson` only in the data layer.

### Testing Requirements (Non-negotiable)
For every new feature or significant change:
1. Unit tests for UseCases and Repositories
2. Bloc/Cubit tests with `bloc_test`
3. Widget tests for important UI
4. At least one integration / golden test for critical flows when relevant

Commands the agent must run before considering work done:
```bash
flutter analyze
dart format .
flutter test