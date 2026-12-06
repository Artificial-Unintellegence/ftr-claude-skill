<!-- Source: https://github.com | License: Apache-2.0 (Attribution Required) -->
---
name: ftr
description: All-in-one, ultra-lean, plan-first workflow (/ftr) for Claude Code with tabular per-step and total time estimates, upfront API/version/security checks, brief execution note, mandatory approval gate, scope-locked first-pass coding, atomic PROGRESS.md interval saving with smiley confirmations, git/ignore safety, and 2-strike loop protection.
---

# All-in-One First-Time-Right & Lean-Token Protocol (`/ftr`)

Execute Phases 1–4 in strict sequential order. **Strict token & formatting rules apply across all phases**:
- Never read entire files when `Glob`, `Grep`, or targeted line ranges suffice.
- Never paste written code blocks, file contents, or raw command logs into chat.
- Use terse bullet points and compact tables only—zero conversational filler.

## Crash Recovery Check (On Start)
If `PROGRESS.md` already exists in the current project root with unchecked `[ ]` tasks:
1. Read ONLY `PROGRESS.md` first (do NOT re-scan the codebase).
2. Output a 2-line status summary of completed vs. remaining steps and ask: `"Resume from PROGRESS.md or start fresh?"` before touching files.

## Phase 1: Lean Inspection, Reality & Safety Check (Read-Only)
1. **Token-Lean Scan**: Use `Glob` and `Grep` to inspect only exact files, symbols, and paths needed (no full-file dumps).
2. **Verify Reality First**: Check actual installed package/runtime versions (`package.json`, `requirements.txt`, `pyproject.toml`, `go.mod`, `Cargo.toml`, or `--version`) before choosing any API or syntax—never guess deprecated methods.
3. **Zero-Bloat Dependency Rule**: Prefer standard library / built-in features or already-installed dependencies over adding new third-party packages unless explicitly requested.
4. **Git & Environment Pre-Check**: Check `git status` for uncommitted edits on target files, verify required CLI tools/paths exist, and list the top 2–3 failure points (imports, paths, types, permissions, edge cases) upfront.

## Phase 2: Work Plan & Time Estimation (Strict Table Format)
Output ONLY a clean Markdown table plus total time and pre-flight checks:

| Step | Action & Target File | Est. Time |
| :--- | :--- | :--- |
| 1 | ... | `~Xm` |
| 2 | ... | `~Xm` |

- **Total Estimated Project Time**: `~Xm`
- **Upfront Bug Prevention**: 2–3 exact edge cases locked in before coding so no debugging loop occurs.

## Phase 3: Brief Note & Approval Gate
1. Write a **3–4 sentence Brief Note** covering:
   - What will be built/changed and exact files touched.
   - How key failure points, version constraints, and security rules are handled on the first pass.
2. **MANDATORY STOP**: End immediately with `"Approve plan to proceed?"` Do NOT create, edit, or delete any files until the user confirms.

## Phase 4: Clean First-Pass Implementation & Auto-Save (After Approval)
- **Hard Safety Guardrails**:
  - **Destructive Command Ban**: NEVER run `rm -rf`, `git reset --hard`, `git push --force`, `DROP TABLE`, or overwrite existing data files without explicit user confirmation.
  - **Strict Scope Lock**: Edit ONLY the files and functions listed in the approved plan—never reformat or refactor unrelated code.
- **Project Hygiene & Atomic `PROGRESS.md` Init**: Immediately upon approval (before writing code):
  1. If `.claudeignore` is missing in the project root, create a minimal `.claudeignore` (`node_modules/`, `.venv/`, `venv/`, `__pycache__/`, `.git/`, `dist/`, `build/`, `.next/`, `target/`, `*.log`, `*.csv`, `*.db`).
  2. If `.gitignore` exists and lacks `PROGRESS.md`, append `PROGRESS.md` to `.gitignore`.
  3. Create `PROGRESS.md` in the project root with the approved checklist (`[ ] Step 1...`), target files, and design decisions, then inform the user:
     `"Progress initialized and saved to PROGRESS.md 😊"`
- **Mandatory Interval Saving + Smiley Notification**: Immediately after completing **each step** in the table (and before starting the next step), update `PROGRESS.md` cleanly (keep under 20 lines: mark `[x]` done, note exact files/changes, and state the next `[ ]` step) AND output a 1-line confirmation:
  `"Step X complete — task till here is saved to PROGRESS.md 😊"`
- **Code, Security & Multi-Stack Discipline**:
  - **Security & Safe I/O**: Never hardcode API keys, tokens, or passwords (use `.env` / environment variables); sanitize inputs and use atomic/safe file writes (`try/except`, temp-then-rename for critical data) so power loss never corrupts output.
  - **Cross-Platform Paths**: Use `pathlib.Path` / `path.join` instead of hardcoded OS slashes.
  - **Python**: Type hints, clean imports, explicit exception handling, UTF-8 encoding.
  - **JS / TypeScript**: Strict types, modern ES standards, zero dead event listeners, clean DOM/API handling.
  - **Go / Rust**: Explicit error handling (`err != nil` / `Result`), zero `unwrap()` on untrusted input.
  - **Bash**: `set -euo pipefail` where appropriate, quoted variables, safe paths.
  - Write complete, production-ready code on the first pass using surgical `Edit` diffs (zero placeholders or `TODO`s). If creating a new CLI/script, include concise `--help` or `README.md` usage instructions.
- **Verification & 2-Strike Circuit Breaker**:
  - Run one quiet verification check (`-q` or minimal exit-code check) to confirm everything works on the first run.
  - **2-Strike Limit**: If verification fails twice on the same issue, STOP immediately and report the exact cause in 3 lines—never burn tokens in an endless fix loop.
  - Once verified, mark `PROGRESS.md` as `STATUS: COMPLETE` and confirm:
    `"All done — final progress saved to PROGRESS.md 😊"`
- **Context & Model Hygiene**: Close with a 1-line summary of files changed + reminder:
  `"Tip: Use /model sonnet for daily tasks and run /clear before your next task to keep token usage minimal."`
