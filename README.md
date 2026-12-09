# RenderPress OG Image Action

Generate a 1200x630 Open Graph image (or screenshot a public URL) during your build, with no headless browser to install on the runner. Uses the [RenderPress](https://renderpress.dev) API.

## Setup

1. Get a free API key (100 renders/month) at [renderpress.dev](https://renderpress.dev).
2. Add it to your repository secrets as `RENDERPRESS_API_KEY`.

## Usage

```yaml
- uses: renderpress/og-image-action@v1
  with:
    api-key: ${{ secrets.RENDERPRESS_API_KEY }}
    title: 'My release notes'
    subtitle: 'What changed this week'
    site: 'example.com'
    output: public/og.png
```

Screenshot a page instead:

```yaml
- uses: renderpress/og-image-action@v1
  with:
    api-key: ${{ secrets.RENDERPRESS_API_KEY }}
    url: https://example.com
    output: public/preview.png
```

Then reference it: `<meta property="og:image" content="https://example.com/og.png">`

## Inputs

| Input | Default | Notes |
|---|---|---|
| `api-key` | required | |
| `title`, `subtitle`, `site` | | Text for the title card |
| `bg`, `color` | `0f172a`, `ffffff` | Hex, without `#` |
| `url` | | Screenshot this URL (overrides `title`) |
| `output` | `og.png` | File to write |

Each run uses one render. Secrets are not available to workflows triggered by pull requests from forks.

MIT license.
