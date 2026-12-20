# Cuackdra

> **The collectible duck store where you can spin the product before you buy it.**

A Flutter + Serverpod e-commerce application for collectible rubber ducks, built around one idea: a buyer should be able to inspect a collectible from every angle before paying for it — and a small merchandising team should be able to change the catalog without anyone hitting refresh.

---

## The problem

Rubber ducks are not bath toys in this category. They are small, serialized design objects. Collectors buy them in series, they chase editions, and the value sits in the sculpt, the paint finish and the proportions. A collectible is a *visual* purchase.

Yet the entire category is sold through listings that show three or four flat photographs. That gap is the problem:

- **The buyer cannot inspect the object.** A photo on white tells you almost nothing about the silhouette from the back, the paint coverage, or how the piece reads at real scale. Collectors are asked to buy on trust.
- **The listing is static.** Nothing about the page communicates "this is a real, physical, photographed object" the way a rendered model does.
- **And for the seller, the catalog is stale by default.** Most small e-commerce builds are request/response: the app asks, the server answers, and if a price changes or an item sells out, the storefront only finds out on the next pull. Every open session is showing numbers that may no longer be true.

Cuackdra attacks the first two from the product side, with a 3D viewer embedded in the product page. It attacks the third from the architecture side, with a live event system that pushes catalog changes to connected clients in real time.

---

## The product

Cuackdra is a complete shopping journey, not a mockup. A customer can:

1. **Browse** a curated home with carousels of featured pieces.
2. **Search** the catalog with filters.
3. **Open a product page** with photography, price, series, badges, and a working 3D viewer.
4. **Favorite** a piece and come back to it.
5. **Build a cart** and check out.
6. **Track orders** — history and per-order status.
7. **Earn Cuacks** — a loyalty balance that accrues on every purchase.

All of it runs against a real **Serverpod** backend. No screen is a mock. The catalog in the video is a live database, the admin panel writes to the same database, and the running app receives those writes.

---

## What makes it different

### 1. A 3D viewer built into the product page

This is the core of the product, and it is the part that is genuinely hard.

The product detail page embeds a real-time viewer built on `flutter_scene`, and it does the things people actually expect from a 3D viewer:

- **Auto-rotation.** The piece spins on its own at 8 degrees per second, so a buyer who does nothing still sees it move.
- **Free orbit.** Press and drag to rotate the camera by hand. Yaw and pitch are computed with real quaternion math against the gesture delta, and the camera stays on a fixed orbit radius, so the object never distorts or flips as you drag.
- **Detail highlight.** Press and hold to light the mesh up in accent orange — the way a collector would tilt a piece toward a lamp to inspect the paint.
- **Play/pause and reset.** Take manual control, then snap back.
- **It degrades gracefully.** A loading state while the model parses, and a localized "viewer unavailable" message if it cannot render, instead of a black box or a crash.

The gesture handling, the camera rig and the performance profile are the part of this that took the real engineering. They are done, and they are demonstrable on camera. What is next is connecting an individual model to an individual product — which is plumbing, not reinvention, and is described in the roadmap.

### 2. A live catalog, not a pull-to-refresh

The backend is wired for push, not pull. There are three Serverpod Message Central channels:

| Channel | Audience | Carries |
|---|---|---|
| `cuack_catalog` | Public, no session required | Catalog changes |
| `cuack_staff` | Staff only | Orders and catalog |
| `cuack_user_<id>` | A single signed-in user | That user's favorites and order updates |

When someone changes a product in the admin panel, the change is posted to the catalog channel and every connected app receives it. No refresh, no stale price sitting on a screen in someone's living room.

**This is the shot to watch in the demo:** open the app on a product page, switch to the admin panel in a second window, change the price or the published status, and save. Switch back. The storefront has already changed. The camera never cut.

### 3. Loyalty that is actually accounted for

Every product carries a `cuackPoints` value. When an order is created, the server walks the cart, multiplies each product's points by its quantity, and adds the total to the user's `cuacksClub` balance — inside the same database transaction that creates the order and clears the cart.

No client-side arithmetic, no lost points from a race condition, no balance that drifts from the order history. The loyalty balance is a fact in the database, derived from real orders, and it is consistent by construction.

---

## Under the hood

This is a working production-shaped codebase, not a prototype skeleton.

**Mobile app (Flutter)**
- Riverpod for state, `go_router` for navigation.
- Clean architecture with a hard split between presentation, domain and data. Twelve presentation domains: auth, cart, checkout, favorites, home, orders, order detail, PDP, profile, search and the main shell.
- A localization layer from day one, so the interface is not hardcoded to one language.

**Backend (Serverpod 4.x)**
- Sixteen endpoint classes exposing sixty methods, organized by domain: `catalog`, `search`, `home`, `cart`, `orders`, `favorites`, `profile`, `admin`, `auth`, `seed`.
- Eight database migrations, and a typed data layer with real transactional boundaries.
- **Prices are computed server-side.** The client cannot submit a price; the order reads it from the `Product` row. A tampered client gets the correct price, not its own.
- **Order creation is atomic.** One transaction snapshots the prices, writes the order, clears the cart, increments the order count and accrues the loyalty points. It either all happens or none of it does.
- Role separation between the public catalog channel and the staff-only channel.

