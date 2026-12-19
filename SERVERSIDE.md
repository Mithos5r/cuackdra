# Cuackdra · Servidor (SERVERSIDE)

Especificación técnica del backend **Serverpod 4.x** para la app Cuackdra (e-commerce de patitos de goma coleccionables). Define el layout del workspace, los modelos de datos, los endpoints, la autenticación, el plan de fases y la migración del cliente Flutter para dejar de depender de `MockData`.

> Estado al redactar este documento: la app (este repo) es un prototipo 100 % mock. Todos los providers de `lib/presentation/` son síncronos y leen de `lib/data/mock_data.dart`. No existe código de red ni repositorios.
>
> Entorno local verificado: Flutter 3.47.2 · Dart 3.13.2 · macOS arm64. Compatible con Serverpod 4.x (requiere Dart ≥ 3.12 y Flutter ≥ 3.44).

---

## 1. Objetivo y alcance

### 1.1 Objetivo

Sustituir `MockData` por un backend real que provea **todas** las llamadas que la app necesita:

- **Auth**: registro, login email/password, reenvío de código de verificación de email, recuperación de contraseña (código + reset), login con Google, logout, restauración de sesión.
- **Catálogo**: paginado de productos con filtro por categoría y ordenación; detalle de producto (features, specs, care tips, reseñas).
- **Search**: búsqueda paginada por texto + categoría.
- **Home**: feed de inicio (novedades, más vendidos, cuackticias).
- **Favoritos**: listar ids, añadir/quitar (toggle).
- **Carrito**: obtener, añadir producto, actualizar cantidad, eliminar ítem, vaciarlo.
- **Pedidos**: crear pedido (desde carrito), obtener pedido, listado paginado con filtro por estado.
- **Perfil**: resumen de perfil (usuario, loyalty, resumen de pedidos, contadores de carrito/favoritos).
- **Lealtad (opcional)**: listar recompensas y canjear Cuacks (hoy el CTA de `LoyaltyCard` es no-op).

### 1.2 Fuera de alcance (v1)

- Pasarela de pago real (hoy `buyNow` solo muestra un SnackBar).
- Envíos/rastreo reales (el `eta`/`inTransit` se modela, no se integra con proveedores).
- Panel de administración (CRUD de productos/categorías se hará por SQL/seed).
- Publicación en producción (CI/CD, dominio, SSL) — se esboza en el plan de fases.
- Búsqueda full-text nativa (Postgres `tsvector`/pg_trgm) como mejora posterior a `.contains`.

---

## 2. Stack y arquitectura

### 2.1 Qué es Serverpod

Serverpod es un backend Dart de pila completa: base de datos (Postgres), auth (email + Google), sesiones/tokens, generación de cliente tipado y migraciones. **Modelo mental del proyecto** (documentación oficial): un workspace con tres paquetes — `*_server`, `*_client` (generado, no se edita) y `*_flutter` (la app). Los modelos `.spy.yaml` y los endpoints del servidor son la única fuente de verdad; `serverpod generate` produce el cliente con métodos tipados (`client.<endpoint>.<metodo>(...)`) y las clases de serialización/ORM en ambos lados.

### 2.2 Layout en este repo

```
test_scene_flutter/                # ← app Flutter existente (este repo)
├── cuackdra_server/               # ↘ generado por `serverpod create`, reubicado
│   ├── bin/main.dart              #   entry point → run() en lib/server.dart
│   ├── lib/server.dart            #   Serverpod() + initializeAuthServices + start()
│   ├── lib/src/
│   │   ├── catalog/               #   modelos + endpoints por feature
│   │   ├── search/
│   │   ├── home/
│   │   ├── favorites/
│   │   ├── cart/
│   │   ├── orders/
│   │   ├── profile/
│   │   ├── auth/                  #   wrappers Email/Google IDP
│   │   └── generated/             #   código generado (no editar)
│   ├── config/                    #   development|staging|production yaml, passwords.yaml (gitignored), generator.yaml
│   ├── migrations/                #   migraciones de base de datos
│   ├── test/integration/          #   tests de endpoints
│   └── docker-compose.yaml        #   Postgres + Redis locales
├── cuackdra_client/               # ↘ paquete client generado (no editar)
│   └── lib/src/protocol/          #   Client + modelos
├── lib/                           # app Flutter (sin cambios estructurales)
├── pubspec.yaml                   # ← añadir cuackdra_client + serverpod_* 
└── ...
```

### 2.3 Bootstrap del workspace

Paso 1 — instalar el CLI de Serverpod:

```bash
dart pub global activate serverpod_cli
# o bien: dart install serverpod_cli
serverpod --version
```

Paso 2 — generar el scaffold en temp y reubicar `server`/`client` dentro del repo (la app ya existe, no usamos el `*_flutter` del scaffold):

```bash
cd /tmp
serverpod create cuackdra        # opciones: backend + Postgres/Redis + auth (email y google); web: no; agente: no

cd <REPO_ROOT>
mkdir -p cuackdra_server cuackdra_client
mv /tmp/cuackdra/cuackdra_server/* ./cuackdra_server/
mv /tmp/cuackdra/cuackdra_client/* ./cuackdra_client/
rm -rf /tmp/cuackdra
```

Paso 3 — apuntar la generación del client dentro del repo. Editar `cuackdra_server/config/generator.yaml`:

```yaml
client_package_path: ../cuackdra_client
server_package_path: .
```

Paso 4 — añadir dependencias a la app (`pubspec.yaml`). **Serverpod recomienda pin exacto** de versión, igual a la del CLI:

```yaml
dependencies:
  cuackdra_client:
    path: ../cuackdra_client
  serverpod_flutter: 4.0.0                       # igualar versión del CLI
  serverpod_auth_core_flutter: 4.0.0
  serverpod_auth_idp_flutter: 4.0.0
```

Paso 5 — dependencias del servidor (`cuackdra_server/pubspec.yaml`):

```yaml
dependencies:
  serverpod: 4.0.0
  serverpod_auth_core_server: 4.0.0
  serverpod_auth_idp_server: 4.0.0
```

Paso 6 — arrancar infraestructura y verificar:

```bash
docker compose up -d          # dentro de cuackdra_server → Postgres (7090) y Redis (8091)
cd cuackdra_server
serverpod generate
serverpod start               # TUI: genera, arranca servidor, crea/aplica migraciones (M/A)
```

La app consume el servidor por defecto en `http://localhost:8080/` (API), `8081` Insights, `8082` web.

> Docker recomendado para desarrollo. Serverpod 4 también ofrece **Postgres embebido** (sin Docker). Si se elige esa opción al crear el proyecto, se omite `docker compose`.

---

## 3. Modelos de datos

### 3.1 Convenciones y mapeo desde el dominio actual

| Dominio actual (`lib/domain/`) | Modelo de BD | Notas |
|---|---|---|
| `Product.id` (String '1'..'18') | `product.id` (`int` autoincrement) | El client de la app convierte `int → String` en el repositorio. Alternativa: `id: UuidValue?, defaultPersist=random` y mapear `uuid.toString()`. |
| `Product.price` (double USD) | `priceCents: int` | Nunca flotantes para dinero. `originalPriceCents: int?`. |
| `Product.categoryId` | `product.category` → `category` | Relación con tabla `category` (espejo de `searchFilters`: `todos, clasicos, profesiones, fantasia, cine, oro`). `todos` **no** es una fila: el endpoint interpreta `categoryId == null` como "sin filtro". |
| `Product.gallery` / `badges` | `List<String>` | Serverpod serializa listas de primitivos como JSON en la BD. |
| `productById` + `debuggerFeatures/Specs/Care/Reviews` | Tablas `product_feature`, `product_spec`, `care_tip`, `review` (1:N por producto) | Hoy el contenido PDP está hardcodeado para **todos** los productos; el seed lo reparte por producto. |
| `NewsArticle` (cuackticias) | `news_article` | |
| `UserProfile` guest/socio | `server_user` (relación `AuthUser` unique) | Guest no existe en BD: la app decide qué mostrar según `client.auth.isAuthenticated`. |
| `LoyaltyCardDomain` (450/600 Cuacks) | `server_user.cuacksClub` + `loyalty_reward` | `progress` se calcula en el server o en el client (clamp 0-1, lógica ya testeada en la app). |
| `OrderDomain` (ORD-8821…) | `order` + `order_item` | `id` pasa a int; el repositorio genera la etiqueta `ORD-<id>`. |
| carrito (hoy solo `cartItems: 2`) | `cart` 1:1 + `cart_item` | Primer estado real de carrito. |
| favoritos (`favoriteProductIdsProvider`) | `favorite` (server_user + product, unique) | El client mantiene el set global, poblado desde el server. |

Reglas:
- **PnP**: los `id` de nuevas tablas son `int` autoincrement por defecto. Índices únicos para pares (favoritos) y 1:1 (cart).
- **Modelos sin `table:`** = clases serializables puras (DTOs agregados) que viajan en endpoints pero **no** se persisten.
- Relaciones con la auth: `server_user.authUser` apunta al `AuthUser` del módulo `serverpod_auth_core` con `onDelete=Cascade` (así borrar el usuario limpia perfil, carrito, favoritos y pedidos).

### 3.2 Esquemas para tablas

`lib/src/catalog/category.spy.yaml`

```yaml
class: Category
table: category
fields:
  name: String
  slug: String
indexes:
  category_slug_unique_idx:
    fields: slug
    unique: true
```

`lib/src/catalog/product.spy.yaml`

```yaml
class: Product
table: product
fields:
  name: String
  descriptionShort: String
  descriptionFull: String
  series: String
  priceCents: int
  originalPriceCents: int?
  ratingScore: double
  reviewCount: int
  cuackPoints: int
  imageUrl: String
  gallery: List<String>
  badges: List<String>
  tintColorHex: String?
  serialNumber: int?
  totalEdition: int?
  published: bool
  category: Category?, relation
indexes:
  product_category_idx:
    fields: categoryId
  product_rating_idx:
    fields: ratingScore
```

> El seed inserta los 18 productos actuales (sin el id duplicado ya corregido) con `published: true`. `tintColorHex` conserva el formato `0xAARRGGBB` que parsea `ProductTint`.

`lib/src/catalog/product_feature.spy.yaml`

```yaml
class: ProductFeature
table: product_feature
fields:
  label: String
  icon: String
  product: Product, relation(onDelete=Cascade)
```

