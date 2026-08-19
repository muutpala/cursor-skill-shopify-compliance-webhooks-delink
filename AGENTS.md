# Shopify compliance webhooks → Delink

If this checkout has no `shopify.app.toml`, you are in the **skill source repo** — edit the skill files; do not run the setup workflow.

**Problem:** App Store apps must handle three Shopify webhooks: `customers/data_request`, `customers/redact`, `shop/redact`.

**Delink** (https://getdelink.com) hosts the webhook endpoint, verifies Shopify signatures, and logs events. The developer still exports/deletes data in their own database.

**Full steps:** `.cursor/skills/shopify-compliance-webhooks-delink/SKILL.md`

## Agent checklist

1. Read `shopify.app.toml` — check `[webhooks]` / `compliance_topics`
2. User signs in at https://getdelink.com/login, registers app, pastes **webhook URL + TOML snippet** from Setup — **never invent the URL**; **never ask them to paste `shpss_…` into chat**
3. Edit **`[webhooks]` only**; keep other subscriptions; validate every Delink `uri` matches the pasted URL (no placeholders); show diff; keep `api_version`
4. **Ask before deploy** — `shopify app deploy` publishes a new app version; do not run without user approval
5. User verifies in Delink: Test webhooks + Event log

**Secret:** `shpss_…` from Dev Dashboard (not `shpat_…`), entered only in Delink. **`dev-api.getdelink.com`** is the normal webhook host — do not tell the user to swap it. Do not register these webhooks in the Partner Dashboard UI.
