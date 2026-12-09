# Nettverk

For å komme deg på Wi-Fi klikker du på nettverksikonet i [topplinjen](09-the-top-bar.md) eller trykker `Super + Ctrl + N`. Det panelet søker etter Wi-Fi-nettverk, viser signalstyrke og kobler til. Ethernet trenger ingenting i det hele tatt: koble det til, så virker det.

Hvis du heller vil bli i terminalen, gir `nmtui` deg de samme kontrollene, og det finnes en `omarchy network`-kommandogruppe også, dekket [nedenfor](#networking-from-the-terminal). Bak alt sammen ligger NetworkManager, standardtjenesten for nettverk på Linux.

## Innlogging på Wi-Fi på hotell og flyplass

Hoteller, flyplasser og kafeer lar deg ofte koble til Wi-Fi-et deres, men blokkerer internett til du har logget inn eller godtatt vilkårene deres på en nettside. Omarchy merker når et nettverk gjør dette.

1. Koble til nettverket som vanlig fra nettverkspanelet (`Super + Ctrl + N`).
2. Nettverket er merket _Innlogging kreves_, og panelet viser en _Logg inn på nettverk_-knapp. Klikk på den.
3. Innloggingssiden til nettverket åpnes i et lite flytende vindu. Logg inn eller godta vilkårene.
4. Vinduet lukker seg av seg selv når du er på nett.

Hvis du bruker en [Tailscale](#tailscale) exit node, setter Omarchy den på pause mens du logger inn, siden innloggingssiden ikke kan nås gjennom tunnelen, og slår den samme exit node-en på igjen når du er på nett. Et varsel forteller deg når den gjør begge deler.

Hvis panelet i stedet sier _Begrenset internettilgang_, har ikke nettverket noen innloggingsside å tilby. Det er tilkoblet, men internett bak det svarer ikke.

## Deling av Wi-Fi-et ditt

I stedet for å lese et langt passord høyt kjører du _Oppsett > Nettverk > QR Code_ i Omarchy-menyen (`Super + Space`) mens du er på Wi-Fi. Det setter en QR-kode på skjermen som et hvilket som helst telefonkamera kan skanne for å koble til. Det er en av de tingene du kommer til å bruke mer enn du skulle tro, når du først vet at den er der.

Hvis du faktisk trenger selve passordet, skriver `omarchy network password <interface>` det ut.

## Wi-Fi på jobb og universitet

For eduroam eller Wi-Fi på jobb følger du institusjonens oppsettinstruksjoner for Linux. Bruk tilkoblingsprofilen den gir, eller sett opp autentiseringsmetoden, det betrodde sertifikatet og servernavnet den oppgir, i NetworkManager.

Nettverkspanelet i Omarchy og Wi-Fi-kommandoen til det kan opprette en PEAP/MSCHAPv2-profil fra et brukernavn og en passfrase. Begge lar innstillingene for serversertifikat stå tomme, så datamaskinen din ikke kan verifisere at nettverket tilhører institusjonen din.

## Skjulte nettverk

Et nettverk som ikke kringkaster navnet sitt, vil ikke stå i listen, så du kobler til det med navn fra terminalen:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Hvis du blir bedt om det, skriver du inn Wi-Fi-passordet. NetworkManager lagrer tilkoblingen til neste gang.

## En statisk IP på Ethernet

Ethernet får adressen sin automatisk. Hvis du trenger en fast en, for eksempel til en server eller et nettverk uten DHCP, setter du den fra terminalen:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` gjenoppretter automatisk adressering, og `omarchy network ethernet status` viser koblingshastigheten og gjeldende adresse. Hvis du setter DNS med `--dns`, beholder den kablede profilen den innstillingen. For å gjenopprette automatisk DNS på tvers av systemet velger du _Oppsett > Nettverk > DNS > DHCP_.

## Nettverk fra terminalen

Alt nettverkspanelet gjør, har en kommando, som også er det agenten din bruker:

| Kommando | Hva den gjør |
| --- | --- |
| `omarchy network wifi status` | Radio, tilkobling, signal, bånd og IP |
| `omarchy network wifi list --rescan` | Nettverk i nærheten (`--known` for lagrede) |
| `omarchy network wifi connect <ssid>` | Koble til et nettverk |
| `omarchy network wifi disconnect` | Forlat gjeldende nettverk |
| `omarchy network wifi forget <ssid>` | Slett et lagret nettverk |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi-radioen |
| `omarchy network ethernet status` | Kablede grensesnitt, koblingshastighet og IP |
| `omarchy network ethernet static`, `dhcp` | Fast eller automatisk adresse |

Legg til `--json` på de fleste av dem for utdata et skript kan lese.

## DNS

Omarchy bruker den DNS-en nettverket ditt deler ut over DHCP. Du kan overstyre den for hele maskinen under _Oppsett > Nettverk > DNS_, der Cloudflare og Google er ett klikk unna. Velg _Egendefinert_ for å skrive inn dine egne servere.

Fra terminalen skriver `omarchy dns` ut gjeldende leverandør, og `omarchy dns Cloudflare` setter en.

## Å låse Wi-Fi-båndet

Hvis ruteren din legger 2.4GHz, 5GHz og 6GHz på samme nettverksnavn, kommer den bærbare datamaskinen din noen ganger til å henge fast på det trege. `omarchy network band` viser hvilket bånd du er på, og `omarchy network band 5` låser det. Bruk `auto` for å la den velge igjen.

Dette låser båndet i stedet for et bestemt tilgangspunkt, så du fortsetter å roame mellom AP-er som normalt.

## Hvor raskt er det?

_Utløser > Hastighetstest > Nettverkshastighetstest_ måler den faktiske opp- og nedhastigheten din med et par visere. Fra terminalen er det `omarchy network speedtest down` eller `up`. Den måler mot Omarchys egen tjeneste og teller bare sine egne testoverføringer, så andre nedlastinger som kjører samtidig, kan gjøre resultatet tregere, men blir ikke lagt til det. (Det ligger en diskhastighetstest ved siden av den i den menyen, hvis du måler den andre flaskehalsen.)

## Å gi datamaskinen nytt navn

Navnet på datamaskinen din er det andre maskiner ser på nettverket og i Tailscale. Du valgte det under oppsettet, og du endrer det med _Oppsett > Nettverk > Vertsnavn_ i Omarchy-menyen, eller `omarchy setup hostname workshop` i en terminal.

Et navn kan bruke bokstaver, tall og bindestreker, opptil 63 tegn, og kan ikke starte eller slutte med en bindestrek.

## Brannmuren

Brannmuren er på som standard og blokkerer all innkommende trafikk, med ett unntak: port 53317, så fildeling med LocalSend (se [GUI-er](20-guis.md)) virker rett ut av boksen.

SSH, for å logge inn på denne maskinen eksternt, er av til du slår den på med _Oppsett > Sikkerhet > SSH > Tillat SSH-innlogginger_, som starter tjenesten, åpner port 22 med hastighetsbegrensning mot brute force og autoriserer en nøkkel. Docker er også låst ned, så containere ikke ved et uhell kan eksponere seg for verden. Se [sikkerhet](49-security.md#the-firewall) for hele historien.

## Tailscale

[Tailscale](https://tailscale.com/) er et mesh VPN som gjør det enkelt og sikkert å nå alle datamaskinene og serverne dine over internett. Installer den med _Installer > Tjeneste > Tailscale_.

Det gir deg et Tailscale-panel i topplinjen, som kobler til og fra tailnet-et ditt (Tailscales navn på det private nettverket ditt av maskiner), bytter konto og velger en exit node. Både dine egne maskiner og Mullvad-regioner vises i den listen.

Panelet lar deg også bla gjennom maskinene dine, og det er der Taildrop, Tailscales fildeling, bor:

| Tast | På den valgte maskinen |
| --- | --- |
| `s` | Send filer til den |
| `c` | Kopier IP-en dens |
| `n` | Kopier navnet dens |
| `d` | Kopier det fullstendige DNS-navnet dens |

Tilsvarende i terminalen er `omarchy tailscale send <machine> [file...]`. Filer som sendes til deg, lander automatisk i `~/Downloads`, og varselet som kunngjør en ankomst, venter til du klikker det åpent eller avviser det, så en fil som dukker opp mens du er borte, fortsatt er der når du kommer tilbake.

Når du installerer den, legges det også til en webapp for administrasjonskonsollen til Tailscale.

## Andre VPN-er

Tailscale og NordVPN har installasjonsprogrammer under _Installer > Tjeneste_ (se [kommersielle apper og tjenester](22-commercial-apps-services.md)). For en VPN arbeidsgiveren eller leverandøren din gir deg som en konfigurasjonsfil, bruker du NetworkManager direkte fra terminalen. Nettverkspanelet lister ikke VPN-tilkoblinger, så å slå dem på og av skjer der også.

**WireGuard** trenger ingenting installert. Med `.conf`-filen du fikk:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Tilkoblingen er oppkalt etter filen. NetworkManager aktiverer automatisk tilkobling for den importerte tunnelen. For en tilkobling du vil starte for hånd, kjører du `nmcli connection modify work connection.autoconnect no`. Hold den opprinnelige konfigurasjonsfilen privat, fordi den inneholder den private nøkkelen din.

**OpenVPN** trenger først programtillegget til NetworkManager, som ikke er forhåndsinstallert:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` ber om brukernavn og passord hvis VPN-en vil ha dem. `nmtui` kan også slå begge typer på og av, under _Aktiver en tilkobling_.

## Når det slutter å virke

Før du starter på nytt, prøv å starte den delen som krangler, på nytt for seg selv: _Oppdater > Maskinvare > Wi-Fi_ i Omarchy-menyen. Se [feilsøking](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

For å sjekke om Wi-Fi- og Bluetooth-maskinvaren virker i det hele tatt, kjører du `omarchy rollcall`. Se [virker all maskinvaren min?](50-troubleshooting.md#is-all-my-hardware-working).
