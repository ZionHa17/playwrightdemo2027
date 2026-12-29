# Zelf oefenen op Lancyr

[Terug naar de start](README.md) · [Hulp bij fouten](PROBLEEMOPLOSSING.md)

**Verder met de laatste vraag uit de video?** [Ga direct naar 4. Vacatures](#4-vacatures). De eerste drie oefeningen zijn optioneel.

Open de projectmap in je editor en start `bash demo.sh` in een terminal. Kies bij een nieuwe installatie eerst **14**. Na **12** stop je de rapportserver met Ctrl+C in de terminal. Werk alleen met de openbare informatiepagina’s. Kies alleen noodzakelijke cookies en verstuur niets.

## 1. Volg een klik · 3 minuten

Deze eerste oefening gebruikt een korter voorbeeld dan *Ons verhaal*. Je opent alleen de cookie-instellingen.

1. Open [de basistest](tests/01-basis.spec.ts). Zoek de regel met `.click()`. Welke knop gaat de browser bedienen? Welke tekst verwacht je daarna?
2. Kies **9**. De Inspector opent. Klik op *Step over* om één opdracht tegelijk uit te voeren. Kijk na de klik naar het venster met cookie-instellingen.
3. Kies *Resume* om de test af te maken. Sluit zo nodig de Inspector.

**Controle** — de test opent de voorkeuren en controleert zowel de kop als de uitleg over noodzakelijke cookies. Je verwacht `1 passed`.

## 2. Vergelijk twee schermen · 3 minuten

1. Kies **S** en let op de link die de browser gebruikt. Bekijk desgewenst eerst met **12** de desktoptrace. Kies daarna **M** voor een nagebootste telefoon.
2. Zoek in [de navigatietest](tests/02-navigatie.spec.ts) naar `isMobile`. Welke twee namen staan daar? Welke controles blijven gelijk?
3. Kies **12** om de laatste uitvoering terug te kijken.

**Controle** — op de desktop gebruikt de test **Ons verhaal**, op het kleinere scherm **Over ons**. Beide routes eindigen op `/over-ons/` met de kop **Wij zijn Lancyr**. Chromium bootst hier een telefoonscherm en aanraakbediening na.

**Ook in Firefox proberen?** Sluit het menu met **0**. Installeer Firefox eenmalig met `bash demo.sh install firefox`. Voer alleen dit scenario uit met `bash demo.sh browser firefox --grep "Ons verhaal"`. Open daarna het menu weer met `bash demo.sh`.

## 3. Onderzoek en herstel een fout

1. Kies **11** en daarna **12**. Zoek *Expected* en *Received*. Bepaal welke van de twee titels bij Lancyr hoort. Bekijk de screenshot en de mislukte stap in de trace.
2. Open [de foutdemo](foutdemo/titel.spec.ts). Bewaar de regel met `toHaveTitle` zodat je hem kunt terugzetten. Vervang de hele laatste regel met `toHaveTitle` door de correctie hieronder en sla op. Laat de regel met de hoofdkop staan.
3. Kies opnieuw **11**. De testnaam blijft dezelfde, maar je verwacht nu `1 passed`. Zet daarna de originele regel terug en sla op.

<details>
<summary>Bekijk de correctie</summary>

```ts
await expect(page).toHaveTitle(/Lancyr Verzekeringen/);
```

De woorden mogen onderdeel zijn van een langere titel. Hier weten we dat de speelgoedwinkel expres verkeerd is. Controleer in je eigen project eerst de bedoelde uitkomst voordat je een verwachting aanpast.

</details>

## 4. Vacatures

**Schrijf je eerste test in vijf minuten.** Je kunt hier direct beginnen. Open `bash demo.sh` en kies bij een nieuwe installatie eerst **14**.

**Bedenk vóór je klikt** hoe je weet dat je op de vacaturepagina bent. Wat verwacht je in de adresbalk te zien? Welke kop zou je als bezoeker willen lezen?

### A. Zet je test klaar

Open [tests/02-navigatie.spec.ts](tests/02-navigatie.spec.ts) in je editor. Zoek `const bestemmingen`. Plak dit blok op de lege regel boven het commentaar bij die lijst, binnen `test.describe`. Laat de andere tests staan. De voorbereiding in `beforeEach` opent de homepage en regelt de cookies.

```ts
  test('Vacatures opent de vacaturepagina', async ({ page }) => {
    // Plak hier de klik uit Codegen.
    await expect(page).toHaveURL('/vacatures/');
    await expect(page.getByRole('heading', { name: 'Kom werken bij Lancyr' })).toBeVisible();
  });
```

### B. Neem één klik op

1. Kies **10** in het menu. Je krijgt een browser en een venster met gegenereerde code. Kies zo nodig alleen noodzakelijke cookies.
2. Scrol op de homepage naar de links onderaan. Klik op **Vacatures**. Blijf op de informatiepagina en open geen sollicitatieformulier.
3. Zoek in Codegen de opdracht met `Vacatures` die eindigt op `.click();`. Kopieer alleen die opdracht, zonder imports, navigatie of cookiehandelingen.
4. Vervang de commentaarregel in je editor door de klik. Sla het bestand op. Sluit de Codegen-vensters.

### C. Controleer het resultaat

Kies **3** en typ `Vacatures`. Open daarna **12**. Zoek de klik, de controle op het adres en de controle op de kop. Waarom zou alleen een succesvolle klik onvoldoende zijn?

**Controle** — bij deze selectie verwacht je één geslaagde test. Vanaf nu telt optie **2** zes tests zolang je toevoeging in het bestand staat.

<details>
<summary>Vergelijk je test met een mogelijke uitwerking</summary>

```ts
  test('Vacatures opent de vacaturepagina', async ({ page }) => {
    await page.getByRole('link', { name: 'Vacatures', exact: true }).click();
    await expect(page).toHaveURL('/vacatures/');
    await expect(page.getByRole('heading', { name: 'Kom werken bij Lancyr' })).toBeVisible();
  });
```

Codegen kan een iets andere locator voorstellen. Een klik kan ook slagen als de verkeerde pagina opent. Daarom voegen we zelf controles toe aan de opname.

</details>

Wil je de oorspronkelijke vijf tests terug? Verwijder dan alleen het blok dat je bij A hebt toegevoegd, van `test('Vacatures` tot en met de bijbehorende `});`, en sla op.

## Extra uitdaging

Kies **3** en typ `Privacy`. Zoek in de code naar `waitForEvent('popup')`. Waarom controleren we de URL op `tabblad` en niet op `page`? De oorspronkelijke homepage blijft open terwijl de nieuwe pagina in een ander tabblad verschijnt.
