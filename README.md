# Voor het eerst met Playwright

Stel dat Lancyr vandaag de homepage verandert. Kun je via **Ons verhaal** nog steeds lezen wie Lancyr is? Je kunt de site openen, op de link klikken en de kop controleren. Met Playwright schrijf je die handelingen en controles één keer op in code. Vervolgens kan een echte browser ze na elke wijziging herhalen. Zo spoor je op of iets dat eerder werkte stuk is gegaan. Dat heet een *regressietest*.

In deze demo bestuurt Playwright de browser. Playwright Test voert de voorbeelden uit en maakt een rapport. Jij bepaalt vooraf wat een bezoeker moet kunnen doen en welke uitkomst klopt.

## Je eerste vijf minuten

Gebruik Git, Bash en Node.js 24 met Corepack. Op Windows kun je Git Bash gebruiken. Haal de repository eenmalig op.

```bash
git clone https://github.com/ZionHa17/playwrightdemo2027.git
cd playwrightdemo2027
```

1. Blijf in de projectmap. Je hebt internet en een grafische omgeving nodig om mee te kijken.
2. Typ `bash demo.sh` en druk op Enter. Kies bij een nieuwe installatie eerst **14**. Elke keuze toont ook het losse commando.
3. Kies **S**. Kijk hoe Chromium de echte [Lancyr-homepage](https://www.lancyr.nl/) opent, zo nodig de cookiekeuze afhandelt en op **Ons verhaal** klikt. De bediening is voor de uitleg vertraagd.
4. Lees de uitslag. **1 passed** betekent dat die ene test al zijn controles doorliep. **1 failed** betekent dat een handeling of controle mislukte. In beide gevallen kun je met **12** het rapport openen. Doe dat vóór de volgende test.
5. Klik in het rapport op **Ons verhaal vertelt wie Lancyr is**. Klap onder *Test Steps* de klik en de controles open. Open de voorvertoning bij *Traces*. Kies de klik en vergelijk *Before* met *After*. Waar zie je het adres veranderen? Stop de rapportserver in de terminal met Ctrl+C.

## Wat gebeurde er in de browser?

Dit is de desktopversie van de drie kernregels uit [de navigatietest](tests/02-navigatie.spec.ts). De voorbereiding boven de test opent de homepage.

```ts
await page.getByRole('link', { name: 'Ons verhaal', exact: true }).click();
await expect(page).toHaveURL('/over-ons/');
await expect(page.getByRole('heading', { name: 'Wij zijn Lancyr' })).toBeVisible();
```

| In de code | In gewone taal |
|---|---|
| `page` | Het tabblad waarin de bezoeker werkt. |
| `getByRole` | Zoek iets aan de hand van de functie en de naam. Zo’n zoekopdracht heet een *locator*. |
| `await` en `click()` | Klik zodra het kan en wacht tot de handeling klaar is. |
| `expect` | Controleer de uitkomst. Zo’n controle heet een *assertion*. Hier controleren we zowel het webadres als de zichtbare kop. |

**Denkvraag:** Stel dat de link morgen op het juiste adres uitkomt, maar de pagina leeg blijft. Welke controle ontdekt dat? De laatste controle zoekt de kop. Zelfs als alle drie de regels slagen, weten we nog niets over de andere links.

Kies **M** om dezelfde test in Chromium met de schermgrootte en aanraakbediening van een nagebootste Pixel 7 te zien. Op de mobiele homepage gebruikt de test de link **Over ons** onderaan. In de code kiest `isMobile` welke naam bij het scherm past. De test controleert nog steeds dezelfde inhoud. Voor een oordeel over de hele vormgeving heb je aanvullende controles nodig.


In vijf TypeScript-tests verken je de publieke [Lancyr-site](https://www.lancyr.nl/). Je opent cookievoorkeuren, volgt links en controleert wat de bezoeker ziet.

Blijf bij openbare informatie. De navigatietests kiezen alleen noodzakelijke cookies. We gebruiken de gelabelde cookiekeuze als invoervoorbeeld en slaan aanvraag- en contactformulieren over om geen klantgegevens of verzoeken te versturen. Gebruik ook tijdens het opnemen geen persoonsgegevens, offerteflows, betalingen of downloads. Elke test krijgt een eigen browsercontext. Gegevens die een server ontvangt, kunnen daar gewoon blijven bestaan.

## Rechtstreeks starten zonder keuzemenu

Gebruik Bash, Node.js 24 LTS met Corepack, internettoegang en een terminal in de projectmap. Voor zichtbare browsers en inspectievensters heb je een grafische omgeving nodig.

```sh
bash demo.sh install
bash demo.sh basis
```

Alleen de installatie gebruikt Corepack om pnpm te starten. De versie staat vast in `package.json` en de pakketten in `pnpm-lock.yaml`. Daarna start [demo.sh](demo.sh) de lokale Playwright- en TypeScript-programma’s rechtstreeks. Node.js blijft nodig.

Je ziet één testnaam en bij succes `1 passed`. Voor alle browsers gebruik je `bash demo.sh install chromium firefox webkit`. Op ondersteunde Linux-systemen kan `bash demo.sh install --with-deps chromium firefox webkit` ook systeembibliotheken installeren. Daarvoor kunnen beheerdersrechten nodig zijn. Op Fedora/WSL kunnen bij de Ubuntu-browserbuilds bibliotheken ontbreken.

## Commando’s

| Wat wil je doen? | Commando |
|---|---|
| Vertraagd meekijken en trace bewaren | `bash demo.sh presentatie` |
| Dezelfde bestemming op een nagebootste telefoon | `bash demo.sh mobiel` |
| Alle vijf tests in Chromium | `bash demo.sh test` |
| Eén bestand | `bash demo.sh basis` of `bash demo.sh test tests/02-navigatie.spec.ts` |
| Eén test op naam | `bash demo.sh test --grep "Ons verhaal"` |
| Meekijken in een browser | `bash demo.sh test --headed --grep Privacy` |
| Alleen Firefox | `bash demo.sh browser firefox` |
| Alleen WebKit | `bash demo.sh browser webkit` |
| Drie browsers, vijftien tests | `bash demo.sh alle` |
| UI Mode | `bash demo.sh ui` |
| Eerste test met Inspector (`--debug`) | `bash demo.sh debug` |
| Handelingen opnemen | `bash demo.sh codegen` |
| TypeScript controleren | `bash demo.sh typecheck` |
| Alleen de opzettelijke fout | `bash demo.sh foutdemo` |
| Laatste HTML-rapport openen | `bash demo.sh rapport` |

Geef opties zoals `--grep` direct na de opdracht mee. Gebruik bij voorkeur een kleine selectie. In `playwright.config.ts` staat één worker, dus de tests lopen na elkaar. Er zijn geen automatische herkansingen.

## Leesroute

1. **tests/01-basis.spec.ts** staat op zichzelf. De import levert `test` voor het scenario en `expect` voor controles. Playwright geeft de functie een tabblad via de fixture `page`. Na `goto` controleren we de paginatitel. Zoek de knop op rol en naam, klik en controleer de kop en uitleg met `getByRole` en `getByText`. Deze test verwacht de cookiemelding bij een eerste bezoek.
2. **tests/02-navigatie.spec.ts** groepeert voorbeelden met `describe`. Voor elke test opent `beforeEach` de homepage via de ingestelde `baseURL`. Als de melding verschijnt, zoekt `getByLabel` de keuze bij het zichtbare label. Bij ‘Ons verhaal’ maken twee `test.step`-blokken de handeling en controle herkenbaar in het rapport. Drie regels met link, pad en kop leveren elk een aparte test op. Deze links openen een nieuw tabblad. We luisteren vóór de klik naar `popup` en controleren daarna dat tabblad.
3. **foutdemo/titel.spec.ts** draait alleen met de aparte configuratie `foutdemo.config.ts`. Die hergebruikt de instellingen en kiest een andere testmap.

Een klik wacht tot de knop onder andere zichtbaar, stabiel en bereikbaar is. Een controle zoals `toBeVisible()` kijkt opnieuw tot ze slaagt of de tijd om is. Een vaste pauze kost ook tijd als de knop al klaar is en kan te kort zijn bij een trage pagina. Met `isVisible()` lees je alleen de toestand op dat moment.

Houd kleine scenario’s bij elkaar. Als meerdere bestanden dezelfde reeks handelingen op een pagina herhalen, kan een Page Object die locators en handelingen bundelen. Codegen geeft een eerste versie. Controleer de namen, verwijder overbodige acties en voeg zelf inhoudelijke verwachtingen toe.

## Onderzoek een fout

1. Draai `bash demo.sh foutdemo`. De rode uitslag en exitcode 1 horen bij **BEWUSTE FOUTDEMO — geen websitefout**.
2. Draai meteen `bash demo.sh rapport`. Een volgende testrun vervangt het rapport. Open de rode test en vergelijk de verwachte speelgoedwinkeltitel met de ontvangen Lancyr-titel. Kijk naar de bronregel en de screenshot onder Screenshots.
3. Klik onder Traces op de voorvertoning. Selecteer de rode `toHaveTitle`-controle in de actielijst, lees de fout bij Errors en bekijk de pagina op dat moment. Vergelijk met de voorgaande stap. Een trace combineert acties, tijdstippen en momentopnamen van de pagina. Er wordt geen video opgenomen.
4. Stop de rapportserver met Ctrl+C. De bestanden staan in `test-results/` en `playwright-report/` en blijven buiten Git.

Groen bewijst alleen wat de test controleerde. Onderzoek bij rood ook de verwachting, de verbinding en de locator. Een publieke site kan van tekst of indeling veranderen.

## Van rood naar groen

Bespreek eerst wat de titel volgens de site en de bedoeling van de test hoort te zijn. Hier weten we dat de test zelf de verkeerde winkel noemt. In een echt project controleer je de afspraak met de opdrachtgever voordat je een verwachting aanpast.

1. Open [foutdemo/titel.spec.ts](foutdemo/titel.spec.ts). Bewaar de oorspronkelijke regel zodat je hem na afloop kunt terugzetten.
2. Vervang alleen de laatste controle door `await expect(page).toHaveTitle(/Lancyr Verzekeringen/);`. De schuine strepen laten extra tekst in de titel toe.
3. Sla op en kies weer **11**. Verwacht nu `1 passed`. Bekijk met **12** dezelfde stappen en leg uit waarom ze nu slagen. De testnaam blijft die van de foutdemo.
4. Zet de oorspronkelijke regel terug voor de volgende groep.

## Zelf proberen in vijf minuten

**Opdracht:** kan een bezoeker via de homepage de vacaturepagina vinden? Beperk de test tot de informatiepagina. Open geen sollicitatieformulier.

1. Kies **10**. Codegen toont code terwijl je klikt. Kies alleen noodzakelijke cookies en klik op **Vacatures**. Bekijk de gegenereerde klik en sluit de vensters.
2. Open [tests/02-navigatie.spec.ts](tests/02-navigatie.spec.ts). Voeg binnen `describe`, vlak boven `const bestemmingen`, een test toe. De voorbereiding opent de homepage al en regelt de cookies. Gebruik alleen de klik uit Codegen.
3. Geef de test een naam met **Vacatures**. Controleer het adres `/vacatures/` en de zichtbare kop **Kom werken bij Lancyr**. Gebruik de test erboven als voorbeeld.
4. Sla op, kies **3** en typ `Vacatures`. Open **12** om de controles te laten zien. Je extra test draait voortaan ook mee bij **2**.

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

## Wat kun je hierna nog leren?

- **Andere browsers** — voer dezelfde test met Firefox uit via `bash demo.sh browser firefox --grep "Ons verhaal"`. Installeer vooraf de browsers met **15**.
- **Meer dan één tabblad** — zoek met **3** naar `Privacy`. Volg in de code hoe de test het nieuwe tabblad opvangt.
- **Verder dan deze les** — Playwright kan ook API-antwoorden controleren, netwerkverkeer nabootsen en screenshots met een eerdere versie vergelijken. Die toepassingen vallen buiten deze oefening op de publieke site.
