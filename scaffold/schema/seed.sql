-- Shop template seed data for __SITE_ID__
-- 12 entities, sample products, pages, theme

-- Entity schemas
INSERT OR IGNORE INTO entity_schemas (slug, name, name_plural, icon, fields, public_writable) VALUES
('product_category', 'Category', 'Categories', '📁', '[{"slug":"name","name":"Name","type":"text","required":true},{"slug":"description","name":"Description","type":"text"},{"slug":"image","name":"Image","type":"image"},{"slug":"order","name":"Display Order","type":"number","default":0}]', 0),
('product', 'Product', 'Products', '📦', '[{"slug":"name","name":"Name","type":"text","required":true},{"slug":"description","name":"Description","type":"richtext","required":true},{"slug":"price","name":"Price (cents)","type":"number","required":true},{"slug":"sale_price","name":"Sale Price (cents)","type":"number"},{"slug":"sku","name":"SKU","type":"text"},{"slug":"image","name":"Image","type":"image"},{"slug":"category","name":"Category","type":"reference","reference_to":"product_category"},{"slug":"in_stock","name":"In Stock","type":"boolean","default":true},{"slug":"featured","name":"Featured","type":"boolean","default":false},{"slug":"variants","name":"Variants","type":"text","description":"JSON: [{name,options}]"},{"slug":"weight_grams","name":"Weight (g)","type":"number"},{"slug":"tags","name":"Tags","type":"multiselect","options":["New","Sale","Best Seller","Limited Edition","Eco-Friendly"]}]', 0),
('team_member', 'Team Member', 'Team', '👤', '[{"slug":"name","name":"Name","type":"text","required":true},{"slug":"role","name":"Role","type":"text","required":true},{"slug":"photo","name":"Photo","type":"image"},{"slug":"bio","name":"Bio","type":"richtext"}]', 0),
('testimonial', 'Testimonial', 'Testimonials', '💬', '[{"slug":"name","name":"Name","type":"text","required":true},{"slug":"quote","name":"Quote","type":"text","required":true},{"slug":"rating","name":"Rating","type":"number"},{"slug":"product","name":"Product","type":"reference","reference_to":"product"},{"slug":"photo","name":"Photo","type":"image"}]', 0),
('faq', 'FAQ', 'FAQs', '❓', '[{"slug":"question","name":"Question","type":"text","required":true},{"slug":"answer","name":"Answer","type":"richtext","required":true},{"slug":"category","name":"Category","type":"select","options":["Shipping","Returns","Products","Payments","General"]},{"slug":"order","name":"Display Order","type":"number","default":0}]', 0),
('blog_post', 'Blog Post', 'Blog', '📝', '[{"slug":"title","name":"Title","type":"text","required":true},{"slug":"date","name":"Date","type":"date","required":true},{"slug":"body","name":"Body","type":"richtext","required":true},{"slug":"excerpt","name":"Excerpt","type":"text"},{"slug":"image","name":"Cover Image","type":"image"},{"slug":"category","name":"Category","type":"select","options":["News","Style Guide","Behind the Scenes","Sale"]},{"slug":"featured","name":"Featured","type":"boolean","default":false}]', 0),
('shipping_zone', 'Shipping Zone', 'Shipping Zones', '🚚', '[{"slug":"name","name":"Zone Name","type":"text","required":true},{"slug":"countries","name":"Countries","type":"text","required":true,"description":"Comma-separated country codes: US,CA,GB"},{"slug":"flat_rate","name":"Flat Rate (cents)","type":"number"},{"slug":"free_above","name":"Free Shipping Above (cents)","type":"number","description":"Order total for free shipping"},{"slug":"active","name":"Active","type":"boolean","default":true}]', 0),
('contact_inquiry', 'Contact Inquiry', 'Contact Inquiries', '✉', '[{"slug":"name","name":"Name","type":"text","required":true},{"slug":"email","name":"Email","type":"email","required":true},{"slug":"subject","name":"Subject","type":"select","options":["Order Question","Product Question","Returns","Wholesale","Other"]},{"slug":"message","name":"Message","type":"text","required":true},{"slug":"order_number","name":"Order Number","type":"text"}]', 1),
('newsletter_signup', 'Newsletter Signup', 'Newsletter Signups', '📧', '[{"slug":"email","name":"Email","type":"email","required":true},{"slug":"name","name":"Name","type":"text"}]', 1),
('return_request', 'Return Request', 'Return Requests', '↩', '[{"slug":"name","name":"Name","type":"text","required":true},{"slug":"email","name":"Email","type":"email","required":true},{"slug":"order_number","name":"Order Number","type":"text","required":true},{"slug":"reason","name":"Reason","type":"select","options":["Wrong Size","Damaged","Not as Described","Changed Mind","Other"]},{"slug":"details","name":"Details","type":"text"}]', 1),
('store_policy', 'Store Policy', 'Store Policies', '📋', '[{"slug":"title","name":"Title","type":"text","required":true},{"slug":"slug_key","name":"Slug","type":"text","required":true},{"slug":"body","name":"Body","type":"richtext","required":true},{"slug":"order","name":"Display Order","type":"number","default":0}]', 0),
('collection', 'Collection', 'Collections', '🏷', '[{"slug":"name","name":"Name","type":"text","required":true},{"slug":"description","name":"Description","type":"richtext"},{"slug":"image","name":"Cover Image","type":"image"},{"slug":"featured","name":"Featured","type":"boolean","default":false}]', 0);

