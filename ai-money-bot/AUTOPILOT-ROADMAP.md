# AI MONEY BOT — AUTOPILOT implementation plan

## Goal
Move the current browser-only MVP toward a cloud-run affiliate assistant that can prepare research, product shortlists, content drafts, and reports without requiring the browser to remain open.

## Current verified state
- The existing website is a static GitHub Pages app.
- The current MVP stores its working data in browser localStorage.
- The linked Supabase project `mua-sam-thong-minh` is currently `INACTIVE`.
- Therefore background jobs, persistent cloud data, and AI calls are **not active** yet.

## Proposed daily workflow (Vietnam time, UTC+7)
| Time | Job | Output |
|---|---|---|
| 08:00 | Opportunity scan | Candidate affiliate programs/products and source links |
| 09:00 | Product evaluation + content preparation | Ranked shortlist and draft content |
| 12:00 | Campaign reconciliation | Updated metrics where data is available |
| 20:00 | Daily report | Completed work, blockers, next actions |

These are target schedules, not activated cron jobs.

## Architecture
1. **GitHub Pages frontend** — dashboard, review queue, settings, and reports.
2. **Supabase database** — persistent products, sources, campaigns, drafts, job runs, and audit events.
3. **Supabase Edge Functions** — server-side workers; secrets stay server-side.
4. **Supabase Cron** — schedules workers. Use Vault for secrets used by scheduled requests.
5. **OpenAI Responses API** — generates structured drafts and analysis. API key must never be shipped to the browser.
6. **Affiliate sources** — begin with public/approved program information and manually supplied affiliate links. Add network APIs only after the account grants access.

## Safety and spending boundaries
- Do not purchase ads, buy products, subscribe to paid services, or incur paid API usage without explicit approval.
- Do not publish content, send messages, sign up for affiliate programs, or change account settings automatically.
- Research, scoring, draft generation, and reporting may be automated.
- Every factual product claim must retain a source URL and be marked for review if not verified.
- Never store passwords or private account credentials in the frontend or repository.

## Activation blockers
1. The Supabase project is paused/inactive. Check the restore/usage cost before restoring it.
2. Confirm the project is healthy after restoration.
3. Add server-side secrets securely: OpenAI API key and a dedicated scheduler secret. Never commit these values.
4. Create and verify database tables with row-level security.
5. Deploy and test Edge Functions.
6. Configure Cron jobs and verify each run in logs.
7. Connect the frontend only after backend authentication and authorization are tested.

## Current status
**Preparation only — not running in the background.** No Cron jobs, Edge Functions, AI API calls, or affiliate-network integrations have been activated by this document.
