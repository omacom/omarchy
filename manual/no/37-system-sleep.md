# Strøm, hvilemodus og dvalemodus

Dette kapitlet dekker hvordan maskinen din sparer strøm: strømprofilen den kjører med, hvilemodus (søvn, der økten din blir liggende i minnet) og dvalemodus (der økten din lagres til disk og maskinen slås av). Hvilemodus er på som standard. Dvalemodus krever én kommando for å sette opp. Hvis noen av dem oppfører seg dårlig på maskinvaren din, kan du slå dem av.

### Strømprofiler

En strømprofil veier ytelse opp mot batteritid. På en bærbar PC husker Omarchy profilen din separat for tilkoblet strøm og batteridrift, og bytter mellom de to når du kobler til og fra. Rett ut av boksen betyr det ytelse på strømnettet og balansert på batteri.

Den raskeste måten å endre den på er strømpanelet i topplinjen (`Super + Ctrl + P`), som viser profilene maskinen din tilbyr. På bærbare PC-er som støtter det, setter det også en ladegrense, med en topplading til 100 % for når du er på reise.

![Strømpanelet som viser batterilading, helsetilstand, en dags batterihistorikk og de tre strømprofilene](images/power-panel.webp)

Fra terminalen:

| Kommando | Hva den gjør |
| --- | --- |
| `omarchy powerprofiles list` | Viser profilene maskinen din tilbyr |
| `omarchy powerprofiles set autodetect power-saver` | Setter profilen for tilstanden du er i akkurat nå |
| `omarchy powerprofiles set battery power-saver` | Setter profilen for en tilstand med navn, uten å koble fra noe |

Uansett hva du velger, er det det du får tilbake neste gang du er i den tilstanden.

På en maskin med svært lite minne, eller en som bør gi alt den har til én enkelt jobb, kan du kjøre Omarchy helt uten topplinjen, panelene og animasjonene. Se [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Slå hvilemodus av og på

Hvilemodus finnes i systemmenyen, under _System_ i Omarchy-menyen eller på `Super + Esc`. Å lukke lokket på en bærbar PC på batteri setter den også i hvilemodus (se [skjermer](34-monitors.md#extending-and-mirroring-laptop-displays) for hva lokket gjør når du er koblet til strøm).

Hvis hvilemodus ikke fungerer stabilt på maskinen din, kjører du `omarchy toggle suspend` i terminalen for å skjule alternativet fra systemmenyen. Den samme kommandoen bringer det tilbake.

### Slå dvalemodus av og på

Dvalemodus er ikke satt opp før du ber om det:

1. Sørg for at du har diskplassen. Dvalemodus oppretter et `/swap`-volum på oppstartsstasjonen din på størrelse med RAM-en din, så på en maskin med 32GB trenger du alltid 32GB+ ledig til det.
2. Kjør `omarchy hibernation setup` i terminalen.
3. Se etter dvalealternativet i systemmenyen (_System_ eller `Super + Esc`), og se om det fungerer stabilt på systemet ditt.

Hvis det ikke gjør det, fjerner du det igjen med `omarchy hibernation remove`.

Dvalemodus fungerer med begge oppstartslasterne (systemd-boot eller Limine), men ikke mens [Secure Boot](49-security.md#secure-boot) er på, og det er ikke tilgjengelig på Apple Silicon-Macer.

### NVIDIA DGX Spark og andre GB10-maskiner

På NVIDIA GB10-maskiner, som DGX Spark og ASUS Ascent GX10, er hvilemodus og dvalemodus slått av, slik de er i NVIDIAs DGX OS, fordi hvilemodus ennå ikke er vist å fungere på den maskinvaren. Bryteren for hvilemodus og oppsettet for dvalemodus gjelder ikke der.

For å slå hvilemodus på igjen likevel, fjerner du `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` med `sudo rm`. Hvilemodus kommer da tilbake til menyen, og dvalemodus kan settes opp som på andre maskiner. Å kjøre `sudo omarchy apply hardware --install-user "$USER"` legger filen tilbake.
