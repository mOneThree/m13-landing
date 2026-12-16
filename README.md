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

Every push to `main` runs `.github/workflows/deploy.yml`, which uploads the `public/` folder to the existing Cloudflare Pages project (a Direct Upload project) with Wrangler. The new version is live on m13s.com about a minute later. You can also run it by hand from the Actions tab (Deploy to Cloudflare Pages → Run workflow).

It needs these in **Settings → Secrets and variables → Actions**:

| Kind | Name | Value |
|---|---|---|
| Secret | `CLOUDFLARE_API_TOKEN` | A Cloudflare API token with **Account → Cloudflare Pages → Edit** |
| Secret | `CLOUDFLARE_ACCOUNT_ID` | Your Cloudflare account ID |
| Variable | `CF_PAGES_PROJECT` | The Pages project's name |

Until all three are set, the workflow skips the deploy and says so.
