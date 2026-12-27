# timjen.com

The landing page at [timjen.com](https://timjen.com): a single page of links, written in plain HTML and CSS with no build step.

## Editing

Everything in `site/` is published as is. Nothing outside that folder is.

- `index.html`: the page and its links
- `style.css`: the page's layout and styles
- `theme.css`: colors, dark mode colors, and fonts, [shared with other sites](#shared-theme)
- `404.html`: the error page
- `favicon.svg`: the tab icon

To preview at <http://localhost:8000> (requires Docker):

```sh
bash scripts/serve.sh
```

Edits show up on refresh. To use another port, pass it as an argument: `bash scripts/serve.sh 3000`.

## Shared theme

The [wiki](https://github.com/timjen3/wiki-timjen-com) also loads `https://timjen.com/theme.css`, so deploying a change to it updates both sites. Browsers can take about 10 minutes to pick it up.

- Changing a value is safe. Check it on both sites, in light and dark mode.
- Before renaming or removing a variable, update every site that uses it.

To use the theme on another site, load it before that site's own styles, then use the variables:

```html
<link rel="stylesheet" href="https://timjen.com/theme.css">
```

## Deploying

Pushing to `main` does not deploy. To publish:

1. Push your changes to `main`.
2. Open [Deploy to GitHub Pages](https://github.com/timjen3/timjen-dotcom/actions/workflows/deploy.yml) in the Actions tab.
3. Click **Run workflow** and keep `main` selected.

Or use the GitHub CLI:

```sh
gh workflow run deploy.yml --ref main
```

To roll back, revert the commit on `main`, push, and run the workflow again.

## Hosting

The site is hosted on GitHub Pages, with **Source** set to **GitHub Actions**. The custom domain is set in the repo's Pages settings, so there is no `CNAME` file.

DNS is managed at Namecheap:

| Type | Host | Value |
|---|---|---|
| A | `@` | `185.199.108.153` |
| A | `@` | `185.199.109.153` |
| A | `@` | `185.199.110.153` |
| A | `@` | `185.199.111.153` |
| CNAME | `www` | `timjen3.github.io` |