**Admin panel (Flutter Web)**
- A separate web application for merchandising: product CRUD, main-photo and gallery upload, publication state, and order management with status changes.
- Writes to the same database the app reads from, and broadcasts to the live channels.

**Quality**
- 77 app tests, 31 admin tests, 88 server tests.
- Clean static analysis across all three packages.

---

## Where it honestly stands

An investor should be able to trust the rest of this document because of this section.

- **Payments are not yet processed.** Checkout records the selected payment method and creates the order; no payment gateway is integrated. This is the highest-priority build.
- **Email is logged, not sent.** Registration and password-reset codes are written to the server log in development. The hooks for a real transactional provider are in place; the provider is not connected.
- **Not every product has a 3D model yet.** The pipeline is built end to end: the admin converts a `.glb` to `.fsceneb` in the browser, previews it, uploads it, and the storefront serves it from `/models/**` with an LRU cache. A product with no model simply shows no 3D, because the bundle still carries one shared demo model that the mock catalogue uses.
- **The interface is Spanish-only today.** The localization layer is in place, so additional languages are additive work rather than a rewrite.
- **The admin panel is web only.** Mobile admin is not built.
- **Not yet deployed to production.** The stack has been developed and exercised locally end to end.

---

## Roadmap

**Next**
- Attach 3D models to the rest of the catalogue. The upload path exists; what is left is producing models that fit the 4 MB budget, since a naive export of the demo duck is already over it.
- Integrate a real payment gateway.
- Connect real transactional email for registration and password reset.
- Ship additional languages.

**Then**
- Mobile admin.
- A write path for reviews and ratings: the model, the read endpoint and the PDP display exist, but the only reviews today are seeded.
- Series and collection pages, so collectors can follow a run rather than browse a flat catalog.
- [TODO: further roadmap items]

---

## Team

[TODO: founders, roles, and the relevant experience behind the product and the engineering. Keep it short and specific — a technical investor reads this section for evidence that the people can finish what they started.]

---

## Business model

[TODO: how Cuackdra makes money. Decide and write this deliberately — direct retail margin, a collector membership tied to the Cuacks balance, a marketplace take rate for third-party sellers, or a combination. Note explicitly that "not yet decided" is an acceptable answer here if it is a real answer, but do not leave the section empty.]

---

## Market

[TODO: the market, sized. Which countries, who the buyer is, how large the collectible rubber duck and adjacent designer-toy market is, and why this buyer is reachable. Include sources for any figure quoted. A specific, sourced number is worth more than a large unsourced one.]

---

## The ask

[TODO: how much is being raised, at what stage, what the money buys, and what the resulting milestone is — for example, reaching payment processing and production launch with a live catalog.]

---

## Technical appendix

For technical due diligence, the following are the concrete facts behind the claims above.

- **3D viewer**: `cuackdra_viewer/` — one package shared by the storefront and the admin, because both consume it. A stateful viewer with a `flutter_scene` `Scene`, a `PerspectiveCamera` framed from the model's world bounds rather than a fixed distance, quaternion-based manual orbit driven by long-press drag deltas, and explicit loading, error and ready states. Models are loaded through a `SceneLoader`: bundled asset in mock mode, HTTP URL in production, with an LRU byte cache so a 4 MB `.fsceneb` is not re-downloaded on every visit. `lib/presentation/pdp/section/viewer_3d_section.dart` is a thin wrapper that only supplies the theme and the strings.
- **Loyalty accrual**: `cuackdra_server/lib/src/orders/order_endpoint.dart` — points summed per line as `product.cuackPoints * quantity` inside `session.db.transaction`, then added to `user.cuacksClub` alongside `user.ordersMade`.
- **Streaming**: `cuackdra_server/lib/src/shared/store_channels.dart` defines the three channels; `cuackdra_server/lib/src/streams/store_events_endpoint.dart` creates the client streams; writes originate in `admin/curation_endpoint.dart`, `admin/staff_endpoint.dart`, `orders/order_endpoint.dart` and `favorites/favorites_endpoint.dart`.
- **Server-side pricing**: the order endpoint reads prices from the `Product` row; no price is accepted from the client.
- **Backend structure**: domain modules under `cuackdra_server/lib/src/` — `admin`, `auth`, `cart`, `catalog`, `favorites`, `home`, `orders`, `profile`, `search`, `seed`, `shared`, `streams`, `web`.
- **Model pipeline**: `admin/lib/src/converters/glb_to_fsceneb.dart` converts in the browser with the same `flutter_scene` the viewer uses, and `cuackdra_server/lib/src/catalog/model_storage.dart` holds the shared 4 MB budget and the `.fsceneb` header check, so the admin and the server cannot disagree about what a valid model is.
- **Test counts**: 84 app, 45 admin, 101 server, 18 viewer.

Further technical detail lives in the repository: `SERVERSIDE.md` for the backend specification, `ARQUITECTURA.md` for the app structure, and `docs/Security.md` and `docs/Code_improve.md` for the completed audits, including open findings.
