---
name: HCS Logic Editorial System
colors:
  surface: '#fbf9f8'
  surface-dim: '#dbd9d9'
  surface-bright: '#fbf9f8'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f5f3f3'
  surface-container: '#efeded'
  surface-container-high: '#eae8e7'
  surface-container-highest: '#e4e2e2'
  on-surface: '#1b1c1c'
  on-surface-variant: '#44474d'
  inverse-surface: '#303030'
  inverse-on-surface: '#f2f0f0'
  outline: '#75777e'
  outline-variant: '#c5c6cd'
  surface-tint: '#515f78'
  primary: '#000000'
  on-primary: '#ffffff'
  primary-container: '#0d1c32'
  on-primary-container: '#76849f'
  inverse-primary: '#b9c7e4'
  secondary: '#775a19'
  on-secondary: '#ffffff'
  secondary-container: '#fed488'
  on-secondary-container: '#785a1a'
  tertiary: '#000000'
  on-tertiary: '#ffffff'
  tertiary-container: '#1b1c19'
  on-tertiary-container: '#848480'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#d6e3ff'
  primary-fixed-dim: '#b9c7e4'
  on-primary-fixed: '#0d1c32'
  on-primary-fixed-variant: '#39475f'
  secondary-fixed: '#ffdea5'
  secondary-fixed-dim: '#e9c176'
  on-secondary-fixed: '#261900'
  on-secondary-fixed-variant: '#5d4201'
  tertiary-fixed: '#e4e2dd'
  tertiary-fixed-dim: '#c8c6c2'
  on-tertiary-fixed: '#1b1c19'
  on-tertiary-fixed-variant: '#474744'
  background: '#fbf9f8'
  on-background: '#1b1c1c'
  surface-variant: '#e4e2e2'
typography:
  display-lg:
    fontFamily: EB Garamond
    fontSize: 64px
    fontWeight: '500'
    lineHeight: 72px
    letterSpacing: -0.02em
  display-lg-mobile:
    fontFamily: EB Garamond
    fontSize: 40px
    fontWeight: '500'
    lineHeight: 48px
    letterSpacing: -0.01em
  headline-md:
    fontFamily: EB Garamond
    fontSize: 32px
    fontWeight: '500'
    lineHeight: 40px
  headline-sm:
    fontFamily: EB Garamond
    fontSize: 24px
    fontWeight: '500'
    lineHeight: 32px
  body-lg:
    fontFamily: Hanken Grotesk
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Hanken Grotesk
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  label-caps:
    fontFamily: Hanken Grotesk
    fontSize: 12px
    fontWeight: '600'
    lineHeight: 16px
    letterSpacing: 0.1em
rounded:
  sm: 0.125rem
  DEFAULT: 0.25rem
  md: 0.375rem
  lg: 0.5rem
  xl: 0.75rem
  full: 9999px
spacing:
  unit: 8px
  container-max: 1280px
  gutter: 32px
  margin-desktop: 64px
  margin-mobile: 20px
---

## Brand & Style

The design system is rooted in a "Human-Centric Sophistication" narrative. It moves away from the sterile, high-velocity aesthetic of traditional SaaS to embrace an editorial, consultative atmosphere. The objective is to position the firm as a high-end advisory partner that bridges the gap between complex technology and human leadership.

The visual style is **Minimalist-Editorial**. It leverages heavy whitespace (negative space) to allow content to breathe, conveying a sense of calm authority. Rather than using aggressive UI patterns, the system uses "quiet" design—relying on perfect typography, subtle tonal shifts, and intentional photographic placement to guide the user.

- **Tone:** Authoritative yet approachable, timeless, and precise.
- **Visual Influence:** High-end architectural journals and premium financial broadsheets.
- **Core Principle:** Information density should be low to moderate to ensure clarity and prestige.

## Colors

The palette is designed to evoke stability and warmth, contrasting with the cold blues and greys common in technology consulting.

