// Stripe Checkout integration for __SITE_ID__
// Creates checkout sessions and handles webhooks.
//
// Secrets needed (set via wrangler secret put):
//   STRIPE_SECRET_KEY
//   STRIPE_WEBHOOK_SECRET
//
// Flow:
// 1. Customer adds items to cart (browser cookie)
// 2. POST /api/checkout creates a Stripe Checkout Session
// 3. Customer completes payment on Stripe's hosted page
// 4. Stripe sends webhook to /api/webhooks/stripe
// 5. Webhook handler creates the order in D1

import type { Context } from 'hono';

interface CartItem {
  productId: string;
  name: string;
  price: number;
  quantity: number;
  image?: string;
}

interface CheckoutEnv {
  STRIPE_SECRET_KEY?: string;
  STRIPE_WEBHOOK_SECRET?: string;
  DB: D1Database;
}

export async function createCheckoutSession(c: Context<{ Bindings: CheckoutEnv }>) {
  if (!c.env.STRIPE_SECRET_KEY) {
    return c.json({ error: 'Stripe not configured' }, 503);
  }

  const body = (await c.req.json()) as { items: CartItem[]; email?: string; shipping_country?: string };
  if (!body.items?.length) {
    return c.json({ error: 'Cart is empty' }, 400);
  }

  // Look up shipping rate
  let shippingCost = 0;
  if (body.shipping_country) {
    const zones = await c.env.DB.prepare(
      "SELECT data FROM entity_records WHERE entity_slug = 'shipping_zone'"
    ).all();
    for (const row of zones.results) {
      const zone = JSON.parse(row.data as string);
      if (!zone.active) continue;
      if (zone.countries.split(',').map((s: string) => s.trim()).includes(body.shipping_country)) {
        const subtotal = body.items.reduce((sum, i) => sum + i.price * i.quantity, 0);
        shippingCost = zone.free_above && subtotal >= zone.free_above ? 0 : (zone.flat_rate ?? 0);
        break;
      }
    }
  }

  const lineItems = body.items.map((item) => ({
    price_data: {
      currency: 'usd',
      product_data: { name: item.name, ...(item.image ? { images: [item.image] } : {}) },
      unit_amount: item.price,
    },
    quantity: item.quantity,
  }));

  // Add shipping as a line item if applicable
  if (shippingCost > 0) {
    lineItems.push({
      price_data: {
        currency: 'usd',
        product_data: { name: 'Shipping' },
        unit_amount: shippingCost,
      },
      quantity: 1,
    });
  }

  const origin = new URL(c.req.url).origin;
  const res = await fetch('https://api.stripe.com/v1/checkout/sessions', {
    method: 'POST',
    headers: {
      Authorization: `Bearer ${c.env.STRIPE_SECRET_KEY}`,
      'Content-Type': 'application/x-www-form-urlencoded',
    },
    body: new URLSearchParams({
      'mode': 'payment',
      'success_url': `${origin}/order/success?session_id={CHECKOUT_SESSION_ID}`,
      'cancel_url': `${origin}/cart`,
      ...(body.email ? { 'customer_email': body.email } : {}),
      ...Object.fromEntries(
        lineItems.flatMap((item, i) => [
          [`line_items[${i}][price_data][currency]`, item.price_data.currency],
          [`line_items[${i}][price_data][product_data][name]`, item.price_data.product_data.name],
          [`line_items[${i}][price_data][unit_amount]`, String(item.price_data.unit_amount)],
          [`line_items[${i}][quantity]`, String(item.quantity)],
        ]),
      ),
    }),
  });

  if (!res.ok) {
    const err = await res.text();
    return c.json({ error: 'Stripe session creation failed', detail: err.slice(0, 200) }, 502);
  }

  const session = (await res.json()) as { id: string; url: string };
  return c.json({ url: session.url, sessionId: session.id });
}

export async function handleStripeWebhook(c: Context<{ Bindings: CheckoutEnv }>) {
  if (!c.env.STRIPE_WEBHOOK_SECRET) {
    return c.json({ error: 'Webhook not configured' }, 503);
  }

  // TODO: Verify webhook signature (stripe-signature header)
  // For production, implement HMAC-SHA256 verification.

  const event = (await c.req.json()) as {
    type: string;
    data: { object: Record<string, unknown> };
  };

  if (event.type === 'checkout.session.completed') {
    const session = event.data.object;

    // Get next order number
    const seq = await c.env.DB.prepare('UPDATE order_sequence SET next_number = next_number + 1 RETURNING next_number - 1 AS num').first();
    const orderNumber = (seq as { num: number })?.num ?? 1001;

    await c.env.DB.prepare(`
      INSERT INTO orders (id, order_number, customer_email, customer_name, status, items, subtotal, total, currency, stripe_session_id, stripe_payment_intent)
      VALUES (?, ?, ?, ?, 'paid', '[]', ?, ?, ?, ?, ?)
    `).bind(
      crypto.randomUUID(),
      orderNumber,
      session.customer_email ?? '',
      session.customer_details ? (session.customer_details as { name?: string }).name ?? '' : '',
      session.amount_subtotal ?? 0,
      session.amount_total ?? 0,
      session.currency ?? 'usd',
      session.id,
      session.payment_intent ?? '',
    ).run();
  }

  return c.json({ received: true });
}
