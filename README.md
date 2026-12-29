# Playwright op Lancyr

Playwright bedient een browser en controleert wat er na een handeling gebeurt. Hier klik je op **Ons verhaal** en controleer je het adres en de kop van de pagina. Daarna kun je zelf [de link Vacatures testen](OEFENINGEN.md#4-vacatures).

## Starten

Je hebt Bash, Node.js 24 met Corepack en internet nodig. Voor opties zoals **S** en Codegen heb je een grafische omgeving nodig. Gebruik op Windows bijvoorbeeld Git Bash. Pak de ZIP uit en open de map met `demo.sh` in je editor. Open daar een terminal.

<details>
<summary>Project ophalen met Git in plaats van de ZIP</summary>

```bash
git clone https://github.com/ZionHa17/playwrightdemo2027.git
cd playwrightdemo2027
```

</details>

```bash
bash demo.sh
```

Kies telkens één optie en druk op Enter.

1. **14** installeert de pakketten en Chromium. Dit hoeft maar één keer.
2. **S** opent [Lancyr](https://www.lancyr.nl/) en klikt op **Ons verhaal**. Kijk mee zonder zelf te klikken. De browser sluit vanzelf. Verwacht `1 passed`.
3. **12** opent het rapport. Klik op de testnaam en klap *Test Steps* uit. Open bij *Traces* de voorvertoning en vergelijk *Before* en *After* bij de klik. Druk in de terminal op Ctrl+C om terug te keren.

Geen grafische omgeving? Kies **1** voor een eerste test zonder browservenster.

Zie je `1 failed`? Bekijk het rapport vóór je een nieuwe test start. [Hulp bij fouten](PROBLEEMOPLOSSING.md).

## Zelf proberen

| Ik wil… | Kies in het menu |
|---|---|
| De opdracht aan het einde van de video doen | **10** en volg [Vacatures](OEFENINGEN.md#4-vacatures) |
| De code stap voor stap volgen | **9** voor [de cookievoorkeuren](OEFENINGEN.md) |
| De mobiele pagina vergelijken | **M** en daarna **12** |
| Een fout onderzoeken | **11** en daarna **12** |
| Alle gewone tests draaien | **2** voor vijf tests, zes als je Vacatures hebt toegevoegd |
| Afsluiten | **0** |

## Het rapport uit de video

**12** toont alleen de laatste testuitvoering. Na **S** zie je één test. Wil je de vier resultaten uit de video naast elkaar zien?

1. Installeer ook Firefox. Kies **15** voor alle browsers of sluit het menu met **0**, voer `bash demo.sh install firefox` uit en start `bash demo.sh` opnieuw.
2. Kies **R**. Playwright voert **Ons verhaal** uit in Chromium, Firefox en mobiele emulatie. Daarna volgt de bewuste fout. Verwacht `3 passed` en `1 failed`.
3. Kies **12**. Open eerst het groene Chromium-resultaat en bekijk de stappen. Open daarna de rode titelcontrole. Welke titel verwachtte de test en wat stond er werkelijk? [Onderzoek en herstel de fout](OEFENINGEN.md#3-onderzoek-en-herstel-een-fout).

Heb je de titel al gecorrigeerd? Dan kunnen alle vier de tests slagen. Optie **2** voert de gewone tests uit zonder de oefenfout. Codegen (**10**) registreert handelingen en maakt zelf geen rapport.

## Wat heb je zojuist getest?

Hier zie je de desktopversie van de drie belangrijkste regels uit [de navigatietest](tests/02-navigatie.spec.ts). In het volledige bestand opent `beforeEach` de homepage en handelt de cookiemelding af. De variabele `linknaam` kiest tussen **Ons verhaal** en **Over ons**.

```ts
await page.getByRole('link', { name: 'Ons verhaal', exact: true }).click();
await expect(page).toHaveURL('/over-ons/');
await expect(page.getByRole('heading', { name: 'Wij zijn Lancyr' })).toBeVisible();
```

1. Zoek de link met de naam **Ons verhaal** en klik zodra dat kan.
2. Controleer of het adres klopt. Het begin van het adres staat als `baseURL` in de configuratie.
3. Controleer of de bezoeker de kop **Wij zijn Lancyr** kan zien.

Als de pagina na de klik leeg blijft op het juiste adres, slaagt stap 2 en faalt stap 3. Groen zegt alleen iets over de uitgevoerde controles.

## Bestanden

Begin met de eerste twee bestanden. Je hoeft voor de oefeningen niets aan de installatie of configuratie te veranderen.

| Bestand | Waar kijk je naar? |
|---|---|
| [tests/01-basis.spec.ts](tests/01-basis.spec.ts) | Eén zelfstandige test met een knop, een klik en zichtbare tekst. Een bestand met `.spec.ts` bevat tests in TypeScript. |
| [tests/02-navigatie.spec.ts](tests/02-navigatie.spec.ts) | De route **Ons verhaal** en drie links die een nieuw tabblad openen. Elke rij in `bestemmingen` levert één test op. Samen met de basistest zijn dat vijf tests. |
| [demo.sh](demo.sh) | Het enige Bash-script. Het menu toont het commando dat bij je keuze hoort. |
| [playwright.config.ts](playwright.config.ts) | Startadres, browsers en rapportage. Eén worker voert de tests na elkaar uit. Er zijn geen automatische herkansingen. |
| [foutdemo/titel.spec.ts](foutdemo/titel.spec.ts) en [foutdemo.config.ts](foutdemo.config.ts) | De expres verkeerde titel staat in een aparte testmap. Optie **11** draait de foutdemo los. **R** combineert die met de drie uitvoeringen uit de video. |
| `package.json`, `pnpm-lock.yaml` en `tsconfig.json` | De benodigde pakketten, hun precieze versies en de instellingen voor TypeScript. |

Na installatie bevat `node_modules/` de lokale programma’s. Na een test vind je het rapport in `playwright-report/` en bijvoorbeeld een screenshot bij fouten in `test-results/`. Deze mappen worden automatisch aangemaakt.

## Begrippen

| Term | Betekenis in deze tests |
|---|---|
| `test` en `expect` | De eerste geeft het scenario een naam. Met de tweede controleer je een verwachting, ook wel een *assertion*. |
| `page` en fixture | Playwright geeft je een kant-en-klaar tabblad. Zo’n automatisch geleverd hulpmiddel heet een fixture. |
| Browsercontext | Elke test begint met een eigen browsersessie. Cookies worden niet gedeeld. Een handeling op een server kan wel gevolgen houden. |
| `async` en `await` | In een `async` functie kun je met `await` wachten tot bijvoorbeeld de klik klaar is voordat je verdergaat. |
| Locator | Een beschrijving van wat je zoekt. Gebruik `getByRole` voor een rol en naam, `getByLabel` voor een veld met label en `getByText` voor tekst. |
| Automatisch wachten | Een klik wacht tot de knop bedienbaar is. Een controle zoals `toBeVisible()` kijkt opnieuw tot die slaagt of de tijd om is. Een vaste pauze wacht altijd even lang. |
| `describe`, `beforeEach`, `step` | Groepeer verwante tests, doe de voorbereiding vóór elke test en geef herkenbare stappen een naam in het rapport. |
| `popup` | Een nieuw tabblad of venster. De test luistert al vóór de klik zodat hij het openen niet mist. |
| Headless en headed | Zonder of met zichtbaar browservenster. Beide gebruiken een echte browser. |
| Trace | Een tijdlijn van acties, momentopnamen en technische details. Bij **S**, **M** en **R** bewaren we die ook na succes. |

## Commando’s

Je kunt de tests ook rechtstreeks vanuit de projectmap starten. Het menu toont bij elke keuze het bijbehorende commando.

| Wat wil je doen? | Commando |
|---|---|
| Vertraagd meekijken en trace bewaren | `bash demo.sh presentatie` |
| Dezelfde bestemming op een nagebootste telefoon | `bash demo.sh mobiel` |
| Alle gewone tests in Chromium | `bash demo.sh test` |
| Eén bestand | `bash demo.sh basis` of `bash demo.sh test tests/02-navigatie.spec.ts` |
| Eén test op naam | `bash demo.sh test --grep "Ons verhaal"` |
| Meekijken in een browser | `bash demo.sh test --headed --grep Privacy` |
| Alleen Firefox | `bash demo.sh browser firefox` |
| Alleen WebKit | `bash demo.sh browser webkit` |
| Drie browsers, elk met dezelfde tests | `bash demo.sh alle` |
| UI Mode | `bash demo.sh ui` |
| Eerste test met Inspector (`--debug`) | `bash demo.sh debug` |
| Handelingen opnemen | `bash demo.sh codegen` |
| TypeScript controleren | `bash demo.sh typecheck` |
| Vier resultaten zoals in de video | `bash demo.sh vergelijk` |
| Alleen de opzettelijke fout | `bash demo.sh foutdemo` |
| Laatste HTML-rapport openen | `bash demo.sh rapport` |

Voor een eerste test zonder menu gebruik je `bash demo.sh install` en daarna `bash demo.sh basis`. Voor Firefox en WebKit kies je eerst **15** of gebruik je `bash demo.sh install chromium firefox webkit`.

## Veilig oefenen

Blijf bij openbare informatie. Kies alleen noodzakelijke cookies. Vul geen persoonsgegevens in en start geen formulieren, offerteaanvragen, betalingen of downloads. Dat geldt ook als je zelf met Codegen klikt.
