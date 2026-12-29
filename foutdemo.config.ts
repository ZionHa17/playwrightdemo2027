import { defineConfig } from '@playwright/test';
import basis from './playwright.config.js';

export default defineConfig({
  // Neem ook de rapportage, screenshots en traces uit de gewone configuratie over.
  ...basis,
  // Met bash demo.sh foutdemo draaien we alleen het opzettelijk verkeerde voorbeeld in Chromium.
  testDir: './foutdemo',
  projects: [{ name: 'foutdemo', use: { browserName: 'chromium' } }],
});
