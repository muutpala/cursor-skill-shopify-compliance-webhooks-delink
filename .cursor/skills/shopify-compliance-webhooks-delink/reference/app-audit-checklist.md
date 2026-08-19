# Quick audit

Open `shopify.app.toml`:

- Is `[webhooks]` present?
- Is `compliance_topics` set with all three topics (`customers/data_request`, `customers/redact`, `shop/redact`)?
- Where does that `uri` point — relative path (e.g. `/webhooks/compliance`) or absolute `https://` URL?

Search the repo for those three topic strings (optional: note local handlers, but **do not delete them** unless the user asks).

**Already passing App Store review with a working endpoint?** User can keep it. Stop unless they want Delink.

**No `shopify.app.toml`?** They need a Shopify CLI app config. Shopify registers these webhooks from TOML, not the old Partner Dashboard UI.

Do not treat a local `/webhooks` route as a reason to rip out the app. This skill only changes `[webhooks]` in TOML.
