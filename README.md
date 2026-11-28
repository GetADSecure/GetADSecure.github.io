# Get-ADSecure

Source for [getadsecure.com](https://getadsecure.com), a blog about Active
Directory security. Built with [Hugo](https://gohugo.io) and the
[PaperMod](https://github.com/adityatelange/hugo-PaperMod) theme, published by
GitHub Pages.

## First-time setup

1. `brew install git hugo`
2. Create a public repo named `GetADSecure.github.io` in the GetADSecure org (leave it empty: no README or .gitignore).
3. In that repo: Settings → Pages → Source → **GitHub Actions**.
4. From this folder: `./setup.sh`
5. Preview: `hugo server`, then open http://localhost:1313
6. Publish: `git push -u origin main`

## Writing a post

```bash
hugo new content posts/my-post-title.md
hugo server -D        # -D shows drafts
```

Set `draft: false` when it is ready, then commit and push. The site rebuilds
in a minute or two.

## Layout

| Path | What it is |
| --- | --- |
| `content/posts/` | Blog posts, one Markdown file each |
| `scripts/` | PowerShell scripts, browsed on GitHub and linked from posts |
| `hugo.toml` | Site settings and menu |
| `.github/workflows/hugo.yml` | Builds and publishes on every push to `main` |
| `themes/PaperMod/` | Theme, added by `setup.sh` as a git submodule |

## Custom domain

After the first successful deploy: Settings → Pages → Custom domain →
`getadsecure.com`, then add the DNS records GitHub lists at your registrar and
tick "Enforce HTTPS" once the certificate is issued.
