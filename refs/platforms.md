# Platforms, shells, and per-OS guardrails

Reference for FHS Linux (Arch, Debian) and native Windows 11. Read before running non-trivial shell commands, writing cross-platform scripts, or installing dependencies.

## Package and environment priority

1. Respect the repo manifest first: `mise.toml`, `pixi.toml`, `pyproject.toml`/`uv.lock`, `package.json`/`bun.lock`, `Cargo.toml`, `go.mod`.
2. Default to `mise` for language runtimes, dev CLIs, and API/agentic toolchains across Linux and Windows 11.
3. Default to `pixi` when a project needs locked native C/C++, CUDA/cuDNN, scientific Python, or heavy shared-library environments.
4. Keep packages in userland first. Use host system managers (`sudo pacman -S --needed`, `sudo apt-get install -y`, `winget install`) autonomously only when a required system-level library, header, or build tool cannot come cleanly from userland.

## FHS Linux (Arch and Debian)

- Use `#!/usr/bin/env bash` or `#!/usr/bin/env zsh` with `set -euo pipefail`. Never hardcode `/bin/bash` or OS user home paths; use `~` or repo-relative paths.
- Keep cross-platform scripts and configs in UTF-8 without BOM and LF line endings.
- Prefer non-interactive flags on package and CLI invocations (`apt-get -y`, `pacman --noconfirm --needed`, `DEBIAN_FRONTEND=noninteractive`).

### Linux command anti-patterns to avoid

- Appending `|| true` or `|| :` to mask failing build, test, or check commands.
- Redirecting errors into oblivion (`2>/dev/null`) on commands whose failure matters.
- Dropping `set -euo pipefail` or `set -e` to push a broken script past an error.
- Running `pip install --break-system-packages` or mutating system Python when `uv` or `pixi` is available.
- Using `rm -rf` on unquoted or unchecked variables (`rm -rf $dir/*`); always quote (`rm -rf "${dir:?}"/...`) and stay inside the workspace.
- Assuming `grep -P`, GNU `sed -i`, or non-portable flags without verifying the host binary.

## Native Windows 11

- Detect the active shell before running syntax. Check `$PSVersionTable.PSVersion.Major` if unsure.
- Do not assume POSIX `&&`/`||` chaining or POSIX utilities (`head -n`, `tail -n`, `rm -rf`, `grep`, `sed`) inside Windows PowerShell 5.1. Chain commands with `;` and check `$LASTEXITCODE` or `$?`, or invoke `pwsh -NoProfile -Command ...` when PowerShell 7 features are needed.
- Always write cross-platform source, config, and script files as UTF-8 without BOM and LF endings.
- Never use `>` or `Out-File` in Windows PowerShell 5.1 to write JSON, UTF-8 text, or source files; 5.1 defaults to UTF-16LE with BOM, which breaks parsers (`json.loads`, `jq`, compilers, linters). Use native file-write tools or `[System.IO.File]::WriteAllText($path, $text, [System.Text.UTF8Encoding]::new($false))`.
- Watch for PowerShell aliases that shadow real binaries (`curl` -> `Invoke-WebRequest`, `wget`, `ls`, `cat`, `rm`, `diff`, `sort`). Call `curl.exe` explicitly when you want real curl.
- Avoid putting complex inline quotes (`python -c "..."` with nested quotes or `${}`) inside PowerShell 5.1; write a small scratch script file and execute it instead.

### Windows command anti-patterns to avoid

- Silencing errors with `-ErrorAction SilentlyContinue`, `2>$null`, or `$null = ...` on commands whose failure should stop the task.
- Ignoring native command exit codes in PowerShell (PowerShell does not throw on non-zero `$LASTEXITCODE` from external `.exe` tools unless `$PSNativeCommandUseErrorActionPreference = $true` in PowerShell 7.4+ or checked explicitly).
- Letting `cmd.exe` or PowerShell 5.1 silently write UTF-16LE or CRLF into cross-platform shell scripts (`.sh`) or JSON/TOML configs.
- Assuming symlinks succeed without Developer Mode or elevation; test or handle fallback cleanly when authoring Windows setup scripts.
