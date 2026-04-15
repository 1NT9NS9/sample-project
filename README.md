# Agentic Sample 03

This repository starts as a Codex-first engineering harness. It is intentionally
thin: enough structure for agents and humans to work safely, without locking the
project into a specific application stack too early.

## Current intent

- Use `AGENTS.md` as the short entry point for Codex.
- Keep durable product and architecture context in `docs/`.
- Use `scripts/verify-repo.ps1` and GitHub Actions as executable guardrails.
- Add stack-specific commands only after the implementation stack is selected.

## First setup steps

1. Install Git and make sure `git` is available in `PATH`.
2. Initialize the repository:

   ```powershell
   git init
   git add .
   git commit -m "Initialize Codex-first repository harness"
   ```

3. Choose the project stack and update:

   - `docs/engineering/quality.md`
   - `docs/engineering/testing.md`
   - `.github/workflows/ci.yml`
   - `scripts/verify-repo.ps1`

4. Capture the first product slice in `docs/product/requirements.md`.

## Base verification

Run the repository harness check:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ./scripts/verify-repo.ps1
```

Use strict mode in CI:

```powershell
pwsh ./scripts/verify-repo.ps1 -Strict
```

## Repository map

See `REPOSITORY_STRUCTURE.txt` for the intended layout and the reason each area
exists.
