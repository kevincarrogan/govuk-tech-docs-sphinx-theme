import { defineConfig } from 'vite'

const theme = 'src/govuk_tech_docs_sphinx_theme'

export default defineConfig({
  // Relative links, as the documentation can be served from any folder
  base: './',
  // GOV.UK's fonts, images and manifest are copied as they are
  publicDir: 'node_modules/govuk-frontend/dist/govuk/assets',
  css: {
    // Skip a rule for Internet Explorer in GOV.UK Frontend that isn't valid CSS
    lightningcss: { errorRecovery: true }
  },
  build: {
    outDir: `${theme}/theme/govuk_tech_docs_sphinx_theme/static`,
    emptyOutDir: true,
    cssCodeSplit: false,
    rollupOptions: {
      input: `${theme}/assets/scripts/index.js`,
      output: {
        // A plain script, as browsers block modules on pages opened from disk
        format: 'iife',
        // Sphinx Theme Builder expects these names
        entryFileNames: 'scripts/govuk-tech-docs-sphinx-theme.js',
        assetFileNames: 'styles/govuk-tech-docs-sphinx-theme[extname]'
      }
    }
  }
})