- **Surface (Warm Ivory - #F9F7F2):** Used as the primary background color to reduce eye strain and provide a "paper-like" feel.
- **Ink (Deep Navy - #0A192F):** Used for primary typography and brand-critical elements. It provides the highest level of contrast and professional grounding.
- **Accent (Warm Gold - #C5A059):** Used sparingly for calls to action, active states, and highlighting key insights. It signifies value and premium craftsmanship.
- **Muted Text (#4A4A4A):** A softer charcoal used for secondary body text to maintain the hierarchy without being jarring against the ivory background.

## Typography

This system uses a dual-font strategy to balance the "Consultative" (Serif) and "Technological" (Sans-Serif) pillars of the brand.

- **Headlines (EB Garamond):** A classical, elegant serif that provides an editorial feel. For large display sizes, use a slight negative letter-spacing to increase the "tightness" and premium feel of the typesetting.
- **Body & UI (Hanken Grotesk):** A contemporary, highly legible sans-serif. It provides a sharp, technical edge that balances the traditional serif headings.
- **Labeling:** Use the `label-caps` style for small metadata, overlines, and eyebrow headers to create a structured, organized look.

## Layout & Spacing

The layout philosophy follows a **Fixed Grid** model with generous internal padding to emphasize the premium nature of the brand.

- **The 8px Rhythm:** All spacing (margins, padding, gaps) should be multiples of 8px.
- **Desktop Grid:** A 12-column system with a 1280px max-width. Use wide gutters (32px) to prevent the UI from feeling "cramped."
- **Editorial Flow:** Alternate between centered content columns (8 columns wide) for long-form reading and full-width layouts for immersive photographic sections.
- **Mobile:** Transition to a 4-column grid with 20px side margins. Typography scales down specifically for the `display-lg` role to maintain readability.

## Elevation & Depth

To maintain a clean and professional look, this design system avoids heavy drop shadows and high-contrast gradients.

- **Depth via Tones:** Use subtle shifts in background color (e.g., a slightly darker ivory or a very faint gold tint) to differentiate sections rather than shadows.
- **The "Discrete" Shadow:** When elevation is required (e.g., for dropdowns or floating cards), use a single, highly diffused ambient shadow: `0px 4px 20px rgba(10, 25, 47, 0.04)`. The shadow color is a low-opacity version of the Deep Navy primary color, not black.
- **Borders:** Use 1px solid borders in a muted version of the primary color or a faint gold. Borders should feel like "hairlines"—thin, precise, and unobtrusive.

## Shapes

The shape language is disciplined and architectural.

- **Soft Cornering:** Use the `Soft` (0.25rem) setting for most UI elements. This provides a hint of human warmth without losing the professional, "engineered" feel of sharp lines.
- **Photography:** Images should remain sharp (0px radius) to maintain the editorial, "magazine" aesthetic, or use very large, purposeful radii (rounded-xl) for specific decorative elements only.
- **Inputs & Buttons:** Maintain a consistent `rounded-md` (0.25rem - 0.5rem) to ensure they are identifiable as interactive elements without appearing "bubbly."

## Components

- **Buttons:** 
  - *Primary:* Deep Navy background with Ivory text. No icons unless necessary for navigation. Sharp, 1px gold border on hover.
  - *Secondary:* Transparent background, 1px Deep Navy border, Navy text.
- **Inputs:** Minimalist bottom-border only or very light 4-sided borders. Labels use the `label-caps` style for a technical, precise feel.
- **Cards:** No heavy shadows. Use a 1px border (`#0A192F` at 10% opacity) and generous 40px internal padding.
- **Navigation:** Top-tier navigation should be spacious. Use the Sans-Serif font in `label-caps` for a professional, institutional navigation feel.
- **Photography & Imagery:** Use high-contrast, professional photography. Prefer black and white or desaturated tones with warm highlights to complement the Gold accent.
- **Chips/Tags:** Small, pill-shaped tags using the Gold color at 10% opacity with Gold text for high-end categorization.