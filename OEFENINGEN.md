# Zelf oefenen op Lancyr

[Terug naar de start](README.md) · [Hulp bij fouten](PROBLEEMOPLOSSING.md)

Open de projectmap in je editor en start `bash demo.sh` in een terminal. Kies bij een nieuwe installatie eerst **14**. Werk alleen met de openbare informatiepagina’s. Kies alleen noodzakelijke cookies en verstuur niets.

## 1. Volg een klik · 3 minuten

1. Open [de basistest](tests/01-basis.spec.ts). Zoek de regel met `.click()`. Welke knop gaat de browser bedienen? Welke tekst verwacht je daarna?
2. Kies **9**. De Inspector opent. Klik op *Step over* om één opdracht tegelijk uit te voeren. Kijk na de klik naar het venster met cookie-instellingen.
3. Kies *Resume* om de test af te maken. Sluit zo nodig de Inspector.

**Controle** — de test opent de voorkeuren en controleert zowel de kop als de uitleg over noodzakelijke cookies. Je verwacht `1 passed`.

## 2. Vergelijk twee schermen · 3 minuten

1. Kies **S** en let op de link die de browser gebruikt. Kies daarna **M** voor een nagebootste telefoon.
2. Zoek in [de navigatietest](tests/02-navigatie.spec.ts) naar `isMobile`. Welke twee namen staan daar? Welke controles blijven gelijk?
3. Kies **12** om de laatste uitvoering terug te kijken.

**Controle** — op de desktop gebruikt de test **Ons verhaal**, op het kleinere scherm **Over ons**. Beide routes eindigen op `/over-ons/` met de kop **Wij zijn Lancyr**. Chromium bootst hier een telefoonscherm en aanraakbediening na.

## 3. Onderzoek en herstel een fout

1. Kies **11** en daarna **12**. Zoek *Expected* en *Received*. Bepaal welke van de twee titels bij Lancyr hoort. Bekijk de screenshot en de mislukte stap in de trace.
2. Open [de foutdemo](foutdemo/titel.spec.ts). Bewaar de regel met `toHaveTitle` zodat je hem kunt terugzetten. Wijzig alleen de verwachte titel en sla op.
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

1. Kies **10**. Codegen opent de homepage van Lancyr en toont code terwijl je klikt. Kies zo nodig alleen noodzakelijke cookies. Scrol helemaal naar beneden en klik op de link **Vacatures**. Stop op de informatiepagina. Open geen sollicitatieformulier.
2. Kopieer de regel die op **Vacatures** klikt. Sluit de Codegen-vensters.
3. Open [tests/02-navigatie.spec.ts](tests/02-navigatie.spec.ts) in je editor. Zoek `const bestemmingen`. Plak het volgende blok direct **boven** die regel, binnen `describe`. De voorbereiding opent de homepage en regelt de cookies al.

```ts
  test('Vacatures opent de vacaturepagina', async ({ page }) => {
    // Plak hier de klik uit Codegen.
    await expect(page).toHaveURL('/vacatures/');
    await expect(page.getByRole('heading', { name: 'Kom werken bij Lancyr' })).toBeVisible();
  });
```

4. Vervang de commentaarregel door de klik uit Codegen en sla het bestand op. Vergelijk de twee controles met je eigen voorspelling.
5. Kies **3** en typ `Vacatures`. Pas na het toevoegen en opslaan bestaat die test. Kies daarna **12** en zoek de klik en de twee controles in het rapport.

**Controle** — bij deze selectie verwacht je één geslaagde test. Vanaf nu telt optie **2** zes tests zolang je toevoeging in het bestand staat.

<details>
<summary>Vergelijk je test met een mogelijke uitwerking</summary>

```ts
  test('Vacatures toont hoe je bij Lancyr komt werken', async ({ page }) => {
    await page.getByRole('link', { name: 'Vacatures', exact: true }).click();
    await expect(page).toHaveURL('/vacatures/');
    await expect(page.getByRole('heading', { name: 'Kom werken bij Lancyr' })).toBeVisible();
  });
```

Dezelfde klik kan slagen als de verkeerde pagina opent. Daarom voegen we zelf controles toe aan de opname.

</details>

## Extra uitdaging

Kies **3** en typ `Privacy`. Zoek in de code naar `waitForEvent('popup')`. Waarom controleren we de URL op `tabblad` en niet op `page`? De oorspronkelijke homepage blijft open terwijl de nieuwe pagina in een ander tabblad verschijnt.