`lib/src/catalog/product_spec.spy.yaml`

```yaml
class: ProductSpec
table: product_spec
fields:
  label: String
  value: String
  product: Product, relation(onDelete=Cascade)
```

`lib/src/catalog/care_tip.spy.yaml`

```yaml
class: CareTip
table: care_tip
fields:
  tip: String
  product: Product, relation(onDelete=Cascade)
```

`lib/src/catalog/review.spy.yaml`

```yaml
class: Review
table: review
fields:
  author: String
  rating: double
  comment: String
  product: Product, relation(onDelete=Cascade)
```

`lib/src/home/news_article.spy.yaml`

```yaml
class: NewsArticle
table: news_article
fields:
  title: String
  excerpt: String
  category: String
  imageUrl: String
  date: DateTime
```

`lib/src/profile/server_user.spy.yaml`

```yaml
class: ServerUser
table: server_user
fields:
  authUser: module: serverpod_auth_core: AuthUser, relation(onDelete=Cascade)
  level: String
  levelLabel: String
  ducksInHome: int
  cuacksClub: int
indexes:
  server_user_auth_unique_idx:
    fields: authUserId
    unique: true
```

`lib/src/profile/loyalty_reward.spy.yaml`

```yaml
class: LoyaltyReward
table: loyalty_reward
fields:
  name: String
  cuacksCost: int
  imageUrl: String
```

`lib/src/favorites/favorite.spy.yaml`

```yaml
class: Favorite
table: favorite
fields:
  serverUser: ServerUser, relation(onDelete=Cascade)
  product: Product, relation(onDelete=Cascade)
indexes:
  favorite_user_product_unique_idx:
    fields: serverUserId, productId
    unique: true
```

`lib/src/cart/cart.spy.yaml`

```yaml
class: Cart
table: cart
fields:
  serverUser: ServerUser, relation(onDelete=Cascade)
indexes:
  cart_server_user_unique_idx:
    fields: serverUserId
    unique: true
```

`lib/src/cart/cart_item.spy.yaml`

```yaml
class: CartItem
table: cart_item
fields:
  cart: Cart, relation(onDelete=Cascade)
  product: Product, relation(onDelete=Cascade)
  quantity: int
```

`lib/src/orders/order.spy.yaml`

```yaml
enum: OrderStatus
values:
  - preparing
  - in_transit
  - delivered
  - cancelled
```

```yaml
class: Order
table: order
fields:
  serverUser: ServerUser, relation(onDelete=Cascade)
  status: OrderStatus
  totalCents: int
  eta: DateTime?
  createdAt: DateTime
indexes:
  order_user_created_idx:
    fields: serverUserId, createdAt
```

> El estado `in_transit` que la app deriva de los pedidos se decide en el servidor (vía functor de cálculo) y viaja en el DTO de pedido.

`lib/src/orders/order_item.spy.yaml`

```yaml
class: OrderItem
table: order_item
fields:
  order: Order, relation(onDelete=Cascade)
  product: Product, relation
  quantity: int
  unitPriceCents: int
  cuackPointsEarned: int
```

### 3.3 DTOs (serializables, sin `table:`)

`lib/src/protocol_dto_catalog/catalog_dto.spy.yaml`

```yaml
class: ProductPage
fields:
  items: List<Product>
  totalCount: int
  page: int
  pageSize: int
  hasMore: bool

class: ProductDetail
fields:
  product: Product
  features: List<ProductFeature>
  specs: List<ProductSpec>
  careTips: List<String>
  reviews: List<Review>
```

`lib/src/protocol_dto_home/home_dto.spy.yaml`

```yaml
class: HomeFeed
fields:
  novedades: List<Product>
  masVendidos: List<Product>
  cuackticias: List<NewsArticle>
```

`lib/src/protocol_dto_cart/cart_dto.spy.yaml`

```yaml
class: CartItemView
fields:
  cartItemId: int
  product: Product
  quantity: int
  lineTotalCents: int

class: Cart
fields:
  items: List<CartItemView>
  totalCents: int
  itemCount: int
```

`lib/src/protocol_dto_orders/orders_dto.spy.yaml`

```yaml
class: OrderView
fields:
  id: int
  status: OrderStatus
  totalCents: int
  createdAt: DateTime
  eta: DateTime?
  itemCount: int
  label: String

class: OrderPage
fields:
  items: List<OrderView>
  totalCount: int
  page: int
  pageSize: int
  hasMore: bool

class: OrderDetail
fields:
  order: OrderView
  items: List<OrderItem>
  cuacksEarned: int
```

`lib/src/protocol_dto_profile/profile_dto.spy.yaml`

```yaml
class: ProfileUser
fields:
  name: String
  email: String
  level: String
  levelLabel: String
  ducksInHome: int
  cuacksClub: int
  avatarUrl: String?
  ordersMade: int

class: LoyaltySummary
fields:
  cuacksAvailable: int
  cuacksTarget: int
  rewardName: String

class: Profile
fields:
  user: ProfileUser
  loyalty: LoyaltySummary
  activeOrderCount: int
  inTransitCount: int
  cartItemCount: int
  favoriteCount: int
```

> `careTips`/`cartItems` DTO agrega `List<String>` (JSON) para simplificar el payload. Si se prefiere normalización estricta, `care_tip` ya existe como tabla.

---

## 4. Endpoints

Convenciones:
- Clase `XEndpoint extends Endpoint`; cada método público se convierte en `client.x.<metodo>(...)`.
- Modelos: `Session session` como primer parámetro.
- Endpoints que requieren sesión arrojan fallo de auth si `!session.isUserSignedIn`.
- Errores de negocio: `throw ServerpodException(message, ...)` con `message` mapeable a `AppLocalizations` (ver §11).

### 4.1 Auth — `CuackAuthEndpoint` (wrappers, ver §5)

| Método client | Firma | Auth | Descripción |
|---|---|---|---|
| `cuackAuth.register(email, password, name)` | `Future<void>` | no | Crea cuenta + envía código de verificación. |
| `cuackAuth.resendVerificationCode(email)` | `Future<void>` | no | **Recuperar email**: reenvía el código de verificación de registro. |
| `cuackAuth.verifyRegistrationCode(email, code)` | `Future<void>` | no | Valida el código y completa la cuenta (login automático). |
| `cuackAuth.login(email, password)` | `Future<void>` | no | Login email/password (usa `EmailIdp`). |
| `cuackAuth.initiatePasswordReset(email)` | `Future<void>` | no | Envía código de recuperación de contraseña. |
| `cuackAuth.verifyResetCode(email, code)` | `Future<String>` (token) | no | Valida el código; devuelve token transitorio de reset. |
| `cuackAuth.resetPassword(token, newPassword)` | `Future<void>` | no | Fija la nueva contraseña. |
| Google login | — | — | Viaja por `GoogleIdpEndpoint` (`client.googleIdp`), **no** por `CuackAuthEndpoint`. |
| Logout / sesión | — | sí | Managido por el client: `client.auth.signOut()`. |
| Restaurar sesión | — | — | `client.auth.initialize()` en arranque (ver §7). |

Firmas (skeleton `CuackAuthEndpoint`):

```dart
class CuackAuthEndpoint extends Endpoint {
  Future<void> register(
    Session session, {
    required String email,
    required String password,
    required String name,
  }) async {
    final accountRequestId = await EmailIdp.startRegistration(
      session,
      email: email,
      password: password,
      transaction: null, // crear cuenta y reservar userName en el mismo flow
    );
    // Enviamos el email (callbacks de EmailIdpConfig lo hacen automáticamente).
  }

  Future<void> resendVerificationCode(Session session, {required String email}) async {
    // Re-dispara el envío del código de verificación de un request pendiente.
    await EmailIdp.resendRegistrationCodeIfPending(session, email: email); // util propio §4.2
  }

  Future<void> verifyRegistrationCode(
    Session session, {
    required String email,
    required String code,
  }) async {
    await EmailIdp.verifyRegistrationCode(session, email: email, verificationCode: code);
    // Si el IDP firma sesión, el client recibe el AuthSuccess.
  }

  Future<void> login(Session session, {required String email, required String password}) async {
    await EmailIdp.login(session, email: email, password: password);
  }

  Future<void> initiatePasswordReset(Session session, {required String email}) async {
    await EmailIdp.startPasswordReset(session, email: email);
  }

  Future<String> verifyResetCode(Session session, {required String email, required String code}) async {
    return EmailIdp.verifyPasswordResetCode(session, email: email, verificationCode: code);
  }

  Future<void> resetPassword(Session session, {required String token, required String newPassword}) async {
    await EmailIdp.finishPasswordReset(session,
        finishPasswordResetToken: token, newPassword: newPassword);
  }
}
```

> Los utilitarios de bajo nivel (`EmailIdp.start*`, `.verify*`) viven en `serverpod_auth_idp_server` (`providers_email`). Los wrappers de `CuackAuthEndpoint` dejan la firma estable para la app. El nombre del getter generado es `client.cuackAuth` (evita colisión con `client.modules.auth` del propio módulo).

### 4.2 Ficha del reenvío de verificación ("recuperar email")

| Paso | Llamada | Nota |
|---|---|---|
| 1 | `cuackAuth.resendVerificationCode(email)` | Re-dispara el email con el código vigente (15 min, 3 intentos). |
| 2 | `cuackAuth.verifyRegistrationCode(email, code)` | Completa el registro. |

El IDP **no** expone un método público dedicado de "reenvío": la implementación mira los requests de registro pendientes/expuestos del `EmailIdpAccountCreationUtil` y re-invoca el callback `sendRegistrationVerificationCode`. Es el comportamiento que la UI de perfil quiere hoy (botón "reenviar código").

### 4.3 Catálogo — `CatalogEndpoint`

| Método client | Firma | Auth | Descripción |
|---|---|---|---|
| `catalog.listProducts` | `Future<ProductPage> listProducts({required int page, required int pageSize, String? categoryId, String? sort})` | no | Paginado. `sort`: `rating`, `priceAsc`, `priceDesc`, `newest` (default `newest`). |
| `catalog.getProduct` | `Future<ProductDetail?> getProduct(int id)` | no | Detalle PDP. `null` si no existe (la UI ya maneja `productUnavailable`). |

