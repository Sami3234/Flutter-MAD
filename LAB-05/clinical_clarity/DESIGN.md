---
name: Clinical Clarity
colors:
  surface: '#f8f9ff'
  surface-dim: '#cbdbf5'
  surface-bright: '#f8f9ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#eff4ff'
  surface-container: '#e5eeff'
  surface-container-high: '#dce9ff'
  surface-container-highest: '#d3e4fe'
  on-surface: '#0b1c30'
  on-surface-variant: '#3f4850'
  inverse-surface: '#213145'
  inverse-on-surface: '#eaf1ff'
  outline: '#707881'
  outline-variant: '#bfc7d2'
  surface-tint: '#006398'
  primary: '#006194'
  on-primary: '#ffffff'
  primary-container: '#007bb9'
  on-primary-container: '#fdfcff'
  inverse-primary: '#93ccff'
  secondary: '#006a61'
  on-secondary: '#ffffff'
  secondary-container: '#86f2e4'
  on-secondary-container: '#006f66'
  tertiary: '#4648d4'
  on-tertiary: '#ffffff'
  tertiary-container: '#6063ee'
  on-tertiary-container: '#fffbff'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#cce5ff'
  primary-fixed-dim: '#93ccff'
  on-primary-fixed: '#001d31'
  on-primary-fixed-variant: '#004b73'
  secondary-fixed: '#89f5e7'
  secondary-fixed-dim: '#6bd8cb'
  on-secondary-fixed: '#00201d'
  on-secondary-fixed-variant: '#005049'
  tertiary-fixed: '#e1e0ff'
  tertiary-fixed-dim: '#c0c1ff'
  on-tertiary-fixed: '#07006c'
  on-tertiary-fixed-variant: '#2f2ebe'
  background: '#f8f9ff'
  on-background: '#0b1c30'
  surface-variant: '#d3e4fe'
typography:
  display-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 36px
    fontWeight: '700'
    lineHeight: 44px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 28px
    fontWeight: '700'
    lineHeight: 36px
    letterSpacing: -0.015em
  headline-lg-mobile:
    fontFamily: Plus Jakarta Sans
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
    letterSpacing: -0.015em
  headline-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 22px
    fontWeight: '600'
    lineHeight: 28px
    letterSpacing: -0.01em
  headline-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 18px
    fontWeight: '600'
    lineHeight: 24px
  title-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '600'
    lineHeight: 22px
  body-lg:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  body-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '400'
    lineHeight: 16px
  label-lg:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '600'
    lineHeight: 20px
    letterSpacing: 0.01em
  label-md:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
    letterSpacing: 0.02em
  label-sm:
    fontFamily: Inter
    fontSize: 11px
    fontWeight: '600'
    lineHeight: 14px
    letterSpacing: 0.04em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  gutter: 1rem
  gutter-sm: 0.75rem
  gutter-lg: 1.5rem
  margin: 1.25rem
  margin-sm: 1rem
  margin-lg: 2rem
  space-xs: 0.25rem
  space-sm: 0.5rem
  space-md: 1rem
  space-lg: 1.5rem
  space-xl: 2rem
---

## Brand & Style

This design system establishes an empathetic, clinically rigorous, and reassuring presence for personal health management. The aesthetic balances medical authority with patient-centric warmth, replacing cold institutional sterility with an approachable modern clarity.

Targeting patients, caregivers, and medical practitioners reviewing records at a glance, the interface evokes calm confidence, precision, and trust. Visual clutter and anxiety-inducing patterns are systematically eliminated in favor of generous whitespace, luminous contrast, tactile squircle containers, and intuitive visual hierarchies.

The aesthetic fuses **Modern Contemporary** with subtle **Tactile & Glassmorphic** nuances:
- **Atmosphere:** Airy, clinical-grade slate and porcelain backgrounds punctuated by vibrant, saturated medical jewel tones.
- **Hierarchy:** Immediate legibility driven by crisp typography, clear categorization pills, and scannable visual anchors.
- **Tone:** Empathetic, orderly, and proactive—empowering users through clarity of critical physiological data.

