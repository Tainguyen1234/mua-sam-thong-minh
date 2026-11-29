-- Add covering indexes for AI MONEY BOT product foreign keys.
create index if not exists amb_campaigns_product_id_idx
  on public.amb_campaigns(product_id);
create index if not exists amb_content_drafts_product_id_idx
  on public.amb_content_drafts(product_id);
