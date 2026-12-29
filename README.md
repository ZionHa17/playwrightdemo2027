# Voor het eerst met Playwright

Kan een bezoeker van [Lancyr](https://www.lancyr.nl/) via **Ons verhaal** nog steeds lezen wie Lancyr is? Playwright bestuurt een echte browser. Je beschrijft de klik én de verwachte uitkomst in TypeScript. Playwright Test voert de stappen uit en maakt een rapport. Herhaal je de controle na een wijziging, dan kun je ontdekken of iets dat eerder werkte stuk is gegaan.

> **Nu ben jij aan de beurt.** [Probeer de link Vacatures](OEFENINGEN.md#4-vacatures). Start `bash demo.sh`, kies eenmalig **14** en open daarna oefening 4. Je voegt zelf de zesde test toe.

**[Zelf oefenen](OEFENINGEN.md)** · **[Probleem oplossen](PROBLEEMOPLOSSING.md)** · [Bestanden](#bestanden) · [Begrippen](#begrippen)

## Begin hier

Je hebt Bash, Node.js 24 met Corepack en internet nodig. Gebruik op Windows bijvoorbeeld Git Bash. Voor de zichtbare browser heb je een grafische omgeving nodig.

**Heb je een ZIP gekregen?** Pak hem uit en open een terminal in de map met `demo.sh`. Sla de twee Git-commando’s over.

**Gebruik je Git?** Haal het project eenmalig op.

```bash
git clone https://github.com/ZionHa17/playwrightdemo2027.git
cd playwrightdemo2027
```

Open vanuit de projectmap het keuzemenu.

```bash
bash demo.sh
```

| Kies | Wat gebeurt er? |
|---|---|
| **14** · eenmalig | Corepack start pnpm om de pakketten te installeren. Playwright installeert Chromium. Wacht tot het menu terugkomt. |
| **S** · kijk mee | De browser opent Lancyr, kiest zo nodig alleen noodzakelijke cookies en klikt op **Ons verhaal**. Na de controles sluit de browser vanzelf. Verwacht `1 passed`. |
| **12** · bekijk het resultaat | Open **Ons verhaal vertelt wie Lancyr is**. Klap *Test Steps* uit. Open bij *Traces* de voorvertoning en vergelijk *Before* en *After* bij de klik. Stop de rapportserver met Ctrl+C. |
| **0** · afsluiten | Je komt terug in de terminal. Met `bash demo.sh` kun je later verder. |

Zie je `1 failed`? Bekijk direct het rapport met **12**. Een nieuwe test vervangt het vorige rapport. [Zo lees je de foutmelding](PROBLEEMOPLOSSING.md).

## Waarom ziet mijn rapport er anders uit?

De video toont **drie geslaagde uitvoeringen van Ons verhaal** (Chromium, Firefox en mobiele emulatie) **en één bewuste fout** in hetzelfde rapport. In dit project kies je de onderdelen zelf. **12** opent het rapport van de laatste testuitvoering. Het telt eerdere keuzes niet bij elkaar op.

| Wat wil je terugzien? | Keuzes | Verwacht bij een ongewijzigd project |
|---|---|---|
| Ons verhaal op desktop | **S → 12** | Eén geslaagde test met trace |
| Over ons op een nagebootste telefoon | **M → 12** | Dezelfde testnaam, met de stap *Open Over ons* |
| De verkeerde titel onderzoeken | **11 → 12** | Eén mislukte titelcontrole |
| Alle gewone tests in Chromium | **2 → 12** | Vijf geslaagde tests |
| Je eigen Vacatures-test | [Oefening 4](OEFENINGEN.md#4-vacatures), dan **3 → Vacatures → 12** | Eén geslaagde test na het opslaan |

**10** opent Codegen. Het registreert je handelingen en stelt code voor. Pas als je de code in een testbestand opslaat en de test uitvoert, krijg je een nieuw rapport.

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

Wil je zelf een test schrijven? [Ga naar Vacatures](OEFENINGEN.md#4-vacatures). Wil je eerst regel voor regel meekijken? [Begin met de cookievoorkeuren](OEFENINGEN.md).

## Bestanden

Begin met de eerste twee bestanden. Je hoeft voor de oefeningen niets aan de installatie of configuratie te veranderen.

| Bestand | Waar kijk je naar? |
|---|---|
| [tests/01-basis.spec.ts](tests/01-basis.spec.ts) | Eén zelfstandige test met een knop, een klik en zichtbare tekst. Een bestand met `.spec.ts` bevat tests in TypeScript. |
| [tests/02-navigatie.spec.ts](tests/02-navigatie.spec.ts) | De route **Ons verhaal** en drie links die een nieuw tabblad openen. Elke rij in `bestemmingen` levert één test op. Samen met de basistest zijn dat vijf tests. |
| [demo.sh](demo.sh) | Het enige Bash-script. Het menu toont het commando dat bij je keuze hoort. |
| [playwright.config.ts](playwright.config.ts) | Startadres, browsers en rapportage. Eén worker voert de tests na elkaar uit. Er zijn geen automatische herkansingen. |
| [foutdemo/titel.spec.ts](foutdemo/titel.spec.ts) en [foutdemo.config.ts](foutdemo.config.ts) | De expres verkeerde titel staat in een aparte testmap. Alleen optie **11** kiest deze configuratie. |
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
| Trace | Een tijdlijn van acties, momentopnamen en technische details. Bij **S** en **M** bewaren we die ook na succes. |

## Commando’s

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
| Alleen de opzettelijke fout | `bash demo.sh foutdemo` |
| Laatste HTML-rapport openen | `bash demo.sh rapport` |

Geef opties zoals `--grep` direct na de opdracht mee. Gebruik bij voorkeur een kleine selectie. In `playwright.config.ts` staat één worker, dus de tests lopen na elkaar. Er zijn geen automatische herkansingen.


Voor een eerste test zonder menu gebruik je `bash demo.sh install` en daarna `bash demo.sh basis`. Voor Firefox en WebKit kies je eerst **15** of gebruik je `bash demo.sh install chromium firefox webkit`.

## Veilig oefenen

Blijf bij openbare informatie. Kies alleen noodzakelijke cookies. Vul geen persoonsgegevens in en start geen formulieren, offerteaanvragen, betalingen of downloads. Dat geldt ook als je zelf met Codegen klikt.
