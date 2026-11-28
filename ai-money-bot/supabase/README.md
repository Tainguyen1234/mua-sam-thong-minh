# AI MONEY BOT — backend starter

This folder contains a staged backend foundation. It is not deployed or scheduled yet.

## Files
- `supabase/migrations/20261129000100_ai_money_bot_core.sql`: owner-scoped tables and RLS.
- `supabase/functions/ai-assistant/index.ts`: authenticated Edge Function calling the OpenAI Responses API.
- `AUTOPILOT-ROADMAP.md`: system plan and activation checklist.

## Deployment order
1. Restore the existing Supabase project only after checking and accepting any applicable cost.
2. Wait until project status is `ACTIVE_HEALTHY`.
3. Apply the SQL migration and run security/performance advisors.
4. Deploy `ai-assistant` with JWT verification enabled.
5. Set `OPENAI_API_KEY` as an Edge Function secret. Optionally set `OPENAI_MODEL`.
6. Configure authentication and test with an authenticated session.
7. Add a separate scheduler worker and Cron only after the data model and permissions are verified.

## Important
- Never put the OpenAI key or Supabase service-role key in browser code or GitHub.
- This function creates drafts only. It does not publish, message, purchase, or change affiliate accounts.
- Cron automation is intentionally not configured yet. A scheduler must use a dedicated secret and least-privilege access.
- Check the current model identifier available to the OpenAI API account before setting `OPENAI_MODEL`; the default is configurable and may need adjustment.
