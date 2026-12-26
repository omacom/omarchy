# Nettverk

For å komme på Wi-Fi klikker du på nettverksikonet i [toppbaren](09-the-top-bar.md) eller trykker `Super + Ctrl + N`. Det panelet søker etter Wi-Fi-nettverk, viser signalstyrke og kobler til. Ethernet trenger ingenting i det hele tatt: plugg den inn, så fungerer det.

Hvis du heller vil bli i terminalen, gir `nmtui` deg de samme kontrollene, og det finnes også en kommandogruppe for `omarchy network`, omtalt [nedenfor](#networking-from-the-terminal). Bak det hele står NetworkManager, den vanlige nettverkstjenesten på Linux.

## Logge på Wi-Fi på hotell og flyplass

Hoteller, flyplasser og kaféer lar deg ofte bli med i Wi-Fi-et deres, men blokkerer internett til du har logget på eller godtatt vilkårene deres på en nettside. Omarchy merker når et nettverk gjør dette.

1. Koble til nettverket som vanlig fra nettverkspanelet (`Super + Ctrl + N`).
2. Nettverket er merket _Pålogging påkrevd_, og panelet viser en knapp kalt _Logg på nettverk_. Klikk på den.
3. Nettverkets påloggingsside åpnes i et lite flytende vindu. Logg på eller godta vilkårene.
4. Vinduet lukker seg selv når du er på nett.

Hvis du bruker en [Tailscale](#tailscale)-utgangsnod, setter Omarchy den på pause mens du logger på, siden påloggingssiden ikke kan nås gjennom tunnelen, og slår den samme utgangsnoden på igjen når du er på nett. Et varsel forteller deg når den gjør begge deler.

Hvis panelet i stedet sier _Begrenset internettilgang_, har nettverket ingen påloggingsside å tilby. Det er tilkoblet, men internettet bak det svarer ikke.

## Dele Wi-Fi-et ditt

I stedet for å lese et langt passord høyt, kjører du _Oppsett > Nettverk > QR Code_ i Omarchy-menyen (`Super + Space`) mens du er på Wi-Fi. Det setter en QR-kode på skjermen som ethvert telefonkamera kan skanne for å bli med. Det er en av de tingene du kommer til å bruke mer enn du skulle tro når du først vet at den finnes.

Hvis du faktisk trenger selve passordet, skriver `omarchy network password <interface>` det ut.

## Wi-Fi på jobb og universitet

For eduroam eller Wi-Fi på jobb følger du instruksjonene for Linux-oppsett fra institusjonen din. Bruk tilkoblingsprofilen den gir deg, eller konfigurer autentiseringsmetoden, det klarerte sertifikatet og servernavnet den oppgir, i NetworkManager.

Nettverkspanelet i Omarchy og Wi-Fi-kommandoen kan lage en PEAP/MSCHAPv2-profil fra et brukernavn og en passordfrase. Begge lar innstillingene for serversertifikatet stå tomme, så datamaskinen din ikke kan bekrefte at nettverket tilhører institusjonen din.

## Skjulte nettverk

Et nettverk som ikke kringkaster navnet sitt, står ikke i listen, så du blir med i det ved navn fra terminalen:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Hvis du blir bedt om det, skriver du inn Wi-Fi-passordet. NetworkManager lagrer tilkoblingen til neste gang.

## En statisk IP på Ethernet

Ethernet får adressen sin automatisk. Hvis du trenger en fast en, for eksempel til en server eller et nettverk uten DHCP, setter du den fra terminalen:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` gjenoppretter automatisk adressering, og `omarchy network ethernet status` viser lenkehastigheten og den gjeldende adressen. Hvis du setter DNS med `--dns`, beholder den kablede profilen den innstillingen. For å gjenopprette automatisk DNS på tvers av hele systemet velger du _Oppsett > Nettverk > DNS > DHCP_.

## Nettverk fra terminalen

Alt nettverkspanelet gjør, har en kommando, som også er det agenten din bruker:

| Command | What it does |
| --- | --- |
| `omarchy network wifi status` | Radio, tilkobling, signal, bånd og IP |
| `omarchy network wifi list --rescan` | Nettverk i nærheten (`--known` for lagrede) |
| `omarchy network wifi connect <ssid>` | Bli med i et nettverk |
| `omarchy network wifi disconnect` | Forlat det gjeldende nettverket |
| `omarchy network wifi forget <ssid>` | Slett et lagret nettverk |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi-radioen |
| `omarchy network ethernet status` | Kablede grensesnitt, lenkehastighet og IP |
| `omarchy network ethernet static`, `dhcp` | Fast eller automatisk adresse |

Legg til `--json` på de fleste av dem for utdata som et skript kan lese.

## DNS

Omarchy bruker den DNS-en nettverket ditt deler ut over DHCP. Du kan overstyre det for hele maskinen under _Oppsett > Nettverk > DNS_, der Cloudflare og Google er ett klikk unna. Velg _Egendefinert_ for å skrive inn dine egne servere.

Fra terminalen skriver `omarchy dns` ut den gjeldende leverandøren, og `omarchy dns Cloudflare` setter en.

## Låse Wi-Fi-båndet

Hvis ruteren din legger 2.4GHz, 5GHz og 6GHz på samme nettverksnavn, kommer den bærbare din noen ganger til å henge fast på det trege. `omarchy network band` viser hvilket bånd du er på, og `omarchy network band 5` låser det. Bruk `auto` for å la den velge igjen.

Dette låser båndet snarere enn et bestemt tilgangspunkt, så du fortsetter å roame mellom AP-er som normalt.

## Hvor raskt er det?

_Utløser > Hastighetstest > Nettverk_ måler den faktiske hastigheten din opp og ned med et par visere. Fra terminalen er det `omarchy network speedtest down` eller `up`. Den måler mot Omarchys egen tjeneste og teller bare sine egne testoverføringer, så andre nedlastinger som kjører samtidig, kan gjøre resultatet tregere, men legges ikke til det. (Det ligger en test av diskhastighet ved siden av den i den menyen, hvis du tester den andre flaskehalsen.)

## Gi datamaskinen nytt navn

Navnet på datamaskinen din er det andre maskiner ser på nettverket og i Tailscale. Du valgte det under oppsettet, og du endrer det med _Oppsett > Nettverk > Vertsnavn_ i Omarchy-menyen, eller `omarchy setup hostname workshop` i en terminal.

Et navn kan bruke bokstaver, tall og bindestreker, opptil 63 tegn, og kan ikke starte eller slutte med en bindestrek.

## Brannmuren

Brannmuren er på som standard og blokkerer all innkommende trafikk, med ett unntak: port 53317, så fildeling med LocalSend (se [GUI-er](20-guis.md)) fungerer rett ut av boksen.

SSH, for å logge på denne maskinen eksternt, er av til du slår det på med _Oppsett > Sikkerhet > SSH > Tillat pålogginger_, som starter tjenesten, åpner port 22 med begrensning mot brute force og autoriserer en nøkkel. Docker er også låst ned, så containere ikke ved et uhell kan eksponere seg selv for verden. Se [sikkerhet](49-security.md#the-firewall) for hele historien.

## Tailscale

[Tailscale](https://tailscale.com/) er et mesh VPN som gjør det enkelt og sikkert å nå alle datamaskinene og serverne dine over internett. Installer det med _Installer > Tjeneste > Tailscale_.

Det gir deg et Tailscale-panel i toppbaren, som kobler tailnet-et ditt til og fra (Tailscales navn på det private nettverket ditt av maskiner), bytter konto og velger en utgangsnod. Både dine egne maskiner og Mullvad-regioner dukker opp i den listen.

Panelet lar deg også bla gjennom maskinene dine, og det er der Taildrop, Tailscales filsending, holder til:

| Key | On the selected machine |
| --- | --- |
| `s` | Send filer til den |
| `c` | Kopier IP-en dens |
| `n` | Kopier navnet dens |
| `d` | Kopier det fullstendige DNS-navnet dens |

Terminaltilsvaret er `omarchy tailscale send <machine> [file...]`. Filer som sendes til deg, lander automatisk i `~/Downloads`, og varselet som kunngjør en ankomst, venter til du klikker det åpent eller avviser det, så en fil som dukker opp mens du er borte, fortsatt er der når du kommer tilbake.

Å installere det legger også til en webapp for administrasjonskonsollen til Tailscale.

### Nå et annet tailnet

Tailscale er på ett tailnet om gangen, så å nå jobbmaskiner fra hjemme-tailnet-et ditt innebærer å bytte frem og tilbake. En bro sparer deg for det. Velg den andre tilkoblingen i Tailscale-panelet og trykk `b` (eller broknappen dens), logg på den i nettleseren, og maskinene dens svarer over ssh på `<machine>.<tailnet>.local` mens Tailscale blir der den er:

```
ssh server.example.com.local
```

Det dekker alt som går gjennom ssh, som git, rsync, scp og eksterne terminaler. Git-fjernrepoer som `https://server.example.com/app.git` fungerer også, på standardporten. Nettstedene dens åpnes i Chromium, Chrome og Brave under sine egne navn, som `https://server.example.com` eller maskinens `ts.net`-navn, når nettleseren starter på nytt etter broingen, noe Omarchy tilbyr å gjøre for deg. Mens broen er nede, kobler de nettstedene seg til direkte, så de åpnes fortsatt når Tailscale selv er på det tailnet-et. Broen dukker opp i det andre tailnet-et som en egen maskin, oppkalt etter denne med `-bridge` på slutten, og den starter igjen ved hver pålogging til du trykker `b` en gang til. Det logger den ut, noe som etterlater den som frakoblet i maskinlisten til det andre tailnet-et til noen fjerner den i administrasjonskonsollen. Maskinene dens dukker også opp under Maskiner i panelet, under navnet ssh når dem på, og Taildrop fungerer med dine egne enheter der i begge retninger: send dem filer fra panelet, og det de sender til broen, lander i `~/Downloads` som alt annet. Terminaltilsvaret er `omarchy tailscale bridge add|remove|list`.

## Andre VPN-er

Tailscale og NordVPN har installasjonsprogrammer under _Installer > Tjeneste_ (se [kommersielle apper og tjenester](22-commercial-apps-services.md)). For et VPN som arbeidsgiveren eller leverandøren din gir deg som en konfigurasjonsfil, bruker du NetworkManager direkte fra terminalen. Nettverkspanelet viser ikke VPN-tilkoblinger, så det å slå dem på og av skjer der også.

**WireGuard** trenger ingenting installert. Med `.conf`-filen du fikk:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Tilkoblingen får navn etter filen. NetworkManager aktiverer automatisk tilkobling for den importerte tunnelen. For en tilkobling du vil starte for hånd, kjører du `nmcli connection modify work connection.autoconnect no`. Hold den opprinnelige konfigurasjonsfilen privat fordi den inneholder den private nøkkelen din.

**OpenVPN** trenger først plugin-en til NetworkManager, som ikke er forhåndsinstallert:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` ber om brukernavnet og passordet hvis VPN-et vil ha dem. `nmtui` kan også slå begge typene på og av, under _Aktiver en tilkobling_.

## Når det slutter å fungere

Før du starter på nytt, prøver du å starte den plagsomme delen på nytt for seg selv: _Oppdater > Maskinvare > Wi-Fi_ i Omarchy-menyen. Se [feilsøking](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

For å sjekke om maskinvaren for Wi-Fi og Bluetooth fungerer i det hele tatt, kjører du `omarchy rollcall`. Se [fungerer all maskinvaren min?](50-troubleshooting.md#is-all-my-hardware-working).
