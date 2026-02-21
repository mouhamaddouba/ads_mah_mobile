# AGENTS.md

This file provides guidance to agents when working with code in this repository.

## Build/Test Commands

- Use FVM for Flutter version management (3.35.7): `fvm flutter <command>`
- Run single test: `fvm flutter test test/path/to/test_file.dart`
- Generate code (Hive adapters, envied): `fvm dart run build_runner build --delete-conflicting-outputs`
- Generate localizations: `fvm flutter gen-l10n`

## Architecture Patterns

**GraphQL Field-Based Query Building**: Queries are composed using `GraphQLField` classes in `lib/app/graph_ql/*/fields/`. Each field file exports static field definitions that are assembled into queries. Do NOT write raw GraphQL strings - use the field composition pattern in `graph_ql_ads_queries.dart` etc.

**Controller Lifecycle**: Controllers extend `AutoDisposeNotifier` and MUST implement lifecycle hooks: `ref.onResume()`, `ref.onCancel()`, `ref.onDispose()` within the `build()` method. See `HomeController` for the pattern.

**Singleton Services**: `ApiCaller` and `GraphQLService` use singleton pattern accessed via `getInstance({required Ref ref})`. Always get instances through these static methods, not direct instantiation.

**Hive Local Storage**: Local data sources extend `AppLocalDataSource<T>` and manage Hive boxes. Boxes must be explicitly opened/closed. Use `AppHiveUtils` for box operations and `AppHiveBoxesOpeners` for initialization.

**Feature Organization**: Features starting with `@` (e.g., `@application`) are shared application-level features, not scoped to a single domain.

## Code Style (from analysis_options.yaml)

- Use single quotes, trailing commas required, 150 char line width
- Prefer final fields and locals
- Avoid print statements (use AppLogUtils instead)
- Strict inference and raw types enabled

## Testing

- Tests use `flutter_test` framework
- Test files mirror lib/ structure under test/ directory
- Use `group()` for organizing related tests
- Mock dependencies using `mockito` or similar when needed

## Environment Configuration

- Environment variables defined in `.env` files, accessed via `EnvConfigs` class
- Flavor/env passed via compile-time flags: `--dart-define=flavor=tarboosh --dart-define=env=production`
- Custom headers required: `EnvConfigs.headerApplicationKey` with `EnvConfigs.headerApplicationValue`

## Localization

- ARB files in `lib/l10n/`, generated in `lib/l10n/localizations/`
- Access translations via `AppLocalizations.of(context).key`
- Untranslated messages tracked in `untranslated_messages.txt`

## HTTP Overrides (Development Only)

- `MyHttpOverrides` in `main.dart` accepts all SSL certificates - remove before production
