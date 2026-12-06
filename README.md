<div align="center">

<img src="assets/banner.jpg" alt="/ftr — First-Time-Right & Lean-Token Skill for Claude Code" width="100%" />

# ⚡ `/ftr` — First-Time-Right & Lean-Token Protocol for Claude Code

**Stop burning tokens on trial-and-error coding. Plan first. Estimate time. Approve once. Ship on the first pass.**

<p>
  <a href="https://github.com"><b>⭐ Star on GitHub</b></a> •
  <a href="LICENSE"><b>⚖️ Apache-2.0 License</b></a> •
  <a href="https://anthropic.com"><b>🤖 Claude Code Skill</b></a> •
  <a href="#-why-ftr-exists"><b>⚡ -80% Token Waste</b></a> •
  <a href="#-crash-recovery-progressmd"><b>💾 Crash-Proof PROGRESS.md</b></a>
</p>

<p>
  <a href="#-quick-install-10-seconds">Quick Install</a> •
  <a href="#-how-ftr-works">4-Phase Architecture</a> •
  <a href="#-live-terminal-preview">Live Terminal Preview</a> •
  <a href="#-built-in-guardrails">Built-In Guardrails</a> •
  <a href="#-license--attribution">License & Credit</a>
</p>

</div>

---

## 🎯 Why `/ftr` Exists

Default AI coding assistants often behave like an impulsive intern—reading entire folders, writing hasty code first, breaking unrelated files, and burning your daily Claude quota in endless *"Oops, let me fix that error"* loops.

**`/ftr` rewires Claude Code into a disciplined senior engineer:**

| ❌ Without `/ftr` | ✅ With `/ftr` |
| :--- | :--- |
| Dumps whole files & noisy logs into context | **Surgical `Glob`/`Grep` scans** + auto-generated `.claudeignore` |
| Guesses outdated APIs & library syntax | **Reality Check First** (`package.json`, `requirements.txt`, `--version`) |
| Starts editing files before you know the plan | **Atomic Time-Estimated Table** + 3-sentence Brief Note + **Approval Gate** |
| Burns 5× tokens in trial-and-error debugging | **Upfront Edge-Case Lock** + **2-Strike Circuit Breaker** |
| Loses everything if PC shuts down or terminal closes | **Crash-Proof `PROGRESS.md`** saved after every step (`😊`) |

---

## 🧭 How `/ftr` Works

```mermaid
flowchart LR
    A["🚀 /ftr &lt;task&gt;"] --> B{"PROGRESS.md\nExists?"}
    B -- Yes --> R["⚡ Instant Resume\n(Zero Re-Scan)"]
    B -- No --> P1["🔍 Phase 1\nLean Scan & Version Check"]
    P1 --> P2["📊 Phase 2\nStep Table & Time Estimates"]
    P2 --> P3["📝 Phase 3\nBrief Note & Approval Gate"]
    P3 -- "User: Yes" --> P4["🛠️ Phase 4\nFirst-Pass Build + Auto-Save 😊"]
    P4 --> V["✅ Quiet Verify\n& /clear Reminder"]

    style A fill:#1e293b,stroke:#38bdf8,color:#f8fafc
    style P3 fill:#3b2f1e,stroke:#f59e0b,color:#fef3c7
    style P4 fill:#143326,stroke:#22c55e,color:#dcfce7
    style V fill:#1e1b4b,stroke:#818cf8,color:#e0e7ff
```

---

## 🖥️ Live Terminal Preview

Here is what actually happens when you type `/ftr` inside Claude Code:

```text
> /ftr build a CLI CSV-to-JSON converter with schema validation and --help flags

### Phase 2: Work Plan & Time Estimation

| Step | Action & Target File | Est. Time |
| :--- | :--- | :--- |
| 1 | Create CLI parser & schema validator in `csv2json.py` | `~3m` |
| 2 | Add atomic UTF-8 file writer & `--help` docs in `csv2json.py` | `~2m` |
| 3 | Add quick-start usage section to `README.md` | `~1m` |

- Total Estimated Project Time: ~6m
- Upfront Bug Prevention: Handles UTF-8 BOM headers, malformed rows with line numbers, and safe temp-file writes.

### Brief Note
I will build a zero-dependency Python CLI tool in `csv2json.py` using `argparse`, `csv`, and `json` (verified Python 3.11) and document usage in `README.md`. Malformed CSV rows, encoding edge cases, and partial write corruption are prevented upfront via strict row validation and atomic file replacement.

Approve plan to proceed?

> yes

Progress initialized and saved to PROGRESS.md 😊
Step 1 complete — task till here is saved to PROGRESS.md 😊
Step 2 complete — task till here is saved to PROGRESS.md 😊
Step 3 complete — task till here is saved to PROGRESS.md 😊
All done — final progress saved to PROGRESS.md 😊

Updated: csv2json.py, README.md (all checks passed on first run).
Tip: Use /model sonnet for daily tasks and run /clear before your next task to keep token usage minimal.
```

---

## ⚡ Quick Install (10 Seconds)

<details open>
<summary><b>🐧 Linux / macOS / Git Bash (Global — Recommended)</b></summary>

```bash
git clone https://github.com /tmp/ftr-skill && bash /tmp/ftr-skill/install.sh && rm -rf /tmp/ftr-skill
```
</details>

<details>
<summary><b>🪟 Windows PowerShell (Global)</b></summary>

```powershell
git clone https://github.com \$env:TEMP\ftr-skill; & \(env:TEMP\ftr-skill\install.ps1; Remove-Item -Recurse -Force\)env:TEMP\ftr-skill
```
</details>

<details>
<summary><b>📁 Single-Project Install Only</b></summary>

Run inside your target project root:
```bash
git clone https://github.com /tmp/ftr-skill && bash /tmp/ftr-skill/install.sh --local && rm -rf /tmp/ftr-skill
```
</details>

---

## 🛡️ Built-In Guardrails

- **🔒 Strict Scope Lock:** Edits *only* the files and functions listed in your approved plan—never rewrites unrelated code.
- **🛑 Destructive Command Ban:** Never executes `rm -rf`, `git reset --hard`, `git push --force`, or data overwrites without explicit permission.
- **🔑 Zero-Secret Hardcoding:** Enforces `.env` / environment variables for all credentials and sanitizes file paths.
- **⚡ 2-Strike Circuit Breaker:** If a verification check fails twice on the same issue, `/ftr` halts immediately and reports the exact root cause in 3 lines—never burning tokens in infinite fix loops.
- **🧹 Auto-Hygiene:** Automatically creates `.claudeignore` (blocking `node_modules/`, `.venv/`, `__pycache__/`, etc.) and appends `PROGRESS.md` to `.gitignore`.

---

## 💾 Crash Recovery (`PROGRESS.md`)

PC shut down? Power cut? Terminal closed accidentally?
Just reopen Claude Code in your project and run **`/ftr`**—it detects `PROGRESS.md` without re-scanning your repo and resumes from the exact unchecked step.

---

## 📜 License & Attribution

Licensed under the **Apache License 2.0** — free to use, modify, and share.

> **Attribution Requirement:** If you fork, modify, or redistribute this skill (or publish derivative skills based on it), you **must**:
> 1. Retain the [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE) files.
> 2. Clearly mark modified files as changed.
> 3. Credit the original source repository: **[`AI-TECH-IO/ftr-claude-skill`](https://github.com/AI-TECH-IO/ftr-claude-skill)**.

---

<div align="center">

**If `/ftr` saved your tokens or prevented a debugging headache, drop a ⭐ on the repo!**

Built by [**AI-TECH-IO**](https://github.com/AI-TECH-IO)

</div>
