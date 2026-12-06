# Netværk

For at komme på Wi-Fi skal du klikke på netværksikonet i [topbjælken](09-the-top-bar.md) eller trykke på `Super + Ctrl + N`. Det panel scanner efter Wi-Fi-netværk, viser signalstyrke og opretter forbindelse. Ethernet kræver slet ingenting: Sæt det i, og det virker.

Hvis du hellere vil blive i terminalen, giver `nmtui` dig de samme muligheder, og der findes også en `omarchy network`-kommandogruppe, som er beskrevet [nedenfor](#networking-from-the-terminal). Bag det hele står NetworkManager, den almindelige netværkstjeneste i Linux.

## Log ind på hotel- og lufthavns-Wi-Fi

Hoteller, lufthavne og caféer lader dig ofte slutte dig til deres Wi-Fi, men blokerer for internettet, indtil du har logget ind eller accepteret deres betingelser på en webside. Omarchy lægger mærke til, når et netværk gør det.

1. Opret forbindelse til netværket som sædvanlig fra netværkspanelet (`Super + Ctrl + N`).
2. Netværket er markeret som _Log ind påkrævet_, og panelet viser en knap med teksten _Log ind på netværk_. Klik på den.
3. Netværkets log ind-side åbner i et lille flydende vindue. Log ind, eller accepter betingelserne.
4. Vinduet lukker af sig selv, når du er online.

Hvis du bruger en [Tailscale](#tailscale) exit node, sætter Omarchy den på pause, mens du logger ind, da log ind-siden ikke kan nås gennem tunnellen, og tænder for den samme exit node igen, når du er online. En notifikation fortæller dig, når den gør begge dele.

Hvis panelet i stedet siger _Begrænset internetadgang_, har netværket ingen log ind-side at tilbyde. Det er forbundet, men internettet bag det svarer ikke.

## Del dit Wi-Fi

I stedet for at læse et langt kodeord højt kan du køre _Opsætning > Netværk > QR Code_ i Omarchy-menuen (`Super + Space`), mens du er på Wi-Fi. Det viser en QR-kode på skærmen, som ethvert telefonkamera kan scanne for at komme på. Det er en af de ting, du kommer til at bruge mere, end du regner med, når først du ved, at den findes.

Hvis du faktisk skal bruge selve kodeordet, udskriver `omarchy network password <interface>` det.

## Wi-Fi på arbejde og universitet

Til eduroam eller Wi-Fi på arbejdet skal du følge din institutions opsætningsvejledning til Linux. Brug den forbindelsesprofil, den stiller til rådighed, eller konfigurer den godkendelsesmetode, det betroede certifikat og det servernavn, den angiver, i NetworkManager.

Omarchy-netværkspanelet og dets Wi-Fi-kommando kan oprette en PEAP/MSCHAPv2-profil ud fra et brugernavn og en adgangskode. Begge lader indstillingerne for servercertifikat stå tomme, så din computer ikke kan kontrollere, at netværket tilhører din institution.

## Skjulte netværk

Et netværk, der ikke udsender sit navn, står ikke på listen, så du slutter dig til det ved navn fra terminalen:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Hvis du bliver bedt om det, skal du indtaste Wi-Fi-adgangskoden. NetworkManager gemmer forbindelsen til næste gang.

## En statisk IP på Ethernet

Ethernet får automatisk sin adresse. Hvis du har brug for en fast en, f.eks. til en server eller et netværk uden DHCP, kan du sætte den fra terminalen:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` genopretter automatisk adressering, og `omarchy network ethernet status` viser forbindelseshastigheden og den aktuelle adresse. Hvis du sætter DNS med `--dns`, beholder den kablede profil den indstilling. For at genoprette automatisk DNS på tværs af hele systemet skal du vælge _Opsætning > Netværk > DNS > DHCP_.

## Netværk fra terminalen

Alt det, netværkspanelet kan, har en kommando, og det er også den, din agent bruger:

| Kommando | Hvad den gør |
| --- | --- |
| `omarchy network wifi status` | Radio, forbindelse, signal, bånd og IP |
| `omarchy network wifi list --rescan` | Netværk i nærheden (`--known` for gemte) |
| `omarchy network wifi connect <ssid>` | Slut dig til et netværk |
| `omarchy network wifi disconnect` | Forlad det aktuelle netværk |
| `omarchy network wifi forget <ssid>` | Slet et gemt netværk |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi-radioen |
| `omarchy network ethernet status` | Kablede grænseflader, forbindelseshastighed og IP |
| `omarchy network ethernet static`, `dhcp` | Fast eller automatisk adresse |

Tilføj `--json` til de fleste af dem for at få output, som et script kan læse.

## DNS

Omarchy bruger den DNS, dit netværk uddeler via DHCP. Du kan tilsidesætte det for hele maskinen under _Opsætning > Netværk > DNS_, hvor Cloudflare og Google kun er et klik væk. Vælg _Brugerdefineret_ for at indtaste dine egne servere.

Fra terminalen udskriver `omarchy dns` den aktuelle udbyder, og `omarchy dns Cloudflare` sætter en.

## Fastlås Wi-Fi-båndet

Hvis din router lægger 2.4GHz, 5GHz og 6GHz på det samme netværksnavn, kommer din bærbare nogle gange til at hænge fast på det langsomme. `omarchy network band` viser, hvilket bånd du er på, og `omarchy network band 5` fastlåser det. Brug `auto` for at lade den vælge igen.

Det fastlåser båndet frem for et bestemt adgangspunkt, så du fortsat roamer normalt mellem AP'er.

## Hvor hurtigt er det?

_Udløser > Hastighedstest > Netværkshastighedstest_ måler din faktiske op- og nedhastighed med et par visere. Fra terminalen er det `omarchy network speedtest down` eller `up`. Den måler mod Omarchys egen tjeneste og tæller kun sine egne testoverførsler, så andre downloads, der kører samtidig, kan gøre resultatet langsommere, men bliver ikke lagt til det. (Der ligger en diskhastighedstest ved siden af den i den menu, hvis du benchmarker den anden flaskehals.)

## Omdøb din computer

Din computers navn er det, andre maskiner ser på netværket og i Tailscale. Du valgte det under opsætningen, og du ændrer det med _Opsætning > Netværk > Værtsnavn_ i Omarchy-menuen eller `omarchy setup hostname workshop` i en terminal.

Et navn kan bruge bogstaver, tal og bindestreger, op til 63 tegn, og kan ikke starte eller slutte med en bindestreg.

## Firewallen

Firewallen er slået til som standard og blokerer al indgående trafik med én undtagelse: port 53317, så LocalSend-fildeling (se [GUI'er](20-guis.md)) virker lige ud af æsken.

SSH, til at logge ind på denne maskine fra en anden, er slået fra, indtil du slår det til med _Opsætning > Sikkerhed > SSHD_, hvilket starter tjenesten, åbner port 22 med hastighedsbegrænsning mod brute force og autoriserer en nøgle. Docker er også låst ned, så containere ikke ved et uheld kan eksponere sig selv for verden. Se [sikkerhed](49-security.md#the-firewall) for hele historien.

## Tailscale

[Tailscale](https://tailscale.com/) er et mesh-VPN, der gør det enkelt og sikkert at nå alle dine computere og servere over internettet. Installer det med _Installer > Tjeneste > Tailscale_.

Det giver dig et Tailscale-panel i topbjælken, som forbinder og afbryder dit tailnet (Tailscales navn for dit private netværk af maskiner), skifter konto og vælger en exit node. Både dine egne maskiner og Mullvad-regioner dukker op på den liste.

Panelet gennemser også dine maskiner, og det er der, Taildrop, Tailscales fildeling, bor:

| Tast | På den valgte maskine |
| --- | --- |
| `s` | Send den filer |
| `c` | Kopiér dens IP |
| `n` | Kopiér dens navn |
| `d` | Kopiér dens fulde DNS-navn |

Den tilsvarende terminalkommando er `omarchy tailscale send <machine> [file...]`. Filer, der sendes til dig, lander automatisk i `~/Downloads`, og notifikationen, der annoncerer en ankomst, venter, indtil du klikker den åben eller afviser den, så en fil, der dukker op, mens du er væk, stadig er der, når du kommer tilbage.

Når du installerer det, tilføjer det også en webapp til Tailscale-administrationskonsollen.

## Andre VPN'er

Tailscale og NordVPN har installationsprogrammer under _Installer > Tjeneste_ (se [kommercielle apps og tjenester](22-commercial-apps-services.md)). Til en VPN, som din arbejdsgiver eller udbyder giver dig som en konfigurationsfil, bruger du NetworkManager direkte fra terminalen. Netværkspanelet viser ikke VPN-forbindelser, så det at slå dem til og fra sker også der.

**WireGuard** kræver ikke noget installeret. Med den `.conf`-fil, du har fået:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Forbindelsen er opkaldt efter filen. NetworkManager aktiverer automatisk forbindelse for den importerede tunnel. Til en forbindelse, du vil starte manuelt, skal du køre `nmcli connection modify work connection.autoconnect no`. Hold den oprindelige konfigurationsfil privat, fordi den indeholder din private nøgle.

**OpenVPN** kræver først NetworkManagers plugin, som ikke er forudinstalleret:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` beder om brugernavnet og adgangskoden, hvis VPN'en vil have dem. `nmtui` kan også slå begge slags til og fra under _Aktivér en forbindelse_.

## Når det holder op med at virke

Før du genstarter, så prøv at genstarte det stykke, der driller, for sig selv: _Opdater > Hardware > Wi-Fi_ i Omarchy-menuen. Se [fejlfinding](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

For at tjekke, om Wi-Fi- og Bluetooth-hardwaren overhovedet virker, skal du køre `omarchy rollcall`. Se [virker al min hardware?](50-troubleshooting.md#is-all-my-hardware-working).
