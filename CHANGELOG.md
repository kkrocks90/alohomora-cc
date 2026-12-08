# Changelog

All notable changes to Chocolate Circle are recorded here. The project follows
[Semantic Versioning](https://semver.org/): patch for fixes, minor for new features, major for breaking changes.

For every release: add an entry below, bump `version` in `package.json`, commit, and tag `vX.Y.Z`.

## v1.74.1 - 2026-12-08

- Delivery charges: default store state is now Tamil Nadu and same-state courier is Rs 155 first 500 g + Rs 15 per extra 500 g, matching real courier slips.

## v1.74.0 - 2026-12-05

- Out of stock: new **In stock** toggle on the admin product form. Out-of-stock products show an Out of stock badge and greyed photo on every listing (shop, home, wishlist, related), a disabled button on the product page, are dropped from saved bags, and are rejected at checkout by the Worker.
- Needs D1 migration 0027 (adds products.in_stock) and a Publish to storefront after toggling.

## v1.73.0 - 2026-12-05

- The storefront is now an installable Progressive Web App: web manifest, home-screen icons (incl. maskable), service worker with cached static files and an offline page. Pages stay network-first so content is always fresh; admin and ops are never cached.

## v1.72.1 - 2026-12-04

- Admin: the product Duplicate action is now a compact copy icon next to Edit (also on mobile).

## v1.72.0 - 2026-12-04

- Seasonal products: a product can be tied to a season (theme). It is sold on the storefront only while that theme is live, and hidden otherwise.
- Admin: new **Season** option on the product form and a **Duplicate** button that copies a product so only the name, photo and season need changing.
- Needs D1 migration 0026 (adds products.season).

## v1.71.6 - 2026-12-04

- Mobile: themed hero banner with no live offer now shows a single centred cloud/art above the title instead of two clipped corner clouds.

## v1.71.5 - 2026-12-04

- Admin: WhatsApp order share no longer lists the event date under Customisation; it is shown once, in bold, under Delivery.

## v1.71.4 - 2026-12-04

- Admin: the order's Share on WhatsApp message now includes the customer's mobile number and a cleaner, emoji-structured layout.

## v1.71.3 - 2026-12-04

- Removed the automated WhatsApp order alerts (Wassi). Order emails are unchanged; wa.me chat links stay.

## v1.71.2 - 2026-12-04

- WhatsApp: log the provider's error response and support an optional WASSI_DEVICE var, to diagnose missing order alerts.

## v1.71.1 - 2026-12-02

- Mobile: themed banner now uses a theme-coloured offer strip on top with the art centred above the title (replaces the side-by-side layout).

## v1.71.0 - 2026-12-02

- Mobile: themed banner redesigned. Art sits left of the text and the offer is a theme-coloured bar at the bottom with a larger, bolder discount badge (all themes).

## v1.70.5 - 2026-11-14

- Fix: on mobile the banner text moves up beside the corner art instead of below it.

## v1.70.4 - 2026-11-14

- Fix: on desktop the themed corner art sits at the top of the main banner (all themes).
- Removed the centre emoji (umbrella, gift, etc.) from themed hero banners.

## v1.70.3 - 2026-11-14

- Fix: on mobile the themed corner art now sits at the top of the main banner, directly below the offer band.

## v1.70.2 - 2026-11-14

- Fix: on mobile, themed corner art sits at the top corners of the offer band and the offer text no longer collides with the theme garland.

## v1.70.1 - 2026-11-14

- Fix: themed corner art (e.g. rain clouds) is now visible on mobile while an offer is live.

## v1.70.0 - 2026-11-14

- The home page now shows one themed banner. A live flat discount appears as a theme-coloured band at the top of it instead of a separate banner, and the Shop button is the only call to action.
- Redrew the corner art for every themed banner (rain clouds, Christmas trees, medals, wheat, balloons, kites, hearts) as light animated illustrations that respect reduced motion.

## v1.69.1 - 2026-11-12

- Fixed the alignment and styling of the flat discount Applies to dropdown.

## v1.69.0 - 2026-11-12

- The flat discount can now apply to all products or just one category (new Applies to choice in admin). Prices, banner, checkout and the order total all follow the chosen category. Needs the 0025 migration.

## v1.68.7 - 2026-11-12

- Themes: the shop heading band, product tags, mobile tab bar, borders, text and shadows that were hard-coded warm browns now follow the active theme's colours.

## v1.68.6 - 2026-11-12

- Admin: removed the Refresh button.

## v1.68.5 - 2026-11-12

- Admin mobile: the refresh icon now sits in the top bar next to the menu button, so it is always reachable.

## v1.68.4 - 2026-11-12

- Admin: switching menu sections now shows a short spinner (about 0.7s) before the section appears.

## v1.68.3 - 2026-11-12

- Admin: Order board moved out of the side menu into a link on the Order book page (operations staff still land on it directly). Refresh is now a small icon-only button.

## v1.68.2 - 2026-11-12

- Mobile: customer reviews now sit in a horizontal row you swipe through, with snap-to-card scrolling.

## v1.68.1 - 2026-11-12

- Publish from the admin now rebuilds with the theme of the last successful deploy, so a manually chosen theme sticks. The deploy run name records the theme.

## v1.68.0 - 2026-11-12

- Kanban order panel: tapping a product opens a closable popup with its photo(s), description, price, pack size, size/weight and what was ordered (works for operations staff too).

## v1.67.0 - 2026-11-12

- Manual publishing: saving products, categories, flavours or FAQs no longer starts a site rebuild. Press Publish to storefront (now also on the Categories, Flavours and FAQs tabs) when you are done editing. Needs a Worker deploy.
- About page FAQs are now collapsible questions.

## v1.66.0 - 2026-11-11

- Admin FAQs tab (desktop only): add, edit, reorder and remove the About-page FAQ. Saved FAQs feed the About page and its FAQPage markup at the next publish. Needs migration 0024 and a Worker deploy.

## v1.65.0 - 2026-11-11

- AI and search visibility: added /llms.txt (shop summary, categories and product list), explicit robots.txt rules for AI crawlers (private pages excluded), and an About-page FAQ with FAQPage structured data.

## v1.64.5 - 2026-11-10

- Faster storefront: admin-only CSS moved out of the shared stylesheet and only the active theme's CSS is loaded, cutting render-blocking CSS from about 226 KB to about 109 KB.

## v1.64.4 - 2026-11-10

- Order panel on the board no longer has stage buttons; the stage is shown as text and orders can only be moved by drag and drop.

## v1.64.3 - 2026-11-10

- Order board auto-scrolls sideways while dragging a card near the left or right edge, so cards can be dropped into columns that are off-screen.
- Hid the board's scroll bar on mobile.

## v1.64.2 - 2026-11-10

- Order board details panel now slides back out to the right when closed.
- Mobile admin side menu is narrower with smaller text.

## v1.64.1 - 2026-11-10

- Order board: on mobile the order details now slide in from the right like the admin menu (instead of a bottom sheet), with a slide animation on desktop too.

## v1.64.0 - 2026-11-10

- WhatsApp order alerts through Wassi: the customer and the owner get a message when an order is placed. Needs the `WASSI_API_KEY` Worker secret and `WASSI_ADMIN_PHONE` var; does nothing until set.

## v1.63.2 - 2026-11-10

- Order board shows Confirmed, Preparing, Ready and Out for delivery only (New orders are handled in the Orders tab). Removed the move-forward buttons; cards are moved by dragging.

## v1.63.1 - 2026-11-10

- Order board now ends at Out for delivery. Delivered and cancelled orders are hidden from it (change those from the Orders tab). Removed the Unpaid filter and Show cancelled toggle; payment status still shows on each card.

## v1.63.0 - 2026-11-10

- Added an Operations role (set `OPERATIONS_EMAILS` in the Worker vars). Operations staff sign in at /admin/ and see only the Order board.
- Added a kanban Order board with drag and drop between stages, due-date chips, search and filters, and an order detail drawer.

## v1.62.3 - 2026-11-10

### Fixed

- Mobile admin: page no longer scrolls behind the open side menu.

## v1.62.2 - 2026-11-10

### Changed

- Mobile admin: View store and Sign out moved into the side menu; menu items made smaller.

## v1.62.1 - 2026-11-10

### Fixed

- Admin desktop: sidebar menu no longer drops below the Dashboard content.

## v1.62.0 - 2026-11-10

### Added

- Admin: new Dashboard tab (opens first) with summary tiles moved out of the page header, plus 14-day revenue chart, orders by status, top products, popular flavours, needs-attention and recent orders. Responsive on desktop and mobile.

## v1.61.0 - 2026-11-09

### Added

- Delivered orders now have Request review (WhatsApp message with the Google review link) and Copy review link buttons.

## v1.60.5 - 2026-11-09

### Changed

- Admin Reviews: redesigned form (aligned fields, star-rating picker, toggle switch) and review cards with stars, location and product badges.

## v1.60.4 - 2026-11-09

### Changed

- Admin desktop layout is much wider on large screens.

## v1.60.3 - 2026-11-09

### Changed

- Storefront and admin mobile side menus: smaller, more compact items.
- Removed Featured and Good to know from the storefront side menu.

## v1.60.2 - 2026-11-09

### Fixed

- Admin: removed leftover duplicate category and flavour forms so each page only shows its own add form.

### Changed

- Admin desktop and tablet: tabs are now a vertical sidebar so every section is visible.

## v1.60.1 - 2026-11-09

### Fixed

- Admin mobile menu: the burger button now sits in the header like the storefront, and the drawer is no longer hidden behind the header.

## v1.60.0 - 2026-11-09

### Changed

- Admin: Product categories and Flavours are now separate menu items.
- Redesigned both pages as mobile-friendly cards with count badges, full-width inputs, equal-width action buttons and a sticky Save bar for flavours.

## v1.59.1 - 2026-11-09

### Changed

- Mobile admin menu now slides in from the right and matches the storefront menu (heading, close button, serif links with arrow chips).

## 1.59.0

- Public order tracking page (/track/): enter order number plus phone or email, no sign-in. Shows progress only, no address or contact details. Linked from header, footer and mobile menu.
- Customer reviews: admin Reviews tab to add, edit, hide and delete testimonials; published ones show on the home page. New migration 0023.
- Analytics and Search Console: optional, switched on by repo variables PUBLIC_GA_ID, PUBLIC_CF_ANALYTICS_TOKEN, PUBLIC_SEARCH_CONSOLE_VERIFICATION.
- Google Business Profile: optional PUBLIC_GOOGLE_MAPS_URL and PUBLIC_GOOGLE_REVIEW_URL add a Find us on Google card, a review link and structured data.
- Privacy policy updated for analytics and tracking.

## 1.58.1

- Arrow icons no longer turn into blue emoji boxes on iPhone (all pages).
- Admin on mobile: tabs are now a slide-in side menu, View store and Refresh sit side by side, and Categories and Flavours rows are stacked and easier to tap.
- Delivery calculator result is now short: location, distance, delivery type and cost.

## 1.58.0

- Home page hero illustration is now themed for Birthday, Christmas, Independence Day, Monsoon, Pongal, Republic Day and Valentine's Day (colours, corner motifs and label), matching the Diwali one.

## 1.57.0

- Product weight and dimensions are now per piece. Pack weight = piece weight x pieces in the pack size (8 g in a Pack of 40 = 320 g), ready for when delivery charges are applied to orders.
- Admin product form and product page labels clarify per-piece values.

## 1.56.3

- Contact page: compact horizontal cards on mobile.

## 1.56.2

- Fixed product photo slider arrows showing question marks.
- Desktop header: wishlist icon now sits next to Login / My profile.

## 1.56.1

- Admin page: added a View store button.
- Header shows Admin (linking to the admin page) instead of Login when signed in as admin.

## 1.56.0

- Added a Contact us page (WhatsApp, phone, email, Instagram, location, helpful links), linked from the footer, mobile menu, About page and sitemap.

## 1.55.1 - 2026-11-08

- Delivery charges settings: on wide screens the Weight card now sits under Porter, beside the taller Courier card, instead of floating alone.

## 1.55.0 - 2026-11-08

- Manual orders have an optional delivery charge. It is added to the order total (and balance due), saved on the order (migration 0022), editable later, and shown on the invoice, the order page and the confirmation emails.

## 1.54.3 - 2026-11-07

- Order and enquiry notifications now go to customer.support@chocolatecircle.in (the primary admin). The earlier Gmail addresses remain admins.

## 1.54.2 - 2026-11-07

- customer.support@chocolatecircle.in is now the public contact address, the reply-to on order emails (new `SUPPORT_EMAIL` setting) and an admin account.

## 1.54.1 - 2026-11-07

- Added admin.chocolatecircle@gmail.com as a second admin via the new `ADMIN_EMAILS` setting.

## 1.54.0 - 2026-11-07

- PIN code lookups now use a bundled dataset (about 7,100 PIN codes, MIT-licensed) for coordinates, state and area, so they are instant and reliable. PIN codes outside the dataset still fall back to the free live lookups.
- Delivery charge calculator and checkout use OpenRouteService road distance when the optional ORS_API_KEY secret is set, and fall back to straight-line distance otherwise.
- Removed the optional Google Maps integration added in 1.53.0.

## 1.53.0

- Google Maps support (optional). When the Worker secret GOOGLE_MAPS_API_KEY is set, PIN code lookups use the Google Geocoding API and the admin delivery calculator uses Google driving distance. Without the key, or if Google fails, it falls back to the free lookups and straight-line distance.

## 1.52.0

- Admin delivery charge calculator now takes the customer's PIN code and works out distance (from the store) and state automatically, showing the town and km.
- Total weight is a dropdown (250 g to 20 kg) with the allowed range shown; 20 kg is the 2-wheeler Porter limit.
- Needs a Worker deploy.

## 1.51.1

- Admin delivery charges redesigned: iOS-style on/off switch, unit badges (₹, km, g) on inputs, grouped same-state and other-state courier rates, mobile-friendly single-column layout.

## 1.51.0

- Admin: new Delivery charges tab. Editable Porter rules (radius, base charge, included km, per extra km), courier rules (weight slab, same-state and other-state rates), default weight for products without one, and a charge calculator. Pickup is always free.
- Master switch to charge for delivery, OFF by default. Customer checkout is unchanged until charges are applied to orders.
- Needs migration 0021 and a Worker deploy.

## 1.50.0

- Subtle hero banner motion on all themes: floating centrepiece, diya flame flicker, soft light sheen. Transform/opacity only, disabled for reduced motion.

## 1.49.3 - 2026-11-04

- On phones the order status checkboxes are a swipeable single row. Order cards use larger text.

## 1.49.2 - 2026-11-04

- Admin order cards are compact: order no, status, payment status, items, and customer name, email and phone. Address, delivery, promo and Razorpay details are on View details.

## 1.49.1 - 2026-11-04

- Order book hides Cancelled orders by default too, and the status checkboxes are a larger two-column grid on phones.

## 1.49.0 - 2026-11-04

- **Admin order book:** the status dropdown is now styled checkbox chips. Delivered orders are hidden by default; tick Delivered to see them.
- **Admin:** every order has a Share on WhatsApp button (items, flavours, customisation and delivery details only).
- **SEO:** descriptive alt text on the home category images and logos; admin page set to noindex.

## 1.48.1 - 2026-11-04

- Fixed the Browse treats button on the empty wishlist (centred, upright text).

## 1.48.0 - 2026-11-04

- **Wishlist:** heart on every product card and product page, saved on the shopper's device (no login), with a header heart + count, a mobile-menu link and a /wishlist/ page.
- **Share:** Share button on the product page uses the phone's share sheet, or copies the link on desktop.
- **Motion:** subtle fade-in, image hover zoom, press feedback and a heart pop. Transform/opacity only, theme-independent, disabled for reduced-motion users.

## 1.47.1 - 2026-11-04

- Dimensions example in the admin form is now length x width (no thickness).

## 1.47.0 - 2026-11-04

- Products have optional **Dimensions** and **Weight** fields in the admin product form (migration 0020). When set, they appear under the description on the product page.

## 1.46.2 - 2026-11-04

- Fixed the mobile side menu so the WhatsApp and Instagram buttons stay inside the panel: the menu scrolls if needed and spacing tightens on shorter screens.

## 1.46.1 - 2026-11-04

- Header: the profile link and Sign out now sit together on desktop.
- Profile: requests to the order service time out after 20 seconds, so the page shows an error and the sign-in form instead of loading forever.

## 1.46.0 - 2026-11-04

- Added a Sign out button to the desktop header and the mobile side menu, shown only while signed in (customer or admin).

## 1.45.1 - 2026-11-04

- Beautified the profile page: wider two-column desktop layout (details and addresses beside order history), card-style sections, tidier details list, rounded order cards and a cleaner stacked mobile layout.

## 1.45.0

- Optional **Sign in with Google** for customers (account page and checkout) and the admin. Set the public `GOOGLE_CLIENT_ID` in `worker/wrangler.toml` to enable it; until then the button stays hidden and email codes work as before. The admin is still restricted to `ADMIN_EMAIL`.

## 1.44.1

- Admin: Categories and Flavours now live in their own **Categories & flavours** tab, and the tab bar is redesigned as a pill-style segmented control.

## 1.44.0

- Flavours admin: edit any names and extra percentages, then press one **Save all changes** button (only changed rows are saved, one storefront rebuild). The per-row Save buttons are gone; Delete remains.

## 1.43.2

- Admin flavour checkboxes are now tidy pill chips (checkbox beside the name, filled when selected), and the extra-percentage field in the Flavours list is styled as a proper input.

## 1.43.1

- Flavour extras are now a percentage of the product price instead of a rupee amount (rounded to the nearest rupee). The flavour table column is `extra_percent` (migration 0019, not yet applied anywhere).

## 1.43.0

- Flavours now have a master list in the admin (new **Flavours** panel) with an extra amount per flavour, which can be 0. "Assorted" is included. Products pick their flavours from this list with checkboxes.
- A flavour's extra amount is added to the price of any product ordered in it. The product page shows "(+\u20B9N)" on flavour options and updates the price (and flat-discount strike-through) live; the bag, checkout, promo quotes and the Worker all price from base + extra.
- Requires migration 0019 (`flavours` table).

## 1.42.2

- Discounted prices are now aligned consistently: price and struck-through price sit on one line, the flavour count sits underneath, and the "N% off" label is a badge on the product photo instead of wrapping beside the price.

## 1.42.1

- The home page flat-discount banner is now a tappable link to the shop, with a round "N% OFF" badge and a "Shop the sale" button.

## 1.42.0

- While a flat discount is live, product cards (home, shop) and the product page show the original price struck through, the discounted price and an "N% off" badge.

## 1.41.0

- New flat discount: a sitewide, percentage-only discount set in the admin Promos tab (name, percentage, optional end date, on/off). Applied automatically at checkout, enforced by the Worker, and shown on the order.
- While a flat discount is live, promo codes are blocked and the checkout code box is hidden.
- The home page now advertises only the flat discount. Coupon codes are no longer shown on the home or shop pages.
- Migration 0018 adds `flat_discount`. Apply it before deploying the Worker.

## 1.40.2

- Home: "Good to know" icons are now round badges on mobile and tablet instead of a full-width bar.

## 1.40.1

- Home: removed the "A celebration coming up?" strip; the event-date tip is now a fourth card in "Good to know".

## 1.40.0

- Every seasonal theme has a matching category (e.g. "Diwali Special"). The theme banner and hero button now open the shop filtered to it, and its chip always shows while that theme is live.
- Migration 0017 seeds the eight seasonal categories (hidden by default) so products can be assigned to them in the admin.

## 1.39.1

- Admin: success and error messages now appear as a popup toast (auto-dismiss, closable) instead of a line at the top.
- Admin: nicer category text field (stacked label, rounded input, focus ring).

## 1.39.0

- Admin: new Categories manager (Products tab) to add, rename, hide/show and delete categories.
- Renaming cascades to products, promo codes and custom fields; delete is blocked while a category is in use.
- Hidden categories are removed from shop filters and home category cards.
- Migration 0016 adds `catalogue_categories.hidden` and backfills product categories. Apply it before deploying the Worker.

## 1.38.2

- Docs: README rewritten and the functional specification brought up to date (themes, discount on manual orders, Worker deploy workflow, catalogue, status and roadmap).

## 1.38.1

- Header garland now follows the theme: Christmas red and green bulbs, tricolour dots for Republic and Independence Day, raindrops for Monsoon, confetti for Birthday, hearts for Valentine's Day and grain and turmeric for Pongal.

## 1.38.0

- New themes: monsoon, christmas, republic-day, pongal, birthday, independence-day and valentines-day. Each has its own palette, ribbon banner and hero banner. Pick one from the theme dropdown when running the Pages deploy workflow.

## 1.37.0

- Shop page search, sort and category chips restyled on desktop and mobile: soft shadows, focus ring, custom sort arrow, roomier chips. Diwali theme adds gold borders and a maroon/gold active chip.

## 1.36.1

- Diwali theme: the footer logo text was dark on the maroon footer; it is now cream and gold.

## 1.36.0

- Admin manual orders can now have a discount (INR amount). It reduces the order total, shows in the invoice, order details, customer account and order emails, and is included when editing an order.
- Diwali theme: more space between the garland and the promo banner on mobile.

## 1.35.1

- Diwali theme: added a small gap so the garland no longer overlaps the promo banner on mobile.

## 1.35.0

- The Pages deploy workflow now has a theme selector (repo-setting, default, diwali) when run manually.

## 1.34.0

- Themes can now swap the home hero image (`heroImage` in `src/config/theme.ts`). Diwali uses a new illustration with a lit diya, marigold and a warm saffron background; the base theme keeps the original.

## 1.33.0

- Added a Diwali hero banner (maroon and gold panel with swaying lanterns, diya and a "Shop Diwali gifts" button) on the home page. It is part of the theme config (`heroBanner` in `src/config/theme.ts`), so it disappears when the theme is switched to `default`.

## 1.32.0

- Added a theme system and a Diwali theme (maroon and gold palette, ribbon banner, marigold garland under the header, twinkling hero lights) for desktop and mobile. Switch with the GitHub variable SITE_THEME (`default` restores the base look). Admin pages are unchanged.

## 1.31.2

- Footer logo is now white so it is visible on the dark footer.

## 1.31.1

- Home page "our story" section now shows the new brand logo instead of the ringed "C".

## 1.31.0

- New brand logo (C in a circle with a cocoa pod) replaces the plain "c" mark in the site header, footer and admin header, plus the favicon, Apple touch icon and structured-data logo.

## 1.30.2

- Buttons are now pill-shaped on mobile too, matching desktop.

## 1.30.1

- Mobile polish for the redesigned admin forms (add product, order, customer, promo, custom field): tighter cards, 16px tap-friendly inputs, stacked order lines, sticky full-width action bar.

## 1.30.0

- Corporate enquiry form now emails the shop directly (subject: "Corporate enquiry: <company> - <quantity> (<occasion>)", reply-to set to the enquirer). WhatsApp remains as a second button. Includes a spam honeypot.

## 1.29.0

- Corporate page client logos are now an endless auto-scrolling slider: drag with the mouse, swipe on mobile, use the arrows or keyboard to move faster. Pauses on hover/touch; respects reduced motion.

## 1.28.0

- New orders now send an email to the shop (ADMIN_EMAIL) and a confirmation email to the customer via Resend. Covers online checkout, promo-covered free orders and admin manual orders. Email failures never block an order.

## 1.27.1

- Polished the Corporate orders page on mobile: full-width buttons, compact cards, 2-column logos, stacked steps, full-bleed enquiry form with larger inputs.

## 1.27.0

- Added a Corporate orders page (/corporate) with offerings, client logos (served directly and through event management partners), and a requirements form that sends a prefilled WhatsApp message or email. Linked from the header, menu and footer.

## 1.26.1

- Admin: the Create manual order, Customer details, Promo code and Custom field forms now use the same sectioned card design as the product form (grouped sections, consistent inputs, dark total bar, cleaner item rows).

## 1.26.0

- Manual orders can now be recorded as Unpaid, Partially paid (with the amount received) or Paid in full, when creating or editing.
- Order cards show the received amount and balance due; the Unpaid stat counts balances; payment links are issued for the balance only.
- New migration 0015 adds `amount_received_paise` to orders.

## 1.25.2

- Fixed the admin dashboard hanging on "Opening dashboard..." (leftover add-photo handler removed in the product form redesign).

## 1.25.1

- Admin order cards: items are now a tidy list (name and extras on the left, quantity on the right) directly under the delivery details, with the status controls pinned to the bottom so side-by-side cards line up.
- Admin Products: redesigned add/edit form with Photos, Details and Options sections, three photo slots with a "Main" badge, a rupee price field and toggle rows.

## 1.25.0

- Up to 3 photos per product. The product page has a swipeable gallery with arrows and dots; shop, home and related cards show the main photo only.
- New admin Products tab: add and edit products, hide or show them, and upload photos (resized in the browser, stored in Cloudflare R2).
- Existing product photos are copied to R2 (migration 0014).
- The storefront build now pulls the live catalogue from the Worker. Saving a product can trigger a site rebuild once the `GITHUB_DISPATCH_TOKEN` Worker secret is set.

## 1.24.0

- Products phase 1: catalogue now lives in D1 (migration 0013 seeds all 48 products and categories). The Worker reads prices, flavours and categories from D1 (30 s cache) for checkout, promos, custom fields and admin, falling back to the bundled JSON if the table is empty.
- New public `GET /products` endpoint. The storefront still builds from products.json until the next phases.

## 1.23.0

- Admin sessions now persist across browser restarts (until sign out or expiry).
- Signing in as admin from the customer sign-in page, or opening My profile with an active admin session, goes straight to the admin dashboard.

## 1.22.0

- Admin: edit manual orders (customer, address, delivery, event date, items, quantities, prices). Catalogue items now have an editable price per order.
- Changing the amount of an unpaid order cancels its old payment link.

## 1.21.5

- Manual orders: maximum quantity per item raised to 5000.

## 1.21.4

- Admin order cards: status and payment labels now share one uniform size; fixed stretched payment badge.

## 1.21.3

- Manual orders: maximum quantity per item raised to 3000.

## 1.21.2

- Admin order cards: smaller, aligned action buttons.
- Manual orders: quantity is now a number box instead of a dropdown.

## [1.21.1]

### Changed
- Admin redesign: summary tiles (new, open, unpaid, paid revenue), colour-coded status and payment chips, two-column order/customer/promo cards on desktop, sticky tabs and header, larger touch targets and tidier action buttons on mobile.

## [1.21.0]

### Added
- Admin: "Get payment link" on unpaid manual orders creates a Razorpay payment link with Copy and WhatsApp buttons. Paid links mark the order paid automatically through a signed webhook (`POST /razorpay/webhook`, needs the `RAZORPAY_WEBHOOK_SECRET` Worker secret). A "Mark as paid" button is the manual fallback. Requires migration `0012`.

### Changed
- Custom products in manual orders now use a separate "+ Custom item" row (name with saved-name suggestions, price, quantity) instead of being mixed into the product dropdown.

## [1.20.0]

### Added
- Admin manual orders can include custom products: pick "+ New custom product...", type a name and price. Names are saved separately (migration `0011`) and reappear under "My custom products" for later orders. They never appear in the store.

## [1.19.2]

### Fixed
- Custom fields (e.g. Customisation) now span the full width of the product options and checkout forms on mobile instead of sitting in a half-width column.

## [1.19.1]

### Fixed
- Admin dashboard login now accepts legacy order payloads that do not include custom-field snapshots, so OTP sign-in no longer fails with "invalid admin data" on older/test orders.
- Missing item/order custom snapshots are normalized to empty lists on the client, preventing runtime errors while keeping invoice and order views working.

## [1.19.0]

### Changed
- The checkout "Event date" and the product-page wrapper "Customisation" inputs are now admin-managed custom fields (seeded by migration `0010`), so they can be edited, reordered, retargeted or disabled from the admin Custom fields tab.
- Custom text fields support minimum and maximum length; date fields can be limited to today or later.
- Wrapper text is no longer required by the Worker. Existing orders keep their stored event date and wrapper text.

## [1.18.0]

### Added
- Admin "Custom fields" tab: create, edit, enable/disable and delete fields at product-detail or checkout level (text, textarea, number, date, dropdown, radio, checkboxes, checkbox), with required flag, placeholder, help text and targeting by all products, categories or specific products.
- Answers are validated server-side and shown in the cart, checkout, thank-you page, order detail, invoice, WhatsApp share and admin orders.
- Migration `0009_custom_fields.sql` (apply before deploying the Worker).

## [1.17.0] - 2026-10-20

### Added
- New product: Chocolate Frogs (Set of 6), Rs 1500, listed under both Kids B'Day Special and Elite Gifting. Chocolate flavour only, no wrapper customisation.
- Products can now appear in more than one category via an optional `extraTags` field; the store filter and category promo codes respect it.

## [1.16.3] - 2026-10-20

### Added
- New product: Chocolate Bouquet (Pack of 1), Rs 850, in Elite Gifting. All flavours, wrapper customisation available.

## [1.16.2] - 2026-10-20

### Added
- New product: Heart Chocolate Box (Pack of 1), Rs 900, in Elite Gifting. Chocolate or Nuts flavour, no wrapper customisation.

## [1.16.1] - 2026-10-20

### Added
- New product: Heart Chocolates (Pack of 50), Rs 500, in Chocolate treats. All flavours available, no wrapper customisation.

## [1.16.0] - 2026-10-20

### Added
- New product: Assorted Heart Chocolates (Pack of 1), Rs 1350, in Elite Gifting. No flavour choice.
- Products can be marked `customizable: false`: no wrapper description is asked for on the product page, cart or checkout, and the Worker accepts an empty wrapper for them.

## [1.15.1] - 2026-10-20

### Fixed
- Downloaded or printed invoices were blank because the invoice container stayed hidden; it is now shown while printing.

## [1.15.0] - 2026-10-20

### Added
- Order detail page (/order/?id=...) for customers and the admin: items, totals, delivery details, progress tracker, and a Download invoice button (use Save as PDF in the print window).
- Admin can update an order's status from the detail page, which also shows payment references.
- "View details" links from the profile order cards, the admin order list and the thank-you page.
- The thank-you page's WhatsApp share now includes the order ID, items, total, event date and delivery method (no address or phone).

### Changed
- The admin invoice now uses the shared invoice renderer.

## [1.14.4] - 2026-10-20

### Changed
- Moved both Lollipops to Chocolate treats and removed the Candies & sweets category.

## [1.14.3] - 2026-10-20

### Changed
- Categories: renamed "Gifts & hampers" to "Hampers", removed "Tradition Specials", added "Bulk Specials".
- Products: removed Dry Grapes (In a bottle); moved Stationary Chocolate, Cone options, Choco Dabba, Choco Cards, Folded Card Chocolate and both Mini Cards to Kids B'Day Special; Bangle Chocolate to Hampers; Stick Candy Junior, Stick Candy and Peanut Candy to Chocolate treats.
- Promo-code category lists come from the same data, so the Worker needs a redeploy to pick up the new category names.

## [1.14.2] - 2026-10-20

### Fixed
- The profile and admin pages no longer flash the sign-in form while a saved session loads; a spinner is shown instead.

## [1.14.1] - 2026-10-20

### Fixed
- Product names in the product page's "You may also like" row were oversized because the section-heading style leaked onto the card titles.

## [1.14.0] - 2026-10-21

### Added
- Per-product Open Graph share images (1200x630), `og:type=product`, and richer descriptions with price and pack size.
- Product, BreadcrumbList and Store/Organization JSON-LD structured data.
- `lastmod` in the sitemap.

### Fixed
- Accessibility (Lighthouse 100 on key pages): cart drawer and mobile menu are `inert` when closed, product card heading order, redundant labels, colour contrast, and select spacing.

## [1.13.0] - 2026-10-20

### Added
- Product page: sticky image on desktop, trust badges, preparation-time note and a "You may also like" row.
- Checkout: step indicator, rounded fields, and an assurance list (secure payment, lead time, WhatsApp help).
- Thank-you page: confirmation badge, order progress tracker, estimated ready date and a WhatsApp share button.
- Account: order history cards now show a progress tracker and a status pill.
- Policy pages: an automatic "On this page" contents list.
- Branded 404 page.
- Store: the search and category bar now stays pinned on desktop too.
- Admin: mobile-friendly scrolling tabs and stacked filters.

## [1.12.0] - 2026-10-20

### Changed
- Desktop header: animated underline on nav links, pill-style Login, and a filled cocoa "My bag" button with a soft shadow.
- Mobile side menu: rounded panel, icon-badged links, and a footer with tagline plus WhatsApp and Instagram buttons.

## [1.11.0] - 2026-10-20

### Changed
- Porter delivery radius increased from 15 km to 30 km. Beyond 30 km, courier is suggested. Terms, shipping and privacy policies updated.

## [1.10.1] - 2026-10-20

### Changed
- Mobile footer redesign: dark cocoa rounded panel, centred brand and tagline, pill "Shop all treats" link, side-by-side Instagram and WhatsApp buttons, and a two-column policy link list.

## [1.10.0] - 2026-10-20

### Changed
- Desktop visual polish: larger hero with soft glow and shadowed artwork, pill buttons, dark promise bar, rounded category cards, bordered product cards with hover lift, icon-badged "Good to know" cards, and a rounded closing banner.

## [1.9.3] - 2026-10-20

### Changed
- Product cards (home featured slider and store) now align their price and "Choose options" button across a row.
- Redesigned the "Choose options" button as a filled cocoa pill with an arrow chip.

## [1.9.2] - 2026-10-20

### Changed
- Smaller featured product cards on the mobile home page (square photo, compact text, no description).

## [1.9.1] - 2026-10-20

### Fixed
- Removed the small sideways scroll on mobile pages, caused by the off-canvas cart drawer extending past the screen.

## [1.9.0] - 2026-10-20

### Changed
- Mobile home page redesign: photo-first hero with a full-width pill button, swipeable promise pills, category cards and "Good to know" cards, tighter section spacing, and rounded story and closing cards.

## [1.8.0] - 2026-10-20

### Added
- New categories (no products yet): Kids B'Day Special, Tradition Specials, Elite Gifting. They appear as store filters and promo targets; they show on the home page once they have products. List lives in `src/data/categories.json`.

## [1.7.1] - 2026-10-20

### Removed
- Jujubes (In a bottle) and Colorful Candy (In a bottle) products.

## [1.7.0] - 2026-10-20

### Changed
- Orders now get a shop-generated order number (`CC-YYMMDD-XXXXX`) shown to customers, on the thank-you page, in the account page and on invoices.
- The Razorpay order ID is stored separately (`razorpay_order_id`) and shown only to admins, alongside the payment ID.
- Existing Razorpay-ID orders are remapped to new order numbers by migration `0008`.

## [1.6.0] - 2026-10-20

### Changed
- State is now a dropdown of all Indian states and union territories on checkout, profile and admin forms. PIN code lookup selects the matching state automatically, and older saved free-text states are matched where possible.

## [1.5.0] - 2026-10-20

### Changed
- Mobile profile page: sign-in form in a rounded card with a pill button, personal details as a clean card list, rounded order and address cards with a "Paid" pill, larger touch targets.

## [1.4.0] - 2026-10-20

### Changed
- Mobile product page: edge-to-edge square photo, larger price with a pack-size pill, quantity and flavour side by side, rounded 16px fields (no iOS zoom), pill-shaped Add to bag button.
- Mobile checkout: distraction-free (tab bar and WhatsApp button hidden), compact heading, City and State side by side, larger rounded fields, and a floating "Continue to secure payment" button.

## [1.3.0] - 2026-10-20

### Added
- Store: category chips (horizontally scrollable) replace the filter dropdown; rounded search with a clear button; compact sort dropdown.
- Store: sticky search/filter bar on mobile, "Showing X of Y treats" count, and a "Clear search & filters" button on the empty state.
- Hover polish on product cards (desktop).

### Changed
- Compact store heading on mobile so products appear sooner.

## [1.2.1] - 2026-10-20

### Changed
- Promo banner "Use code" is now a button that copies the code and shows a brief "Code copied" popup instead of redirecting to the store page.

## [1.2.0] - 2026-10-20

### Added
- Mobile bottom tab bar (Home, Shop, Bag with item count, Account) with safe-area support.
- Sticky "Add to bag" button on mobile product pages.

### Changed
- Mobile product cards: stacked price and full-width, larger "Choose options" button; 2-line description clamp; consistent card heights.
- WhatsApp button moved above the tab bar; form fields use 16px text to prevent iOS zoom.

## [1.1.0] - 2026-10-19

### Changed
- Delivery address now uses the PIN code only. Entering a PIN code fills the city and state automatically; the Google Maps address picker and its API key are removed.
- The Worker looks up each PIN code's approximate location itself to keep the 15 km Porter / courier rule, so the browser no longer sends coordinates.

### Added
- `GET /pincode/<pin>` lookup endpoint (India Post PIN data and OpenStreetMap Nominatim, cached for 30 days).

### Removed
- Google Maps address picker, `PUBLIC_GOOGLE_MAPS_API_KEY` and the map disclosure in the privacy policy.

## [1.0.1] - 2026-10-19

### Fixed
- Admin sign-in: the **Send OTP** button did nothing because the admin page script failed on load while setting up the new address map fields.

## [1.0.0] - 2026-10-19

Initial release.

### Added
- Static Astro storefront with product catalogue, product options and flavours, and cart.
- Checkout with Razorpay payments, customer accounts and sign-in.
- Delivery address with PIN code, city, state and a Google Maps address picker, used consistently in checkout, account and admin.
- Distance-based delivery estimate (Porter up to 15 km, courier beyond).
- Admin area for orders, customers and promo codes.
- Promo codes (percentage off products, categories or all; flat amount off above a minimum bill) with a checkout field.
- Home page promo banner and store ribbon showing an active promo.
- Auto-scrolling, repeating featured-products slider on mobile.
- WhatsApp contact button, privacy policy, and GitHub Pages deployment through GitHub Actions.
