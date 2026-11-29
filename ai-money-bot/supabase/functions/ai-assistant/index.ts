import "jsr:@supabase/functions-js/edge-runtime.d.ts";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

function json(body: unknown, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  if (req.method !== "POST") return json({ error: "Method not allowed" }, 405);

  // Supabase gateway JWT verification remains enabled. The user session is required.
  const apiKey = Deno.env.get("OPENAI_API_KEY");
  const model = Deno.env.get("OPENAI_MODEL");
  if (!apiKey || !model) return json({ error: "AI service is not configured. Add OPENAI_API_KEY and OPENAI_MODEL as server-side secrets." }, 503);

  let payload: { task?: string; input?: string; channel?: string };
  try { payload = await req.json(); } catch { return json({ error: "Invalid JSON body" }, 400); }

  const task = (payload.task || "draft").slice(0, 40);
  const input = (payload.input || "").trim().slice(0, 12000);
  const channel = (payload.channel || "general").slice(0, 40);
  if (!input) return json({ error: "Please provide input to analyze." }, 400);

  const instructions = [
    "You are AI MONEY BOT, a cautious affiliate marketing research and content assistant for the Vietnam market.",
    "Do not invent product specifications, prices, commissions, availability, reviews, or performance data.",
    "Separate verified facts from assumptions. Include source URLs supplied by the user when available.",
    "Never claim that content has been published or that affiliate links have been tested unless explicitly confirmed.",
    "Return concise Vietnamese output. Flag unsupported claims for human review.",
  ].join(" ");

  const response = await fetch("https://api.openai.com/v1/responses", {
    method: "POST",
    headers: { "Authorization": `Bearer ${apiKey}`, "Content-Type": "application/json" },
    body: JSON.stringify({
      model,
      instructions,
      input: `Task: ${task}\nChannel: ${channel}\nUser material:\n${input}`,
    }),
  });

  const raw = await response.text();
  let data: any = {};
  try { data = raw ? JSON.parse(raw) : {}; } catch { data = {}; }
  if (!response.ok) {
    const providerMessage = String(data?.error?.message || data?.message || "Unknown provider error").slice(0, 700);
    const providerCode = String(data?.error?.code || data?.error?.type || "").slice(0, 100);
    return json({ error: "AI provider request failed", provider_status: response.status, provider_code: providerCode || null, provider_message: providerMessage, hint: response.status === 401 ? "Check OPENAI_API_KEY." : response.status === 403 ? "Check API project permissions and model access." : response.status === 429 ? "Check API billing, quota, or rate limits." : response.status === 404 ? "Check OPENAI_MODEL; the model may be unavailable to this API project." : "Check the OpenAI API project and model configuration." }, 502);
  }
  const output = (data.output || []).flatMap((item: any) => item.content || []).filter((item: any) => item.type === "output_text").map((item: any) => item.text).join("\n");
  if (!output) return json({ error: "The AI provider returned no text output." }, 502);
  return json({ ok: true, task, channel, output, review_required: true });
});
