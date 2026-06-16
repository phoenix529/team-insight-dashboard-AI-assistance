/// <reference types="vitest" />
import { defineConfig } from 'vitest/config'

export default defineConfig({
  // Use the automatic JSX runtime so test files don't need React in scope.
  esbuild: { jsx: 'automatic', jsxImportSource: 'react' },
  test: {
    environment: 'jsdom',
    globals: true,
    setupFiles: ['./src/test/setup.ts'],
    css: true,
    include: ['src/**/*.test.{ts,tsx}'],
  },
})
