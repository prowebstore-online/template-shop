# __SITE_ID__

ProWebStore e-commerce site. Template: shop.

## Stack
- Cloudflare Worker (Hono)
- D1: pws-data-__SITE_ID__
- R2: pws-media
- Stripe: checkout sessions + webhooks
- SDK: @pws/sdk

## Key files
- src/index.ts — Worker entry
- src/plugins/stripe/checkout.ts — Stripe checkout + webhooks
- schema/migrations/ — D1 schema (products, orders, customers, discounts)
- schema/seed.sql — sample products + categories

## Shop-specific tables (in D1, not entity system)
- orders — order history with Stripe refs
- customers — customer accounts
- discount_codes — coupon/promo codes
- order_sequence — auto-incrementing order numbers

## Customization
- Add payment providers in src/plugins/
- Add shipping integrations in src/plugins/
- Extend product fields via entity schema
