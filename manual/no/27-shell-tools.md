# Skallverktøy

I tillegg til standardverktøyene i Linux leveres Omarchy også med en haug forbedrede verktøy for skallet, kommandolinjen du skriver på i terminalen. Her er de viktigste.

| Verktøy | Hva det gjør |
| --- | --- |
| `ff` (fzf) | Finn filer med fuzzy-søk |
| `cd` (Zoxide) | Hopp til mapper du har vært i |
| `rg` (ripgrep) | Søk i innholdet i filer |
| `ls` (eza) | List opp mapper |
| `fd` | Finn filer etter navn |
| `bat` | Vis en fil med syntaksutheving |
| `tldr` | Korte eksempler for enhver kommando |
| `yt-dlp` | Last ned video |
| `try` | Hold orden på programmeringseksperimenter |

## fzf

[fzf](https://junegunn.github.io/fzf/) gir deg fuzzy-søk etter filer via aliaset `ff`. Gå til en hvilken som helst mappe, skriv `ff`, og du kan fuzzy-søke deg fram til enhver fil i det treet, samtidig som du ser en forhåndsvisning av filene du snevrer inn til på høyre side.

Du kan bruke `Ctrl + R` til å bruke fzf til å fuzzy-søke gjennom kommandohistorikken din.

Neovim har samme type fuzzy-filfinner innebygd på `Space Space`.

Hele manualen finner du via `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) er en erstatning for cd. Den husker mappene du har vært i, så du lettere kan hoppe til dem neste gang. Si at du gjør `cd ~/.config/omarchy` én gang. Neste gang kan du bare gjøre `cd omarchy` (eller til og med bare `cd oma`), og Zoxide tar deg rett dit.

Hele manualen finner du via `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) søker i innholdet i filer ved å bruke `rg <pattern> <path>`, som `rg Controller app/` for å finne alle omtaler av `Controller` i mappen app.

Dette verktøyet brukes også av Neovim når du skriver `Space S G`.

Hele manualen finner du via `man rg`.

## eza

[eza](https://eza.rocks/) er en erstatning for ls. Den gir deg mappeoppføringer med mer informasjon, farge og ikoner. Som standard er eza aliaset som ls. Du kan også bruke `lt` for å få en oppføring med to nivåer med nesting. `lsa` gir deg en oppføring som inkluderer skjulte filer. Og `lta` en nestet oppføring med skjulte filer.

Hele manualen finner du via `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) er en enklere erstatning for `find`. Bruk `fd person.rb` for å finne en fil som heter `person.rb` i gjeldende tre. `fd person.rb /` søker i hele filsystemet. `fd person.rb / -H` søker i hele filsystemet, inkludert skjulte mapper.

Hele manualen finner du via `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) er `cat` med syntaksutheving, linjenumre og sidevisning. Kjør `bat somefile.rb`, så ser du hvorfor det er vanskelig å gå tilbake. Den gjør også stille arbeid for deg andre steder: det er den som fargelegger man-sidene dine (manualene du åpner med `man`), og som rendrer forhåndsvisningene i `ff`.

Hele manualen finner du via `man bat`.

## tldr

[tldr](https://tldr.sh/) er motgiften mot man-sider som åpner med tre skjermer med historie før de viser deg ett eneste eksempel. `tldr tar` gir deg de få kjøringene du faktisk ville ha.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) laster ned video fra YouTube og hundrevis av andre nettsteder. `yt-dlp <url>` henter den beste kvaliteten som er tilgjengelig, til gjeldende mappe.

Hele manualen finner du via `man yt-dlp`.

## try

[try](https://github.com/tobi/try) gjør det enkelt å håndtere programmeringseksperimenter med datostemplede mapper. Alle eksperimenter ligger i `~/Work/tries`, og du får tilgang til dem via `try`.

## Prosjekt-bin-mapper

Omarchy legger ikke automatisk en prosjekt-`bin/`-mappe til i `PATH`. Kjør klarerte prosjektlokale verktøy med en eksplisitt relativ bane, som `bin/rails` eller `./bin/dev`.
