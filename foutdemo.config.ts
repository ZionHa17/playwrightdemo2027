import { defineConfig, devices } from '@playwright/test';
import basis from './playwright.config.js';

// Optie 11 draait alleen de oefenfout. R voegt de drie routes uit de video toe.
const vergelijk = process.env.LANCYR_VERGELIJK === '1';
const route = { testDir: './tests', grep: /Ons verhaal vertelt wie Lancyr is$/ };

export default defineConfig({
  ...basis,
  testDir: './foutdemo',
  projects: [
    ...(vergelijk ? [
      { ...route, name: 'Chromium' },
      { ...route, name: 'Firefox', use: { browserName: 'firefox' as const } },
      { ...route, name: 'Mobiel', use: devices['Pixel 7'] },
    ] : []),
    { name: 'Oefenfout', use: { browserName: 'chromium' } },
  ],
});
