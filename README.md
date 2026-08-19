# Shopify compliance webhooks → Delink

Cursor / Claude Code / Copilot skill that wires **Shopify mandatory compliance webhooks** to [Delink](https://getdelink.com) (`getdelink`).

Shopify App Store apps must subscribe to three GDPR/CCPA/CPRA privacy webhooks — `customers/data_request`, `customers/redact`, and `shop/redact` — using `compliance_topics` in `shopify.app.toml`. Automated app review fails with **must implement mandatory compliance webhooks** when those topics, HMAC (`X-Shopify-Hmac-Sha256`), or a public HTTPS endpoint are missing.

This skill points that traffic at Delink's hosted ingest (HMAC verification, event log, 30-day workflow). You still export or delete customer data in your own systems.

Works with **Cursor**, **Claude Code**, **GitHub Copilot**, and any agent that reads `AGENTS.md` or `SKILL.md`.

This is not an official Shopify product. Shopify is a trademark of Shopify Inc. Delink does not export or delete customer data, and it is not legal advice.

## Requirements

- A Shopify CLI app with `shopify.app.toml`
- A [Delink](https://getdelink.com/login) account

## Install

Clone this repository, then copy the skill into your Shopify CLI app:

```bash
./scripts/install.sh /path/to/your-shopify-app
```

`--full` also copies `AGENTS.md` and GitHub Copilot instruction files (skipped if those files already exist):

```bash
./scripts/install.sh /path/to/your-shopify-app --full
```

`./scripts/install.sh --help` lists options. `--full` can come before or after the path.

## Manual install

Copy the skill folder (includes bundled `reference/` docs). `.cursor` is the canonical copy:

```bash
SKILL=shopify-compliance-webhooks-delink

mkdir -p /path/to/app/.cursor/skills /path/to/app/.claude/skills
cp -R .cursor/skills/$SKILL /path/to/app/.cursor/skills/
cp -R .cursor/skills/$SKILL /path/to/app/.claude/skills/
```

Optional for Copilot and other agents:

```bash
cp AGENTS.md /path/to/app/AGENTS.md                              # merge if exists
cp .github/copilot-instructions.md /path/to/app/.github/         # merge if exists
mkdir -p /path/to/app/.github/instructions
cp .github/instructions/delink-shopify-compliance.instructions.md \
  /path/to/app/.github/instructions/
```

## Use

Open your Shopify app in your AI editor and ask:

> Set up Delink for Shopify compliance webhooks

| Tool | How it loads |
|------|----------------|
| **Cursor** | Auto from `.cursor/skills/…/SKILL.md` description |
| **Claude Code** | Auto or `/shopify-compliance-webhooks-delink` |
| **GitHub Copilot** | `AGENTS.md` + `.github/copilot-instructions.md` + path rules on `shopify.app.toml` |
| **Other agents** | Point at `AGENTS.md` or the skill's `SKILL.md` |

The agent will audit `shopify.app.toml`, walk you through [Delink signup](https://getdelink.com/login), apply **only** the `[webhooks]` change, and wait for your OK before `shopify app deploy`.

You paste the webhook URL and TOML snippet from Delink **Setup**. Enter the Shopify client secret (`shpss_…`) only in the Delink UI — never in chat or in this repo.

## What Delink does (and does not)

**Delink handles:** hosted webhook ingest, HMAC verification, event logging, workflow tracking, and exportable event records.

**You still own:** exporting or deleting customer data in your own databases when Shopify sends a compliance request. Shopify expects that work within 30 days. Delink is technical tooling — not legal advice or automatic GDPR/CCPA compliance.

Docs: [How it works](https://getdelink.com/how-it-works) · [Quick start](https://getdelink.com/quick-start) · [Shopify mandatory webhooks](https://shopify.dev/docs/apps/build/compliance/privacy-law-compliance)

## Repo contents

| Path | Purpose |
|------|---------|
| `AGENTS.md` | Open workflow summary for any coding agent |
| `.cursor/skills/…/SKILL.md` | Canonical skill (full workflow) |
| `.claude/skills/…/SKILL.md` | Copy of the same skill for Claude Code |
| `.github/copilot-instructions.md` | GitHub Copilot repo instructions |
| `.github/instructions/delink-shopify-compliance.instructions.md` | Copilot rules when editing `shopify.app.toml` |
| `scripts/install.sh` | Copy skill + optional agent files into your app |
| `scripts/sync-skills.sh` | Copy `.cursor` skill → `.claude` (maintainers) |
| `.cursor/skills/…/reference/` | Audit, TOML merge, troubleshooting |

## Contributing

See [CONTRIBUTING.md](./CONTRIBUTING.md). Security reports: [SECURITY.md](./SECURITY.md).

## License

MIT — see [LICENSE](./LICENSE).
