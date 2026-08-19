# Contributing

Canonical skill files live in:

```
.cursor/skills/shopify-compliance-webhooks-delink/
```

After you edit that tree, sync the Claude Code copy:

```bash
./scripts/sync-skills.sh
```

CI fails if `.cursor` and `.claude` skill trees differ.

## Skill authoring rules

- Write `SKILL.md` for an agent with **no** Delink context
- Keep `SKILL.md` under 500 lines; put extra detail in `reference/` (one level deep)
- Never invent webhook URLs or example UUIDs meant to be deployed
- Never ask users to paste `shpss_…` into chat
- Do not tell agents to register compliance webhooks in the Partner Dashboard UI
- `dev-api.getdelink.com` is the normal production webhook host — do not document it as staging

## Install script

```bash
./scripts/install.sh --help
```

Do not run `install.sh` against this repository; it refuses that on purpose. Test against a temp directory or a real Shopify app.

## GitHub listing (on publish)

Set the repo **description** to:

> Cursor skill: Shopify mandatory compliance webhooks (`customers/data_request`, `customers/redact`, `shop/redact`) → Delink / getdelink HMAC ingest

Suggested **topics:** `shopify`, `shopify-app`, `gdpr`, `ccpa`, `webhooks`, `compliance`, `hmac`, `cursor-skill`, `claude-code`, `shopify-cli`

Keep README and `SKILL.md` description aligned with Delink product search terms (`Shopify mandatory compliance webhooks`, `compliance_topics`, `getdelink`, the three topic names). Do not paste the full marketing error-phrase list into this repo — that lives on getdelink.com.
