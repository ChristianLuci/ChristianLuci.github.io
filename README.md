# christianluci.github.io

Security writeups blog built with [Hugo](https://gohugo.io) and the [Stack](https://github.com/CaiJimmy/hugo-theme-stack) theme, deployed to GitHub Pages by `.github/workflows/deploy.yml`.

## New post

Each post is a folder with an `index.md` and its images:

```
content/post/thm-mitre/index.md
content/post/thm-mitre/screenshot.png
```

Start from `archetypes/post.md` (or `hugo new post/thm-mitre/index.md`). Posts are created with `draft: true`; set it to `false` to publish.

## Local preview with Docker

The `Dockerfile` uses the same Hugo, Dart Sass and Go versions as the deploy workflow.

```powershell
docker build -t stack-blog .
docker run --rm --name stack-blog -v "${PWD}:/src" -p 1313:1313 stack-blog
```

Open http://localhost:1313. Drafts are shown too. Stop it with `docker stop stack-blog`.