```dart
class CatalogEndpoint extends Endpoint {
  Future<ProductPage> listProducts(
    Session session, {
    required int page,
    required int pageSize,
    String? categoryId,
    String? sort,
  }) async {
    var where = (Product t) => t.published.boolean();
    if (categoryId != null) {
      final category = await Category.db.findFirstRow(session, where: (t) => t.slug.equals(categoryId));
      where = (t) => t.published.boolean() & t.categoryId.equals(category!.id);
    }

    final items = await Product.db.find(
      session,
      where: where,
      orderBy: _orderFor(sort),
      orderDescending: true,
      limit: pageSize,
      offset: page * pageSize,
    );
    final total = await Product.db.count(session, where: where);
    return ProductPage(
      items: items,
      totalCount: total,
      page: page,
      pageSize: pageSize,
      hasMore: (page + 1) * pageSize < total,
    );
  }

  Future<ProductDetail?> getProduct(Session session, int id) async {
    final product = await Product.db.findById(session, id);
    if (product == null) return null;
    final features = await ProductFeature.db.findRows(
      session, where: (t) => t.productId.equals(id));
    // ...specs, careTips, reviews → assemblar ProductDetail
    return ProductDetail(product: product, features: features, specs: specs,
        careTips: careTips, reviews: reviews);
  }
}
```

### 4.4 Search — `SearchEndpoint`

| Método client | Firma | Auth | Descripción |
|---|---|---|---|
| `search.search` | `Future<ProductPage> search({required String query, String? categoryId, required int page, required int pageSize})` | no | Filtra por nombre/serie (case-insensitive) + categoría. Sustituye al `filteredProductsProvider` local. |

```dart
class SearchEndpoint extends Endpoint {
  Future<ProductPage> search(
    Session session, {
    required String query,
    String? categoryId,
    required int page,
    required int pageSize,
  }) async {
    final where = (Product t) => t.published.boolean() &
        (t.name.contains(query) | t.series.contains(query)) &
        (categoryId == null ? t.id.greaterOrEqual(0) : _categoryFilter(categoryId, t));
    final items = await Product.db.find(session, where: where,
        orderBy: (t) => t.id, limit: pageSize, offset: page * pageSize);
    final total = await Product.db.count(session, where: where);
    return _page(items, total, page, pageSize);
  }
}
```

### 4.5 Home — `HomeEndpoint`

| Método client | Firma | Auth | Descripción |
|---|---|---|---|
| `home.feed` | `Future<HomeFeed>` | no | `novedades`, `masVendidos`, `favoritos` (listas curadas; ver §17) y `cuackticias`. |
| `home.feed` | `Future<HomeFeed>` | no | Sin curaduría, cada lista cae a su valor por defecto: novedades = 4 más recientes (`id desc`), más vendidos = 4 mejor valorados (`ratingScore desc`), favoritos = lista vacía y cuackticias = 3 más recientes. |

```dart
class HomeEndpoint extends Endpoint {
  Future<HomeFeed> feed(Session session) async {
    final novedades = await Product.db.find(session,
        where: (t) => t.published.boolean(), orderBy: (t) => t.id,
        orderDescending: true, limit: 4);
    final masVendidos = await Product.db.find(session,
        where: (t) => t.published.boolean(), orderBy: (t) => t.ratingScore,
        orderDescending: true, limit: 4);
    final cuackticias = await NewsArticle.db.find(session,
        orderBy: (t) => t.date, orderDescending: true, limit: 3);
    return HomeFeed(novedades: novedades, masVendidos: masVendidos, cuackticias: cuackticias);
  }
}
```

### 4.6 Favoritos — `FavoritesEndpoint` (requiere sesión)

| Método client | Firma | Descripción |
|---|---|---|
| `favorites.getIds` | `Future<List<int>> getIds()` | Ids de productos favoritos (puebla `favoriteProductIdsProvider`). |
| `favorites.toggle` | `Future<void> toggle(int productId)` | Añade si no existe, elimina si existe (única llamada que usa la app). |

```dart
class FavoritesEndpoint extends Endpoint {
  Future<List<int>> getIds(Session session) async {
    final user = await _serverUser(session);
    final rows = await Favorite.db.find(session, where: (t) => t.serverUserId.equals(user.id));
    return rows.map((e) => e.productId).toList();
  }

  Future<void> toggle(Session session, int productId) async {
    final user = await _serverUser(session);
    final existing = await Favorite.db.findFirstRow(session,
        where: (t) => t.serverUserId.equals(user.id) & t.productId.equals(productId));
    if (existing == null) {
      await Favorite.db.insertRow(session, Favorite(serverUserId: user.id, productId: productId));
    } else {
      await Favorite.db.deleteRow(session, existing);
    }
  }
}
```

### 4.7 Carrito — `CartEndpoint` (requiere sesión)

| Método client | Firma | Descripción |
|---|---|---|
| `cart.getCart` | `Future<Cart> getCart()` | Carrito actual con totales. |
| `cart.addItem` | `Future<Cart> addItem(int productId, int quantity)` | Añade (o suma cantidad si ya existe). |
| `cart.updateQuantity` | `Future<Cart> updateQuantity(int cartItemId, int quantity)` | Cambia cantidad (0 = lo elimina). |
| `cart.removeItem` | `Future<Cart> removeItem(int cartItemId)` | Elimina el ítem. |
| `cart.clear` | `Future<Cart> clear()` | Vacía el carrito. |

```dart
class CartEndpoint extends Endpoint {
  Future<Cart> addItem(Session session, int productId, int quantity) async {
    final user = await _serverUser(session);
    final cart = await _ensureCartFor(session, user);
    final existing = await CartItem.db.findFirstRow(session,
        where: (t) => t.cartId.equals(cart.id) & t.productId.equals(productId));
    if (existing != null) {
      existing.quantity += quantity;
      await CartItem.db.updateRow(session, existing);
    } else {
      await CartItem.db.insertRow(session,
          CartItem(cartId: cart.id, productId: productId, quantity: quantity));
    }
    return _cartView(session, cart);
  }
  // updateQuantity / removeItem / clear / getCart análogos…
}
```

> `_serverUser` crea automáticamente el `ServerUser` (perfil) y el `Cart` (1:1) en la primera llamada de un usuario autenticado, a partir del `session.authenticated?.authUserId`.

### 4.8 Pedidos — `OrderEndpoint` (requiere sesión)

| Método client | Firma | Descripción |
|---|---|---|
| `order.create` | `Future<OrderDetail> create()` | Convierte el carrito en pedido (`Snapshot` de precios + `cuackPoints`), vacía el carrito, incrementa `ordersMade` y suma `cuacksClub`. |
| `order.get` | `Future<OrderDetail?> getOrder(int id)` | Detalle de pedido (solo del propio usuario). |
| `order.list` | `Future<OrderPage> list({OrderStatus? status, required int page, required int pageSize})` | Paginado con filtro por estado. |

```dart
class OrderEndpoint extends Endpoint {
  Future<OrderDetail> create(Session session) async {
    final user = await _serverUser(session);
    final cart = await _ensureCartFor(session, user);
    final items = await CartItem.db.find(session, where: (t) => t.cartId.equals(cart.id));
    // 1) Calcular total y cuacks, 2) insertar Order + OrderItems (transacción),
    // 3) user.ordersMade++ y user.cuacksClub += cuacks, 4) vaciar cart.
  }

  Future<OrderPage> list(Session session, {OrderStatus? status, required int page, required int pageSize}) async {
    final user = await _serverUser(session);
    var where = (Order t) => t.serverUserId.equals(user.id);
    if (status != null) where = where & (t) => t.status.equals(status);
    final rows = await Order.db.find(session, where: where,
        orderBy: (t) => t.createdAt, orderDescending: true,
        limit: pageSize, offset: page * pageSize);
    // construir OrderView (itemCount vía OrderItem.db.count) + totalCount + hasMore
  }
}
```

El label `ORD-<id>` se compone en el server al construir `OrderView.label`, manteniendo la estética de los mocks (`ORD-8821`).

### 4.9 Perfil — `ProfileEndpoint` (requiere sesión) y lealtad

| Método client | Firma | Descripción |
|---|---|---|
| `profile.get` | `Future<Profile> get()` | Resumen completo: `ProfileUser`, `LoyaltySummary`, contadores. |
| `loyalty.rewards` | `Future<List<LoyaltyReward>> rewards()` | Catálogo de recompensas (opcional). |
| `loyalty.redeem` | `Future<void> redeem(int rewardId)` | Descuesta `cuacksCost` de `cuacksClub` (opcional; hoy el CTA no hace nada). |

```dart
class ProfileEndpoint extends Endpoint {
  Future<Profile> get(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    final user = await _serverUser(session);
    final authUser = await AuthUsers.db.findById(session, authUserId) ?? /* guard */;
    final userProfile = auditAuthUser.userProfile; // nombre/email/avatar
    final activeCount = await Order.db.count(session,
        where: (t) => t.serverUserId.equals(user.id) & !t.status.equals(OrderStatus.delivered));
    final inTransit = await Order.db.count(session,
        where: (t) => t.serverUserId.equals(user.id) & t.status.equals(OrderStatus.in_transit));
    final cartItems = await CartItem.db.count(session,
        where: (t) => t.cart.serverUserId.equals(user.id));
    final favorites = await Favorite.db.count(session,
        where: (t) => t.serverUserId.equals(user.id));
    return Profile(
      user: ProfileUser(
        name: userProfile.displayName, email: userProfile.email,
        level: user.level, levelLabel: user.levelLabel,
        ducksInHome: user.ducksInHome, cuacksClub: user.cuacksClub,
        avatarUrl: userProfile.imageUrl, ordersMade: user.ordersMade),
      loyalty: LoyaltySummary(cuacksAvailable: user.cuacksClub,
          cuacksTarget: 600, rewardName: 'Pato Neon Astronauta'),
      activeOrderCount: activeCount, inTransitCount: inTransit,
      cartItemCount: cartItems, favoriteCount: favorites,
    );
  }
}
```

### 4.10 Resumen de llamadas client

```text
client.cuackAuth.register / resendVerificationCode / verifyRegistrationCode / login /
                 initiatePasswordReset / verifyResetCode / resetPassword
client.googleIdp.*                                       (Google IDP)
client.auth.signOut / client.auth.initialize()           (sesión)
client.catalog.listProducts / getProduct
client.search.search
client.home.feed
client.curation.listShelf / setShelf / topSellers /
                 listNews / createNews / updateNews / deleteNews /
                 setNewsOrder / setNewsVisibility           (admin)
client.favorites.getIds / toggle
client.cart.getCart / addItem / updateQuantity / removeItem / clear
client.order.create / getOrder / list
client.profile.get
client.loyalty.rewards / redeem                     (opcional)
```

