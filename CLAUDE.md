# CLAUDE.md

The m13s.com landing page. Static files in `public/`, deployed by Cloudflare Workers Builds on every push to `main` (see README).

## When the owner asks to switch the theme

The owner names a theme by id (`observatory`, `stars`, `editorial`, `terminal`, `bento`, `swiss`, and the M13 variants `editorial+`, `terminal+`, `bento+`, `swiss+`; `scripts/switch-theme.sh` with no id lists them). A `+` id lives in the folder `public/themes/<name>-plus/`.

1. Run `scripts/switch-theme.sh <id>`. An unknown id prints the list: ask which one was meant.
2. Commit `public/index.html` and `public/theme.txt` with the message `Switch the home page to <id>` and push to `main`.
3. Report the switch and that m13s.com updates within a couple of minutes. Each theme's preview stays at `https://m13s.com/themes/<folder>/` (`bento-plus` for `bento+`).

## Rules

- Never edit `public/index.html` by hand: change the theme under `public/themes/<id>/`, then run the switch script again if that theme is live.
- Projects live only in `public/projects.js`; themes render whatever it holds. Put text from it on the page with `textContent`, never `innerHTML`.
- Each theme is one self-contained HTML file: no build step, no external fonts, scripts or CDNs.
- Check a changed theme at 1280 px and 390 px wide before pushing.
