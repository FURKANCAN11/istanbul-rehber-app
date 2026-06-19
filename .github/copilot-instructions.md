<!-- Copilot / AI agent instructions tailored to this repo -->

# Copilot Instructions — Flux Horizon (mini landing site)

Purpose: quickly orient code-writing AI agents to the structure, conventions, and common edits for this small static site so changes are fast, minimal, and predictable.

- Big picture: This is a static landing page (no build tool). Core files:
  - `index.html` — top-level markup, hero slider, feature grid, and the new `flour-gallery` section.
  - `styles.css` — single stylesheet using CSS variables for the theme and responsive breakpoints (900px, 640px).
  - `script.js` — small vanilla JS controlling the hero slider (selects `.slide` elements, renders `.dot` buttons into `#dots`, and uses `#prevSlide` / `#nextSlide`).
  - `images/` — contains SVG icons (wheat, rice, corn, almond).

- Why things are structured this way:
  - No build step keeps edits simple — edit files directly and serve static files.
  - Visual theme is driven by CSS variables at the top of `styles.css`; changing colors should use those variables instead of hard-coding values.
  - Slider behavior is intentionally small and self-contained in `script.js`; avoid large refactors unless adding new functionality.

- Typical developer workflows (how to run & verify locally):
  - Serve files with a static server; quick options:
    - `python3 -m http.server 8000` then open `http://localhost:8000`
    - or install `http-server` via npm and run `npx http-server -c-1`.
  - Inspect DOM and classes in DevTools to debug slider states (`.slide.active`, `.dot.active`).

- Project-specific patterns to follow when editing:
  - Slider panels are `article.slide` inside `.slides`. To add/update a panel, keep markup structure and update `script.js` only if you need new slide counts or behavior.
  - Use CSS variables (`:root { --blue: ... }`) for palette changes; prefer adding small classes over large selector rewrites.
  - New visual items (icons/photos): add files under `images/` and reference them with relative paths like `./images/name.svg`.
  - For small UI components (e.g., the flour cards) follow the existing pattern: semantic markup (`figure`/`figcaption`), local `flour-card` class, and add styles to `styles.css` near the other section styles.

- Examples (copy/paste safe snippets):
  - Add a flour card in `index.html` gallery:

```html
<figure class="flour-card">
  <img src="./images/wheat.svg" alt="Wheat flour" />
  <figcaption>Wheat Flour</figcaption>
</figure>
```

  - Query slider state in `script.js` when debugging:

```js
document.querySelectorAll('.slide')
document.getElementById('dots')
```

- Integration and boundaries:
  - There are no server APIs or backend integrations in this repo — changes are purely frontend/static.
  - Keep third-party loads minimal: fonts are loaded from Google Fonts in the head; avoid adding heavy runtime libraries.

- Commit & PR guidance for AI agents:
  - Keep commits small and focused: one UI/behavior change per commit with clear message (e.g., "Add almond flour card and styles").
  - When changing CSS variables or major visual tokens, include a screenshot in the PR description.

- When not to change things:
  - Don't remove or replace the core slider without a clear reason; it's small and central to the hero.
  - Don't introduce a build tool or bundler in a patch — this repo is intentionally simple.

If anything in this file is unclear or you want more examples (tests, linting, or a simple dev script), tell me which area to expand. 
