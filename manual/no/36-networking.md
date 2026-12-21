# Nettverk

For å komme på Wi-Fi klikker du på nettverksikonet i [topplinjen](09-the-top-bar.md) eller trykker `Super + Ctrl + N`. Det panelet søker etter Wi-Fi-nettverk, viser signalstyrke og kobler til. Ethernet trenger du ikke gjøre noe med i det hele tatt: Bare koble til kabelen, så virker det.

Hvis du heller vil bli i terminalen, gir `nmtui` deg de samme kontrollene, og det finnes også en kommandogruppe, `omarchy network`, som er omtalt [nedenfor](#networking-from-the-terminal). Bak det hele står NetworkManager, den vanlige nettverkstjenesten på Linux.

## Logge på Wi-Fi på hotell og flyplass

Hoteller, flyplasser og kaféer lar deg ofte bli med på Wi-Fi-et deres, men blokkerer internett til du har logget på eller godtatt vilkårene deres på en nettside. Omarchy oppdager når et nettverk gjør dette.

1. Koble til nettverket som vanlig fra nettverkspanelet (`Super + Ctrl + N`).
2. Nettverket er merket _Innlogging kreves_, og panelet viser en knapp med _Logg på nettverk_. Klikk på den.
3. Innloggingssiden til nettverket åpnes i et lite flytende vindu. Logg på eller godta vilkårene.
4. Vinduet lukker seg av seg selv når du er på nett.

Hvis du bruker en utgangsnode i [Tailscale](#tailscale), setter Omarchy den på pause mens du logger på, siden innloggingssiden ikke kan nås gjennom tunnelen, og slår den samme utgangsnoden på igjen når du er på nett. Et varsel forteller deg når den gjør begge deler.

Hvis panelet i stedet sier _Begrenset internettilgang_, har nettverket ingen innloggingsside å tilby. Det er tilkoblet, men internett bak det svarer ikke.

## Dele Wi-Fi-et ditt

I stedet for å lese et langt passord høyt kan du kjøre _Oppsett > Nettverk > QR-kode_ i Omarchy-menyen (`Super + Space`) mens du er på Wi-Fi. Da får du opp en QR-kode på skjermen som et hvilket som helst mobilkamera kan skanne for å bli med. Det er en av de tingene du kommer til å bruke mer enn du skulle tro, når du først vet at den er der.

Hvis du faktisk trenger selve passordet, skriver `omarchy network password <interface>` det ut.

## Wi-Fi på jobb og universitet

For eduroam eller Wi-Fi på jobb følger du Linux-instruksjonene for oppsett fra institusjonen din. Bruk tilkoblingsprofilen den oppgir, eller konfigurer autentiseringsmetoden, det klarerte sertifikatet og servernavnet den oppgir, i NetworkManager.

Nettverkspanelet i Omarchy og Wi-Fi-kommandoen til Omarchy kan opprette en PEAP/MSCHAPv2-profil fra et brukernavn og en passfrase. Begge lar innstillingene for serversertifikat stå tomme, så datamaskinen din ikke kan kontrollere at nettverket tilhører institusjonen din.

## Skjulte nettverk

Et nettverk som ikke kringkaster navnet sitt, vil ikke stå i listen, så du blir med på det ved navn fra terminalen:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Hvis du blir bedt om det, skriver du inn Wi-Fi-passordet. NetworkManager lagrer tilkoblingen til neste gang.

## En statisk IP på Ethernet

Ethernet får adressen sin automatisk. Hvis du trenger en fast adresse, for eksempel til en server eller et nettverk uten DHCP, setter du den fra terminalen:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` gjenoppretter automatisk adressering, og `omarchy network ethernet status` viser koblingshastigheten og gjeldende adresse. Hvis du setter DNS med `--dns`, beholder den kablede profilen den innstillingen. For å gjenopprette automatisk DNS på hele systemet velger du _Oppsett > Nettverk > DNS > DHCP_.

## Nettverk fra terminalen

Alt nettverkspanelet gjør, finnes som en kommando, og det er også den agenten din bruker:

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

Legg til `--json` på de fleste av dem for å få utdata som et skript kan lese.

## DNS

Omarchy bruker den DNS-en nettverket ditt deler ut over DHCP. Du kan overstyre det for hele maskinen under _Oppsett > Nettverk > DNS_, der Cloudflare og Google er ett klikk unna. Velg _Egendefinert_ for å skrive inn dine egne servere.

Fra terminalen skriver `omarchy dns` ut gjeldende leverandør, og `omarchy dns Cloudflare` setter en leverandør.

## Låse Wi-Fi-båndet

Hvis ruteren din legger 2,4 GHz, 5 GHz og 6 GHz på samme nettverksnavn, kommer den bærbare datamaskinen din noen ganger til å henge fast på det trege båndet. `omarchy network band` viser hvilket bånd du er på, og `omarchy network band 5` låser det. Bruk `auto` for å la den velge igjen.

Dette låser båndet i stedet for et bestemt tilgangspunkt, så du fortsetter å veksle mellom tilgangspunkter som vanlig.

## Hvor raskt er det?

_Utløser > Hastighetstest > Nettverkshastighetstest_ måler den faktiske hastigheten din opp og ned med et par visere. Fra terminalen er det `omarchy network speedtest down` eller `up`. Den måler mot Omarchys egen tjeneste og teller bare sine egne testoverføringer, så andre nedlastinger som kjører samtidig, kan gjøre resultatet tregere, men blir ikke lagt til i det. (Det ligger en diskhastighetstest ved siden av den i den menyen, hvis du tester den andre flaskehalsen.)

## Endre navn på datamaskinen din

Navnet på datamaskinen din er det andre maskiner ser på nettverket og i Tailscale. Du valgte det under oppsettet, og du endrer det med _Oppsett > Nettverk > Vertsnavn_ i Omarchy-menyen, eller `omarchy setup hostname workshop` i en terminal.

Et navn kan bruke bokstaver, tall og bindestreker, opptil 63 tegn, og kan ikke starte eller slutte med en bindestrek.

## Brannmuren

Brannmuren er på som standard og blokkerer all innkommende trafikk, med ett unntak: port 53317, så LocalSend-fildeling (se [GUIs](20-guis.md)) virker rett ut av boksen.

SSH, for å logge på denne maskinen eksternt, er av til du slår det på med _Oppsett > Sikkerhet > SSH > Tillat SSH-innlogging_, som starter tjenesten, åpner port 22 med hastighetsbegrensning mot brute force, og godkjenner en nøkkel. Docker er også låst ned, så containere ikke ved et uhell kan eksponere seg for verden. Se [sikkerhet](49-security.md#the-firewall) for hele historien.

## Tailscale

[Tailscale](https://tailscale.com/) er et mesh-VPN som gjør det enkelt og sikkert å nå alle datamaskinene og serverne dine over internett. Installer det med _Installer > Tjeneste > Tailscale_.

Da får du et Tailscale-panel i topplinjen, som kobler tailnet-et ditt (Tailscales navn på det private nettverket ditt av maskiner) til og fra, bytter kontoer og velger en utgangsnode. Både dine egne maskiner og Mullvad-regioner dukker opp i den listen.

Panelet lar deg også bla gjennom maskinene dine, og det er der Taildrop, fildelingen i Tailscale, bor:

| Tast | På den valgte maskinen |
| --- | --- |
| `s` | Send filer til den |
| `c` | Kopier IP-en dens |
| `n` | Kopier navnet dens |
| `d` | Kopier det fulle DNS-navnet dens |

Tilsvarende i terminalen er `omarchy tailscale send <machine> [file...]`. Filer som sendes til deg, havner automatisk i `~/Downloads`, og varselet som kunngjør at noe har kommet, venter til du klikker det åpent eller avviser det, så en fil som dukker opp mens du er borte, fortsatt er der når du kommer tilbake.

Når du installerer det, får du også en webapp for administrasjonskonsollen til Tailscale.

### Nå et annet tailnet

Tailscale er på ett tailnet om gangen, så for å nå jobbmaskiner fra tailnet-et hjemme må du bytte frem og tilbake. En bro sparer deg for det. Velg den andre tilkoblingen i Tailscale-panelet og trykk `b` (eller broknappen til tilkoblingen), logg på den i nettleseren, og maskinene dens svarer over ssh på `<machine>.<tailnet>.local` mens Tailscale blir der den er:

```
ssh server.example.com.local
```

Det dekker alt som går gjennom ssh, som git, rsync, scp og eksterne terminaler. Git-remoter som `https://server.example.com/app.git` virker også, på standardporten. Nettstedene dens åpnes i Chromium, Chrome og Brave med sine egne navn, som `https://server.example.com` eller `ts.net`-navnet til maskinen, når nettleseren starter på nytt etter broopprettelsen, noe Omarchy tilbyr å gjøre for deg. Mens broen er nede, kobler de nettstedene seg til direkte, så de fortsatt åpnes når Tailscale selv er på det tailnet-et. Broen dukker opp i det andre tailnet-et som en egen maskin, oppkalt etter denne maskinen med `-bridge` på slutten, og den starter igjen ved hver innlogging til du trykker `b` en gang til. Da logges den ut, noe som etterlater den i maskinlisten til det andre tailnet-et som frakoblet til noen fjerner den i administrasjonskonsollen. Maskinene dens dukker også opp under Maskiner i panelet, med navnet ssh når dem på, og Taildrop virker med dine egne enheter der i begge retninger: Send dem filer fra panelet, og det de sender til broen, havner i `~/Downloads` som alt annet. Tilsvarende i terminalen er `omarchy tailscale bridge add|remove|list`.

## Andre VPN-er

Tailscale og NordVPN har installasjonsprogrammer under _Installer > Tjeneste_ (se [kommersielle apper og tjenester](22-commercial-apps-services.md)). For et VPN som arbeidsgiveren eller leverandøren din gir deg som en konfigurasjonsfil, bruker du NetworkManager direkte fra terminalen. Nettverkspanelet viser ikke VPN-tilkoblinger, så det å slå dem på og av skjer også der.

**WireGuard** trenger ingenting installert. Med `.conf`-filen du fikk:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Tilkoblingen er oppkalt etter filen. NetworkManager slår på automatisk tilkobling for den importerte tunnelen. For en tilkobling du vil starte for hånd, kjører du `nmcli connection modify work connection.autoconnect no`. Hold den opprinnelige konfigurasjonsfilen privat fordi den inneholder den private nøkkelen din.

**OpenVPN** trenger først plugin-en til NetworkManager, som ikke er forhåndsinstallert:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` ber om brukernavnet og passordet hvis VPN-et vil ha dem. `nmtui` kan også slå begge typer på og av, under _Aktiver en tilkobling_.

## Når det slutter å virke

Før du starter på nytt, kan du prøve å starte den delen som krangler, på nytt for seg selv: _Oppdater > Maskinvare > Wi-Fi_ i Omarchy-menyen. Se [feilsøking](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

For å sjekke om Wi-Fi- og Bluetooth-maskinvaren virker i det hele tatt, kjører du `omarchy rollcall`. Se [virker all maskinvaren min?](50-troubleshooting.md#is-all-my-hardware-working).
