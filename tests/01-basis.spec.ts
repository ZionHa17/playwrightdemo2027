// Met test beschrijf je een scenario. Met expect controleer je de uitkomst.
import { test, expect } from '@playwright/test';

// Playwright geeft elke test een eigen tabblad (page) in een schone browsercontext.
test('Cookievoorkeuren tonen uitleg over noodzakelijke cookies', async ({ page }) => {
  // Met await wachten we tot de navigatie klaar is voordat we de titel controleren.
  await page.goto('https://www.lancyr.nl/');
  // De tekst tussen de schuine strepen mag ook een deel van de titel zijn.
  await expect(page).toHaveTitle(/Lancyr Verzekeringen/);

  // Zoek de knop zoals een bezoeker hem herkent. De klik wacht tot de knop bedienbaar is.
  await page.getByRole('button', { name: 'Voorkeuren aanpassen' }).click();

  // Het venster kan even nodig hebben om te openen. Playwright controleert de
  // zichtbaarheid opnieuw tot de tekst verschijnt of de tijd om is.
  await expect(page.getByRole('heading', { name: 'Cookie Instellingen' })).toBeVisible();
  // De kop vertelt waar we zijn. De uitleg eronder is wat de bezoeker wil lezen.
  await expect(page.getByText('Deze cookies zijn noodzakelijk voor het functioneren van de website.')).toBeVisible();
});
