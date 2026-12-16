# m13s.com landing page

The temporary home page at **https://m13s.com**: a short intro and links to the projects published on the domain.

## Files

| Path | What |
|---|---|
| `public/index.html` | The whole page: markup, styles and script in one file, no build step |
| `public/_headers` | Security headers Cloudflare Pages adds to every response |

## Edit the project list

Open `public/index.html` and find `ON_DOMAIN` and `ELSEWHERE` near the top of the script. Each entry is one card:

```js
{ name: "Card title", url: "https://example.m13s.com", access: "public", blurb: "One line." }
```

`access` is `public` (shown as "live"), `private` (sign-in or access code) or `code` (source only).

## Deploy

Cloudflare Pages is connected to this repo. Every push to `main` publishes the `public/` folder to m13s.com within a minute or two. Pushes to other branches get their own preview address.

Cloudflare Pages settings: framework preset **None**, build command **empty**, build output directory **`public`**.
