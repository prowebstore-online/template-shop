# __SITE_ID__

An online shop built on ProWebStore with the **shop** template.

## URLs

| Service | URL |
|---------|-----|
| Site | https://__SITE_ID__.prowebstore.online |
| Admin | https://__SITE_ID__.prowebstore.online/admin |

## Setup

```bash
bun install
bun run db:migrate
bun run db:seed
bun run dev        # http://localhost:8787
```

## Stripe Setup

```bash
wrangler secret put STRIPE_SECRET_KEY
wrangler secret put STRIPE_WEBHOOK_SECRET
```

## Deploy

Push to `main` → GitHub Actions deploys automatically.
