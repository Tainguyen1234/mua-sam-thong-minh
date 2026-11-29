# AI MONEY BOT Cloud Workspace setup

Cloud app:
https://tainguyen1234.github.io/mua-sam-thong-minh/ai-money-bot/cloud.html

Supabase project:
- Project ref: nvmsaznepfkdnfqkpmdc
- Region: ap-southeast-1
- API URL: https://nvmsaznepfkdnfqkpmdc.supabase.co

## 1. Allow the GitHub Pages redirect
In Supabase Dashboard, open Authentication -> URL Configuration.
Add this exact URL to the Redirect URLs allowlist:
`https://tainguyen1234.github.io/mua-sam-thong-minh/ai-money-bot/cloud.html`

Save changes. Then the email magic link can return to the cloud app.

## 2. Configure AI secrets
In Supabase Dashboard, open Edge Functions -> Secrets (or Project Settings -> Edge Function Secrets, depending on the dashboard layout).
Add:
- `OPENAI_API_KEY`: your OpenAI API key
- `OPENAI_MODEL`: a model identifier enabled for your API account

Never put either value in GitHub, the HTML file, or browser code. The AI function requires a signed-in Supabase user and keeps JWT verification enabled.

## 3. Current deployment status
- Database migration `ai_money_bot_core`: applied.
- Four tables created: `amb_products`, `amb_campaigns`, `amb_content_drafts`, `amb_job_runs`.
- RLS enabled. Product, campaign, and draft rows are scoped to the signed-in user's `auth.uid()`.
- `amb_job_runs` has no client policies and is reserved for backend use.
- Edge Function `ai-assistant`: deployed with JWT verification enabled.
- AI generation remains unavailable until the two server-side secrets above are configured.
- No Cron jobs or auto-publishing are enabled.

## 4. Safe operating boundaries
The app creates drafts and stores records only. It does not publish content, send messages, purchase ads/products, or access affiliate accounts. Review product facts, prices, commissions, and claims before publishing.