## Colors

The palette is engineered specifically for high-stress health scenarios, ensuring instant differentiation between critical interventions, positive milestones, and analytical records.

### Core Roles
- **Primary (`#0284C7` / Deep Sky Blue):** Anchors primary calls-to-action, navigation accents, and essential chronological milestones. Tonal variations extend to `#0369A1` for active tap states and `#2563EB` for high-importance clinical interactions.
- **Secondary (`#0D9488` / Medical Teal):** Denotes stabilization, normal biometric readings, and preventive wellness logs. Supported by emerald `#10B981` for completed dosages and positive vitals.
- **Tertiary (`#6366F1` / Gentle Indigo):** Designates specialized diagnostic categories, lab results, and genomic or imaging records. Complemented by soft rose (`#F43F5E`) for critical allergy notices.
- **Neutral (`#64748B` / Slate):** Guides secondary structural text, unselected states, and subtle framing.

### Surface Architecture
- **Base Canvas (`#F8FAFC`):** Soft slate floor that reduces eye strain while maintaining clinical cleanliness.
- **Card Surface (`#FFFFFF`):** High-clarity elevated white plane reserved for interactive cards, reports, and bottom sheets.
- **Surface Variant (`#F1F5F9`):** Subdued fill for nested record rows, disabled buttons, and search troughs.
- **Text On Surface (`#0F172A`):** Deep obsidian slate providing WCAG AAA compliant readability.
- **Warning / Alert (`#F59E0B`):** Warm amber reserved for impending medication schedules, pending doctor reviews, and minor parameter anomalies.

## Typography

The typography pairing uses **Plus Jakarta Sans** for expressive, human-friendly titles and **Inter** for clinical data legibility.

- **Plus Jakarta Sans** introduces soft curves into headings, blunting clinical coldness and providing welcoming entry points into complex medical dashboards.
- **Inter** ensures medical values, dosages (e.g., `500 mg`, `120/80 mmHg`), and timestamps remain unmistakable under rapid scanning or accessibility zoom levels.
- Numerical readouts in vitals widgets should apply tabular figures (`fontFeatures: [FontFeature.tabularFigures()]` in Flutter) to ensure stable alignment during real-time telemetry updates.

## Layout & Spacing

A strictly paced 4px/8px modular base rhythm ensures predictability across responsive Flutter layouts:
- **Mobile Handset (< 600dp):** Fluid single-column stacking with a standard outer margin of `1.25rem` (20px) and element gaps of `0.75rem` (12px) to maximize horizontal real estate.
- **Tablet / Foldable (600dp - 1024dp):** Two-column split-screen layout with an outer margin of `1.5rem` (24px) and gutters of `1rem` (16px), separating medical category navigation on the left from detailed records on the right.
- **Large Tablet / Foldable Unfolded (> 1024dp):** Centered canvas pinned to a maximum width of `960dp` with comfortable `2rem` (32px) margins to preserve reading lines.

All interactive touch targets observe a minimum size of 48×48dp, with 56dp preferred for vital emergency inputs and medication confirmation buttons.

## Elevation & Depth

Visual hierarchy uses **Soft Clinical Ambient Shadows** paired with **Tonal Outlines** rather than dark directional drop shadows, keeping cards crisp and clean against the `#F8FAFC` canvas.

### Depth Hierarchy
- **Level 0 (Canvas):** Flat `#F8FAFC` background.
- **Level 1 (Cards, List Tiles, Summary Widgets):** Pure `#FFFFFF` surface accompanied by a dual-ring definition:
  - Ambient shadow: `0px 4px 20px -2px rgba(15, 23, 42, 0.04), 0px 2px 6px -1px rgba(15, 23, 42, 0.02)`
  - Crisp hairline border: `1px solid rgba(226, 232, 240, 0.8)`
- **Level 2 (Active Modals, Floating Prescriptions, Quick-Action FAB):**
  - Ambient shadow: `0px 12px 32px -4px rgba(2, 132, 199, 0.12), 0px 4px 12px -2px rgba(15, 23, 42, 0.04)`
