import { test, expect } from '@playwright/test';

// Deze tests horen bij elkaar. De voorbereiding binnen deze groep geldt voor elke test apart.
test.describe('Vanaf de homepage', () => {
  test.beforeEach(async ({ page }) => {
    // De slash verwijst naar de homepage via baseURL in playwright.config.ts.
    await page.goto('/');
    const opslaan = page.getByRole('button', { name: 'Keuze opslaan' });
    // isVisible kijkt alleen op dit moment. Zonder melding kunnen we meteen verder.
    if (await opslaan.isVisible()) {
      // Via de tekst naast het keuzerondje kiezen we alleen noodzakelijke cookies.
      await page.getByLabel('Alleen noodzakelijke cookies').check();
      await opslaan.click();
    }
  });

  test('Ons verhaal vertelt wie Lancyr is', async ({ page, isMobile }) => {
    // Op de telefoon staat de link naar dezelfde pagina onderaan als ‘Over ons’.
    const linknaam = isMobile ? 'Over ons' : 'Ons verhaal';
    // De stapnamen zie je terug in het rapport. Zo kun je zien waar het misging.
    await test.step(`Open ${linknaam}`, async () => {
      // Met exact moet de hele linknaam overeenkomen.
      await page.getByRole('link', { name: linknaam, exact: true }).click();
    });

    await test.step('Controleer de bestemming en de inhoud', async () => {
      // Controleer ook de kop. Het juiste adres alleen zegt nog weinig over de inhoud.
      await expect(page).toHaveURL('/over-ons/');
      await expect(page.getByRole('heading', { name: 'Wij zijn Lancyr' })).toBeVisible();
    });
  });

  // Oefening 4. Plak de klik uit Codegen hieronder en verwijder de vijf commentaartekens (//).
  // test('Vacatures opent de vacaturepagina', async ({ page }) => {
  //   KLIK
  //   await expect(page).toHaveURL('/vacatures/');
  //   await expect(page.getByRole('heading', { name: 'Kom werken bij Lancyr' })).toBeVisible();
  // });

  // Per link leggen we vast waar de bezoeker na eventuele doorverwijzingen uitkomt.
  const bestemmingen = [
    { link: 'Privacy', pad: '/juridisch/privacy/', kop: 'Privacy Statement' },
    { link: 'Disclaimer', pad: '/juridisch/disclaimer/', kop: 'Inhoud van de website' },
    { link: 'Dienstverlening', pad: '/over-ons/dienstverlening/', kop: 'Deskundig en ervaren' },
  ];

  // Elke rij krijgt een eigen testnaam en resultaat. Zo kun je met --grep één link kiezen.
  for (const { link, pad, kop } of bestemmingen) {
    test(`De link ${link} opent de juiste informatie`, async ({ page }) => {
      // Luister al vóór de klik, want de link opent een nieuw tabblad.
      const nieuwTabblad = page.waitForEvent('popup');
      await page.getByRole('link', { name: link, exact: true }).click();
      // Nu pas wachten we op het nieuwe tabblad. De oorspronkelijke page blijft op de homepage.
      const tabblad = await nieuwTabblad;
      await expect(tabblad).toHaveURL(pad);
      await expect(tabblad.getByRole('heading', { name: kop, exact: true })).toBeVisible();
    });
  }
});
