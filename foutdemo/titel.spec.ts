import { test, expect } from '@playwright/test';

test('BEWUSTE FOUTDEMO — geen websitefout', async ({ page }) => {
  await page.goto('/');
  // Controleer eerst of de hoofdkop zichtbaar is. Zo herken je een probleem bij het laden.
  await expect(page.getByRole('heading', { level: 1 })).toBeVisible();

  // Bewust onmogelijk op deze homepage. Vergelijk Expected en Received.
  await expect(page).toHaveTitle('Welkom bij de speelgoedwinkel');
});
