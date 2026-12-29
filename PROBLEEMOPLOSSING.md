# Als iets niet lukt

[Terug naar de start](README.md) · [Naar de oefeningen](OEFENINGEN.md)

**Is er al een test gestart?** Open eerst het laatste rapport met **12** of `bash demo.sh rapport`. Een volgende testrun vervangt het rapport.

## Installatie en starten

| Wat zie je? | Wat kun je doen? |
|---|---|
| `demo.sh: No such file or directory` | Pak de ZIP eerst uit. Typ `ls` in Bash. Ga met `cd` naar de map waar je zowel `demo.sh` als `package.json` ziet. |
| `bash` wordt niet herkend | Open op Windows Git Bash in de projectmap. |
| `node` of `corepack: command not found` | Controleer `node --version` en `corepack --version`. Gebruik Node.js 24 met Corepack en open na installatie een nieuwe terminal. |
| Download mislukt | Controleer je internetverbinding en of je bedrijfsnetwerk pakket- en browserdownloads toestaat. Probeer daarna optie **14** opnieuw. |
| `Executable doesn't exist` | Kies **14** voor Chromium of **15** voor alle browsers. Controleer of de installatie zonder fouten eindigt. |
| `Host system is missing dependencies` | Op ondersteunde Linux-systemen kan `bash demo.sh install --with-deps chromium` de systeembibliotheken installeren. Daarvoor kunnen beheerdersrechten nodig zijn. Fedora en WSL kunnen extra stappen vereisen. |
| Er verschijnt geen browser | **1** en **2** draaien zonder venster. Kies **S** om mee te kijken. Bij een melding over `DISPLAY` heb je voor zichtbare tests een grafische omgeving nodig. |
| Ik zie na Codegen nog het vorige rapport | Codegen schrijft geen test in je project. Volg [oefening 4](OEFENINGEN.md#4-vacatures), sla de klik en controles op en kies **3** gevolgd door `Vacatures`. |
| Ik zie één resultaat in plaats van vier | Kies [R en daarna 12](README.md#het-rapport-uit-de-video). Na S of M zie je alleen de gekozen test. |
| Optie R geeft meer dan één fout | Alleen de titelcontrole hoort te mislukken. Open ook het andere rode resultaat. Bij een ontbrekende Firefox-installatie helpt optie **15**. |
| `KLIK is not defined` | Vervang `KLIK` door de hele klikopdracht uit Codegen. Onderaan [oefening 4](OEFENINGEN.md#4-vacatures) staat een voorbeeld. |
| De vacaturetest blijft op de homepage | Controleer of de klik vóór de twee controles staat en of hij niet achter `//` staat. Dat teken maakt van de rest van de regel commentaar. |
| `No tests found` | Sla je wijzigingen op. Kies **3** en gebruik een deel van de testnaam, bijvoorbeeld `Ons verhaal`. Bekijk de beschikbare tests met `bash demo.sh test --list --reporter=list`. |

## Een test wordt rood

| Melding | Eerste onderzoek |
|---|---|
| `Expected` en `Received` verschillen | Vergelijk wat de test verwacht met wat de browser ontving. Controleer de bedoelde inhoud op de site. |
| `Timeout` | Kijk bij welke stap de tijd verstreek. Is de pagina geladen? Staat er een cookiemelding voor de link? Is de linknaam gewijzigd? |
| `Strict mode violation` | De locator vindt meerdere elementen. Vergelijk hun rollen en namen. Beperk de zoekopdracht tot het juiste onderdeel van de pagina. |
| Het rapport ontbreekt of toont een andere test | Voer alleen de gewenste test uit en kies meteen **12**. Stop een nog actieve rapportserver eerst met Ctrl+C. |
| Geen trace bij een geslaagde test | Bij gewone tests worden traces alleen na een fout bewaard. Kies **S**, **M** of **R** om ook een geslaagde test terug te kijken. |

Wil je een stap opnieuw zien? Kies **8** voor UI Mode en selecteer één test. Met **9** loop je door de basistest in Inspector.

## Onderzoek een fout

1. Draai `bash demo.sh foutdemo`. De rode uitslag en exitcode 1 horen bij **BEWUSTE FOUTDEMO — geen websitefout**.
2. Draai meteen `bash demo.sh rapport`. Een volgende testrun vervangt het rapport. Open de rode test en vergelijk de verwachte speelgoedwinkeltitel met de ontvangen Lancyr-titel. Kijk naar de bronregel en de screenshot onder Screenshots.
3. Klik onder Traces op de voorvertoning. Selecteer de rode `toHaveTitle`-controle in de actielijst, lees de fout bij Errors en bekijk de pagina op dat moment. Vergelijk met de voorgaande stap. Een trace combineert acties, tijdstippen en momentopnamen van de pagina. Er wordt geen video opgenomen.
4. Stop de rapportserver met Ctrl+C. De bestanden staan in `test-results/` en `playwright-report/` en blijven buiten Git.

Groen bewijst alleen wat de test controleerde. Onderzoek bij rood ook de verwachting, de verbinding en de locator. Een publieke site kan van tekst of indeling veranderen.

[Probeer de fout zelf te herstellen](OEFENINGEN.md#3-onderzoek-en-herstel-een-fout).
