# Skallverktøy

I tillegg til standardverktøyene i Linux leveres Omarchy også med en haug forbedrede skallverktøy. Her er de viktigste.

## fzf

[fzf](https://junegunn.github.io/fzf/) gir deg fuzzy-søk etter filer via aliaset `ff`. Gå til en hvilken som helst mappe, skriv `ff`, så kan du fuzzy-søke deg fram til en hvilken som helst fil i det treet, samtidig som du ser en forhåndsvisning av filene du snevrer inn til på høyre side.

Du kan bruke `Ctrl + R` til å bruke fzf til å fuzzy-søke gjennom kommandohistorikken din.

Neovim har den samme typen fuzzy-filsøker innebygd på `Space Space`.

Den fullstendige manualen finner du via `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) er en erstatning for cd. Den husker mappene du har vært i, slik at du lettere kan hoppe til dem neste gang. Si at du gjør `cd ~/.config/omarchy` én gang. Neste gang kan du bare gjøre `cd omarchy` (eller til og med bare `cd oma`), så tar Zoxide deg rett dit.

Den fullstendige manualen finner du via `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) søker i innholdet i filer ved hjelp av `rg <pattern> <path>`, som `rg Controller app/` for å finne alle forekomster av `Controller` i mappen app.

Dette verktøyet brukes også av Neovim når du skriver `Space S G`.

Den fullstendige manualen finner du via `man rg`.

## eza

[eza](https://eza.rocks/) er en erstatning for ls. Det gir deg mappeoppføringer med mer informasjon, farger og ikoner. Som standard har eza fått aliaset ls. Du kan også bruke `lt` for å få en oppføring med to nivåer dyp innnesting. `lsa` gir deg en oppføring som inkluderer skjulte filer. Og `lta` en innnestet oppføring med skjulte filer.

Den fullstendige manualen finner du via `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) er en erstatning for `find` som er enklere å bruke. Bruk `fd person.rb` for å finne en fil som heter `person.rb` i det gjeldende treet. `fd person.rb /` søker i hele filsystemet. `fd person.rb / -H` søker i hele filsystemet, inkludert skjulte mapper.

Den fullstendige manualen finner du via `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) er `cat` med syntaksutheving, linjenumre og sidevisning. Kjør `bat somefile.rb`, så ser du hvorfor det er vanskelig å gå tilbake. Det gjør også stille jobb for deg andre steder: det er det som fargelegger man-sidene dine, og det som gjengir forhåndsvisningene i `ff`.

Den fullstendige manualen finner du via `man bat`.

## tldr

[tldr](https://tldr.sh/) er motgiften mot man-sider som åpner med tre skjermer med historie før de viser deg et eneste eksempel. `tldr tar` gir deg det lille knippet med kall du faktisk var ute etter.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) laster ned video fra YouTube og hundrevis av andre nettsteder. `yt-dlp <url>` henter den beste kvaliteten som er tilgjengelig, til den gjeldende mappen.

Den fullstendige manualen finner du via `man yt-dlp`.

## try

[try](https://github.com/tobi/try) gjør det enkelt å håndtere programmeringseksperimenter med datostemplede mapper. Alle eksperimenter ligger i `~/Work/tries`, og du får tilgang til dem via `try`.

Omarchy legger ikke et prosjekts `bin/`-mappe automatisk til i `PATH`. Kjør pålitelige prosjektlokale verktøy med en eksplisitt relativ sti, som `bin/rails` eller `./bin/dev`.
