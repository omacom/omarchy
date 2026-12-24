# Netværk

For at komme på Wi-Fi skal du klikke på netværksikonet i den [øverste bjælke](09-the-top-bar.md) eller trykke på `Super + Ctrl + N`. Det panel scanner efter Wi-Fi-netværk, viser signalstyrke og opretter forbindelse. Ethernet kræver slet ingenting: Sæt kablet i, og det virker.

Hvis du hellere vil blive i terminalen, giver `nmtui` dig de samme kontroller, og der findes også en kommandogruppe `omarchy network`, som er dækket [nedenfor](#networking-from-the-terminal). Bag det hele står NetworkManager, den almindelige Linux-netværkstjeneste.

## Log ind på Wi-Fi på hoteller og i lufthavne

Hoteller, lufthavne og caféer lader dig ofte slutte dig til deres Wi-Fi, men blokerer for internettet, indtil du har logget ind eller accepteret deres vilkår på en webside. Omarchy lægger mærke til, når et netværk gør det.

1. Opret forbindelse til netværket som sædvanlig fra netværkspanelet (`Super + Ctrl + N`).
2. Netværket er markeret som _Login påkrævet_, og panelet viser en knap med teksten _Log ind på netværk_. Klik på den.
3. Netværkets loginside åbner i et lille svævende vindue. Log ind, eller accepter vilkårene.
4. Vinduet lukker af sig selv, når du er online.

Hvis du bruger en [Tailscale](#tailscale) exit node, sætter Omarchy den på pause, mens du logger ind, fordi loginsiden ikke kan nås gennem tunnelen, og tænder den samme exit node igen, når du er online. En notifikation fortæller dig, når den gør begge dele.

Hvis panelet i stedet siger _Begrænset internetadgang_, har netværket ingen loginside at tilbyde. Det er forbundet, men internettet bag det svarer ikke.

## Del dit Wi-Fi

I stedet for at læse en lang adgangskode højt kan du køre _Opsætning > Netværk > QR-kode_ i Omarchy-menuen (`Super + Space`), mens du er på Wi-Fi. Det viser en QR-kode på skærmen, som ethvert telefonkamera kan scanne for at komme på. Det er en af de ting, du vil bruge mere, end du regner med, når du først ved, at den er der.

Hvis du rent faktisk har brug for selve adgangskoden, udskriver `omarchy network password <interface>` den.

## Wi-Fi på arbejde og universitet

Til eduroam eller Wi-Fi på arbejdet skal du følge din institutions Linux-opsætningsvejledning. Brug den forbindelsesprofil, den stiller til rådighed, eller konfigurer den godkendelsesmetode, det betroede certifikat og det servernavn, den angiver, i NetworkManager.

Omarchys netværkspanel og dens Wi-Fi-kommando kan oprette en PEAP/MSCHAPv2-profil ud fra et brugernavn og en adgangsfrase. Begge lader servercertifikatindstillingerne stå tomme, så din computer ikke kan kontrollere, at netværket tilhører din institution.

## Skjulte netværk

Et netværk, der ikke udsender sit navn, vil ikke stå på listen, så du slutter dig til det ved navn fra terminalen:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Hvis du bliver bedt om det, skal du indtaste Wi-Fi-adgangskoden. NetworkManager gemmer forbindelsen til næste gang.

## En statisk IP på Ethernet

Ethernet får sin adresse automatisk. Hvis du har brug for en fast adresse, f.eks. til en server eller et netværk uden DHCP, kan du indstille den fra terminalen:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` gendanner automatisk adressering, og `omarchy network ethernet status` viser linkhastigheden og den aktuelle adresse. Hvis du indstiller DNS med `--dns`, beholder den kablede profil den indstilling. Vil du gendanne automatisk DNS på hele systemet, skal du vælge _Opsætning > Netværk > DNS > DHCP_.

## Netværk fra terminalen

Alt, hvad netværkspanelet kan, findes også som en kommando, og det er også det, din agent bruger:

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

Omarchy bruger den DNS, dit netværk uddeler via DHCP. Du kan tilsidesætte det for hele maskinen under _Opsætning > Netværk > DNS_, hvor Cloudflare og Google kun er et klik væk. Vælg _Brugerdefineret_ for at indtaste dine egne servere.

Fra terminalen udskriver `omarchy dns` den aktuelle udbyder, og `omarchy dns Cloudflare` indstiller en.

## Fastlåsning af Wi-Fi-båndet

Hvis din router lægger 2.4GHz, 5GHz og 6GHz på samme netværksnavn, vil din bærbare nogle gange hænge fast på det langsomme. `omarchy network band` viser, hvilket bånd du er på, og `omarchy network band 5` fastlåser det. Brug `auto` for at lade den vælge igen.

Det fastlåser båndet frem for et bestemt adgangspunkt, så du fortsat roamer mellem AP'er som normalt.

## Hvor hurtigt er det?

_Udløser > Hastighedstest > Netværkshastighedstest_ måler din faktiske op- og nedhastighed med et par visere. Fra terminalen er det `omarchy network speedtest down` eller `up`. Den måler mod Omarchys egen tjeneste og tæller kun sine egne testoverførsler, så andre downloads, der kører samtidig, kan gøre resultatet langsommere, men bliver ikke lagt oveni. (Der ligger en diskhastighedstest ved siden af den i den menu, hvis du benchmarker den anden flaskehals.)

## Omdøb din computer

Din computers navn er det, andre maskiner ser på netværket og i Tailscale. Du valgte det under opsætningen, og du ændrer det med _Opsætning > Netværk > Værtsnavn_ i Omarchy-menuen eller `omarchy setup hostname workshop` i en terminal.

Et navn kan bruge bogstaver, tal og bindestreger, op til 63 tegn, og må ikke starte eller slutte med en bindestreg.

## Firewallen

Firewallen er tændt som standard og blokerer al indgående trafik med én undtagelse: port 53317, så fildeling med LocalSend (se [GUI'er](20-guis.md)) virker lige ud af boksen.

SSH, som bruges til at logge ind på denne maskine udefra, er slukket, indtil du tænder det med _Opsætning > Sikkerhed > SSH > Tillad SSH-logins_, som starter tjenesten, åbner port 22 med hastighedsbegrænsning mod brute force og godkender en nøgle. Docker er også låst ned, så containere ikke ved et uheld kan eksponere sig selv mod verden. Se [sikkerhed](49-security.md#the-firewall) for hele historien.

## Tailscale

[Tailscale](https://tailscale.com/) er et mesh-VPN, der gør det enkelt og sikkert at nå alle dine computere og servere over internettet. Installer det med _Installer > Tjeneste > Tailscale_.

Det giver dig et Tailscale-panel i den øverste bjælke, som forbinder og afbryder dit tailnet (Tailscales navn for dit private netværk af maskiner), skifter konto og vælger en exit node. Både dine egne maskiner og Mullvad-regioner vises på den liste.

Panelet gennemser også dine maskiner, og det er der, Taildrop, Tailscales filafsendelse, hører hjemme:

| Tast | På den valgte maskine |
| --- | --- |
| `s` | Send filer til den |
| `c` | Kopiér dens IP |
| `n` | Kopiér dens navn |
| `d` | Kopiér dens fulde DNS-navn |

Det tilsvarende i terminalen er `omarchy tailscale send <machine> [file...]`. Filer, der sendes til dig, lander automatisk i `~/Downloads`, og notifikationen, der annoncerer en ankomst, venter, indtil du klikker den åben eller afviser den, så en fil, der dukker op, mens du er væk, stadig er der, når du kommer tilbage.

Installationen tilføjer også en webapp til Tailscales administrationskonsol.

### Få adgang til et andet tailnet

Tailscale er på ét tailnet ad gangen, så hvis du vil nå arbejdsmaskiner fra dit hjemme-tailnet, betyder det, at du skal skifte frem og tilbage. En bro sparer dig for det. Vælg den anden forbindelse i Tailscale-panelet og tryk på `b` (eller dens broknap), log ind på den i browseren, og dens maskiner svarer over ssh på `<machine>.<tailnet>.local`, mens Tailscale bliver, hvor det er:

```
ssh server.example.com.local
```

Det dækker alt, hvad der går gennem ssh, som git, rsync, scp og fjernterminaler. Git-remotes som `https://server.example.com/app.git` virker også på standardporten. Dens websteder åbner i Chromium, Chrome og Brave under deres egne navne, som `https://server.example.com` eller maskinens `ts.net`-navn, når browseren genstarter efter brooprettelsen, hvilket Omarchy tilbyder at gøre for dig. Mens broen er nede, forbinder de websteder direkte, så de stadig åbner, når Tailscale selv er på det pågældende tailnet. Broen vises i det andet tailnet som en maskine for sig selv, opkaldt efter denne med `-bridge` til sidst, og den starter igen ved hvert login, indtil du trykker på `b` endnu en gang. Det logger den ud, hvilket efterlader den på det andet tailnets maskinliste som offline, indtil nogen fjerner den i administrationskonsollen. Dens maskiner vises også under Maskiner i panelet under det navn, ssh når dem på, og Taildrop virker med dine egne enheder der i begge retninger: Send dem filer fra panelet, og det, de sender til broen, lander i `~/Downloads` som alt andet. Det tilsvarende i terminalen er `omarchy tailscale bridge add|remove|list`.

## Andre VPN'er

Tailscale og NordVPN har installationsprogrammer under _Installer > Tjeneste_ (se [kommercielle apps og tjenester](22-commercial-apps-services.md)). Til en VPN, som din arbejdsgiver eller udbyder giver dig som en konfigurationsfil, bruger du NetworkManager direkte fra terminalen. Netværkspanelet viser ikke VPN-forbindelser, så det er også der, du tænder og slukker dem.

**WireGuard** kræver ikke, at noget installeres. Med den `.conf`-fil, du har fået:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Forbindelsen opkaldes efter filen. NetworkManager aktiverer automatisk forbindelse for den importerede tunnel. Til en forbindelse, du vil starte manuelt, skal du køre `nmcli connection modify work connection.autoconnect no`. Hold den oprindelige konfigurationsfil privat, fordi den indeholder din private nøgle.

**OpenVPN** kræver først NetworkManagers plugin, som ikke er forudinstalleret:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` beder om brugernavnet og adgangskoden, hvis VPN'en vil have dem. `nmtui` kan også tænde og slukke begge typer under _Aktivér en forbindelse_.

## Når det holder op med at virke

Før du genstarter, så prøv at genstarte den skyldige del for sig selv: _Opdater > Hardware > Wi-Fi_ i Omarchy-menuen. Se [fejlfinding](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

For at kontrollere, om Wi-Fi- og Bluetooth-hardwaren overhovedet virker, skal du køre `omarchy rollcall`. Se [virker al min hardware?](50-troubleshooting.md#is-all-my-hardware-working).
