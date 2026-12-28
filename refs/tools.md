# Modern CLI utilities and measurement tools

Use native agent tools first (file read/edit/glob/grep, browser, worktree, interactive question tool). When dropping to the shell, prefer these modern utilities and fall back gracefully if absent on the host.

## Search, discovery, and diffs

- Text search: `rg` (ripgrep) over `grep`.
- File discovery: `fd` over `find`.
- Structural AST search and rewrites: `ast-grep` (`sg`) over fragile regex across source trees.
- Plain find-and-replace: `sd` over `sed` when available.
- Structural diffs: `difft` (difftastic) over raw `diff` when inspecting refactors.
- Directory listings and file viewing: `eza` over `ls`, `bat` over `cat` (pass `--plain --paging=never` when piping or capturing output).

## Data, web, GitHub, and media

- JSON/YAML/TOML inspection and edits: `jq` and `yq`.
- GitHub issues, PRs, reviews, and CI runs: `gh`.
- Downloads and HTTP probes: `aria2c` or `curl` (`curl.exe` on Windows PowerShell).
- Disk usage: `gdu` or `dust` over `du`.
- Compression: `zstd` over `gzip`/`bzip2`.
- Media inspection and processing: `ffprobe` and `ffmpeg`.
- File watching for tight local loops: `watchexec`.

## Benchmarking and profiling (hard before/after numbers)

- Command and startup latency: `hyperfine` (use `--warmup` and `--export-json` or markdown tables for reproducible before/after deltas).
- Linux syscall counts and stat-storm audits: `strace -f -c` or `strace -ff -e trace=%file` and `perf stat`.
- Memory and peak RSS: `/usr/bin/time -v` on Linux, `Measure-Command` plus process working-set sampling on Windows 11, or language-native profilers (`cargo bench`, `go test -bench -benchmem`, `bun test`, `py-spy`).
- Keep raw benchmark commands and hard numbers in `.agents/benchmarks.md` (see `~/.agents/refs/verification.md`).
