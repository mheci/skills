# Apps and games stack defaults

## C# and Unity

- Target modern C# with `<Nullable>enable</Nullable>`. Verify standalone .NET projects with `dotnet format --verify-no-changes`, `dotnet build`, and `dotnet test`.
- In Unity projects, keep every `.meta` file strictly paired whenever creating, moving, renaming, or deleting assets. Keep `Update()` and per-frame hot paths allocation-free using cached component references, object pooling, and non-allocating physics/query APIs.
- Anti-patterns to avoid: `#pragma warning disable`, `[SuppressMessage]`, `<NoWarn>`, `#nullable disable`, unverified null-forgiving `!` operators, `[Ignore]`/`[Skip]` on failing tests, `GetComponent`/`FindObjectOfType`/LINQ allocations inside `Update()`, or empty `catch (Exception) {}` blocks.

## Godot (GDScript)

- Write statically typed GDScript (`var x: Type`, typed parameters, explicit return types, typed arrays/dictionaries).
- Structure scene trees with signal-up and call-down boundaries, keep resources decoupled, and verify project loads and headless test suites with `godot --headless` (plus GUT/GdUnit4 when present).
- Anti-patterns to avoid: `@warning_ignore(...)`, stripping type annotations down to untyped `Variant` to evade type errors, fragile deep `get_node("../../...")` chains across unrelated branches, or per-frame allocations/lookups in `_process`/`_physics_process`.

## Flutter and Dart

- Verify with `dart format --output=none --set-exit-if-changed .`, `dart analyze --fatal-infos`, and `flutter test` (or `dart test`).
- Keep widget trees shallow and composable, use `const` constructors where valid, dispose controllers/streams/subscriptions in `dispose()`, and separate UI, state, and data layers cleanly.
- Anti-patterns to avoid: `// ignore:`, `// ignore_for_file:`, disabling rules in `analysis_options.yaml`, `as dynamic` escapes, `skip: true` on failing tests, or swallowing async errors in unawaited futures.

## Kotlin (JVM, Android, and KMP)

- Use structured concurrency (`CoroutineScope`, explicit dispatchers, cooperative cancellation), non-null types, immutable data classes, and sealed hierarchies for exhaustive `when` handling.
- Verify with Gradle (`./gradlew check test`, plus `ktlintCheck` or `detekt` when configured; use `gradlew.bat` on Windows).
- Anti-patterns to avoid: `@Suppress(...)`, `!!` non-null assertions on unvalidated values, `GlobalScope.launch`, catching `CancellationException` and swallowing it, `@Ignore` on failing tests, or weakening `detekt`/`ktlint`/compiler warning flags.