- **Level 3 (Emergency Drawers & High-Priority Alerts):**
  - Ambient shadow: `0px 24px 48px -8px rgba(15, 23, 42, 0.16)`
- **Frosted App Bars & Navigation Dock:** Semi-transparent `#FFFFFF` (88% opacity) with a 20px background blur (`BackdropFilter`) and a bottom hairline divider of `rgba(226, 232, 240, 0.6)`.

## Shapes

The interface embraces organic squircle geometries to soften clinical data without feeling childlike. 

- **Level 2 Foundation:** Default elements use `0.5rem` (8px) radius.
- **Cards & Primary Modules (`rounded-2xl` / 16px):** Standard containers for medical records, appointment summaries, and lab panels.
- **Hero Diagnostic Cards (`rounded-3xl` / 24px):** Key vitals monitors and interactive timeline modules.
- **Full Pill (`RoundedRectangleBorder(borderRadius: BorderRadius.circular(9999))`):** Exclusively reserved for status chips, medical dosage badges, search inputs, and primary action buttons.

## Components

### Buttons
- **Primary Action:** Full-pill shape with `#0284C7` background, white `label-lg` text, 52dp height, and a soft matching blue ambient glow (`0px 8px 16px -4px rgba(2, 132, 199, 0.3)`).
- **Secondary Action:** Pill-shaped outline button with a 1.5px border of `#0284C7`, transparent background, and `#0284C7` text.
- **Tonal / Subtle Action:** Pill-shaped `#F0F9FF` background with `#0369A1` text for low-friction actions (e.g., "Add Notes", "Download PDF").

### Badges & Status Chips
- Pill-shaped (`height: 28dp`, horizontal padding `12dp`).
- Composed of 10% opacity tinted background with 100% saturated foreground text:
  - **Normal / Healthy:** Background `#ECFDF5`, text `#0D9488` (Teal) or `#059669` (Emerald).
  - **Attention / Due Soon:** Background `#FFFBEB`, text `#D97706` (Amber).
  - **Allergy / Critical:** Background `#FFF1F2`, text `#E11D48` (Rose).
  - **Diagnostic / In Progress:** Background `#EEF2FF`, text `#4F46E5` (Indigo).

### Medical Record Cards
- 16px to 24px squircle containers featuring pure white backgrounds with hairline `#E2E8F0` borders.
- Header row contains an icon wrapped in a 40dp rounded-xl pastel container matching the category, followed by `headline-sm` title and a right-aligned status pill badge.
- Internal metadata fields use a two-column grid with `label-sm` in `#64748B` stacked over `body-md` in `#0F172A`.

### Lists & Timeline Trackers
- Health chronology displays via connected vertical timeline tracks: a 2px `#E2E8F0` vertical stem anchored by 12dp circular nodes with pulsing halos for current date/time records.
- Records separate into soft rounded-xl white list tiles with `margin-bottom: 8px`.

### Checkboxes & Medication Radio Controls
- Radio controls and checklist selectors feature a 22dp diameter with a generous 48dp touch footprint.
- Selected state fills with `#0284C7` carrying a crisp white inner icon; unselected shows a 1.5px `#CBD5E1` border over `#FFFFFF`.

### Inputs & Search Bars
- Search bars use a 52dp pill container filled with `#F1F5F9`, an icon in `#64748B`, and placeholder text in `#94A3B8`.
- Clinical form fields use a 12px rounded-lg container with `#FFFFFF` fill, 1.5px `#E2E8F0` border (shifting to `#0284C7` on focus with a 3px outer glow ring of `rgba(2, 132, 199, 0.15)`), and persistent floating `label-md` headings.

### Specialized Health Components
- **Vitals Telemetry Tile:** A compact card showing an interactive mini-sparkline, large bold metric value (`display-lg`), and delta percentage pill badge (`+2.4% vs last week`).
- **Medication Quick-Log Pill:** An interactive 64dp card with pill icon, drug name, dosage, and a one-tap circular completion button that triggers haptic feedback.