-- Sample categories
INSERT OR IGNORE INTO entity_records (id, entity_slug, slug, data) VALUES
('cat-001', 'product_category', 'clothing', '{"name":"Clothing","description":"Apparel and accessories","order":1}'),
('cat-002', 'product_category', 'accessories', '{"name":"Accessories","description":"Bags, wallets, and more","order":2}'),
('cat-003', 'product_category', 'home', '{"name":"Home","description":"Home goods and decor","order":3}');

-- Sample products
INSERT OR IGNORE INTO entity_records (id, entity_slug, slug, data) VALUES
('prod-001', 'product', 'classic-tee', '{"name":"Classic Cotton Tee","description":"<p>100% organic cotton. Pre-shrunk, relaxed fit. Available in 5 colors.</p>","price":2900,"sku":"TEE-001","category":"cat-001","in_stock":true,"featured":true,"weight_grams":200,"tags":["Best Seller","Eco-Friendly"]}'),
('prod-002', 'product', 'leather-tote', '{"name":"Leather Tote Bag","description":"<p>Full-grain leather tote with brass hardware. Interior zip pocket. Fits a 15\" laptop.</p>","price":12900,"sale_price":9900,"sku":"BAG-001","category":"cat-002","in_stock":true,"featured":true,"weight_grams":800,"tags":["Sale"]}'),
('prod-003', 'product', 'linen-shirt', '{"name":"Linen Button-Down","description":"<p>Lightweight linen for warm weather. Relaxed fit with mother-of-pearl buttons.</p>","price":6500,"sku":"SHIRT-001","category":"cat-001","in_stock":true,"weight_grams":250,"tags":["New"]}'),
('prod-004', 'product', 'ceramic-mug', '{"name":"Handmade Ceramic Mug","description":"<p>Hand-thrown stoneware mug. Dishwasher and microwave safe. 12oz capacity.</p>","price":2400,"sku":"MUG-001","category":"cat-003","in_stock":true,"weight_grams":350,"tags":["Eco-Friendly"]}'),
('prod-005', 'product', 'wool-beanie', '{"name":"Merino Wool Beanie","description":"<p>100% merino wool. Warm, breathable, and itch-free. One size fits most.</p>","price":3400,"sku":"HAT-001","category":"cat-001","in_stock":true,"featured":true,"weight_grams":80,"tags":["Best Seller"]}');

-- Sample shipping zones
INSERT OR IGNORE INTO entity_records (id, entity_slug, slug, data) VALUES
('ship-001', 'shipping_zone', 'domestic', '{"name":"US Domestic","countries":"US","flat_rate":599,"free_above":7500,"active":true}'),
('ship-002', 'shipping_zone', 'canada', '{"name":"Canada","countries":"CA","flat_rate":1299,"free_above":15000,"active":true}'),
('ship-003', 'shipping_zone', 'international', '{"name":"International","countries":"GB,DE,FR,AU,JP","flat_rate":1999,"active":true}');

-- Sample FAQ
INSERT OR IGNORE INTO entity_records (id, entity_slug, slug, data) VALUES
('faq-001', 'faq', 'shipping-time', '{"question":"How long does shipping take?","answer":"<p>US orders ship within 1-2 business days. Standard delivery takes 3-5 business days. International orders take 7-14 business days.</p>","category":"Shipping","order":1}'),
('faq-002', 'faq', 'returns', '{"question":"What is your return policy?","answer":"<p>We accept returns within 30 days of delivery. Items must be unused, in original packaging. We provide a prepaid return label.</p>","category":"Returns","order":2}'),
('faq-003', 'faq', 'payment-methods', '{"question":"What payment methods do you accept?","answer":"<p>We accept all major credit cards (Visa, Mastercard, Amex), Apple Pay, and Google Pay via Stripe.</p>","category":"Payments","order":3}');

