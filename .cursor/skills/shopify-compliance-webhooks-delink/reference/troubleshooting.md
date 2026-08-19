# Troubleshooting

## HMAC verification failed

- In Delink, update the client secret to the current `shpss_…` from Shopify Dev Dashboard → Apps → [app] → Settings → Client secret
- Do not use `shpat_…` (Admin API token)
- Do not ask the user to paste `shpss_…` into chat — they enter it in the Delink UI

## Webhooks not in event log

- TOML `uri` must match Delink Setup exactly — compare character-for-character; no placeholders
- User must run `shopify app deploy` after TOML edits (ask first — it publishes a new app version)
- `dev-api.getdelink.com` is correct — do not change the host because of the name
- In Event log, turn on **Show test events** if they used Test webhooks

## App review: must implement mandatory compliance webhooks

Shopify automated checks fail when `compliance_topics` is missing, HMAC is wrong (`X-Shopify-Hmac-Sha256` → **401** on invalid, **200** on valid), or the endpoint is unreachable.

- `compliance_topics` must list all three topics in `shopify.app.toml`
- URI must be absolute `https://…`, not `/webhooks/…` on localhost
- Deploy and confirm the active app version in Dev Dashboard
- Do not tell the user to register these in the Partner Dashboard UI

FAQ: https://getdelink.com/#compliance-webhooks-failing · support@getdelink.com