---

## 5. Autenticación

Se usa el módulo `serverpod_auth_idp` (nuevo auth modular de Serverpod 4) con identity providers **Email** y **Google**, y tokens **JWT** con refresh.

> Nota de versiones: usa la misma versión exacta en `server`, `client` y app (Serverpod exige pin exacto). Los paquetes legacy `serverpod_auth_server` **no** se usan (v1 nueva; la migración desde legacy no aplica porque partimos de cero).

### 5.1 `server.dart`

```dart
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:serverpod_auth_idp_server/providers/google.dart';

import 'src/generated/endpoints.dart';
import 'src/generated/protocol.dart';

void _sendRegistrationCode(
  Session session, {
  required String email,
  required dynamic accountRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) {
  // TODO: enviar email vía SMTP (mailer/resend/sendgrid). En dev, loguear.
  session.log('[Cuackdra][Mailbox] Código de registro para $email: $verificationCode');
}

void _sendPasswordResetCode(
  Session session, {
  required String email,
  required dynamic passwordResetRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) {
  session.log('[Cuackdra][Mailbox] Código de reset para $email: $verificationCode');
}

void run(List<String> args) async {
  final pod = Serverpod(args, Protocol(), Endpoints());

  pod.initializeAuthServices(
    tokenManagerBuilders: [
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      EmailIdpConfigFromPasswords(
        sendRegistrationVerificationCode: _sendRegistrationCode,
        sendPasswordResetVerificationCode: _sendPasswordResetCode,
        // En dev se puede forzar un código fijo para demos:
        // registrationVerificationCodeGenerator:
        //     pod.runMode == 'development' ? () => '12345678' : defaultVerificationCodeGenerator,
      ),
      GoogleIdpConfigFromPasswords(),
    ],
    userProfileConfig: UserProfileConfig(
      defaultProfileSignedInName: 'Duck Fan',
      onAfterUserProfileCreated: (session, userProfile, {required transaction}) async {
        await AuthServices.instance.userProfiles.setDefaultUserImage(
          session, userProfile.authUserId, transaction: transaction);
      },
    ),
  );

  await pod.start();
}
```

### 5.2 Endpoints IDP (extender clases abstractas)

`lib/src/auth/email_idp_endpoint.dart`

```dart
import 'package:serverpod_auth_idp_server/providers/email.dart';

class EmailIdpEndpoint extends EmailIdpBaseEndpoint {}
```

`lib/src/auth/google_idp_endpoint.dart`

```dart
import 'package:serverpod_auth_idp_server/providers/google.dart';

class GoogleIdpEndpoint extends GoogleIdpBaseEndpoint {}
```

### 5.3 `config/passwords.yaml` (gitignored)

```yaml
development:
  jwtRefreshTokenHashPepper: <random 32+ bytes>
  jwtHmacSha512PrivateKey: <random key>
  emailSecretHashPepper: <random 32+ bytes>
  googleClientSecret: |
    {
      "web": {
        "client_id": "….apps.googleusercontent.com",
        "client_secret": "…",
        "redirect_uris": ["http://localhost:8082"]
      }
    }
```

Todas las claves se pueden sustituir por variables de entorno (`SERVERPOD_PASSWORD_*`).

### 5.4 Google Sign-In por plataforma

1. **Google Cloud**: crear proyecto · habilitar **People API** · crear credenciales OAuth:
   - **Web application** (server): `client_id`/`client_secret` → `passwords.yaml`. Origins/redirects: `http://localhost:8082`.
   - **Android**: SHA-1 de la keystore de la app + `google-services`/CLI client (o client-id en `AndroidManifest`).
   - **iOS**: `client_id` de iOS + reverse `client_id` en `ios/Runner/Info.plist` (`<key>GoogleClientID</key>` / `GoogleSignInServerClientID`).
2. **App**: `serverClientId` = el `client_id` **web** (el IDP del servidor los usa para verificar el ID token).

### 5.5 Flujos

- **Registro** (email): `register` → email con código (15 min) → `verifyRegistrationCode` → cuenta activa + sesión.
- **Reenvío** (`recuperar email`): `resendVerificationCode` re-dispara el envío del código vigente.
- **Login** (email): `login(email, password)` → `AuthSuccess` → `FlutterAuthSessionManager` persiste la sesión.
- **Recuperar contraseña**: `initiatePasswordReset` → `verifyResetCode` (token transitorio) → `resetPassword(token, newPassword)` → login.
- **Google**: `GoogleSignInWidget`/`GoogleAuthController` → el IDP verifica el ID token → sesión.
- **Logout**: `await client.auth.signOut()` (a todos los dispositivos) o `signOutDevice()` (al actual).
- **Restauración**: `await client.auth.initialize()` al arrancar valida y restaura la sesión guardada.

### 5.6 Rate limits (defaults del Email IDP)

| Operación | Límite |
|---|---|
| Login fallido | 5 intentos / 5 min |
| Reset de contraseña | 3 intentos / hora |
| Códigos de verificación | 3 intentos por código, 15 min de vida |

Configurables en `EmailIdpConfig(...)` (para producción subir a 10/10min y 5/2h, p.ej.).

### 5.7 Sesión en endpoints

```dart
if (!session.isUserSignedIn) {
  throw const ServerpodException('authRequired'); // 401
}
final authUserId = session.authenticated?.authUserId; // UuidValue
```

---

## 6. Paginación

Convención **limit/offset**, siempre con `orderBy` estable (cinco precedentes en docs de Serverpod: la consistencia entre páginas exige orden fijo; offset no es eficiente en datasets enormes, cursor elegible como mejora).

`ProductPage` / `OrderPage`:

```yaml
# page empieza en 0; pageSize <= 100 (validado en endpoint)
hasMore = (page + 1) * pageSize < totalCount
```

Llamadas paginadas: `catalog.listProducts`, `search.search`, `order.list`. El client guarda `hasMore` para el scroll infinito (`ScrollController` + reach bottom → `page+1`).

---

## 7. Migración de la app (client wiring)

### 7.1 Bootstrap en `lib/main.dart`

```dart
import 'package:cuackdra_client/cuackdra_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

late final Client client;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const serverUrl = String.fromEnvironment('SERVER_URL', defaultValue: 'http://localhost:8080/');
  client = Client(serverUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();

  await client.auth.initialize();                              // restaura sesión
  client.auth.initializeGoogleSignIn(
    serverClientId: const String.fromEnvironment('GOOGLE_SERVER_CLIENT_ID'),
  );

  runApp(const ProviderScope(child: CuackdraApp()));
}
```

### 7.2 Capa de repositorio (opcional pero recomendada)

Abstracción para que la presentación no dependa de mocks ni del client. `lib/data/repositories/`:

```
abstract interface class ProductRepository {
  Future<ProductPage> listProducts({...});
  Future<ProductDetail?> getProduct(int id);
}
class RemoteProductRepository implements ProductRepository { /* client.catalog… */ }
class MockProductRepository implements ProductRepository { /* MockData (hoy) */ }
```

Selección por entorno:

```dart
final useMocks = const bool.fromEnvironment('MOCK', defaultValue: true);
// --dart-define=MOCK=false para usar el backend real
```

Se replica para home, search, favorites, cart, orders, profile. Ventajas: tests actuales (`mock_data_test`, `widget_test`) siguen en verde sin red, y el flujo de desarrollo offline/online es un flag.

### 7.3 Mapeo provider → server

| Provider actual | Nuevo | Fuente |
|---|---|---|
| `homeContentProvider` (`Provider`) | `AsyncNotifier<HomeContentDomain>` | `client.home.feed()` |
| `searchContentProvider` / `filteredProductsProvider` | `AsyncNotifier` de `SearchContentDomain` | `client.search.search(query, categoryId, page, pageSize)` (server-side; se elimina la lógica local de filtrado) |
| `pdpProductProvider` (síncrono family) | `FutureProvider.family<ProductDetail?, String>` → mapea a `PdpContentDomain` | `client.catalog.getProduct(int.parse(id))` |
| `favoriteProductIdsProvider` (Set global) | Sigue global; en logout/reset se vacía; al iniciar sesión se puebla con `client.favorites.getIds()` | `client.favorites.toggle(product.id)` |
| `isAuthenticatedProvider` | Derivado de `client.auth.authInfoListenable` (o `authInfo != null`) | Sesión real del client |
| `profileContentProvider` | `AsyncNotifier<ProfileContentDomain>` con `FutureProvider.family<int,_>` de contadores según auth | `client.profile.get()` |
| — | **nuevo** `cartProvider` (`AsyncNotifier<Cart>`) | `client.cart.*` |
| — | **nuevo** `ordersProvider`/`orderPageProvider` | `client.order.list/get` |
| `pdpQuantityProvider` | Sin cambios (estado local UI) | — |

Mapeos de dominio (repo):
- `Product`: `priceCents/100.0 → price`, `ratingScore → rating`.
- `OrderView`: `label` (`ORD-<id>`) → título/`id` de `OrderDomain`; `status` → String `inTransit ? 'in_transit' : ...`; `eta` → String.
- `pdpQuantityProvider` y el carrito: la UI del PDP pasa a usar `cartProvider.addItem`, conservando el SnackBar `addedToCart` cuando se confirma el 200.

### 7.4 Estados de UI pendientes

El server introduce latencia: harán falta claves ARB de **cargando**, **error con reintento** y **resultados vacíos** (hoy el ARB no tiene `emptyResults` ni `retry`). Se añaden además `authRequired`, `sessionExpired`, `networkError`, `productUnavailableALREADY` (existe).

---

## 8. Seed de datos

Script de arranque protegido (endpoint `AdminEndpoint.seed()` que solo funciona en `runMode == 'development'` **o** script Dart standalone) que carga en Postgres el equivalente de `MockData`:

- 6 `category` (`todos/clasicos/profesiones/fantasia/cine/oro`) — `todos` como slug de "sin filtro" (no se asigna a productos).
- 18 `product` con `categoryId`, `gallery`, `badges`, `originalPriceCents` (ids 9 y 18), `serialNumber`/`totalEdition` (id 9) — sin el id duplicado ya corregido en los mocks.
- 3 `news_article`.
- Contenido PDP por producto: features/specs/care/reviews (hoy idéntico para todos; el seed lo diversifica mínimamente por serie).
- `loyalty_reward` (recompensas).
- Idempotente: upsert por `slug`/`name`.

