# shopify.app.toml merge

Edit **`[webhooks]` only**. Do not touch `client_id`, app URLs, scopes, or extensions.

## Keep

- Existing `api_version` (do not change it for Delink)
- Every `[[webhooks.subscriptions]]` that is **not** a `compliance_topics` block (orders, products, app lifecycle, etc.)

## Replace or add

Only the compliance subscription:

```toml
[[webhooks.subscriptions]]
compliance_topics = ["customers/data_request", "customers/redact", "shop/redact"]
# uri = exact HTTPS URL pasted from Delink Setup (required — do not leave this as a comment)
```

- `uri` must exactly match the URL the user pasted from Delink Setup
- Remove an older `compliance_topics` block that points elsewhere (for example `/webhooks/compliance`)
- Do not duplicate `compliance_topics` blocks

## `app/uninstalled` is optional

Not required for App Store compliance review.

- If the app already handles uninstall (revoke tokens, stop jobs), **keep that URI**
- Only add or retarget `app/uninstalled` to Delink if the user wants Delink's uninstall monitor

## Before deploy

Show the diff. Every new Delink `uri` must be the pasted HTTPS URL — never `PASTE-FROM-USER`, `…`, or angle-bracket tokens. Ask before `shopify app deploy`.
