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

1. Kies **11** en daarna **12**. Heb je het rapport van **R** al open? Klik dan meteen op de rode test. Zoek *Expected* en *Received*. Bepaal welke van de twee titels bij Lancyr hoort. Bekijk de screenshot en de mislukte stap in de trace.
2. Open [de foutdemo](foutdemo/titel.spec.ts). Bewaar de regel met `toHaveTitle` zodat je hem kunt terugzetten. Vervang alleen de regel met `toHaveTitle` door de correctie hieronder en sla op. Laat de regel met de hoofdkop staan.
3. Kies opnieuw **11**. De testnaam blijft dezelfde, maar je verwacht nu `1 passed`. Zet daarna de originele regel terug en sla op.

<details>
<summary>Bekijk de correctie</summary>

```ts
await expect(page).toHaveTitle(/Lancyr Verzekeringen/);
```

De woorden mogen onderdeel zijn van een langere titel. Hier weten we dat de speelgoedwinkel expres verkeerd is. Controleer in je eigen project eerst de bedoelde uitkomst voordat je een verwachting aanpast.

</details>

## 4. Vacatures

**Wat moet een bezoeker zien na een klik op Vacatures?** Bedenk eerst welk adres en welke kop je verwacht. Je gaat de klik opnemen en twee controles uitvoeren.

1. Start `bash demo.sh` als het menu nog niet open is. Installeer eenmalig met **14**. Kies **10**. Codegen opent een browser en een venster met code.
2. Kies zo nodig alleen noodzakelijke cookies. Scrol naar de links onderaan de homepage en klik op **Vacatures**. Stop op de informatiepagina.
3. Zoek in Codegen de opdracht die begint met `await page`, de link **Vacatures** selecteert en eindigt op `.click();`. Kopieer alleen die opdracht. De test opent de homepage en regelt de cookies al in `beforeEach`.
4. Open [tests/02-navigatie.spec.ts](tests/02-navigatie.spec.ts). Zoek `KLIK` en vervang alleen dat woord door de gekopieerde opdracht. Sluit Codegen.
5. Activeer de vijf regels van `test('Vacatures` tot en met `});` door de `//` aan het begin van elke regel te verwijderen. Laat de uitleg erboven in commentaar. Sla op.
6. Kies **3**, typ `Vacatures` en druk op Enter. Verwacht `1 passed`. Kies **12**. Kun je de klik en beide controles terugvinden?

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

Wil je de oorspronkelijke vijf tests terug? Zet de vijf regels weer in commentaar met `//` en sla op.

## Extra uitdaging

Kies **3** en typ `Privacy`. Zoek in de code naar `waitForEvent('popup')`. Waarom controleren we de URL op `tabblad` en niet op `page`? De oorspronkelijke homepage blijft open terwijl de nieuwe pagina in een ander tabblad verschijnt.