```dart
// snippet de seed (cuackdra_server/lib/src/admin/seed.dart)
Future<void> seedProducts(Session session) async {
  final categories = await Category.db.find(session);
  for (final mock in kCatalog) {
    final category = categories.firstWhereOrNull((c) => c.slug == mock.categorySlug);
    await Product.db.insertRow(session, Product(
      name: mock.name, series: mock.series, priceCents: (mock.price * 100).round(),
      // …
      categoryId: category?.id,
    ));
  }
}
```

### 8.1 Qué sobrevive a un re-seed

El seed es destructivo para el **contenido** del catálogo (descripciones, precios,
ratings, contenido PDP), pero lo que se edita en el panel de administración se
conserva. Antes de borrar, `seedCatalog` captura un snapshot
(`_CatalogOverrides.capture`) y lo restaura al insertar:

| Dato del admin | Cómo se conserva | Identidad |
| --- | --- | --- |
| Foto y galería del pato | Se restauran tras insertar el catálogo | `product.name` |
| Pato despublicado | Se restaura el flag `published` | `product.name` |
| Noticias (texto, foto, orden, borradores) | **No se borran**; el seed solo inserta las que faltan | `news_article.date` |
| Curación de las tres listas | Se reconstruye con el mismo orden | `curated_shelf.slug` + `product.name` |

Detalles y límites conocidos:

- La identidad de las noticias es su **fecha**, no su título, para que una
  noticia renombrada por el admin no provoque que el seed inserte una copia
  duplicada. Si el admin cambia la fecha de una noticia del seed, esta vuelve a
  aparecer.
- Si el admin **borra** una noticia que venía del seed, el siguiente re-seed la
  vuelve a crear (el seed garantiza el dataset de demo completo).
- El contenido del catálogo sí se resetea siempre: precios, descripciones,
  ratings y contenido PDP vuelven a los valores del seed.

### 8.2 Auto-seed en arranque

`_autoSeed` solo se ejecuta en `development` y **ya no es destructivo en cada
arranque**:

- Siembra el catálogo solo si no hay productos.
- Siembra los datos de la cuenta demo solo si no hay pedidos.
- Con `--reseed` rehace todo (respetando el snapshot del §8.1).

```bash
#Arranque normal: no toca nada si ya hay datos
dart run bin/main.dart --apply-migrations

# Re-seed explícito, con migración aplicada
dart run bin/main.dart --apply-migrations --reseed
```

El arranque loguea qué ha hecho (`Auto-seed: ya hay datos; no se resiembra…`),
para que quede constancia de que el catálogo no se ha recreado.

---

## 9. Plan de fases

Cada fase termina en verde: `serverpod generate`, migración creada/aplicada, `flutter analyze` y `flutter test`.

### Fase 0 — Bootstrap (½ día)
- CLI instalado, repo reestructurado (§2.3), client generado y dependencias en la app.
- Roundtrip mínimo: endpoint `greeting.hello` → llamado desde la app.
- **Verificar**: `serverpod start` OK; `flutter analyze` OK; `flutter test` (8) OK.

### Fase 1 — Catálogo, home y search + seed ✅
- Modelos de §3 (category/product/news/pdp-tables), DTOs de catálogo/home (`ProductPage`, `ProductDetail`, `HomeFeed`).
- `CatalogEndpoint`, `HomeEndpoint`, `SearchEndpoint`, `AdminEndpoint.seed()`.
- Search indexa `name | descriptionShort | descriptionFull | series` (extensión natural respecto §4.4).
- DTOs `ProductPage` y `ProductDetail` en ficheros separados (uno por clase `.spy.yaml`).
- Excepciones de negocio: `CuackServerException` (inherits `SerializableException`) para errores transitivos.
- Seed: 17 productos (ids 1-18 salto 15), 6 categorías, 3 cuackticias, contenido PDP duplicado de MockData; idempotente (wipe-and-reinsert en transacción).
- Migración aplicada: `20260907123859105`.
- **Verificar**: 9 tests de integración en `test/integration/catalog_search_home_test.dart`; `flutter analyze` 0 issues; `flutter test` 8/8. Pass.

### Fase 2 — Auth, perfil y favoritos ✅
- §5 completo (email + Google + passwords.yaml), `CuackAuthEndpoint`, `EmailIdpEndpoint`, `GoogleIdpEndpoint`.
- `ProfileEndpoint`, `FavoritesEndpoint`, `server_user`/`loyalty`/`favorite` modelos.
- Perfil con contadores reales de catálogo (favoritos, carrito, pedidos activos/en tránsito).
- **Verificar**: registro→código→login; reenvío de código; reset de contraseña; Google dev; favoritos por usuario aislados; `profile.get` devuelve `ordersMade`/contadores correctos. Integración en `auth_favorites_profile_test.dart`. Pass.

### Fase 3 — Carrito y pedidos ✅
- `CartEndpoint`, `OrderEndpoint`, `order_item`; transacción de `create()` con snapshot de precios, vaciado del carrito e incremento de `ordersMade`/`cuacksClub`.
- DTOs `CartView`/`CartItemView`/`OrderView`/`OrderPage`/`OrderDetail`; `OrderView.itemCount` = unidades totales (consistente con `CartView.itemCount`).
- Cabecera `order` con índice `(serverUserId, createdAt)` y ordenación newest-first (`orderByList`).
- Migración `20260909190000533` (tablas `cart`, `cart_item`, `order`, `order_item`).
- **Verificar**: add 2 ítems → update qty → remove → clear; `create` snapshot y vaciado del carrito; `order.list(status: delivered)` paginado; aislamiento entre usuarios. 10 tests en `test/integration/cart_order_test.dart`; suite completa 25/25 green.

### Fase 4 — Wiring de la app ✅
- Repositorios (`Remote`/`Mock`) en `lib/data/repositories/`: interfaz `AppRepository` (home, search, pdp, favoritos, perfil, carrito, guest/signOut, authStateChanges) + `RemoteAppRepository.initialize()` (client `cuackdra` + `FlutterAuthSessionManager` + `FlutterConnectivityMonitor`) con mappers DTO→dominio, y `MockAppRepository` con estado en memoria.
- Bootstrap en `main.dart`: `--dart-define=MOCK=false` → provider remoto; `_authSyncProvider` suscribe `authStateChanges` → `isAuthenticatedProvider`; `CuackdraApp(overrides:)`.
- Providers async (home/search/pdp/perfil) con loading/error/empty/retry + claves ARB `loading`, `retry`, `errorLoadingContent`, `loginRequired`.
- Deps auth Flutter: `serverpod_auth_core_flutter 4.0.0-rc.2` (idp_flutter descartado por conflicto `google_fonts ^8`); `serverpod_auth_core_client`+`serverpod_auth_idp_client` en `cuackdra_client`.
- `EndpointRefreshJwtTokensImpl` expuesto en el client generado (necesario para que el `JwtAuthKeyProvider` del session manager resuelva el ref; la ruta de refresco real queda como Fase 5: registrar un endpoint concreto `RefreshJwtTokensEndpoint` en el servidor).
- **Verificar**: `flutter analyze` 0 issues; `flutter test` 14/14 (repo+widget+mock); suite server 25/25; **smoke E2E en verde** (`tool/smoke_remote.dart` contra `http://localhost:8080`: seed→home→pdp→search→register con código del log→login→favorites→cart→order→profile→signOut→rechazo post-logout).

### Fase 5 — Endurecimiento y producción
- [x] **JWT Refresh**: `CuackRefreshJwtTokensEndpoint` creado (`lib/src/auth/refresh_jwt_token_endpoint.dart`), registrado en `endpoints.dart` con `MethodConnector.refreshAccessToken`. Client: `EndpointRefreshJwtTokensImpl` en `cuackdra_client/lib/src/protocol/client.dart`.
- [x] **Tope de cantidad**: `maxLineQuantity = 99` en `CartEndpoint` — addItem y updateQuantity lanzan `invalidQuantity` si `quantity > 99` o `<= 0`.
- [x] **Error code alignment**: código `cartEmpty` → `emptyCart` (consistente con tabla §11 y ARB key `cartEmpty`).
- [x] **Pantalla reset password**: flujo de 3 pasos (email → código+nueva contraseña → éxito) en `lib/presentation/profile/reset_password_content.dart`, provider `reset_password_provider.dart`, ruta `/reset-password`, botón "¿Olvidaste tu contraseña?" en `UnauthenticatedSection`.
- [x] **Tests hardening**: `hardening_auth_test.dart` — JWT refresh happy path, reuse rejection, unknown token, reset password E2E, error code conformance.
- [x] **Git init + CI**: repo git inicializado, `.github/workflows/ci.yml` con jobs app (flutter analyze+test) y server (dart analyze+tests con postgres service).
- [x] **Dockerfile**: multi-etapa `cuackdra_server/Dockerfile` (dart:3.12.2 build → alpine runtime).
- [x] **Documentación despliegue**: sección 14 en SERVERSIDE.md (env vars, puertos, authCookie, CORS, SERVER_URL, email prod, Docker, CI).
- [x] **Tests de integración ejecutados**: suite completa en verde contra la BD de test del NAS (`192.168.1.100:7190`, sin Docker).
- [x] **Auto-seed en arranque dev/test**: el servidor siembra catálogo + cuenta demo automáticamente en `development`/`test`, sin tarea manual. Desde el §8.2 solo siembra si faltan datos, y `--reseed` fuerza el reset conservando el trabajo del admin (§8.1).
- [ ] Google IDP login UI en la app (fuera de alcance v1, requiere `googleClientSecret` real + configuración OAuth por plataforma).
- [ ] Email sender real en producción (log-only actual; pendiente integrar SMTP/SendGrid/Resend).

---

## 10. Testing

`cuackdra_server/test/integration/` con las toolset generadas (`serverpod_test_tools`):

```dart
// skeleton: test_tools.dart provee el client contra el servidor de test
test('listProducts pagina y respeta la categoría', () async {
  final page1 = await client.catalog.listProducts(page: 0, pageSize: 8);
  expect(page1.items.length, 8);
  expect(page1.hasMore, isTrue);
  final fantasy = await client.catalog.listProducts(page: 0, pageSize: 50, categoryId: 'fantasia');
  expect(fantasy.items.every((p) => categoryOf(p) == 'fantasia'), isTrue);
});
```

