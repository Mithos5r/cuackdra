---
name: Pastel Duck Minimalist
colors:
  surface: '#f9f9ff'
  surface-dim: '#cfdaf2'
  surface-bright: '#f9f9ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f0f3ff'
  surface-container: '#e7eeff'
  surface-container-high: '#dee8ff'
  surface-container-highest: '#d8e3fb'
  on-surface: '#111c2d'
  on-surface-variant: '#4d4632'
  inverse-surface: '#263143'
  inverse-on-surface: '#ecf1ff'
  outline: '#7f7660'
  outline-variant: '#d1c6ab'
  surface-tint: '#735c00'
  primary: '#735c00'
  on-primary: '#ffffff'
  primary-container: '#facc15'
  on-primary-container: '#6c5700'
  inverse-primary: '#eec200'
  secondary: '#2b6193'
  on-secondary: '#ffffff'
  secondary-container: '#93c5fd'
  on-secondary-container: '#145283'
  tertiary: '#765469'
  on-tertiary: '#ffffff'
  tertiary-container: '#f0c5de'
  on-tertiary-container: '#714f64'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#ffe083'
  primary-fixed-dim: '#eec200'
  on-primary-fixed: '#231b00'
  on-primary-fixed-variant: '#574500'
  secondary-fixed: '#d0e4ff'
  secondary-fixed-dim: '#9ccaff'
  on-secondary-fixed: '#001d35'
  on-secondary-fixed-variant: '#03497a'
  tertiary-fixed: '#ffd8ed'
  tertiary-fixed-dim: '#e5bad3'
  on-tertiary-fixed: '#2c1325'
  on-tertiary-fixed-variant: '#5c3d51'
  background: '#f9f9ff'
  on-background: '#111c2d'
  surface-variant: '#d8e3fb'
typography:
  display-hero:
    fontFamily: plusJakartaSans
    fontSize: 36px
    fontWeight: '800'
    lineHeight: 44px
    letterSpacing: -0.03em
  display-hero-mobile:
    fontFamily: plusJakartaSans
    fontSize: 28px
    fontWeight: '800'
    lineHeight: 36px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: plusJakartaSans
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: plusJakartaSans
    fontSize: 20px
    fontWeight: '700'
    lineHeight: 28px
    letterSpacing: -0.01em
  headline-sm:
    fontFamily: plusJakartaSans
    fontSize: 18px
    fontWeight: '600'
    lineHeight: 24px
  body-lg:
    fontFamily: plusJakartaSans
    fontSize: 16px
    fontWeight: '500'
    lineHeight: 24px
  body-md:
    fontFamily: plusJakartaSans
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  body-sm:
    fontFamily: plusJakartaSans
    fontSize: 12px
    fontWeight: '400'
    lineHeight: 16px
  label-lg:
    fontFamily: plusJakartaSans
    fontSize: 14px
    fontWeight: '700'
    lineHeight: 18px
    letterSpacing: 0.01em
  label-md:
    fontFamily: plusJakartaSans
    fontSize: 12px
    fontWeight: '700'
    lineHeight: 16px
    letterSpacing: 0.02em
  label-sm:
    fontFamily: plusJakartaSans
    fontSize: 10px
    fontWeight: '800'
    lineHeight: 14px
    letterSpacing: 0.04em
rounded:
  sm: 0.5rem
  DEFAULT: 1rem
  md: 1.5rem
  lg: 2rem
  xl: 3rem
  full: 9999px
spacing:
  space-2xs: 0.25rem
  space-xs: 0.5rem
  space-sm: 0.75rem
  space-md: 1rem
  space-lg: 1.25rem
  space-xl: 1.5rem
  space-2xl: 2rem
  space-3xl: 2.5rem
  screen-gutter-mobile: 1rem
  screen-gutter-tablet: 1.5rem
  card-gap: 0.875rem
---

## Brand & Style

This design system blends warm minimalism with playful tactility. Designed for a mobile-first collectible shopping experience, it evokes joy, comfort, curiosity, and collector pride without clutter or visual noise.

Key tenets:
- **Playful Restraint:** Generous negative space balances whimsical subject matter with editorial calm.
- **Warm & Organic:** Soft, pillowy geometry and sunny, desaturated pastels replace harsh e-commerce urgency.
- **Micro-Delight:** Gentle bounce interactions, tactile surface elevations, and rubber-duck-themed micro-indicators (beak badges, pond ripples, squawk counters) make collecting feel tangible.

## Colors

The palette balances warm buttercup tones with airy sky blues and confectionery accents over a creamy canvas.

- **Primary (`#FACC15` / `#FEF08A` tint):** Buttercup yellow reserved for hero CTAs, key accents, star ratings, and celebratory states.
- **Secondary (`#93C5FD` / `#E0F2FE` tint):** Sky lake blue representing pond surfaces, utility highlights, progress bars, and active tabs.
- **Tertiary Accents:**
  - **Soft Mint (`#A7F3D0`):** In-stock tags, checkout success, and "Cuack Points" balance indicators.
  - **Baby Pink (`#FBCFE8`):** Wishlist hearts, limited-edition labels, and special drops.
  - **Peach (`#FED7AA`):** "Top Ventas" and seasonal drop highlights.
