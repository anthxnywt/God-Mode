# GOD MODE Gumroad Launch

You are finishing and publishing a custom Gumroad landing page for product ID `ljasvf`.

## Objective
Validate the existing `landing.html`, fix any sanitizer or checkout issues, publish it to Gumroad, obtain the live URL, and verify the checkout opens correctly.

## Non-negotiable requirements
- Keep the page as one self-contained file: `landing.html`.
- Preserve at least one functional Gumroad buy element using `data-gumroad-action="buy"` or a valid `gumroad:checkout` postMessage.
- Preserve live Gumroad fields where appropriate:
  - `data-gumroad-field="name"`
  - `data-gumroad-field="price"`
  - `data-gumroad-field="description"`
- Do not publish until the server-side preview sanitizer report is clean enough that no required tag, script, input, data attribute, or buy mechanism was removed.
- Inspect both `.sanitization_report` and top-level `.warning` after preview and publish.
- Never run the clear command unless the user explicitly asks to restore the default page.

## Required workflow
1. Confirm the Gumroad CLI is available:
   ```bash
   gumroad --version
   ```
2. If unavailable, install it using one of Gumroad's supported methods, then authenticate:
   ```bash
   brew install antiwork/cli/gumroad
   # or
   curl -fsSL https://gumroad.com/install-cli.sh | bash
   gumroad auth login
   ```
3. Inspect the product and capture its actual current details and asset URLs:
   ```bash
   gumroad products view ljasvf --json --no-input --non-interactive
   ```
   Confirm that `landing.html` accurately represents the product. Only use product-owned assets, inline data URIs, or CSS.
4. Run a server-side preview without publishing:
   ```bash
   gumroad products page preview ljasvf ./landing.html --json --no-input --non-interactive > preview.json
   ```
5. Read all of `preview.json`, especially `.sanitization_report` and `.warning`.
6. If required elements were stripped or checkout is warned as missing, edit `landing.html` and repeat preview until clean.
7. Publish exactly once after the preview is acceptable:
   ```bash
   gumroad products page publish ljasvf ./landing.html --json --no-input --non-interactive > publish.json
   ```
8. Inspect `publish.json`, especially `.sanitization_report` and `.warning`.
9. Get the public URL:
   ```bash
   gumroad products page url ljasvf --json --jq '.product.landing_url' --no-input --non-interactive
   ```
10. Open the live URL in a browser and test at least one buy button through to the Gumroad checkout screen. Do not complete a purchase. Confirm the correct product and price are shown.
11. Report:
   - live URL
   - sanitizer status
   - checkout verification result
   - any edits made

## Design direction
The current visual direction is premium, cinematic, black/red, motivational, and faith-driven. The product is titled “GOD MODE,” subtitled “Becoming Your Highest Self,” with “The Ascension Protocol” and “Lone Wolf Protocol” branding. Maintain strong contrast, responsive behavior, accessible focus states, reduced-motion support, and light/dark mode.