- Orgullo de la app: `test/mock_data_test.dart` y `test/widget_test.dart` se conservan tal cual (la capa de repositorio `Mock` los mantiene).
- `Serverpod` genera tools de integración con base de datos de test (ver `docker-compose.yaml` del scaffold).

---

## 11. Seguridad y gestión de errores

- **Secrets**: `config/passwords.yaml` está en `.gitignore`; nunca commits de claves. Producción usa variables `SERVERPOD_PASSWORD_*`.
- **Passwords**: hasheadas por el Email IDP (pepper `emailSecretHashPepper` + salt 16 bytes). Nunca se logean.
- **Autorización**: cada endpoint de datos privados valida `session.isUserSignedIn` y **aísla por `serverUserId`** (favoritos/carrito/pedidos de un usuario nunca expuestos a otro).
- **Transacciones**: `createOrder` y `register` usan `Transaction` atómico (snapshot de precios, vaciado de carrito, incremento de `ordersMade`/`cuacksClub`).
- **Rate limits** en auth (§5.6).
- **Errores de negocio** con códigos estables mapeables a l10n:

| Código | Significado | ARB propuesto |
|---|---|---|
| `authRequired` | Sesión no válida | `sessionExpired` / `loginRequired` |
| `productNotFound` | Id inexistente | `productUnavailable` (existe) |
| `emptyCart` | `createOrder` sin ítems | `cartEmpty` |
| `invalidQuantity` | `quantity <= 0` o > 99 | `invalidQuantity` |
| `insufficientCuacks` | Canje sin saldo | `insufficientCuacks` |
| `duplicateEmail` / `invalidCredentials` | Email IDP | `emailInUse` / `invalidCredentials` |

---

## 12. Comandos de referencia

```bash
# CLI
dart pub global activate serverpod_cli
serverpod --version

# Generación
cd cuackdra_server
serverpod generate                     # regenera client + código server

# Base de datos (Postgres en NAS)
# El entorno dev usa Postgres del NAS (192.168.1.100:7190) en config/development.yaml.
# (docker-compose.yaml existe solo como alternativa local: Postgres 7090, Redis 8091).

# Migraciones (TUI de serverpod start: M = crear, A = aplicar)
serverpod start                        # server + watch + regeneración automática
# alternativa: serverpod start --apply-migrations
# CLI puro: serverpod create-migration; luego arrancar con --apply-migrations

# Tests de integración del servidor (contra la BD de test del NAS, puerto 7190)
cd cuackdra_server
dart test test/integration

# App
cd <raíz del repo>
flutter analyze
flutter test
flutter run -d <device> --dart-define=SERVER_URL=http://localhost:8080/ \
  --dart-define=MOCK=false --dart-define=GOOGLE_SERVER_CLIENT_ID=<web_client_id>
```

### Troubleshooting común

| Síntoma | Causa | Solución |
|---|---|---|
| `client_package_path` no resuelto | `generator.yaml` apunta mal | Usar `../cuackdra_client` desde `cuackdra_server/` |
| `serverpod generate` falla por pubspec del client | Falta publicar el client | Ejecutarlo después de `mv` del scaffold (el pubspec ya existe) |
| App no conecta desde simulador iOS | `localhost` del dispositivo | Usar IP del Mac o `--dart-define=SERVER_URL=http://<ip>:8080/` |
| Código nunca llega por email (dev) | No hay SMTP | Log del server (ver `_sendRegistrationCode`) o código fijo en dev |

---

## 13. Documentación de referencia

- Serverpod · tu proyecto: https://docs.serverpod.dev/concepts/server-fundamentals/your-serverpod-project
- Modelos: https://docs.serverpod.dev/concepts/data-and-the-database/models
- Endpoints: https://docs.serverpod.dev/get-started/creating-endpoints
- Auth setup: https://docs.serverpod.dev/concepts/authentication/setup
- Email IDP: https://docs.serverpod.dev/concepts/authentication/providers/email/setup
- Google IDP: https://docs.serverpod.dev/concepts/authentication/providers/google/setup
- Working with users: https://docs.serverpod.dev/concepts/authentication/working-with-users
- Paginación: https://docs.serverpod.dev/concepts/database/pagination
- Añadir Serverpod a un proyecto existente: https://github.com/serverpod/serverpod/discussions/2929

---

## 14. Despliegue

### 14.1 Variables de entorno

El servidor carga los secrets desde `config/passwords.yaml` en desarrollo. En **staging/producción** se usan variables de entorno con el prefijo `SERVERPOD_PASSWORD_`:

| Variable | Descripción | Ejemplo |
|---|---|---|
| `SERVERPOD_PASSWORD_DATABASE` | Contraseña de PostgreSQL | `prod_db_s3cret` |
| `SERVERPOD_PASSWORD_SERVICE_SECRET` | Secreto interno Serverpod | `HKHp75vw1XZY_LKfsutUj3m71iAc0SEe` |
| `SERVERPOD_PASSWORD_EMAIL_SECRET_HASH_PEPPER` | Pepper para hash de emails | `<random 32+ bytes>` |
| `SERVERPOD_PASSWORD_JWT_REFRESH_TOKEN_HASH_PEPPER` | Pepper para refresh tokens | `<random 32+ bytes>` |
| `SERVERPOD_PASSWORD_JWT_HMAC_SHA512_PRIVATE_KEY` | Clave HMAC para JWTs | `<random 32+ bytes>` |
| `SERVERPOD_PASSWORD_GOOGLE_CLIENT_SECRET` | JSON del client de Google OAuth | `{"web":{...}}` |

> Si `passwords.yaml` existe para el runMode, se usa ese archivo. Las variables de entorno tienen prioridad sobre el archivo.

### 14.2 Puertos del servidor

| Puerto | Servicio | Exponer en prod |
|---|---|---|
| `8080` | API (REST + WebSocket) | Sí |
| `8081` | Insights (dashboard interno) | No |
| `8082` | Web (sitio estático + imágenes de producto en `/images/**`) | Sí |

Configurables en `config/<environment>.yaml` → `apiPort`, `insightsPort`, `webPort`.

### 14.3 Cookie de sesión (`authCookie`)

Serverpod gestiona la sesión JWT en una cookie `serverpodJWT`. Para dominios cross-subdomain se configura `authCookie` en `config/<env>.yaml`:

```yaml
authCookie:
  name: serverpodJWT
  domain: .cuackdra.com       # permite subdominios (app.cuackdra.com, api.cuackdra.com)
  path: /
  secure: true                 # solo HTTPS
  httpOnly: true
  sameSite: lax
```

### 14.4 CORS / Allowed Origins

En `config/production.yaml` (o `server.dart`):

```yaml
# Configuración de Serverpod
allowedImports:
  - package:cuackdra_server

# CORS se configura a nivel de Serverpod server:
allowedOrigins:
  - https://cuackdra.com
  - https://app.cuackdra.com
  - https://www.cuackdra.com
```

> En desarrollo, `localhost:8082` está permitido por defecto.

### 14.5 `SERVER_URL` para la app

La app usa la constante `SERVER_URL` definida por `--dart-define`:

```bash
# Desarrollo local
flutter run --dart-define=SERVER_URL=http://localhost:8080/

# Dispositivo físico (misma red)
flutter run --dart-define=SERVER_URL=http://192.168.1.x:8080/

# Producción
flutter run --dart-define=SERVER_URL=https://api.cuackdra.com/
```

Fallores de resolución: ver `getServerUrl()` en `serverpod_flutter` — busca `SERVER_URL` en `--dart-define`, luego `assets/config.json`, luego fallback `http://localhost:8080/`.

### 14.6 Email en producción

Los callbacks `sendRegistrationVerificationCode` y `sendPasswordResetVerificationCode` en `server.dart` **loguean al console en dev**. Para producción, integrar un servicio de email:

- **SMTP**: paquete Dart `mailer` o `smtp_client`.
- **API transaccional**: SendGrid, Mailgun, Resend, Amazon SES.

```dart
// Ejemplo con Resend (producción)
Future<void> _sendRegistrationCode(
  Session session, {
  required String email,
  required dynamic accountRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) async {
  if (session.serverpod.runMode == RunMode.production) {
    await resend.emails.send(
      from: 'noreply@cuackdra.com',
      to: email,
      subject: 'Tu código de verificación Cuackdra',
      html: '<p>Tu código es: <strong>$verificationCode</strong></p>',
    );
  } else {
    session.log('[Cuackdra][Mailbox] Código de registro para $email: $verificationCode');
  }
}
```

> **TODO prod**: configurar servicio de email, DNS (SPF/DKIM), y rate limits适应ados al volumen esperado.

### 14.7 Docker

El `Dockerfile` en `cuackdra_server/` usa build multi-etapa:

```bash
# Build
cd cuackdra_server
docker build -t cuackdra-server .

# Ejecutar (producción)
docker run -p 8080:8080 \
  -e SERVERPOD_PASSWORD_DATABASE=<db_pass> \
  -e SERVERPOD_PASSWORD_SERVICE_SECRET=<secret> \
  -e SERVERPOD_PASSWORD_EMAIL_SECRET_HASH_PEPPER=<pepper> \
  -e SERVERPOD_PASSWORD_JWT_REFRESH_TOKEN_HASH_PEPPER=<pepper> \
  -e SERVERPOD_PASSWORD_JWT_HMAC_SHA512_PRIVATE_KEY=<key> \
  cuackdra-server
```

### 14.8 CI (GitHub Actions)

El workflow `.github/workflows/ci.yml` ejecuta en cada push/PR a `main`:

- **app**: `flutter analyze` + `flutter test`
- **server**: `dart analyze` + unit tests + integration tests con servicio PostgreSQL 16 en puerto 7190

Secrets de test (no sensibles) están hardcodeados en el workflow para la suite de integración.
---

## 15. Streaming en tiempo real (events en vivo / Message Streaming)

La tienda difunde cambios en vivo por **Serverpod Message Central** (`session.messages`). Cada mutación publica un `StoreUpdate` en uno o más canales; los clientes se suscriben a un stream y **invalidan los providers Riverpod** que dependen del dato afectado. El catálogo y los pedidos NO dependen de polling manual: se refrescan solos al recibir su evento.

### 15.1 Canales (`lib/src/shared/store_channels.dart`)

