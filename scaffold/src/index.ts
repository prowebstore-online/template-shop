// __SITE_ID__ — PWS shop site Worker
// Built on @pws/sdk + Stripe checkout plugin.

import { Hono } from 'hono';
import { createCheckoutSession, handleStripeWebhook } from './plugins/stripe/checkout.ts';

const app = new Hono();

app.get('/healthz', (c) => c.json({ ok: true, site: '__SITE_ID__', ts: Date.now() }));

// Stripe routes
app.post('/api/checkout', createCheckoutSession as never);
app.post('/api/webhooks/stripe', handleStripeWebhook as never);

// TODO: Mount @pws/sdk routes (admin, pages, forms, agent, media)
app.get('/*', (c) => c.text('__SITE_ID__ — coming soon. Template: shop'));

export default app;
