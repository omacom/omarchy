# Netværk

For at komme på Wi-Fi skal du klikke på netværksikonet i den [øverste bjælke](09-the-top-bar.md) eller trykke på `Super + Ctrl + N`. Det panel scanner efter Wi-Fi-netværk, viser signalstyrke og opretter forbindelse. Ethernet kræver slet ingenting: sæt stikket i, og det virker.

Hvis du hellere vil blive i terminalen, giver `nmtui` dig de samme kontrolelementer, og der findes også en `omarchy network`-kommandogruppe, som er beskrevet [nedenfor](#networking-from-the-terminal). Bag det hele står NetworkManager, den almindelige Linux-netværkstjeneste.

## Log på hotel- og lufthavns-Wi-Fi

Hoteller, lufthavne og caféer lader dig ofte slutte dig til deres Wi-Fi, men blokerer for internettet, indtil du har logget ind eller accepteret deres betingelser på en webside. Omarchy bemærker, når et netværk gør det.

1. Opret forbindelse til netværket som sædvanlig fra netværkspanelet (`Super + Ctrl + N`).
2. Netværket er markeret som _Sign-in required_, og panelet viser en _Sign into network_-knap. Klik på den.
3. Netværkets login-side åbner i et lille flydende vindue. Log ind, eller accepter betingelserne.
4. Vinduet lukker af sig selv, når du er online.

Hvis du bruger en [Tailscale](#tailscale) exit node, sætter Omarchy den på pause, mens du logger ind, fordi login-siden ikke kan nås gennem tunnelen, og slår den samme exit node til igen, når du er online. En meddelelse fortæller dig, når den gør begge dele.

Hvis panelet i stedet siger _Limited internet access_, har netværket ingen login-side at tilbyde. Det er forbundet, men internettet bag det svarer ikke.

## Deling af dit Wi-Fi

I stedet for at læse et langt kodeord højt skal du køre _Setup > Network > QR Code_ i Omarchy-menuen (`Super + Space`), mens du er på Wi-Fi. Det sætter en QR-kode på skærmen, som et hvilket som helst telefonkamera kan scanne for at komme med. Det er en af de ting, du kommer til at bruge mere, end du ville forvente, når først du ved, at den er der.

Hvis du faktisk har brug for selve kodeordet, udskriver `omarchy network password <interface>` det.

## Arbejds- og universitets-Wi-Fi

Følg din institutions Linux-opsætningsvejledning for eduroam eller arbejds-Wi-Fi. Brug den forbindelsesprofil, den stiller til rådighed, eller konfigurer den godkendelsesmetode, det betroede certifikat og det servernavn, den angiver, i NetworkManager.

Omarchy-netværkspanelet og dets Wi-Fi-kommando kan oprette en PEAP/MSCHAPv2-profil ud fra et brugernavn og en adgangskode. Begge lader indstillingerne for servercertifikatet stå tomme, så din computer ikke kan bekræfte, at netværket tilhører din institution.

## Skjulte netværk

Et netværk, der ikke udsender sit navn, står ikke på listen, så du slutter dig til det via navnet fra terminalen:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Indtast Wi-Fi-kodeordet, hvis du bliver bedt om det. NetworkManager gemmer forbindelsen til næste gang.

## En statisk IP på Ethernet

Ethernet får sin adresse automatisk. Hvis du har brug for en fast, for eksempel til en server eller et netværk uden DHCP, skal du indstille den fra terminalen:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` gendanner automatisk adressering, og `omarchy network ethernet status` viser linkhastigheden og den aktuelle adresse. Hvis du indstiller DNS med `--dns`, beholder den kablede profil den indstilling. For at gendanne automatisk DNS på tværs af systemet skal du vælge _Setup > Network > DNS > DHCP_.

## Netværk fra terminalen

Alt, hvad netværkspanelet gør, findes som en kommando, hvilket også er det, din agent bruger:

| Kommando | Hvad den gør |
| --- | --- |
| `omarchy network wifi status` | Radio, forbindelse, signal, bånd og IP |
| `omarchy network wifi list --rescan` | Netværk i nærheden (`--known` for gemte) |
| `omarchy network wifi connect <ssid>` | Slut dig til et netværk |
| `omarchy network wifi disconnect` | Forlad det aktuelle netværk |
| `omarchy network wifi forget <ssid>` | Slet et gemt netværk |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi-radioen |
| `omarchy network ethernet status` | Kablede grænseflader, linkhastighed og IP |
| `omarchy network ethernet static`, `dhcp` | Fast eller automatisk adresse |

Føj `--json` til de fleste af dem for at få output, som et script kan læse.

## DNS

Omarchy bruger den DNS, dit netværk udleverer via DHCP. Du kan tilsidesætte det for hele maskinen under _Setup > Network > DNS_, hvor Cloudflare og Google er ét klik væk. Vælg _Custom_ for at indtaste dine egne servere.

Fra terminalen udskriver `omarchy dns` den aktuelle udbyder, og `omarchy dns Cloudflare` indstiller én.

## Låsning til Wi-Fi-båndet

Hvis din router sætter 2.4GHz, 5GHz og 6GHz på det samme netværksnavn, vil din bærbare nogle gange klamre sig til det langsomme. `omarchy network band` viser, hvilket bånd du er på, og `omarchy network band 5` låser det fast. Brug `auto` for at lade den vælge igen.

Dette låser båndet fast i stedet for et bestemt adgangspunkt, så du fortsætter med at roame mellem AP'er som normalt.

## Hvor hurtigt er det?

_Trigger > Speed Test > Network_ måler din faktiske op- og nedhastighed med et par drejeskiver. Fra terminalen er det `omarchy network speedtest down` eller `up`. Den måler mod Omarchys egen tjeneste og tæller kun dens egne testoverførsler, så andre downloads, der kører samtidig, kan gøre resultatet langsommere, men bliver ikke lagt oven i det. (Der sidder en diskhastighedstest ved siden af den i den menu, hvis du benchmarker den anden flaskehals.)

## Omdøbning af din computer

Din computers navn er det, andre maskiner ser på netværket og i Tailscale. Du valgte det under opsætningen, og du ændrer det med _Setup > Network > Hostname_ i Omarchy-menuen eller `omarchy setup hostname workshop` i en terminal.

Et navn kan bruge bogstaver, tal og bindestreger, op til 63 tegn, og det må ikke starte eller slutte med en bindestreg.

## Firewallen

Firewallen er slået til som standard og blokerer al indgående trafik med én undtagelse: port 53317, så LocalSend-fildeling (se [GUIs](20-guis.md)) virker ud af boksen.

SSH, til at logge ind på denne maskine eksternt, er slået fra, indtil du slår det til med _Setup > Security > SSH > Allow Logins_, hvilket starter tjenesten, åbner port 22 med hastighedsbegrænsning mod brute force og autoriserer en nøgle. Docker er også låst ned, så containere ikke ved et uheld kan eksponere sig selv for verden. Se [sikkerhed](49-security.md#the-firewall) for hele historien.

## Tailscale

[Tailscale](https://tailscale.com/) er en mesh VPN, der gør det enkelt og sikkert at nå alle dine computere og servere over internettet. Installér den med _Install > Service > Tailscale_.

Det giver dig et Tailscale-panel i den øverste bjælke, som forbinder og afbryder dit tailnet (Tailscales navn for dit private netværk af maskiner), skifter konto og vælger en exit node. Både dine egne maskiner og Mullvad-regioner vises på den liste.

Panelet gennemser også dine maskiner, og det er dér, Taildrop, Tailscales filafsendelse, hører hjemme:

| Tast | På den valgte maskine |
| --- | --- |
| `s` | Send filer til den |
| `c` | Kopiér dens IP |
| `n` | Kopiér dens navn |
| `d` | Kopiér dens fulde DNS-navn |

Den terminalmæssige ækvivalent er `omarchy tailscale send <machine> [file...]`. Filer, der sendes til dig, lander automatisk i `~/Downloads`, og meddelelsen, der annoncerer en ankomst, venter, indtil du klikker den åben eller afviser den, så en fil, der dukker op, mens du er væk, stadig er der, når du kommer tilbage.

Installationen tilføjer også en webapp til Tailscale-administrationskonsollen.

### Adgang til et andet tailnet

Tailscale er på ét tailnet ad gangen, så det at nå arbejdsmaskiner fra dit hjemme-tailnet betyder at skifte frem og tilbage. En bridge sparer dig for det. Vælg den anden forbindelse i Tailscale-panelet og tryk på `b` (eller dens bridge-knap), log ind på den i browseren, og dens maskiner svarer over ssh på `<machine>.<tailnet>.local`, mens Tailscale bliver, hvor den er:

```
ssh server.example.com.local
```

Det dækker alt, hvad der går gennem ssh, som git, rsync, scp og eksterne terminaler. Git-remotes som `https://server.example.com/app.git` virker også, på standardporten. Dens websteder åbner i Chromium, Chrome og Brave under deres egne navne, som `https://server.example.com` eller maskinens `ts.net`-navn, når browseren genstarter efter bridging, hvilket Omarchy tilbyder at gøre for dig. Mens bridgen er nede, forbinder de websteder direkte, så de stadig åbner, når Tailscale selv er på det tailnet. Bridgen vises i det andet tailnet som en maskine for sig selv, navngivet efter denne med `-bridge` til sidst, og den starter igen ved hvert login, indtil du trykker på `b` én gang til. Det logger den ud, hvilket efterlader den på det andet tailnets maskinliste som offline, indtil nogen fjerner den i administrationskonsollen. Dens maskiner vises også under Machines i panelet, under det navn, ssh når dem på, og Taildrop virker med dine egne enheder dér i begge retninger: send dem filer fra panelet, og det, de sender til bridgen, lander i `~/Downloads` som alt andet. Den terminalmæssige ækvivalent er `omarchy tailscale bridge add|remove|list`.

## Andre VPN'er

Tailscale og NordVPN har installationsprogrammer under _Install > Service_ (se [kommercielle apps og tjenester](22-commercial-apps-services.md)). Til en VPN, som din arbejdsgiver eller udbyder giver dig som en konfigurationsfil, bruger du NetworkManager direkte fra terminalen. Netværkspanelet viser ikke VPN-forbindelser, så det at slå dem til og fra sker også dér.

**WireGuard** kræver ikke noget installeret. Med den `.conf`-fil, du har fået:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Forbindelsen er opkaldt efter filen. NetworkManager aktiverer automatisk forbindelse for den importerede tunnel. Til en forbindelse, du vil starte manuelt, skal du køre `nmcli connection modify work connection.autoconnect no`. Hold den oprindelige konfigurationsfil privat, fordi den indeholder din private nøgle.

**OpenVPN** kræver NetworkManagers plugin først, hvilket ikke er forudinstalleret:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` beder om brugernavn og kodeord, hvis VPN'en ønsker dem. `nmtui` kan også slå begge slags til og fra under _Activate a connection_.

## Når det holder op med at virke

Før du genstarter, skal du prøve at genstarte det fejlramte stykke for sig selv: _Update > Hardware > Wi-Fi_ i Omarchy-menuen. Se [fejlfinding](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

For at kontrollere, om Wi-Fi- og Bluetooth-hardwaren overhovedet virker, skal du køre `omarchy rollcall`. Se [virker al min hardware?](50-troubleshooting.md#is-all-my-hardware-working).