| Canal | Nombre | Scope | Fuente de verdad |
|---|---|---|---|
| Catálogo | `cuack_catalog` | público | `StoreChannels.catalog` |
| Staff | `cuack_staff` | admin | `StoreChannels.staff` |
| User | `cuack_user_<serverUserId>` | el usuario dueño | `StoreChannels.user(serverUserId)` |

Los nombres de canal son la **única fuente de verdad** para `postMessage` y para `watch*`: se importan desde `shared/store_channels.dart`, nunca se reescriben inline.

### 15.2 Modelo de evento (`lib/src/shared/store_update.spy.yaml` + `store_update_kind.spy.yaml`)

`StoreUpdate` (generado por `serverpod generate` → `generated/protocol.dart`):

- `kind: StoreUpdateKind` (requerido)
- `productId: String?` — id del producto implicado (catálogo/favoritos)
- `orderId: int?` — id del pedido implicado
- `favoriteProductId: String?` + `favoriteAdded: bool?` — contexto del toggle de favoritos

`StoreUpdateKind`: `catalogChanged`, `orderCreated`, `orderStatusChanged`, `favoriteChanged`, `homeContentChanged` (curaduría de la home, ver §17).

### 15.3 Endpoint de streams (`lib/src/streams/store_events_endpoint.dart`)

- `watchCatalog()` — público; difunde `StoreUpdateKind.catalogChanged`.
- `watchMyUpdates()` — **requiere sesión** (usa `getServerUser`); difunde `favoriteChanged`, `orderCreated`, `orderStatusChanged` del usuario logueado. Fallo: `SessionExpiredException` si no hay sesión.
- `watchStaff()` — **requiere admin** (`requireAdmin`); difunde los eventos de staff (`catalogChanged`/`orderStatusChanged` de toda la tienda).

### 15.4 Dónde se publica cada evento

| Mutación | Endpoint | Evento publicado | Canales |
|---|---|---|---|
| `favorites/toggleFavorite` | `favorites_endpoint.dart` | `favoriteChanged` (con `favoriteAdded`) | user del propietario |
| `orders/createOrder` | `order_endpoint.dart` | `orderCreated` | staff + user del comprador |
| `orders/setOrderStatus` | `order_endpoint.dart` | `orderStatusChanged` | user del dueño + staff |
| `staff/createProduct` | `staff_endpoint.dart` | `catalogChanged` | catalog + staff |
| `staff/updateProduct` | `staff_endpoint.dart` | `catalogChanged` (con `productId`) | catalog + staff |
| `staff/deleteProduct` | `staff_endpoint.dart` | `catalogChanged` (con `productId`) | catalog + staff |
| `staff/setOrderStatus` | `staff_endpoint.dart` | `orderStatusChanged` | staff + user del dueño |
| `curation/setShelf` · `setNewsOrder` · `setNewsVisibility` · `createNews` · `updateNews` · `deleteNews` | `curation_endpoint.dart` | `homeContentChanged` | catalog + staff |

Todas usan `session.messages.postMessage(StoreChannels.<canal>, StoreUpdate(...))` (firma real de Serverpod 4: `postMessage(channelName, SerializableModel)`).

### 15.5 Wiring del cliente (storefront → admin)

Implementado (ver `flutter analyze` 0 issues y `test/store_events_test.dart`):

1. **Storefront (`lib/`)**: el repositorio remoto combina `watchCatalog()` (público, siempre) y `watchMyUpdates()` (solo con sesión, enganchado a `_onAuthSessionChanged`) y los difunde como `Stream<StoreEvent>` de dominio (`lib/domain/store_event.dart`). `storeEventsSyncProvider` (`presentation/commons/providers/`) escucha y, vía la función pura `storeUpdateTargets`, invalida los providers afectados:
   - `catalogChanged` → `homeContentProvider` (+ `pdpProductProvider(productId)` si viene id)
   - `favoriteChanged` → `favoriteProductIdsProvider` + `favoriteProductsProvider`
   - `orderCreated` / `orderStatusChanged` → `ordersAllProvider` + `orderDetailProvider(orderId)` + `profileContentProvider`
   - `homeContentChanged` → `homeContentProvider` + `favoriteProductIdsProvider` / `favoriteProductsProvider` (la lista curada se usa en la sección "Amor Patónico", que vive en favoritos)
   - En modo mock el stream es `Stream.empty()` (no emite).
2. **Admin (`admin/`)**: `ShellScreen` suscribe `client.storeEvents.watchStaff()` y notifica a Patos/Pedidos/listas curadas/Cuacktias (+ detalle de pedido abierto) mediante un `ValueNotifier<int>` de revisión para recargar en vivo.
3. Verificación: `dart run tool/check_presentation_structure.dart` OK; `flutter analyze` de la app y del admin a 0 issues; `test/store_events_test.dart` (mapeo `StoreUpdate`→`StoreEvent` + `storeUpdateTargets`) en verde; suite completa `flutter test` 51/51.

## 16. Imágenes de producto (subida, serving y URLs)

### 16.1 Flujo

1. El admin envía la imagen a `staff.uploadProductImage(bytes, extension, {productId})` (`lib/src/admin/staff_endpoint.dart`).
2. El endpoint valida la extensión contra el allowlist (`jpg`, `jpeg`, `png`, `webp`, `gif`), guarda el archivo en el almacenamiento público `public` como `images/<uuid>.<ext>` y devuelve la **URL absoluta** donde se puede cargar (`<webServer>/images/<uuid>.<ext>`).
3. Esa URL se guarda en `Product.imageUrl` (o en la galería) y los clientes la usan tal cual.

### 16.2 Por qué `ByteData` y no `List<int>`

`List<int>` viaja como array JSON y se infla ~3,4x antes de contar contra `maxRequestSize`; con el límite anterior de 512 KB el tope real de una imagen era de ~150 KB. Los bytes viajan ahora como `ByteData` (base64, ~1,33x) y `maxRequestSize` está en `10485760` (10 MB) en `config/development.yaml` y `config/staging.yaml`. El cliente limita la selección a 8 MB (`kMaxImageUploadBytes` en `admin/lib/src/util/assets.dart`).

### 16.3 Serving: la ruta `/images/**`

Las rutas las sirve el **web server** (puerto `8082` por defecto), no el de la API (`8080`). Por eso:

- `lib/src/web/routes/public_images_route.dart` se monta en `server.dart` con `pod.webServer.addRoute(PublicImagesRoute(), '/images')` y sirve `GET/HEAD /images/<file>` desde el almacenamiento `public`, con el MIME según la extensión, `Cache-Control: immutable` (cada subida usa un UUID nuevo) y guarda anti path-traversal.
- Tanto `/images/**` como `/models/**` pasan por `PublicAssetsCorsMiddleware` (`lib/src/web/middleware/public_assets_cors.dart`, registrado con `pod.webServer.addMiddleware`): añade `Access-Control-Allow-Origin: *`, `Access-Control-Allow-Methods: GET, HEAD, OPTIONS`, `Cross-Origin-Resource-Policy: cross-origin` y responde `OPTIONS` con `204`. Es necesario porque el admin y el storefront web corren en otro origen y piden las imágenes/modelos con `fetch` CORS; sin esas cabeceras el navegador bloquea los archivos subidos aunque la ruta devuelva `200`.
- Como el cliente solo conoce el host de la API, el endpoint **no** devuelve una ruta relativa sino la URL absoluta del web server, construida con `publicScheme` / `publicHost` / `publicPort` de la sección `webServer` de `config/<env>.yaml` (en producción, esos valores son los públicos detrás del proxy).
- Los clientes (`lib/core/utils/server_asset.dart` en el storefront y `admin/lib/src/util/assets.dart` en el admin) resuelven contra su propio host **solo** si el valor es relativo, y dejan intactas las URLs absolutas. Así el catálogo de seed (`picsum.photos`) y las subidas de admin conviven sin transformaciones.
- Con un bucket real (S3/GCP) en vez del `DatabaseCloudStorage` por defecto, se devuelve la URL del proveedor, que es la única que puede servir el archivo.

### 16.4 Dimensiones recomendadas (aviso, no bloqueo)

El servidor **no** reescala ni recorta: guarda el archivo tal cual. Lo que hace el panel es avisar, porque el recorte ocurre en el cliente y una proporción equivocada se nota:

| Uso | Medidas recomendadas | Cómo la muestra la app |
|---|---|---|
| Foto principal del pato | **1200×1200 (1:1)** | Tarjetas de 140 px de alto y PDP a 320 px con `BoxFit.contain` |
| Imagen de cuacktia | **1200×600 (2:1)** | La home la recorta a 240×120 con `BoxFit.cover` |

`admin/lib/src/util/assets.dart` expone `kRecommendedProductImageSize`, `kRecommendedNewsImageSize` y las funciones puras `checkImageDimensions(width, height, recommended)` y `measureImageBytes(bytes, recommended)`. Esta última decodifica el archivo local con `dart:ui` (`instantiateImageCodec`) solo para leer sus píxeles; si el archivo no se puede decodificar devuelve `null` y el guardado continúa. `ImageUploadField` muestra un chip verde con las medidas cuando la proporción encaja (±5 %) y uno naranja con la recomendación cuando no. Solo se miden los archivos recién subidos: una imagen ya guardada en el servidor no se vuelve a descargar para medirla.

### 16.5 Verificación

`admin/tool/admin_smoke.dart` genera un PNG real y válido de 900×900 con ruido (~2,4 MB, muy por encima del antiguo tope de 150 KB), lo sube, resuelve la URL y hace `GET` comprobando `200`, `content-type` y que el número de bytes servidos coincide con el de la subida. Además cubre login, categorías, listado de productos, pedidos, detalle, cambio de estado y paginación.

## 17. Curaduría de la home (listas de patos y cuacktias)

El panel controla qué patos salen en **Novedades**, **Más vendidos** y **Favoritos (Amor Patónico)**, y qué cuackticias se ven y en qué orden. Sin curaduría, la tienda conserva su comportamiento anterior, así que borrar una lista no deja la home vacía.

### 17.1 Modelos

