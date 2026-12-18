# Deploy CertGuard in 15 Minutes (Zero Fixed Monthly Cost)

## Step 1: Go Live Immediately (3 minutes)
- **Cloudflare Pages (Recommended, Free):**
  1. Go to Cloudflare Dashboard -> Workers & Pages -> Create -> Pages -> Direct Upload.
  2. Drag and drop this folder (containing `index.html`).
  3. Click **Deploy site** — your app is live on a `*.pages.dev` HTTPS URL immediately.
- **Vercel (Alternative, Free):**
  1. Push this folder to a GitHub repo and import it into Vercel (`vercel.json` is pre-configured).

## Step 2: Accept Payments Globally (5 minutes)
- Create a free **Lemon Squeezy** (5% + $0.50/tx, handles global VAT/sales tax as Merchant of Record) or **Stripe** (2.9% + $0.30/tx) account.
- Create two subscription plans:
  - **Founding Beta:** $49/location/month (limit to first 10 customers)
  - **Standard:** $99/location/month
- Copy your Checkout URL and paste it onto your landing page CTA button.

## Step 3: Wire Up Real Persistence & Automated Alerts (7 minutes)
1. Create a free **Supabase** project (covers up to 50,000 MAU).
2. Open **SQL Editor** in Supabase and run `supabase_schema.sql`.
3. Add a daily scheduled Edge Function (or cron job) that queries `credentials` where `expiry_date - current_date in (30, 7, 1)` and sends email via **Resend** or SMS via **Twilio**.
4. Add **PostHog** (1M free events/month) to track trial clicks and feature usage.
