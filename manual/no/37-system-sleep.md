# Strøm, hvilemodus og dvalemodus

Dette kapittelet dekker hvordan maskinen din sparer strøm: strømprofilen den kjører med, hvilemodus (søvn, der økten din beholdes i minnet) og dvalemodus (økten din lagres på disk og maskinen slås av). Hvilemodus er på som standard. Dvalemodus krever én kommando å sette opp. Hvis en av dem oppfører seg dårlig på maskinvaren din, kan du slå den av.

### Strømprofiler

En strømprofil veier ytelse mot batterilevetid. På en bærbar husker Omarchy profilen din separat for tilkoblet strøm og for batteridrift, og den bytter mellom de to når du kobler strømmen til og fra. Rett ut av boksen betyr det ytelse på AC og balansert på batteri.

Den raskeste måten å endre den på er strømpanelet i topplinjen (`Super + Ctrl + P`), som viser profilene maskinen din tilbyr. Hvis den bærbare har en ytelsestast, veksler den mellom dem. På bærbare som støttes, setter den også en ladegrense, med påfyll til 100% når du skal reise.

![Strømpanelet som viser batterilading, helsetilstand, en dags batterihistorikk og de tre strømprofilene](images/power-panel.webp)

Fra terminalen:

| Kommando | Hva den gjør |
| --- | --- |
| `omarchy powerprofiles list` | Viser profilene maskinen din tilbyr |
| `omarchy powerprofiles set autodetect power-saver` | Setter profilen for tilstanden du er i akkurat nå |
| `omarchy powerprofiles set battery power-saver` | Setter profilen for en tilstand med navn, uten å koble fra noe |

Uansett hva du velger, er det det du får tilbake neste gang du er i den tilstanden.

På en maskin med svært lite minne, eller en som skal gi alt den har til én enkelt jobb, kan du kjøre Omarchy helt uten topplinje, paneler og animasjoner. Se [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Slå hvilemodus av og på

Hvilemodus finnes i systemmenyen, under _System_ i Omarchy-menyen eller på `Super + Esc`. Å lukke lokket på en bærbar på batteri setter den også i hvilemodus (se [skjermer](34-monitors.md#extending-and-mirroring-laptop-displays) for hva lokket gjør når du er koblet til strøm).

Hvis hvilemodus ikke fungerer konsekvent på maskinen din, kjører du `omarchy toggle suspend` i terminalen for å skjule alternativet fra systemmenyen. Den samme kommandoen bringer det tilbake.

### Slå dvalemodus av og på

Dvalemodus er ikke satt opp før du ber om det:

1. Sørg for at du har diskplassen. Dvalemodus oppretter et `/swap`-volum på oppstartsdisken din på størrelse med RAM-en din, så på en 32GB maskin trenger du alltid 32GB+ ledig til det.
2. Kjør `omarchy hibernation setup` i terminalen.
3. Se etter dvalealternativet i systemmenyen (_System_ eller `Super + Esc`), og se om det fungerer konsekvent på systemet ditt.

Hvis det ikke gjør det, fjerner du det igjen med `omarchy hibernation remove`.

Dvalemodus fungerer med begge oppstartslasterne (systemd-boot eller Limine), men ikke mens [Secure Boot](49-security.md#secure-boot) er på, og den er ikke tilgjengelig på Apple Silicon Macs.

### NVIDIA DGX Spark og andre GB10-maskiner

På NVIDIA GB10-maskiner, som DGX Spark og ASUS Ascent GX10, er hvilemodus og dvalemodus slått av, slik de er i NVIDIA's DGX OS, fordi søvn ennå ikke har vist seg å fungere på den maskinvaren. Vekslebryteren for hvilemodus og oppsettet av dvalemodus gjelder ikke der.

For å slå søvn på igjen likevel, fjern `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` med `sudo rm`. Da kommer hvilemodus tilbake til menyen, og dvalemodus kan settes opp som på andre maskiner. Å kjøre `sudo omarchy apply hardware --install-user "$USER"` legger filen tilbake.
