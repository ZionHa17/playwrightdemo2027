import { defineConfig, devices } from '@playwright/test';

// Alleen tijdens het meekijken vertragen we de bediening van de browser.
const demo = process.env.LANCYR_DEMO;

export default defineConfig({
  // We bezoeken de publieke site met één test tegelijk en herhalen mislukte tests niet.
  workers: 1,
  retries: 0,
  // Toon de uitslag in de terminal. Open het HTML-rapport zelf met bash demo.sh rapport.
  reporter: [['list'], ['html', { open: 'never' }]],
  use: {
    launchOptions: { slowMo: demo ? 1200 : 0 },
    ...(demo === 'mobiel' ? devices['Pixel 7'] : {}),
    baseURL: 'https://www.lancyr.nl',
    // Bij een fout bewaren we het scherm én een trace om de stappen terug te kijken.
    screenshot: 'only-on-failure',
    trace: 'retain-on-failure',
  },
  // De foutdemo staat buiten deze map en draait dus niet mee met de gewone tests.
  testDir: './tests',
  // Elk project draait dezelfde tests in een andere browser. bash demo.sh test kiest Chromium.
  projects: [
    { name: 'chromium', use: { browserName: 'chromium' } },
    { name: 'firefox', use: { browserName: 'firefox' } },
    { name: 'webkit', use: { browserName: 'webkit' } },
  ],
});
