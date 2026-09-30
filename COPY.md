# Cuackdra

**The collectible duck store where you can spin the product before you buy it.**

Cuackdra is a Flutter and Serverpod e-commerce application for collectible rubber ducks — a catalog of serialized design objects that people buy in series, chase editions of, and inspect closely before paying. The product is built around one conviction: a collectible is a visual purchase, so the store should show you the object rather than describe it.

## See the piece before you buy it

Open a product and, if that piece has been modelled, you can spin it yourself. It rotates on its own; drag to orbit it around; press and hold to light the mesh and inspect the finish — the way a collector tilts a real duck toward a lamp. The camera frames the model from its own bounds, so a tall lamp and a squat duck both fill the screen, and the quaternion math runs on the device at sixty frames. Full controls, with proper loading and failure states.

Pieces that have not been modelled yet simply do not offer the view. No spinning placeholder, no borrowed model on a stand — a shop that shows you the wrong duck is worse than one that shows you a photograph.

## A store that tells you when something changes

The backend is wired for push, not for pull. Three Serverpod channels carry updates: a public catalog channel anyone can listen to, a staff-only channel for merchandising, and a per-user channel for that customer's favorites and orders. Change a price or a publication state and every connected app reflects it at once. No refresh, no stale figure on a screen in someone's living room.

## Shopping that behaves like a real shop

Browse a curated home of featured pieces and series. Search across names, descriptions and series, filtered by category. Open a product page for badges, price, edition size, serial number, loyalty value, specifications and care instructions. Favorite it, build a cart, check out with separate shipping and billing or reuse your shipping address prefilled from your last order, choose a method, and receive an order number, a status and clear next steps.

The cart belongs to the server, not the device. Guests build a cart anonymously; the moment they sign in it merges into their account and the anonymous identifier is rotated. Nobody loses a cart to a login.

## Loyalty that is actually accounted for

Every product carries a points value. When an order is created, the server walks the cart, multiplies each product's points by its quantity and adds the total to the customer's balance — inside the same transaction that writes the order and clears the cart. A balance that can never drift from its order history.

## Following the order, and the account behind it

Order history is filterable by status — preparing, in transit, delivered, cancelled — and each order opens into a full record: progress through the pipeline, an estimated arrival, every line item, the shipping and billing details exactly as they were captured, and the Cuacks the order earned. A delivered or cancelled order can be reordered in one tap, because collectors reorder. The profile carries what a returning customer actually looks for: level and label, pieces in their collection, orders placed, and how far along they are toward the next reward.

Accounts are built the long way round rather than with a single form. Registration is a three-step server flow — submit details, confirm an eight-digit verification code against a resend timer, complete. Password recovery follows the same shape, and changing a password requires the current one, verifies against the stored hash and revokes every other session. Google sign-in is there too, and it brings the guest cart with it.

## Running the store

A separate web admin gives a merchandising team six sections: products, orders, news, best sellers, favorites and editorial. Create and edit products, upload photography with pixel measurement and aspect-ratio guidance, toggle publication, reorder curated shelves by drag and drop, preload a shelf from actual sales, publish dated articles and manage order status. The panel writes to the same database the app reads from, and broadcasts to the live channels.

## Built to survive scrutiny

Prices are computed server-side and never accepted from the client. Order creation is a single atomic transaction: price snapshot, order written, cart cleared, loyalty accrued, order count incremented — all of it, or none of it. Passwords are hashed with Argon2id, failed attempts are rate limited, and a password change revokes other sessions. Staff access is gated server-side, not hidden in the interface.

Around twenty-six thousand lines of code across app, backend and admin, plus nearly seven thousand lines of tests: 77 app, 31 admin, 88 server. Clean static analysis across all three packages.

## The point

Most of what makes a collectible worth having is invisible in a photograph — the silhouette from behind, the paint coverage, the proportions at real scale. Cuackdra closes that gap with a viewer that handles the interaction properly, and keeps the commerce honest: prices from the database, atomic orders, a loyalty balance tied to real transactions, and a catalog that reaches people instead of waiting to be asked for. That combination is the product.
