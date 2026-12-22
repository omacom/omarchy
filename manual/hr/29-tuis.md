# Terminalske aplikacije

TUI (terminalsko korisničko sučelje) je aplikacija preko cijelog zaslona koja radi unutar terminala i njome se upravlja s tipkovnice. Omarchy se oslanja na njih jer su brze, prate vašu temu i rade jednako preko SSH-a. Ovo su one koje dolaze instalirane.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) je divna alternativa nečemu poput aplikacije GitHub Desktop, a radi unutar terminala.

Možete ga pokrenuti izravno tako da odete u bilo koji direktorij kojim upravlja Git i pokrenete `lazygit`. Ili ga možete pokrenuti unutar [Neovim](30-neovim.md) gdje se može pokrenuti s `Space G G`.

Između različitih okana skačete pomoću `Tab`. U oknu Files datoteke za staging odabirete pomoću `Space`, a zatim možete stvoriti novi commit pomoću `c`. Sve dostupne naredbe možete vidjeti pomoću `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) je prekrasan upravitelj resursa koji prikazuje potrošnju memorije, CPU-a, diska i mreže. Također navodi sve aktivne procese i omogućuje vam da njima upravljate.

Omarchy ga naziva Activity Monitor (Task Manager, ako dolazite s Windowsa), a pokrećete ga iz pokretača aplikacija ili pritiskom na `Super + Shift + T`. Otvara se kao plutajući prozor, koji tipkama `Super + T` možete prebaciti u popločani raspored.

## Herdr

[Herdr](https://herdr.dev) je upravitelj radnih prostora u terminalu napravljen za pokretanje [agenata](32-ai.md) za kodiranje. Daje vam radne prostore, kartice i okna te ih sve održava pokrenutima u trajnoj sesiji iz koje se možete odvojiti i kojoj se kasnije možete vratiti, slično kao [Tmux](25-terminal.md#tmux).

Pokrećete ga (ili se ponovno povezujete na postojeću sesiju) iz pokretača aplikacija ili pomoću `Super + Ctrl + Return`. Omarchy isporučuje Herdr konfiguraciju koja odražava njegovu Tmux konfiguraciju, pa je i ovdje prefiksna tipka `Ctrl + Space`. Sve tipkovne prečace možete pregledati pomoću `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) prikazuje informacije o sustavu, poput verzije kernela, vremena rada, teme, CPU-a, memorije i još mnogo toga. Nasljednik je popularnog alata neofetch.

Omarchy je to zapakirao kao _Sustav > O sustavu_ u izborniku Omarchy (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) je retro terminalski reproduktor glazbe inspiriran Winampom 2.x, zajedno s ugrađenim radijskim postajama za lo-fi beatove. Pokrenite ga pomoću `Super + Shift + Alt + M` ili iz izbornika Omarchy pod _Aplikacije_. Pritisnite `?` za potpuni popis tipki.

## Što je s Wi-Fi-jem i Bluetoothom?

Nećete pronaći TUI-je za Wi-Fi i Bluetooth. Ti poslovi pripadaju panelima u [gornjoj traci](09-the-top-bar.md#the-panels). Kliknite ikonu Wi-Fi u gornjoj traci (ili pritisnite `Super + Ctrl + N`) da biste vidjeli mreže i povezali se, a kliknite ikonu Bluetooth (ili pritisnite `Super + Ctrl + B`) za uparivanje i povezivanje uređaja. Više pogledajte u [umrežavanju](36-networking.md).

## Dodavanje vlastitih

Svaki terminalski program može dobiti potpuni tretman aplikacije. Idite na _Instaliraj > TUI_ u izborniku Omarchy (`Super + Space`), dajte mu ime, naredbu za pokretanje, stil prozora i ikonu i pojavit će se u pokretaču aplikacija kao i svaka druga aplikacija. Ponovno ga možete ukloniti pod _Ukloni > TUI_.
