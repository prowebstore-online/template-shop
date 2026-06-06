import { describe, expect, test } from "bun:test";
import { readFileSync, existsSync } from "fs";
import { join } from "path";

const SCAFFOLD = join(import.meta.dir, "..", "scaffold");

describe("shop template scaffold", () => {
  const requiredFiles = [
    "package.json", "tsconfig.json", "wrangler.toml", "src/index.ts",
    "src/plugins/stripe/checkout.ts",
    "schema/migrations/001_initial.sql", "schema/seed.sql",
    ".github/workflows/deploy.yml", ".github/workflows/ci.yml",
    "README.md", "CLAUDE.md", ".gitignore", "LICENSE",
  ];

  test("all scaffold files exist", () => {
    for (const f of requiredFiles) {
      expect(existsSync(join(SCAFFOLD, f))).toBe(true);
    }
  });

  test("wrangler.toml has placeholders", () => {
    const toml = readFileSync(join(SCAFFOLD, "wrangler.toml"), "utf-8");
    expect(toml).toContain("__SITE_ID__");
    expect(toml).toContain("__D1_DATABASE_ID__");
  });

  test("D1 schema has shop-specific tables", () => {
    const sql = readFileSync(join(SCAFFOLD, "schema/migrations/001_initial.sql"), "utf-8");
    const tables = ["orders", "customers", "discount_codes", "order_sequence", "entity_schemas", "pages"];
    for (const t of tables) {
      expect(sql).toContain(t);
    }
  });

  test("seed has all 12 entity schemas", () => {
    const sql = readFileSync(join(SCAFFOLD, "schema/seed.sql"), "utf-8");
    const entities = ["product", "product_category", "collection", "testimonial", "faq",
      "blog_post", "shipping_zone", "contact_inquiry", "newsletter_signup",
      "return_request", "store_policy", "team_member"];
    for (const e of entities) {
      expect(sql).toContain(`'${e}'`);
    }
  });

  test("seed has sample products", () => {
    const sql = readFileSync(join(SCAFFOLD, "schema/seed.sql"), "utf-8");
    expect(sql).toContain("Classic Cotton Tee");
    expect(sql).toContain("Leather Tote Bag");
    expect(sql).toContain("prod-001");
  });

  test("seed has 8 pages", () => {
    const sql = readFileSync(join(SCAFFOLD, "schema/seed.sql"), "utf-8");
    const pages = ["/", "/shop", "/about", "/faq", "/contact", "/blog", "/returns", "/cart"];
    for (const p of pages) {
      expect(sql).toContain(`'${p}'`);
    }
  });

  test("seed has shipping zones", () => {
    const sql = readFileSync(join(SCAFFOLD, "schema/seed.sql"), "utf-8");
    expect(sql).toContain("US Domestic");
    expect(sql).toContain("Canada");
    expect(sql).toContain("International");
  });

  test("seed has 12 admin views", () => {
    const sql = readFileSync(join(SCAFFOLD, "schema/seed.sql"), "utf-8");
    for (let i = 1; i <= 12; i++) {
      expect(sql).toContain(`av-${String(i).padStart(2, '0')}`);
    }
  });

  test("Stripe plugin has checkout + webhook handlers", () => {
    const stripe = readFileSync(join(SCAFFOLD, "src/plugins/stripe/checkout.ts"), "utf-8");
    expect(stripe).toContain("createCheckoutSession");
    expect(stripe).toContain("handleStripeWebhook");
    expect(stripe).toContain("checkout.session.completed");
    expect(stripe).toContain("STRIPE_SECRET_KEY");
  });

  test("entry point mounts Stripe routes", () => {
    const entry = readFileSync(join(SCAFFOLD, "src/index.ts"), "utf-8");
    expect(entry).toContain("/api/checkout");
    expect(entry).toContain("/api/webhooks/stripe");
  });
});

describe("template.json metadata", () => {
  const meta = JSON.parse(readFileSync(join(import.meta.dir, "..", "template.json"), "utf-8"));

  test("has correct metadata", () => {
    expect(meta.name).toBe("Online Shop");
    expect(meta.slug).toBe("shop");
    expect(meta.stats.entities).toBe(12);
    expect(meta.stats.pages).toBe(8);
    expect(meta.plugins).toContain("stripe");
  });
});