- **Neutrals & Surfaces:**
  - **Canvas Base:** `#FAFAF7` (warm whipped cream) preventing stark mobile glare.
  - **Surface Elevated:** `#FFFFFF` pure card bases with faint warm borders (`#F3F4F1`).
  - **Text High-Contrast:** `#1E293B` deep slate for sharp, legible headers and item titles.
  - **Text Muted:** `#64748B` slate-gray for product codes, shipping notices, and secondary specs.

## Typography

The design system adopts **Plus Jakarta Sans** across all roles. Its geometric roundness, generous x-height, and sculpted curves echo the rounded anatomy of collectible bath ducks while preserving clinical legibility for pricing, sku details, and specifications.

- All title headers use bold or extra-bold weights (`700`–`800`) with tight letter-spacing to yield an authoritative yet friendly identity.
- Micro-labels, badge callouts ("¡Nuevo!", "Top Ventas"), and pill indicators use uppercase tracking (`0.02em`–`0.04em`) with heavy weight (`700`–`800`) to guarantee legibility at small sizes.

## Layout & Spacing

A mobile-first 4-column layout fluidly transitions into a 6-column grid for tablets and foldables.

- **Horizontal Margins:** Fixed `16px` (`1rem`) on phone viewports to maximize showcase space for rubber duck photography, widening to `24px` on tablet viewports.
- **Product Feeds:** Displayed as a dual-column asymmetrical fluid masonry grid with a consistent `14px` (`card-gap`) separation.
- **Rhythm:** Multiples of `4px` and `8px`. Dense internal card padding uses `12px` or `16px`, while section stacks maintain `24px` to `32px` breathing room to retain minimalism.

## Elevation & Depth

Visual hierarchy uses warm ambient lighting rather than flat gray drop shadows:

- **Level 0 (Canvas):** Flat `#FAFAF7` cream tone.
- **Level 1 (Cards & Chips):** Solid `#FFFFFF` fill paired with a warm border (`1px solid rgba(226, 232, 240, 0.6)`) and a feathered warm shadow: `0 4px 16px -2px rgba(212, 175, 55, 0.08)`.
- **Level 2 (Floating Action Buttons & Bottom Navigation):** Elevated pill containers with `0 8px 24px -4px rgba(30, 41, 59, 0.08), 0 2px 6px -1px rgba(0, 0, 0, 0.04)`.
- **Level 3 (Modals & Duck Quick-View Sheets):** Grounded bottom drawer with a high-blur backdrop blur (`backdrop-blur-md` with `rgba(30, 41, 59, 0.25)`) and `0 20px 32px -8px rgba(30, 41, 59, 0.16)`.

## Shapes

The shape system embraces pill-shaped architecture (Level 3), mirroring the soft, buoyant curves of vinyl collectibles.

- **Buttons & Badges:** Full circular pills (`border-radius: 9999px`).
- **Product Cards:** Extra-soft squircle treatment (`rounded-2xl` to `rounded-3xl` / `1.5rem` to `2rem`).
- **Image Canvases:** Soft rounded insets (`rounded-xl` / `1.25rem`) with pastel tinted backgrounds behind duck models.
- **Input Fields & Bottom Nav Shell:** Pill borders (`rounded-full`) delivering a tactile, thumb-friendly feel.

## Components

### Buttons
- **Primary Pill:** `#FACC15` background, `#1E293B` text, bold weight, `rounded-full`, vertical padding `14px`, horizontal `24px`. Subtle downward press effect (`active:scale-95`).
- **Secondary Bubble:** Light pastel tint (`#E0F2FE` or `#FEF9C3`), matching deep tone text, `rounded-full`, no border.
- **Icon Action Buttons (Wishlist/Cart):** `44px x 44px` circle, `#FFFFFF` surface, ambient warm shadow, housing monochrome duck or heart icons.

### Product Cards
- Stacked card with `rounded-3xl` corners, pure white background, subtle border.
- Image container holds an organic pastel background circle (e.g. mint for glow ducks, pink for fantasy ducks) highlighting the figurine cutout.
- Top-left corner houses stacked micro-badges.
- Top-right corner houses floating wishlist heart button.
- Bottom container shows product title, collectible series, "Cuack Points" earn indicator (`+50 CP`), and a compact pill `+ Añadir` button.

### Badges & Chips
- **"¡Nuevo!":** Mint pill (`#DCFCE7`), text `#166534`.
- **"Top Ventas":** Peach/Amber pill (`#FFEDD5`), text `#9A3412`.
- **"Cuack Points":** Yellow pill (`#FEF08A`), text `#854D0E`, with mini coin/duck beak icon.
- **Filter Chips:** Capsule pills, inactive with `#FFFFFF` background and faint border; active with `#1E293B` background and `#FFFFFF` text.

### Bottom Navigation Bar
- Floating pill dock anchored `16px` above screen bottom.
- Frosted glass finish (`rgba(255, 255, 255, 0.85)` with `blur(16px)`), slim border (`#E2E8F0`).
- 3 Tabs: **Inicio** (Duck nest icon), **Catálogo** (Rubber duck grid icon), **Perfil** (Collector avatar with pond ring).
- Active tab features subtle `#FEF08A` pill highlight with dark slate icon.

### Form Inputs & Quantities
- Search bar: Pill container with magnifying duck glass, background `#FFFFFF`, shadow-sm.
- Quantity Stepper: Pill capsule containing `–`, numeric counter, and `+`, with pastel yellow hover/active zones.