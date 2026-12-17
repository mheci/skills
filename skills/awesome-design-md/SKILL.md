---
name: awesome-design-md
description: Build UI that matches a specific brand or website design system. Use when the user asks for a page, app, or component styled like a known product (e.g. Stripe, Linear, Notion, Vercel, Apple, Spotify) or says "make it look like X". Reads the local awesome-design-md collection to copy a ready-made DESIGN.md into the project, then builds against it.
---

# awesome-design-md

The VoltAgent `awesome-design-md` collection lives locally at:

`~/.config/opencode/awesome-design-md` (or `$AWESOME_DESIGN_MD_DIR` if set).

Layout: `design-md/<site>/DESIGN.md` (84 sites) with `preview.html` next to some of them.

## When to use

- The user wants UI that looks like a known site or brand ("a dashboard like Vercel",
  "landing page in the style of Stripe", "make this feel like Linear").
- The user explicitly mentions DESIGN.md or a design system for a vibe.
- Before reinventing a design system token set for marketing pages.

## How to use

1. List the available sites in `<awesome-design-md>/design-md`
   (directory names double as the site key, e.g. `stripe`, `linear.app`, `notion`).
2. Read the chosen `design-md/<site>/DESIGN.md` (it defines theme, palette, typography,
   components, layout, depth, do's/don'ts, responsive behavior, and an agent prompt guide).
   If the user wants a less obvious match, check `README.md` for descriptions of each site.
3. Copy that DESIGN.md into the project root (or a path the project uses) as `DESIGN.md`.
   Tell the user which one you copied and where it lives.
4. Build the UI against it. The visual rules in DESIGN.md win over generic taste;
   project conventions win over DESIGN.md when they conflict.
5. Licensing: the files describe publicly visible CSS values of third-party brands; treat
   them as layout/style reference, never as permission to reuse brand logos or wordmarks.

## Not for

- Design system authoring from scratch across stacks/palettes/charts (use `ui-ux-pro-max`).
- Original bespoke visual direction and aesthetic craft without mimicking a specific brand (use `frontend-design`).
- Matching a private or unlisted internal product: the collection only has the listed public sites.
