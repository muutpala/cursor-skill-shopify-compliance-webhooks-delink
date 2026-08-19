---
name: shopify-compliance-webhooks-delink
description: >-
  Wires Shopify App Store mandatory compliance webhooks (customers/data_request,
  customers/redact, shop/redact) to Delink at getdelink.com. Use when the user
  mentions Delink, getdelink, Shopify GDPR webhooks, shopify.app.toml
  compliance_topics, mandatory privacy webhooks, App Store GDPR webhooks,
  HMAC verification, or Act 1 compliance setup.
---

# Set up Shopify compliance webhooks with Delink

## What you are doing

Shopify **requires** every App Store app to subscribe to three compliance webhooks:

| Webhook topic | Meaning |
|---------------|---------|
| `customers/data_request` | A customer wants a copy of their data — the app owner must export it from their database |
| `customers/redact` | A customer wants deletion — the app owner must delete their data |
| `shop/redact` | The merchant uninstalled the app (Shopify typically sends this ~48 hours later) — the app owner must delete that shop's data |

Shopify docs: https://shopify.dev/docs/apps/build/compliance/privacy-law-compliance

**Delink** (https://getdelink.com) is a hosted service that:

1. Gives you a **webhook URL** for your app
2. Receives these webhooks from Shopify
3. Verifies they are really from Shopify (HMAC) — `200` if valid, `401` if not
4. Logs them in a dashboard

Delink does **not** export or delete data in the developer's database. The developer still does that themselves (Shopify expects the work within 30 days). Delink is not legal advice or automatic GDPR/CCPA compliance.

**Your job:** Update **only** the `[webhooks]` section in `shopify.app.toml`, show the user the change, and get their OK before deploy. Do not edit app code, routes, or other TOML sections.

**You cannot make up the webhook URL.** The user must copy it from their Delink account.

---

## Step 1 — Check the repo

Checklist: [reference/app-audit-checklist.md](reference/app-audit-checklist.md)

1. Open `shopify.app.toml` in the Shopify app project.
2. Look at the `[webhooks]` section. Is `compliance_topics` already set?

**No `shopify.app.toml`?** This skill needs a Shopify CLI app. Shopify registers compliance webhooks from that file (not the old Partner Dashboard UI). Tell the user they need `shopify.app.toml`, then continue from Step 2 once they have it.

**Compliance already working and App Store review passing?** Tell the user they can keep their current setup. Stop here unless they want Delink.

---

## Step 2 — User gets values from Delink (browser)

Ask the user to do this in **their browser** and **paste back two things** (URL + TOML snippet only):

1. Go to https://getdelink.com/login and sign in
2. Add billing if prompted: https://getdelink.com/billing
3. Register the Shopify app: https://getdelink.com/apps
   - In the Delink form, they enter the **client secret** from Shopify Dev Dashboard → Apps → [their app] → Settings → Client secret
   - It starts with `shpss_` (not `shpat_`, which is an Admin API token)
   - **Do not ask them to paste `shpss_…` into this chat.** They type it only in Delink.
4. Open the app → **Setup** tab
5. Paste here:
   - **Webhook URL** (looks like `https://dev-api.getdelink.com/webhooks/` + a UUID)
   - **`shopify.app.toml` snippet** from the same page

**Wait for the paste. Do not guess the URL or UUID.**

Note: `dev-api.getdelink.com` is the normal production host for Shopify developer apps. Do not tell the user to change it.

---

## Step 3 — Edit shopify.app.toml (webhooks only)

Merge rules: [reference/shopify-app-toml.md](reference/shopify-app-toml.md)

Change **only** the `[webhooks]` section. Do not edit app URLs, scopes, extensions, or other TOML sections unless the user asks. Do not delete app routes, Prisma, webhook handlers, or other code unless the user explicitly asks.

1. Merge the user's snippet into the existing `[webhooks]` section.
2. **Keep** the file's current `api_version` line — do not remove or change it.
3. **Keep** every existing `[[webhooks.subscriptions]]` that is **not** a `compliance_topics` block (orders, products, etc.).
4. Replace (or add) only the `compliance_topics` subscription. Delete an old compliance block that points at a different URL (e.g. `/webhooks/compliance`).
5. `app/uninstalled` is **optional** (not required for App Store review). If the snippet includes it and the app already handles uninstall in its own code, **keep the existing URI** — ask before pointing that topic at Delink.
6. **Validate every new Delink `uri`** before showing the diff or asking to deploy:
   - Must be the **exact** webhook URL the user pasted in Step 2 (same host, path, UUID).
   - Must **not** contain placeholders (`PASTE-FROM-USER`, `<FROM DELINK SETUP>`, `YOUR_URL`, `…`, example UUIDs, or angle-bracket tokens).
   - Must be `https://` with a path like `/webhooks/` followed by the app's UUID — not a relative path like `/webhooks/compliance`.
   - If anything is wrong, fix it or ask the user to paste the URL again — **do not proceed to deploy**.
7. Show the user the diff and explain: compliance webhooks will go to Delink instead of the old endpoint.

Shape of the **compliance** block after a successful merge. Set `uri` to the **full string** the user pasted in Step 2 (host + `/webhooks/` + UUID). If that value contains `<`, `PASTE`, `YOUR_`, or `…`, stop and ask them to paste again.

```toml
[webhooks]
api_version = "2024-10"   # keep whatever was already here

# keep any other [[webhooks.subscriptions]] already in this file

[[webhooks.subscriptions]]
compliance_topics = ["customers/data_request", "customers/redact", "shop/redact"]
# uri = exact HTTPS URL pasted from Delink Setup (required — do not leave this as a comment)
```

---

## Step 4 — Deploy (user must approve)

`shopify app deploy` publishes a **new app version** to Shopify. Webhook changes are not live until this runs. It can affect installed stores when the version is released — so **do not run it automatically**.

1. Confirm Step 3 validation passed (real URL, no placeholders).
2. Show the TOML diff from Step 3.
3. Tell the user deploy is required for webhook registration, and ask them to confirm.
4. **Only if they say yes:** run `shopify app deploy` (or tell them to run it themselves in the project root).

After deploy, they can confirm the version in Shopify Dev Dashboard and optionally run `shopify app config pull` to verify webhooks registered.

## Step 5 — Verify

Ask the user to check the Delink dashboard:

1. **Test webhooks** — send a sample event
2. **Event log** — turn on "Show test events"; entry should show verified HMAC
3. **Setup** tab — shows verified after a real (non-test) delivery

**If HMAC fails:** the `shpss_…` secret in Delink must match Dev Dashboard → Settings → Client secret exactly. They update it in the Delink UI — not in this chat.

More fixes: [reference/troubleshooting.md](reference/troubleshooting.md)

---

## Never

- Run `shopify app deploy` without explicit user approval
- Leave placeholder text in `uri` (`PASTE-FROM-USER`, `…`, angle-bracket placeholders, etc.)
- Edit unrelated parts of `shopify.app.toml` or delete app code for this task
- Remove non-compliance webhook subscriptions
- Invent or reuse a webhook URL from another app
- Change `[webhooks] api_version` unless the user asks
- Ask the user to paste their `shpss_…` client secret into chat
- Tell the user Delink handles GDPR compliance or legal obligations
- Tell the user to replace `dev-api.getdelink.com` with a different host
- Tell the user to register compliance webhooks in the Partner Dashboard UI

---

## Reply to the user

**After Step 1:**

> Checked `shopify.app.toml`. [What you found.] Next: sign in to Delink and paste your Setup webhook URL and TOML snippet. Enter the client secret only in Delink — do not paste it here.

**After Step 3:**

> Updated `[webhooks]` only. Other subscriptions were left as-is. Webhook URL matches your Delink Setup paste. Here is the diff. When you are ready, run `shopify app deploy` (or tell me to run it).

**After deploy (once user confirmed):**

> Deploy complete. Next: open Delink → Test webhooks and check Event log. You still need to export/delete customer data in your own systems when requests arrive.
