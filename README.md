# AutoWriter UI (Next.js + Tailwind)

- Minimal UI matching your landing aesthetic
- Admin/User modes via Supabase auth (magic link) and user_metadata.role = 'admin'
- Calls your n8n webhook for content generation
- Stripe test-mode Checkout + Billing Portal
- Dockerized

## Quick start

1. Copy `.env.example` to `.env` and fill values (Supabase, Stripe, n8n).
2. `npm i`
3. `npm run dev` (or `docker-compose up --build -d`)
4. Open http://localhost:3000

### Environment

- `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`
- `SUPABASE_SERVICE_ROLE` (server-only, currently used for storage listing on dashboard is anon-safe too; keep for future server actions)
- `NEXT_PUBLIC_N8N_WEBHOOK_URL` (e.g. https://n8n.everydayai.online/webhook/autowriter)
- `STORAGE_BUCKET`, `STORAGE_PREFIX`
- `STRIPE_SECRET_KEY`, `STRIPE_PRICE_ID_TEST`, `STRIPE_PORTAL_RETURN_URL`

### Admin access

Set the authenticated user's `user_metadata.role = "admin"` in Supabase Auth (update the user profile).
The `/admin` route is protected by middleware; non-admins are redirected to `/login`.

### Styling

Tailwind with rounded cards and black/white CTAs. Replace the square logo in `app/layout.tsx` with your SVG when ready.