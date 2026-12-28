# Web, JavaScript, TypeScript, and SQL stack defaults

Verified CLI behavior as of 2026-12-28.

## JavaScript and TypeScript (Bun-first)

- Use `bun` across greenfield and existing repos (`bun run`, `bun test`, `bun build`, `bunx`, `bun check`), falling back to `pnpm`/`npm`/`node` only when a project strictly breaks under Bun or must preserve an existing non-Bun lockfile during dependency edits.
- Lean on native Bun APIs (`Bun.serve`, `Bun.sql`, `bun:sqlite`, `Bun.S3Client`, `Bun.redis`, `Bun.file`/`Bun.write`, `Bun.Glob`, `Bun.$`, native TypeScript/JSX/`.env`/YAML) over redundant packages.
- Type-check with `bun check` (built-in multi-core TS checker replacing `tsc --noEmit`; use `tsc --noEmit` only in non-Bun repos or when Bun flags an unsupported `tsconfig` edge case). Use the repo's configured linter when present, defaulting to Biome (`bunx biome check`) or Oxlint (`bunx oxlint`) on greenfield repos.
- Anti-patterns to avoid: `@ts-ignore`, `@ts-expect-error` (outside negative type tests), `@ts-nocheck`, `as any`, blind `as unknown as T`, `biome-ignore`, `eslint-disable`, `oxlint-disable`, `.skip`/`.todo`/`.only` on tests, empty `catch {}` blocks, `process.exit(0)` masking failures, or weakening `tsconfig.json` strict flags.

## React

- Keep state minimal and derived values computed during render rather than synced through `useEffect`.
- Keep effects strictly for external system synchronization (subscriptions, DOM APIs, timers, network with `AbortController` cleanup).
- Prefer composition and small focused components; validate external API/form data at the boundary instead of trusting `as MyType`.
- Anti-patterns to avoid: silencing `react-hooks/exhaustive-deps` warnings, mutating state/props in place, using array indices as keys for dynamic lists, or hiding broken renders behind empty error boundaries.

## React Native and Expo

- Respect the project's Expo SDK and router conventions (`expo-router`, native controls, FlashList/FlatList virtualization for long lists, Reanimated/worklets on the UI thread).
- Keep JS thread hot paths free of heavy synchronous work, avoid inline object/function churn in large list items, and clean up native listeners on unmount.
- Verify with `bun check` (or `tsc --noEmit`), project linter, and real simulator/emulator/device or automated test runs when available.
- Anti-patterns to avoid: shipping `console.log` spam in scroll/gesture handlers, disabling New Architecture/Hermes workarounds blindly, or bypassing native permission/error states silently.

## Cloudflare Workers and Firebase

- Build Cloudflare Workers against Web Standards APIs and `wrangler.jsonc`. Validate locally via `wrangler dev` / `wrangler types` / `wrangler deploy --dry-run`; ask via the question tool before `wrangler deploy` or production resource mutations.
- Run `firebase` commands non-interactively (`--non-interactive`, explicit `--project` when known). Validate with local emulators first; ask via the question tool before `firebase deploy` or live data/rules mutations.
- Anti-patterns to avoid: hardcoding secrets or tokens in `wrangler.jsonc`/code instead of secrets bindings, skipping `--non-interactive` in scripts, or testing only against mocks when local emulators exist.

## SQL (Postgres and SQLite)

- Use parameterized queries everywhere; never interpolate user or dynamic values into SQL strings.
- Keep schema changes in explicit, repeatable migrations and wrap multi-step writes in transactions with clear isolation and constraint enforcement (`NOT NULL`, `FOREIGN KEY`, `UNIQUE`, `CHECK`).
- Run `EXPLAIN ANALYZE` (Postgres) or `EXPLAIN QUERY PLAN` (SQLite) before claiming an index or query optimization helps, and log the before/after numbers in `.agents/benchmarks.md`.
- Anti-patterns to avoid: N+1 query loops inside application code, `SELECT *` in hot application queries, silently catching constraint violations, or running unreviewed destructive migrations (`DROP TABLE`/`ALTER COLUMN`) on shared/prod databases.
