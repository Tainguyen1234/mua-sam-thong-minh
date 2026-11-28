# AI MONEY BOT — MVP

A standalone affiliate workspace added under `/ai-money-bot/` without changing the existing storefront.

## Current features
- Affiliate product/program tracker with commission, fit score, status, and affiliate URL.
- Content Studio templates for review, SEO/blog, Facebook caption, TikTok script, and email.
- Campaign tracker for channel, clicks, manually reconciled commission, and status.
- Local data storage in the current browser, CSV product export, JSON backup/restore.
- Responsive layout for mobile and desktop.

## Important limitations
- This MVP does not call an external AI model yet. Content drafts are structured templates, not AI-generated factual claims.
- No PartnerStack, Shopee, or other affiliate network API is connected.
- No automatic posting, click tracking, or commission synchronization.
- Data is stored in browser localStorage on this device/browser only. Back up regularly.

## Open
After GitHub Pages publishes the commit:
https://tainguyen1234.github.io/mua-sam-thong-minh/ai-money-bot/

## Next engineering phase
Connect a secure server-side AI endpoint (never expose API keys in browser code), then add approved affiliate network integrations and verified reporting.
