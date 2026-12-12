// @ts-check
import { defineConfig } from 'astro/config';

// Served by GitHub Pages at https://martinfr-dev.github.io/engineering-portfolio/
export default defineConfig({
  site: 'https://martinfr-dev.github.io',
  base: '/engineering-portfolio',
  markdown: {
    shikiConfig: { themes: { light: 'github-light', dark: 'github-dark' } },
  },
});
