---
name: Delink Shopify compliance webhooks
description: Edit shopify.app.toml for Delink mandatory compliance webhooks
applyTo: "**/shopify.app.toml"
---

When editing `shopify.app.toml` for Delink:

- Change **`[webhooks]` only** — do not touch other sections
- Keep existing non-compliance `[[webhooks.subscriptions]]` (orders, products, etc.)
- `uri` on the compliance block must exactly match the webhook URL the user pasted from Delink Setup — no placeholders (`PASTE-FROM-USER`, `…`, etc.)
- Keep `[webhooks] api_version`
- `app/uninstalled` is optional — do not retarget it to Delink if the app already handles uninstall
- Show the diff; ask the user to confirm before `shopify app deploy`

Full context: `.cursor/skills/shopify-compliance-webhooks-delink/SKILL.md`