-- Sample testimonials
INSERT OR IGNORE INTO entity_records (id, entity_slug, slug, data) VALUES
('test-001', 'testimonial', 'sarah-review', '{"name":"Sarah M.","quote":"The quality is incredible. I''ve bought from dozens of online shops and this is the best I''ve found.","rating":5,"product":"prod-001"}'),
('test-002', 'testimonial', 'james-review', '{"name":"James K.","quote":"Fast shipping, beautiful packaging, and the leather tote exceeded my expectations.","rating":5,"product":"prod-002"}');

-- Store policies
INSERT OR IGNORE INTO entity_records (id, entity_slug, slug, data) VALUES
('pol-001', 'store_policy', 'shipping-policy', '{"title":"Shipping Policy","slug_key":"shipping","body":"<h2>Domestic Shipping</h2><p>Orders ship within 1-2 business days. Standard delivery: 3-5 business days. Free shipping on orders over $75.</p><h2>International Shipping</h2><p>Available to select countries. Delivery times: 7-14 business days. Customer is responsible for customs duties.</p>","order":1}'),
('pol-002', 'store_policy', 'return-policy', '{"title":"Return Policy","slug_key":"returns","body":"<h2>30-Day Returns</h2><p>Not happy? Return within 30 days for a full refund. Items must be unused, unwashed, and in original packaging. We provide a prepaid return label.</p><h2>Exchanges</h2><p>Need a different size? Contact us and we''ll arrange an exchange at no extra cost.</p>","order":2}'),
('pol-003', 'store_policy', 'privacy-policy', '{"title":"Privacy Policy","slug_key":"privacy","body":"<p>We collect only what we need to fulfill your order. We never sell your data. Payments are processed securely via Stripe — we never see your card number.</p>","order":3}');

-- Pages (8 pages)
INSERT OR IGNORE INTO pages (id, slug, title, page_type, blocks, show_in_nav, nav_label, nav_order) VALUES
('pg-home', '/', 'Home', 'home', '[{"id":"hero","_type":"hero","heading":"Quality goods, thoughtfully made","subheading":"Small-batch, sustainably sourced products for everyday life. Free shipping over $75.","cta_text":"Shop Now","cta_url":"/shop","cta2_text":"Our Story","cta2_url":"/about","alignment":"center"},{"id":"featured","_type":"entity_grid","heading":"Featured Products","entity":"product","filter":{"featured":true},"display_fields":["name","description","price","sale_price","image","tags"],"layout":"cards","columns":3},{"id":"categories","_type":"entity_grid","heading":"Shop by Category","entity":"product_category","display_fields":["name","description","image"],"layout":"cards","columns":3},{"id":"testimonials","_type":"entity_grid","heading":"What Customers Say","entity":"testimonial","display_fields":["name","quote","rating"],"layout":"cards","columns":2},{"id":"newsletter","_type":"form","heading":"Stay in the Loop","description":"New arrivals, sales, and shop news. No spam, unsubscribe anytime.","entity_slug":"newsletter_signup","fields":[{"name":"email","type":"email","label":"Email","required":true}],"submit_label":"Subscribe"}]', 1, 'Home', 0),
('pg-shop', '/shop', 'Shop', 'shop', '[{"id":"hero","_type":"hero","heading":"Shop All","subheading":"Browse our full collection.","alignment":"left"},{"id":"products","_type":"entity_grid","entity":"product","display_fields":["name","price","sale_price","image","tags","category"],"layout":"cards","columns":3,"sort":{"field":"name","dir":"asc"}}]', 1, 'Shop', 1),
('pg-about', '/about', 'About', 'about', '[{"id":"hero","_type":"hero","heading":"Our Story","alignment":"left"},{"id":"story","_type":"richtext","body":"<h2>Built Different</h2><p>We started in a garage in 2022 with one idea: make everyday products that last. No fast fashion, no planned obsolescence. Just quality materials, honest pricing, and designs that get better with age.</p><p>Every product is made in small batches by people we know and trust. We visit our factories, we test every material, and we stand behind everything we sell.</p>"},{"id":"team","_type":"entity_grid","heading":"The Team","entity":"team_member","display_fields":["name","role","photo","bio"],"layout":"cards","columns":3}]', 1, 'About', 2),
('pg-faq', '/faq', 'FAQ', 'faq', '[{"id":"hero","_type":"hero","heading":"FAQ","subheading":"Common questions answered.","alignment":"left"},{"id":"faqs","_type":"entity_grid","entity":"faq","display_fields":["question","answer","category"],"layout":"cards","columns":1,"sort":{"field":"order","dir":"asc"}}]', 1, 'FAQ', 3),
('pg-contact', '/contact', 'Contact', 'contact', '[{"id":"hero","_type":"hero","heading":"Contact Us","subheading":"Questions about an order, a product, or just want to say hi?","alignment":"left"},{"id":"form","_type":"form","heading":"Send a Message","entity_slug":"contact_inquiry","fields":[{"name":"name","type":"text","label":"Name","required":true},{"name":"email","type":"email","label":"Email","required":true},{"name":"subject","type":"select","label":"Subject","options":["Order Question","Product Question","Returns","Wholesale","Other"]},{"name":"order_number","type":"text","label":"Order Number"},{"name":"message","type":"textarea","label":"Message","required":true}],"submit_label":"Send"}]', 1, 'Contact', 4),
('pg-blog', '/blog', 'Blog', 'blog', '[{"id":"hero","_type":"hero","heading":"Blog","subheading":"News, style guides, and behind the scenes.","alignment":"left"},{"id":"posts","_type":"entity_grid","entity":"blog_post","display_fields":["title","date","excerpt","image","category"],"layout":"cards","columns":2,"sort":{"field":"date","dir":"desc"}}]', 0, 'Blog', 10),
('pg-returns', '/returns', 'Returns', 'returns', '[{"id":"hero","_type":"hero","heading":"Returns & Exchanges","alignment":"left"},{"id":"form","_type":"form","heading":"Start a Return","description":"Fill out the form below and we will email you a prepaid return label.","entity_slug":"return_request","fields":[{"name":"name","type":"text","label":"Name","required":true},{"name":"email","type":"email","label":"Email","required":true},{"name":"order_number","type":"text","label":"Order Number","required":true},{"name":"reason","type":"select","label":"Reason","options":["Wrong Size","Damaged","Not as Described","Changed Mind","Other"],"required":true},{"name":"details","type":"textarea","label":"Details"}],"submit_label":"Submit Return Request"}]', 0, 'Returns', 11),
('pg-cart', '/cart', 'Cart', 'cart', '[{"id":"hero","_type":"hero","heading":"Your Cart","alignment":"left"},{"id":"cart-info","_type":"richtext","body":"<p>Cart functionality is handled by the Stripe plugin. Items are stored in a browser cookie and checkout creates a Stripe Checkout Session.</p><p>To customize the cart UI, edit <code>src/plugins/stripe/cart.tsx</code>.</p>"}]', 0, 'Cart', 12);

