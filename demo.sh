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
  Nieuw met Playwright? Begin met S en kies daarna 12.
   S  Kijk mee hoe Lancyr ‘Ons verhaal’ opent
  12  Bekijk het laatste resultaat en de stappen
   M  Vergelijk dezelfde test op een nagebootste telefoon

  Zelf proberen
   1  Eerste codevoorbeeld     8  Teststappen bekijken (UI Mode)
   2  Alle tests (Chromium)    9  Stap voor stap (Inspector)
   3  Zoeken op testnaam      10  Vacatures oefenen (Codegen)
   4  Alle tests zichtbaar    11  Bewuste foutdemo

  Browsers en installatie
   5  Firefox                 13  TypeScript controleren
   6  WebKit                  14  Installeren (Chromium)
   7  Alle drie browsers      15  Alles installeren
   0  Afsluiten
MENU
    read -r -p 'Kies een nummer, S of M en druk op Enter > ' keuze || return 0
    case "$keuze" in
      0) return 0 ;;
      s|S) actie=(presentatie) ;;
      m|M) actie=(mobiel) ;;
      1) actie=(basis) ;;
      2) actie=(test) ;;
      3)
        read -r -p 'Deel van de testnaam, bijvoorbeeld Ons verhaal (Enter = terug) > ' naam || return 0
        [[ -n "$naam" ]] || continue
        actie=(test --grep "$naam") ;;
      4) actie=(test --headed) ;;
      5) actie=(browser firefox) ;;
      6) actie=(browser webkit) ;;
      7) actie=(alle) ;;
      8) actie=(ui) ;;
      9) actie=(debug) ;;
      10)
        echo 'Oefening 4 in OEFENINGEN.md — Vacatures'
        echo 'Welke uitkomst verwacht je? Kies alleen noodzakelijke cookies en klik onderaan de homepage op Vacatures.'
        echo 'Kopieer de klik uit Codegen. Voeg je test toe, sla op en kies dan 3 om op Vacatures te zoeken.'
        actie=(codegen) ;;
      11) actie=(foutdemo) ;;
      12) actie=(rapport) ;;
      13) actie=(typecheck) ;;
      14) actie=(install) ;;
      15) actie=(install chromium firefox webkit) ;;
      *) echo 'Kies S, M of een nummer van 0 tot en met 15.'; continue ;;
    esac

    # Laat ook het bijbehorende commando zien, zodat je het later zelf kunt typen.
    printf '\n$ bash demo.sh'
    printf ' %q' "${actie[@]}"
    printf '\n'
    # Ctrl+C stopt bijvoorbeeld de rapportserver en brengt je terug in het menu.
    trap 'echo' INT
    if bash demo.sh "${actie[@]}"; then
      case "${actie[0]}" in
        presentatie|mobiel) echo 'Geslaagd. Kies 12 en open de test om de klik en de controles terug te zien.' ;;
      esac
    else
      if [[ "$keuze" == 11 ]]; then
        echo 'Controleer met optie 12 of de titel het verschil verklaart.'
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
  foutdemo) exec "$pw" test --config=foutdemo.config.ts "$@" ;;
  rapport)  exec "$pw" show-report "$@" ;;
  typecheck) exec ./node_modules/.bin/tsc --noEmit "$@" ;;
  *) echo "Onbekende opdracht '$opdracht'. Zie README.md voor de opties." >&2; exit 2 ;;
esac
