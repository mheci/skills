# Systems, backend, scripting, and container stack defaults

Verified CLI behavior as of 2026-12-28.

## Python (Astral stack + Pixi for native/ML)

- Use `uv` (`uv run`, `uv add`, `uvx`) for pure-Python environments, scripts, and package management; use `pixi` (`pixi run`, `pixi add`, `pixi exec`) when the project needs locked native C/C++, CUDA/cuDNN, or scientific binary dependencies.
- Verify with `uv run ruff check`, `uv run ruff format --check`, `uv run ty check` (or `uvx ty check`), and `uv run pytest` (use `pixi run ...` inside Pixi projects).
- Anti-patterns to avoid: `# noqa`, `# type: ignore`, `# ty: ignore`, `@no_type_check`, `cast(Any, ...)`, `ty check --exit-zero` or `--add-ignore` or `--ignore`, adding `ignore`/`per-file-ignores` in `ruff.toml`/`pyproject.toml`, `@pytest.mark.skip`/`xfail` on broken tests, bare `except:` or `except Exception: pass`, or mutating system Python with `pip install --break-system-packages`.

## Rust

- Verify with `cargo fmt --check`, `cargo clippy --all-targets -- -D warnings`, and `cargo test`.
- Model recoverable failures with `Result`, typed error enums, and `?`.
- Anti-patterns to avoid: `#[allow(...)]` or `#![allow(...)]` (including `warnings`, `dead_code`, `clippy::all`), `#[ignore]` on failing tests, `.unwrap()`/`.expect()` on fallible runtime paths to bypass error handling, or unjustified `unsafe` blocks to evade ownership/type checks.

## Go

- Verify with `gofmt -l .` (empty output), `go vet ./...`, `golangci-lint run` or `staticcheck ./...` when installed, and `go test -race ./...`.
- Wrap errors with context (`fmt.Errorf("...: %w", err)`), pass `context.Context` explicitly for cancellation/timeouts, and close resources with `defer` while checking close errors on writers.
- Anti-patterns to avoid: discarding errors with `_ = fn()`, `//nolint` without asking, `t.Skip()` on broken tests, ignoring data races by dropping `-race`, or leaking goroutines with no shutdown path.

## Zig

- Verify with `zig fmt --check .`, `zig build`, and `zig build test`.
- Propagate error unions explicitly with `try` and pair allocations/resources with `defer` and `errdefer`.
- Anti-patterns to avoid: `_ = fnCall() catch {}`, masking fallible runtime paths with `catch unreachable`, or skipping allocator leak checks (`std.testing.allocator`) in tests.

## C and C++

- Target modern standards (`C17`/`C23`, `C++20`/`C++23`) with `-Wall -Wextra`, `clang-format` and `clang-tidy` when available, and `CMake` + `Ninja` (using `zig cc`/`zig c++` as a portable fallback when Clang/GCC/MSVC is absent).
- Prefer RAII, `std::span`/`std::string_view`, smart pointers, and AddressSanitizer/UBSan in debug tests.
- Anti-patterns to avoid: `#pragma clang/GCC diagnostic ignored`, `#pragma warning(disable: ...)`, `-Wno-*` flags, C-style or `reinterpret_cast` hacks to force incompatible types, `(void)` casts on `[[nodiscard]]` results, or unchecked buffer/integer arithmetic.

## Containers and OCI (Podman and Docker)

- Prefer rootless Podman or Docker, multi-stage builds, minimal/distroless runtime images, non-root `USER`, and pinned base image tags or digests.
- Order layers for cache efficiency (dependency manifests before source copy) and verify images by actually running the container and probing its real entrypoint/health.
- Anti-patterns to avoid: baking secrets or `.env` files into build layers, running production containers as root unnecessarily, using floating `:latest` tags in reproducible builds, or leaving build toolchains in final runtime images.

## Bash and zsh

- Use `#!/usr/bin/env bash` with `set -euo pipefail` (or `#!/usr/bin/env zsh` with `setopt errexit nounset pipefail`), quote variable expansions (`"$var"`), use `[[ ... ]]`, and validate with `shellcheck` and `shfmt -d` when installed.
- Anti-patterns to avoid: `# shellcheck disable=...`, trailing `|| true` or `2>/dev/null` on failing commands, unquoted globs/variables, or removing strict error flags.

## PowerShell 7 (`pwsh`)

- Start scripts with `Set-StrictMode -Version Latest`, `$ErrorActionPreference = 'Stop'`, and `$PSNativeCommandUseErrorActionPreference = $true` (PowerShell 7.4+). Save scripts as UTF-8 without BOM.
- Validate with `Invoke-ScriptAnalyzer` (`PSScriptAnalyzer`) and Pester tests when installed, and check `$LASTEXITCODE` after external native binaries.
- Anti-patterns to avoid: `-ErrorAction SilentlyContinue` or `2>$null` to hide real failures, PowerShell 5.1 `>` UTF-16LE file corruption, unquoted paths with spaces, or relying on interactive aliases (`curl`, `ls`, `cat`, `rm`) in scripts.
