# Nettverk

For å komme på Wi-Fi klikker du på nettverksikonet i [topplinjen](09-the-top-bar.md) eller trykker på `Super + Ctrl + N`. Det panelet søker etter Wi-Fi-nettverk, viser signalstyrke og kobler til. Ethernet trenger ikke noe som helst: koble det til, så virker det.

Hvis du heller vil bli i terminalen, gir `nmtui` deg de samme kontrollene, og det finnes også en kommandogruppe, `omarchy network`, som er omtalt [nedenfor](#networking-from-the-terminal). Bak alt sammen ligger NetworkManager, den vanlige nettverkstjenesten på Linux.

## Slik logger du på Wi-Fi på hoteller og flyplasser

Hoteller, flyplasser og kaféer lar deg ofte bli med på Wi-Fi-nettverket deres, men blokkerer internett til du har logget på eller godtatt vilkårene deres på en nettside. Omarchy merker når et nettverk gjør dette.

1. Koble til nettverket som vanlig fra nettverkspanelet (`Super + Ctrl + N`).
2. Nettverket er merket _Pålogging kreves_, og panelet viser en knapp med teksten _Logg på nettverket_. Klikk på den.
3. Påloggingssiden til nettverket åpnes i et lite flytende vindu. Logg på eller godta vilkårene.
4. Vinduet lukker seg av seg selv når du er på nett.

Hvis du bruker en [Tailscale](#tailscale)-utgangnode, setter Omarchy den på pause mens du logger på, ettersom påloggingssiden ikke kan nås gjennom tunnelen, og slår den samme utgangsnoden på igjen når du er på nett. Et varsel forteller deg når det gjør begge deler.

Hvis panelet i stedet sier _Begrenset internettilgang_, har nettverket ingen påloggingsside å tilby. Det er tilkoblet, men internett bak det svarer ikke.

## Slik deler du Wi-Fi-en din

I stedet for å lese et langt passord høyt kjører du _Oppsett > Nettverk > QR-kode_ i Omarchy-menyen (`Super + Space`) mens du er på Wi-Fi. Det setter en QR-kode på skjermen som et hvilket som helst telefonkamera kan skanne for å bli med. Det er en av de tingene du kommer til å bruke mer enn du skulle tro, når du først vet at den er der.

Hvis du faktisk trenger selve passordet, skriver `omarchy network password <interface>` det ut.

## Wi-Fi på jobb og universitet

For eduroam eller Wi-Fi på jobben følger du institusjonens oppsettinstruksjoner for Linux. Bruk tilkoblingsprofilen den oppgir, eller konfigurer autentiseringsmetoden, det klarerte sertifikatet og servernavnet den angir, i NetworkManager.

Nettverkspanelet i Omarchy og Wi-Fi-kommandoen i det kan opprette en PEAP/MSCHAPv2-profil fra et brukernavn og en passordfrase. Begge lar innstillingene for serversertifikat stå tomme, så datamaskinen din kan ikke verifisere at nettverket tilhører institusjonen din.

## Skjulte nettverk

Et nettverk som ikke kringkaster navnet sitt, vil ikke stå på listen, så du blir med på det ved navn fra terminalen:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Hvis du blir bedt om det, skriver du inn Wi-Fi-passordet. NetworkManager lagrer tilkoblingen til neste gang.

## En statisk IP på Ethernet

Ethernet får adressen automatisk. Hvis du trenger en fast en, for eksempel til en server eller et nettverk uten DHCP, setter du den fra terminalen:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` gjenoppretter automatisk adressering, og `omarchy network ethernet status` viser koblingshastigheten og gjeldende adresse. Hvis du setter DNS med `--dns`, beholder den kablede profilen den innstillingen. For å gjenopprette automatisk DNS på hele systemet velger du _Oppsett > Nettverk > DNS > DHCP_.

## Nettverk fra terminalen

Alt nettverkspanelet gjør, har en kommando, og det er også det agenten din bruker:

| Kommando | Hva den gjør |
| --- | --- |
| `omarchy network wifi status` | Radio, tilkobling, signal, bånd og IP |
| `omarchy network wifi list --rescan` | Nettverk i nærheten (`--known` for lagrede) |
| `omarchy network wifi connect <ssid>` | Bli med på et nettverk |
| `omarchy network wifi disconnect` | Forlat gjeldende nettverk |
| `omarchy network wifi forget <ssid>` | Slett et lagret nettverk |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi-radioen |
| `omarchy network ethernet status` | Kablede grensesnitt, koblingshastighet og IP |
| `omarchy network ethernet static`, `dhcp` | Fast eller automatisk adresse |

Legg til `--json` på de fleste av dem for å få utdata et skript kan lese.

## DNS

Omarchy bruker den DNS-en nettverket ditt deler ut over DHCP. Du kan overstyre det for hele maskinen under _Oppsett > Nettverk > DNS_, der Cloudflare og Google er ett klikk unna. Velg _Egendefinert_ for å skrive inn dine egne servere.

Fra terminalen skriver `omarchy dns` ut gjeldende leverandør, og `omarchy dns Cloudflare` setter en.

## Slik låser du Wi-Fi-båndet

Hvis ruteren din legger 2.4GHz, 5GHz og 6GHz på samme nettverksnavn, henger den bærbare datamaskinen din seg noen ganger fast på det trege. `omarchy network band` viser hvilket bånd du er på, og `omarchy network band 5` låser det. Bruk `auto` for å la den velge igjen.

Dette låser båndet i stedet for et bestemt tilgangspunkt, så du fortsetter å roame mellom AP-er som vanlig.

## Hvor raskt er det?

_Utløser > Hastighetstest > Test av nettverkshastighet_ måler den faktiske opp- og nedhastigheten din med et par urskiver. Fra terminalen er det `omarchy network speedtest down` eller `up`. Den måler mot Omarchys egen tjeneste og teller bare sine egne testoverføringer, så andre nedlastinger som kjører samtidig, kan gjøre resultatet tregere, men blir ikke lagt til i det. (Det ligger en hastighetstest for disk ved siden av den i den menyen, hvis du tester den andre flaskehalsen.)

## Slik gir du datamaskinen et nytt navn

Navnet på datamaskinen din er det andre maskiner ser på nettverket og i Tailscale. Du valgte det under oppsettet, og du endrer det med _Oppsett > Nettverk > Vertsnavn_ i Omarchy-menyen, eller `omarchy setup hostname workshop` i en terminal.

Et navn kan bruke bokstaver, tall og bindestreker, opptil 63 tegn, og kan ikke starte eller slutte med en bindestrek.

## Brannmuren

Brannmuren er på som standard og blokkerer all innkommende trafikk, med ett unntak: port 53317, så fildeling med LocalSend (se [GUI-er](20-guis.md)) virker rett ut av boksen.

SSH, for å logge på denne maskinen eksternt, er av til du slår det på med _Oppsett > Sikkerhet > SSH > Tillat SSH-innlogging_, som starter tjenesten, åpner port 22 med hastighetsbegrensning mot brute force og autoriserer en nøkkel. Docker er også låst ned, så containere ikke kan eksponere seg selv for verden ved et uhell. Se [sikkerhet](49-security.md#the-firewall) for hele historien.

## Tailscale

[Tailscale](https://tailscale.com/) er et mesh-VPN som gjør det enkelt og sikkert å nå alle datamaskinene og serverne dine over internett. Installer det med _Installer > Tjeneste > Tailscale_.

Det gir deg et Tailscale-panel i topplinjen, som kobler til og fra tailnet-et ditt (Tailscales navn på det private nettverket ditt av maskiner), bytter konto og velger en utgangnode. Både dine egne maskiner og Mullvad-regioner vises på den listen.

Panelet lar deg også bla gjennom maskinene dine, og det er der Taildrop, Tailscales funksjon for å sende filer, bor:

| Tast | På den valgte maskinen |
| --- | --- |
| `s` | Send den filer |
| `c` | Kopier IP-en dens |
| `n` | Kopier navnet dens |
| `d` | Kopier det fulle DNS-navnet dens |

Terminalekvivalenten er `omarchy tailscale send <machine> [file...]`. Filer som sendes til deg, lander automatisk i `~/Downloads`, og varselet som melder om at noe har kommet, venter til du klikker det åpent eller avviser det, så en fil som dukker opp mens du er borte, fortsatt er der når du kommer tilbake.

Når du installerer det, legges det også til en webapp for administrasjonskonsollen til Tailscale.

### Slik når du et annet tailnet

Tailscale er på ett tailnet om gangen, så for å nå jobmaskiner fra hjemme-tailnet-et ditt må du bytte frem og tilbake. En bro sparer deg for det. Velg den andre tilkoblingen i Tailscale-panelet og trykk på `b` (eller broknappen i det), logg på den i nettleseren, så svarer maskinene i det over ssh på `<machine>.<tailnet>.local` mens Tailscale blir der den er:

```
ssh server.example.com.local
```

Det dekker alt som går gjennom ssh, som git, rsync, scp og eksterne terminaler. Nettstedene i det åpnes i Chromium, Chrome og Brave under sine egne navn, som `https://server.example.com` eller `ts.net`-navnet til maskinen, når nettleseren starter på nytt etter broopprettelsen, noe Omarchy tilbyr å gjøre for deg. Mens broen er nede, kobler de nettstedene seg til direkte, så de fortsatt åpnes når Tailscale selv er på det tailnet-et. Broen dukker opp i det andre tailnet-et som en maskin for seg selv, oppkalt etter denne med `-bridge` på slutten, og den starter igjen ved hver innlogging til du trykker på `b` en gang til. Det logger den ut, noe som etterlater den på maskinlisten til det andre tailnet-et som frakoblet til noen fjerner den i administrasjonskonsollen. Maskinene i det dukker også opp under Maskiner i panelet, med navnet ssh når dem på, og Taildrop virker begge veier med dine egne enheter der: send dem filer fra panelet, og det de sender til broen, lander i `~/Downloads` som alt annet. Terminalekvivalenten er `omarchy tailscale bridge add|remove|list`.

## Andre VPN-er

Tailscale og NordVPN har installasjonsprogrammer under _Installer > Tjeneste_ (se [kommersielle apper og tjenester](22-commercial-apps-services.md)). For en VPN arbeidsgiveren eller leverandøren din gir deg som en konfigurasjonsfil, bruker du NetworkManager direkte fra terminalen. Nettverkspanelet viser ikke VPN-tilkoblinger, så å slå dem på og av skjer der også.

**WireGuard** trenger ikke noe installert. Med `.conf`-filen du fikk:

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

`--ask` ber om brukernavn og passord hvis VPN-et vil ha dem. `nmtui` kan også slå begge typene på og av, under _Aktiver en tilkobling_.

## Når det slutter å virke

Før du starter på nytt, prøver du å starte den delen som krangler, på nytt for seg selv: _Oppdater > Maskinvare > Wi-Fi_ i Omarchy-menyen. Se [feilsøking](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

For å sjekke om Wi-Fi- og Bluetooth-maskinvaren virker i det hele tatt kjører du `omarchy rollcall`. Se [virker all maskinvaren min?](50-troubleshooting.md#is-all-my-hardware-working).
