# m13s.com landing page

The temporary home page at **https://m13s.com**: a short intro and links to the projects published on the domain. It comes in five themes; one of them is live at a time.

## Themes

| Id | Look | Preview |
|---|---|---|
| `stars` | Dark page with a slowly turning star cluster (M13) and project cards | https://m13s.com/themes/stars/ |
| `editorial` | Warm paper, serif type, a numbered project index | https://m13s.com/themes/editorial/ |
| `terminal` | A terminal window listing the projects as a directory | https://m13s.com/themes/terminal/ |
| `bento` | Light page with a grid of coloured tiles | https://m13s.com/themes/bento/ |
| `swiss` | White, oversized black type, a red accent, ruled rows | https://m13s.com/themes/swiss/ |

Every theme is always published at its preview address; `public/theme.txt` names the one at https://m13s.com.

## Switch the live theme

```bash
scripts/switch-theme.sh            # list the themes and show the live one
scripts/switch-theme.sh bento      # make bento the home page
git commit -am "Switch the home page to bento" && git push
```

The script copies `public/themes/<id>/index.html` to `public/index.html` and writes the id to `public/theme.txt`. The push deploys it.

## Edit the project list

All themes read one list: `public/projects.js`. Each entry is one project:

```js
{ name: "Full name", short: "Short name", slug: "subdomain", url: "https://…", access: "public", blurb: "One line." }
```

`access` is `public` (open), `private` (sign-in or access code) or `code` (source only). `onDomain` holds the projects on m13s.com, `elsewhere` the rest. No theme needs changing when the list changes.

## Files

| Path | What |
|---|---|
| `public/index.html` | The live home page: a copy of the active theme (made by the switch script; don't edit it by hand) |
| `public/theme.txt` | The id of the live theme |
| `public/themes/<id>/index.html` | Each theme: markup, styles and script in one file, no build step |
| `public/projects.js` | The project list all themes read |
| `public/_headers` | Security headers Cloudflare adds to every response |
| `scripts/switch-theme.sh` | Makes a theme live |
| `wrangler.jsonc` | Tells Cloudflare to publish `public/` |

## Deploy

This repo is connected to Cloudflare (Workers Builds). Every push to `main` runs `npx wrangler deploy`, which publishes the `public/` folder as set in `wrangler.jsonc`; the new version is live on m13s.com within a minute or two. Build logs and earlier versions are in the Cloudflare dashboard under Workers & Pages → m13-landing.

The `name` in `wrangler.jsonc` must match the Worker's name in the dashboard.
