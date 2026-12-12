# website

My personal site and blog, built with [Astro](https://astro.build) and deployed
to GitHub Pages: https://martinfr-dev.github.io/engineering-portfolio/

## Writing a post

Add a Markdown file to `src/content/blog/`:

```md
---
title: My post
description: One or two sentences, at most 160 characters.
date: 2026-12-12
tags: [formal-verification]   # formal-verification | post-quantum | blockchain | software-engineering
draft: true                   # optional; drafts are never published
---
```

The front matter is checked against the schema in `src/content.config.ts`.
A missing field, a bad date or an unknown tag fails the build.

## Commands

Requires Node 24 (`nvm use` reads `.nvmrc`).

```sh
npm install
npm run dev       # local server at http://localhost:4321/engineering-portfolio/
npm run check     # type and schema checks
npm run build     # static site in dist/
```

## Deployment

`.github/workflows/website.yml` runs the checks and the build on every change
to `website/`, and deploys to GitHub Pages from `main` only if they pass.
