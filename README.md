# io32.dev

Source for [io32.dev](https://io32.dev), a blog of DIY hardware projects. It is built with Jekyll 4 and the minima theme, and GitHub Actions deploys it to GitHub Pages on every push to `master`.

## Writing a post

```sh
scripts/new-post.sh "FMCW radar: IF amplifier" fmcw-radar          # -> _posts/2026-12-23-fmcw-radar-if-amplifier.md
scripts/new-post.sh "Beamformer: first light" audio-beamformer --draft  # -> _drafts/beamformer-first-light.md
```

The project argument is optional. It must be the file name of a page in `_projects/`.
The script also creates `assets/img/<slug>/` for the post's images.

Front matter:

```yaml
---
title: "FMCW radar: IF amplifier"
description: "Short summary shown in post lists and link previews"
project: fmcw-radar        # optional: lists the post on /projects/fmcw-radar/ with prev/next links
tags: [radar, analog]      # listed on /tags/
---
```

[`_drafts/example-post.md`](_drafts/example-post.md) is a syntax reference that shows math, diagrams, code, images with captions and tables.

| Feature | Syntax |
|---|---|
| Inline math | `$$f_b = 2RS/c$$` inside a sentence |
| Display math | `$$ ... $$` as its own paragraph, with blank lines around it |
| Diagram | a fenced code block with the language `mermaid` |
| Image | `![alt]({{ "/assets/img/<slug>/photo.jpg" \| relative_url }})` |
| Caption | an `*italic line*` directly under the image |

Math uses `$$` for both inline and display because kramdown only recognises double dollars, so a single `$` stays a dollar sign.
Keep images small: resize photos to about 1600 px wide and use JPEG or WebP.

## Drafts → published

Drafts in `_drafts/` appear only in local preview. To publish one, move it to `_posts/` and add the date to the file name:
`_drafts/foo.md` → `_posts/2026-12-23-foo.md`.

## Projects

Each project has a page in `_projects/<name>.md` with fields `title`, `summary`, `status`, `order` and, optionally, `repo`.
Its page shows your description, then every post with `project: <name>`, oldest first.

## Local preview

You only need Docker:

```sh
docker compose up          # http://localhost:4000, includes drafts, live reload
```

Gems are installed into `vendor/bundle/` (git-ignored) the first time it runs. To build once without serving:
`docker compose run --rm jekyll bundle exec jekyll build`.

## Publishing

```sh
git add -A && git commit -m "Post: FMCW IF amplifier" && git push
```

[`.github/workflows/pages.yml`](.github/workflows/pages.yml) builds the site and deploys it. Progress shows in the repo's **Actions** tab.

One-time setup: in the repo go to **Settings → Pages → Build and deployment → Source** and choose **GitHub Actions**. Custom domain: `io32.dev`.

## Layout

```
_posts/        published posts (YYYY-MM-DD-slug.md)
_drafts/       unpublished drafts
_projects/     one page per project
assets/img/    post images, one folder per post
assets/main.scss  style tweaks + dark mode (on top of minima)
_includes/     head (MathJax/Mermaid loaders), tag & post lists
_layouts/      post (tags, project nav), project
```
