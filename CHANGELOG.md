# Changelog

## 1.3.0 — 2026-08-18

- Public-repo hardening: never collect `shpss_…` in chat; keep non-compliance webhook subscriptions; do not delete app code
- `app/uninstalled` is optional — do not retarget it if the app already handles uninstall
- Shopify CLI TOML is required (not the old Partner Dashboard UI)
- Installer accepts `--full` before or after the path, refuses to install into this repo, and warns if `shopify.app.toml` is missing
- Canonical `.cursor` skill synced to `.claude` via `scripts/sync-skills.sh`; CI checks the trees match

## 1.2.0 — 2026-08-18

- Rewrote skill for cold-start agents: explains what Delink is, what the three webhooks mean, and numbered steps with no assumed context
- Deploy requires explicit user approval — edit `[webhooks]` only; validate real URL in every `uri` (no placeholders) before deploy

## 1.1.0 — 2026-08-18

- Multi-agent support: Claude Code (`.claude/skills/`), GitHub Copilot (`.github/`), `AGENTS.md`
- Bundled `reference/` inside skill directory for portable installs
- Added `scripts/install.sh`

## 1.0.0 — 2026-08-18

- Initial public release
- Cursor skill: Delink setup workflow
- Reference docs: app audit, shopify.app.toml merge rules, troubleshooting