| Modelo | Fichero | Campos |
|---|---|---|
| `CuratedShelf` | `home/curated_shelf.spy.yaml` | `id`, `slug` (único), `createdAt` |
| `CuratedShelfItem` | `home/curated_shelf_item.spy.yaml` | `shelfId` (FK cascade), `productId` (FK cascade), `position`, índices por `(shelfId, position)` y `productId` |
| `NewsArticle` | `home/news_article.spy.yaml` | añade `published: bool = true` y `position: int?` |
| `TopSeller` | `home/top_seller.spy.yaml` | DTO: `product` + `units` (no es tabla) |
| `HomeFeed` | `home/home_dto.spy.yaml` | añade `favoritos: List<Product>` |

Los slugs válidos viven en `home/curated_shelf_slugs.dart` (`novedades`, `mas_vendidos`, `favoritos`) y los comparten el seed, el endpoint y los tests. La migración que crea las tablas y añade las columnas nuevas está en `migrations/20260926094503426`.

### 17.2 `CurationEndpoint` (`lib/src/admin/curation_endpoint.dart`)

Todos los métodos pasan por `requireAdmin` y publican `StoreUpdateKind.homeContentChanged` en los canales `catalog` y `staff` al mutar.

| Método client | Firma | Descripción |
|---|---|---|
| `curation.listShelf` | `Future<List<int>> listShelf(String slug, {bool? includeUnpublished})` | Ids en el orden mostrado. Con `includeUnpublished` (por defecto `true`) incluye los patos despublicados para que el panel no pierda el trabajo. |
| `curation.setShelf` | `Future<void> setShelf(String slug, List<int> productIds)` | Sustituye la lista completa; la posición de cada pato es su índice. Ignora ids repetidos y lanza `unknownProduct` si algún id no existe. |
| `curation.topSellers` | `Future<List<TopSeller>> topSellers({int? limit})` | Patos más vendidos: `SUM(order_item.quantity)` de los pedidos **no cancelados**, de más a menos (desempate por id). `limit` por defecto 8, máximo 100 (`invalidLimit`). |
| `curation.listNews` | `Future<List<NewsArticle>> listNews({bool? includeHidden})` | Noticias por `position` y, a igualdad, por fecha. Con `includeHidden` (por defecto `true`) incluye los borradores. |
| `curation.createNews` / `updateNews` | `Future<NewsArticle> …` | Alta (con `id = null`) y edición por id (`newsNotFound` si no existe). |
| `curation.deleteNews` | `Future<void> deleteNews(int id)` | Borrado duro de la noticia. |
| `curation.setNewsOrder` | `Future<void> setNewsOrder(List<int> ids)` | Fija el orden de las visibles; las que no estén en `ids` quedan al final sin perder su visibilidad. |
| `curation.setNewsVisibility` | `Future<void> setNewsVisibility(int id, {required bool visible})` | Muestra u oculta una noticia sin tocar su posición. |

### 17.3 Feed público y fallbacks (`home/home_feed_builder.dart`)

`HomeEndpoint.feed` delega en `HomeFeedBuilder`, que para cada lista lee la curaduría y, si está vacía, usa el valor por defecto:

| Lista | Slug | Con curaduría | Sin curaduría |
|---|---|---|---|
| Novedades | `novedades` | orden del panel | 4 patos más recientes (`id desc`) |
| Más vendidos | `mas_vendidos` | orden del panel | 4 mejor valorados (`ratingScore desc`) |
| Favoritos | `favoritos` | orden del panel | lista vacía; la app usa `masVendidos` para "Amor Patónico" |
| Cuackticias | — | visibles por `position` y fecha | 3 más recientes |

Los patos despublicados que siguen en una lista se conservan en el panel pero **no** llegan al feed público.

### 17.4 Panel de administración

- `admin/lib/src/screens/shelf_editor_screen.dart`: editor genérico de las tres listas (buscador sobre el catálogo, alta/baja, orden con `ReorderableListView` y botón "Guardar" que solo se habilita si algo cambió). En "Más vendidos" añade "Precargar con ventas", que llama a `curation.topSellers(limit: 12)`.
- `admin/lib/src/screens/news_editor_screen.dart`: alta/edición/borrado/visibilidad y orden de las cuackticias; las borradores se listan al final y no participan en el arrastre.
- `admin/lib/src/widgets/news_form.dart`: formulario de cuacktia, con el aviso de 1200×600.
- `ShellScreen` añade cuatro destinos al `NavigationRail`: Novedades, Más vendidos, Favoritos y Cuacktias.

### 17.5 Verificación

`cuackdra_server/test/integration/curation_test.dart` cubre la autorización (anónimo y no-admin), el fallback de las listas vacías, el orden guardado, el reemplazo, ids repetidos, ids desconocidos, la independencia de las tres listas, los borradores dentro de la curaduría, los agregados de `topSellers` (incluido el descarte de cancelados) y el CRUD/visibilidad/orden de noticias. Storefront: `test/store_events_test.dart` (traducción de `homeContentChanged` e invalidaciones) y `test/repository_test.dart` (la lista `favoritos` del mock).

## 18. Modelos 3D de producto (`.fsceneb`)

### 18.1 Flujo

1. El admin elige un `.glb` y lo convierte **en el navegador** a `.fsceneb` con `admin/lib/src/converters/glb_to_fsceneb.dart`, que usa el mismo `flutter_scene` (0.23.0, pinneado) que el visor. La conversión no toca disco ni red: los bytes se quedan en memoria hasta que se pulsan `Subir modelo` o `Descartar`.

   Para no congelar la vista, la conversión corre **fuera del hilo principal**: en web va a un Web Worker (`admin/web/glb_worker.dart.js`, compilado con `admin/tool/build_worker.sh` desde `glb_worker_entry.dart`), y en VM (tests) a un isolate vía `compute`. El núcleo común es `glb_convert_pure.dart`, compartido por las dos rutas. `compute` en web **no** sirve para esto (Flutter lo ejecuta en el hilo principal), de ahí el worker. Si el worker no arranca (binario no desplegado, CSP), el orquestador cae a la conversión local: funciona, pero la vista se bloquea durante ella.
2. `staff.uploadProductModel(bytes, {productId})` (`lib/src/admin/staff_endpoint.dart`) valida y guarda el `.fsceneb` en el almacenamiento público `public` como `models/<uuid>.fsceneb`, escribe `Product.modelUrl`, `modelBytes` y `modelAutoRotate`, y devuelve la **URL absoluta** servida (`<webServer>/models/<uuid>.fsceneb`).
3. `PublicModelsRoute` sirve `GET/HEAD /models/**` con `Cache-Control: immutable` y `X-Content-Type-Options: nosniff`.
4. El storefront mapea `Product.modelUrl` a un `ModelSource` sellado (`lib/domain/product.dart`): o asset empaquetado (modo mock) o URL. Un producto con `modelUrl == null` no ofrece 3D: sin badge y sin tap.

### 18.2 Cabecera `.fsceneb` en vez de solo la extensión

`catalog/model_storage.dart` expone `hasFscenebMagicBytes`, que comprueba `FSCB` + versión 2 (little-endian) en lugar de fiarse solo de la extensión. Con `ByteData` en un body JSON, un cliente puede mandar cualquier contenido con nombre `.fsceneb`; el visor lo parsearía y fallaría en el navegador del usuario. La comprobación vive en el paquete del servidor, no en el endpoint, para que endpoint y tests no puedan divergir.

### 18.3 Tope de 4 MB y el factor de inflado

El límite es de 4 MB **ya convertido** (no del `.glb` de origen): un `.glb` de 3 MB puede pasarse al convertir. Como los bytes viajan como `ByteData` (base64, ×1,37) dentro de un body JSON, 4 MB ≈ 5,5 MB de cuerpo, dentro de los 10 MB de `maxRequestSize` (`config/development.yaml`, `config/staging.yaml`). El admin muestra origen → destino y bloquea `Subir modelo` si el convertido se pasa; `kMaxConvertedModelBytes` es la fuente de ese número.

El `flutter_duck.glb` del repo pesa 4,83 MB y convertido 8,59 MB en VM (7,62 MB en el navegador, porque el gzip de `package: archive` comprime distinto según la plataforma): queda por encima del tope en ambos casos, así que sirve como ejemplo del aviso, no como modelo subible. `compressTextures` no lo reduce porque no tiene texturas.

### 18.4 Sustitución y borrado

- Al subir, el endpoint borra el modelo anterior con `productId` **después** de que la fila apunte al nuevo. Si el borrado falla, el peor caso es un objeto huérfano, nunca un producto apuntando a un archivo inexistente.
- `staff.deleteProductModel({productId})` limpia los tres campos y borra el archivo; si el archivo no existe, no falla.
- `modelAutoRotate` se conserva al subir sin cambiarlo (`null` = no tocar).

### 18.5 Re-seed y caché del cliente

`modelUrl`, `modelBytes` y `modelAutoRotate` entran en el snapshot de `_CatalogOverrides` (`lib/src/seed/seed_data.dart`): sin eso, un `--reseed` dejaba el pato sin modelo. En el cliente, `SceneByteCache` (`cuackdra_viewer/`) cachea los **bytes** con LRU por tope de bytes (32 MB por defecto) y comparte las descargas en vuelo; un modelo mayor que el tope no se cachea pero la carga sigue funcionando.

### 18.6 Verificación

- `cuackdra_server/test/integration/staff_test.dart`: autorización (anónimo y no-admin), cabecera inválida, payload vacío, sobredimensionado, producto inexistente, sustitución con borrado del anterior, `modelAutoRotate` conservado y borrado completo.
- `cuackdra_server/test/unit/model_storage_test.dart`: cabecera FSCB v2, versión distinta, `.glb` como entrada, payload corto y factor de inflado bajo `maxRequestSize`.
- `cuackdra_viewer/test/scene_byte_cache_test.dart`: no re-descargar, descargas simultáneas compartidas, fallo no cacheado, expulsión LRU (no FIFO) y tope nunca excedido.
- `admin/test/model_upload_field_test.dart`: pato nuevo sin `Subir modelo`, pato con modelo en el servidor, `modelBytes == null` sin inventar "0 B", y `modelPreviewLoader` elegiendo URL sobre bytes.
- `test/pdp_model_3d_test.dart`: con modelo hay badge y abre; sin modelo, ni badge ni tap.
- `admin/test/glb_to_fsceneb_test.dart` y `admin/test/glb_convert_pure_test.dart`: conversión del pato por la ruta completa y por el núcleo puro (la misma función que ejecuta el worker), rechazo de archivo vacío o renombrado, cabecera `glTF` v2 aceptada y el aviso de tope con los dos tamaños.
