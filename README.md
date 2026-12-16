# m13s.com landing page

The temporary home page at **https://m13s.com**: a short intro and links to the projects published on the domain.

## Files

| Path | What |
|---|---|
| `public/index.html` | The whole page: markup, styles and script in one file, no build step |
| `public/_headers` | Security headers Cloudflare adds to every response |
| `wrangler.jsonc` | Tells Cloudflare to publish `public/` |

## Edit the project list

Open `public/index.html` and find `ON_DOMAIN` and `ELSEWHERE` near the top of the script. Each entry is one card:

```js
{ name: "Card title", url: "https://example.m13s.com", access: "public", blurb: "One line." }
```

`access` is `public` (shown as "live"), `private` (sign-in or access code) or `code` (source only).

## Deploy

This repo is connected to Cloudflare (Workers Builds). Every push to `main` runs `npx wrangler deploy`, which publishes the `public/` folder as set in `wrangler.jsonc`; the new version is live on m13s.com within a minute or two. Build logs and earlier versions are in the Cloudflare dashboard under Workers & Pages → m13-landing.

The `name` in `wrangler.jsonc` must match the Worker's name in the dashboard.