-- Site meta
INSERT OR REPLACE INTO site_meta (key, value) VALUES
('config', '{"title":"__SITE_ID__","description":"Quality goods, thoughtfully made. Small-batch, sustainably sourced products."}'),
('theme', '{"colors":{"primary":"#18181b","secondary":"#3f3f46","accent":"#b45309","background":"#ffffff","surface":"#fafafa","text":"#27272a","heading":"#09090b"},"fonts":{"heading":"Inter, system-ui, sans-serif","body":"Inter, system-ui, sans-serif"},"radius":"sm","shadow":"sm","spacing":"normal"}'),
('nav', '{"logo_text":"__SITE_ID__","style":"minimal"}'),
('footer', '{"copyright":"2026 __SITE_ID__","links":[{"label":"Shop","url":"/shop"},{"label":"FAQ","url":"/faq"},{"label":"Returns","url":"/returns"},{"label":"Contact","url":"/contact"}]}');

-- Admin views
INSERT OR IGNORE INTO admin_views (id, entity_slug, label, icon, layout, sort_order, config) VALUES
('av-01', 'product', 'Products', '📦', 'cards', 0, '{"image_field":"image","title_field":"name","subtitle_field":"sku"}'),
('av-02', 'product_category', 'Categories', '📁', 'cards', 1, '{"image_field":"image","title_field":"name","subtitle_field":"description"}'),
('av-03', 'collection', 'Collections', '🏷', 'cards', 2, '{"image_field":"image","title_field":"name"}'),
('av-04', 'testimonial', 'Reviews', '💬', 'table', 3, '{"columns":["name","quote","rating","product"]}'),
('av-05', 'blog_post', 'Blog', '📝', 'table', 4, '{"columns":["title","date","category","featured"]}'),
('av-06', 'faq', 'FAQ', '❓', 'table', 5, '{"columns":["question","category","order"]}'),
('av-07', 'shipping_zone', 'Shipping', '🚚', 'table', 6, '{"columns":["name","countries","flat_rate","free_above","active"]}'),
('av-08', 'store_policy', 'Policies', '📋', 'table', 7, '{"columns":["title","slug_key","order"]}'),
('av-09', 'team_member', 'Team', '👤', 'cards', 8, '{"image_field":"photo","title_field":"name","subtitle_field":"role"}'),
('av-10', 'contact_inquiry', 'Messages', '✉', 'table', 9, '{"columns":["name","email","subject","order_number"]}'),
('av-11', 'return_request', 'Returns', '↩', 'table', 10, '{"columns":["name","email","order_number","reason"]}'),
('av-12', 'newsletter_signup', 'Newsletter', '📧', 'table', 11, '{"columns":["email","name"]}');
