#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

# Gebruik de Playwright-versie uit dit project, ook als er elders een andere staat.
pw=./node_modules/.bin/playwright
menu() {
  local keuze naam
  local -a actie
  while true; do
    cat <<'MENU'

  Lancyr  |  Playwright-demo
  ────────────────────────────────────────────
  Eerste keer? Kies 14, daarna S en dan 12.
  Oefening Vacatures: kies 10 en open tests/02-navigatie.spec.ts.
   S  Kijk mee hoe Lancyr ‘Ons verhaal’ opent
  12  Bekijk het rapport van de laatste testuitvoering
   M  Vergelijk dezelfde test op een nagebootste telefoon
   R  Vier resultaten zoals in de video (Firefox nodig, één bewuste fout)

  Zelf proberen
   1  Cookievoorkeuren         8  Teststappen bekijken (UI Mode)
   2  Alle tests (Chromium)   9  Stap voor stap (Inspector)
   3  Zoeken op testnaam      10  Klikken opnemen (Codegen) · Vacatures
   4  Chromium met venster    11  Bewuste foutdemo

  Browsers en installatie
   5  Firefox                 13  TypeScript controleren
   6  WebKit                  14  Installeren (Chromium)
   7  Alle drie browsers      15  Alle browsers installeren
   0  Afsluiten
MENU
    read -r -p 'Kies een nummer, S, M of R en druk op Enter > ' keuze || return 0
    case "$keuze" in
      0) return 0 ;;
      s|S) actie=(presentatie) ;;
      m|M) actie=(mobiel) ;;
      r|R) actie=(vergelijk) ;;
      1) actie=(basis) ;;
      2) actie=(test) ;;
      3)
        read -r -p 'Deel van de testnaam, bijvoorbeeld Ons verhaal (Enter = terug) > ' naam || return 0
        [[ -n "$naam" ]] || continue
        if [[ "$naam" == [Vv]acatures ]] && ! grep -Eiq '^[[:space:]]*test[(].*vacatures' tests/*.spec.ts; then
          echo 'De test staat nog in commentaar. Open tests/02-navigatie.spec.ts en volg oefening 4 in OEFENINGEN.md.'
          continue
        fi
        actie=(test --grep "$naam") ;;
      4) actie=(test --headed) ;;
      5) actie=(browser firefox) ;;
      6) actie=(browser webkit) ;;
      7) actie=(alle) ;;
      8) actie=(ui) ;;
      9) actie=(debug) ;;
      10)
        echo 'Oefening 4 in OEFENINGEN.md — Vacatures'
        echo 'Welke uitkomst verwacht je? Kies zo nodig alleen noodzakelijke cookies en klik onderaan de homepage op Vacatures.'
        echo 'Kopieer de opdracht met Vacatures en .click() voordat je Codegen sluit.'
        actie=(codegen) ;;
      11) actie=(foutdemo) ;;
      12)
        if [[ ! -f playwright-report/index.html ]]; then
          echo 'Nog geen rapport. Kies S of 1 om een test uit te voeren en daarna 12.'
          continue
        fi
        echo 'Het rapport toont de laatste testuitvoering. Druk in deze terminal op Ctrl+C om terug te keren.'
        actie=(rapport) ;;
      13) actie=(typecheck) ;;
      14) actie=(install) ;;
      15) actie=(install chromium firefox webkit) ;;
      *) echo 'Kies S, M, R of een nummer van 0 tot en met 15.'; continue ;;
    esac

    # Laat ook het bijbehorende commando zien, zodat je het later zelf kunt typen.
    printf '\n$ bash demo.sh'
    printf ' %q' "${actie[@]}"
    printf '\n'
    # Ctrl+C stopt bijvoorbeeld de rapportserver en brengt je terug in het menu.
    trap 'echo' INT
    if bash demo.sh "${actie[@]}"; then
      case "${actie[0]}" in
        install) echo 'Kies S om mee te kijken of 10 om zelf een klik op te nemen.' ;;
        codegen) echo 'Open tests/02-navigatie.spec.ts. Zoek KLIK en volg oefening 4 in OEFENINGEN.md.' ;;
        vergelijk) echo 'Alles geslaagd. Controleer of je de foutdemo al hebt gecorrigeerd.' ;;
        foutdemo) echo 'De titelcontrole slaagt. Zet de oorspronkelijke titel terug voor de volgende oefening.' ;;
        test|basis|browser|alle|presentatie|mobiel) echo 'Kies 12 om het rapport te openen.' ;;
      esac
    else
      if [[ $? == 130 ]]; then
        echo 'Terug naar het menu.'
      elif [[ "${actie[0]}" == vergelijk ]]; then
        echo 'Kies 12. Verwacht drie geslaagde tests en alleen de verkeerde titel in rood.'
        echo 'Ontbreekt Firefox? Kies 15 om alle browsers te installeren.'
      elif [[ "$keuze" == 11 ]]; then
        echo 'Open 12. Alleen de vergelijking met de speelgoedwinkel is de bedoelde fout. Bekijk bij een andere fout PROBLEEMOPLOSSING.md.'
      else
        echo 'Opdracht gestopt of mislukt. Bekijk de uitvoer hierboven.'
      fi
    fi
    trap - INT
  done
}

opdracht=${1:-menu}
if (( $# )); then shift; fi

if [[ "$opdracht" == menu ]]; then
  menu
  exit 0
fi

if [[ "$opdracht" == install ]]; then
  for programma in node corepack; do
    if ! command -v "$programma" >/dev/null; then
      echo "$programma ontbreekt. Installeer Node.js 24 met Corepack en open een nieuwe terminal." >&2
      exit 1
    fi
  done
  corepack pnpm install --frozen-lockfile
  exec "$pw" install "${@:-chromium}"
fi

if [[ ! -x "$pw" ]]; then
  echo 'Installeer eerst de demo met bash demo.sh install' >&2
  exit 1
fi

# Geef extra opties zoals --grep en --headed rechtstreeks door aan Playwright.
case "$opdracht" in
  presentatie|mobiel)
    echo 'Let op de klik op Ons verhaal (mobiel: Over ons) en de controle van het adres en de kop Wij zijn Lancyr.'
    export LANCYR_DEMO="$opdracht"
    exec "$pw" test --project=chromium --headed --trace=on --grep 'Ons verhaal' "$@" ;;
  test)     exec "$pw" test --project=chromium "$@" ;;
  basis)    exec "$pw" test --project=chromium tests/01-basis.spec.ts "$@" ;;
  browser)  exec "$pw" test --project="${1:?Kies chromium, firefox of webkit}" "${@:2}" ;;
  alle)     exec "$pw" test "$@" ;;
  ui)       exec "$pw" test --project=chromium --ui "$@" ;;
  debug)    exec "$pw" test --project=chromium tests/01-basis.spec.ts --debug "$@" ;;
  codegen)  exec "$pw" codegen https://www.lancyr.nl/ "$@" ;;
  vergelijk)
    echo 'Ons verhaal in Chromium, Firefox en mobiele emulatie, plus de bewuste foutdemo.'
    LANCYR_VERGELIJK=1 exec "$pw" test --config=foutdemo.config.ts --trace=on "$@" ;;
  foutdemo) exec "$pw" test --config=foutdemo.config.ts "$@" ;;
  rapport)  exec "$pw" show-report "$@" ;;
  typecheck) exec ./node_modules/.bin/tsc --noEmit "$@" ;;
  *) echo "Onbekende opdracht '$opdracht'. Zie README.md voor de opties." >&2; exit 2 ;;
esac
