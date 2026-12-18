# Netwerken

Om op Wi-Fi te komen, klik je op het netwerkpictogram in de [bovenbalk](09-the-top-bar.md) of druk je op `Super + Ctrl + N`. Dat paneel scant naar Wi-Fi-netwerken, toont de signaalsterkte en maakt verbinding. Ethernet heeft helemaal niets nodig: sluit het aan en het werkt.

Als je liever in de terminal blijft, geeft `nmtui` je dezelfde bediening, en er is ook een opdrachtengroep `omarchy network`, die [hieronder](#networking-from-the-terminal) wordt behandeld. Achter dit alles zit NetworkManager, de standaard Linux-netwerkservice.

## Inloggen op Wi-Fi van hotels en luchthavens

Hotels, luchthavens en coffeeshops laten je vaak verbinding maken met hun Wi-Fi, maar blokkeren het internet totdat je je hebt aangemeld of hun voorwaarden hebt geaccepteerd op een webpagina. Omarchy merkt het wanneer een netwerk dit doet.

1. Maak zoals gebruikelijk verbinding met het netwerk vanuit het netwerkpaneel (`Super + Ctrl + N`).
2. Het netwerk is gemarkeerd als _Aanmelding vereist_, en het paneel toont een knop _Aanmelden bij netwerk_. Klik erop.
3. De aanmeldpagina van het netwerk wordt geopend in een klein zwevend venster. Meld je aan of accepteer de voorwaarden.
4. Het venster sluit vanzelf zodra je online bent.

Als je een [Tailscale](#tailscale) exit node gebruikt, pauzeert Omarchy die terwijl je je aanmeldt, omdat de aanmeldpagina niet via de tunnel kan worden bereikt, en schakelt Omarchy dezelfde exit node weer in zodra je online bent. Een melding laat je weten wanneer beide gebeuren.

Als het paneel in plaats daarvan _Beperkte internettoegang_ zegt, heeft het netwerk geen aanmeldpagina om aan te bieden. Het is verbonden, maar het internet erachter reageert niet.

## Je Wi-Fi delen

In plaats van een lang wachtwoord hardop voor te lezen, voer je _Instellingen > Netwerk > QR-code_ uit in het Omarchy-menu (`Super + Space`) terwijl je op Wi-Fi zit. Daarmee komt er een QR-code op het scherm die elke telefooncamera kan scannen om verbinding te maken. Het is een van die dingen die je vaker zult gebruiken dan je zou verwachten zodra je weet dat het er is.

Als je het wachtwoord zelf echt nodig hebt, print `omarchy network password <interface>` het.

## Wi-Fi van werk en universiteit

Volg voor eduroam of Wi-Fi op het werk de Linux-installatie-instructies van je instelling. Gebruik het verbindingsprofiel dat zij levert, of configureer in NetworkManager de authenticatiemethode, het vertrouwde certificaat en de servernaam die zij opgeeft.

Het Omarchy-netwerkpaneel en de bijbehorende Wi-Fi-opdracht kunnen een PEAP/MSCHAPv2-profiel maken op basis van een gebruikersnaam en wachtwoordzin. Beide laten de instellingen voor het servercertificaat leeg, zodat je computer niet kan verifiëren dat het netwerk bij je instelling hoort.

## Verborgen netwerken

Een netwerk dat zijn naam niet uitzendt, staat niet in de lijst, dus maak je er vanaf de terminal op naam verbinding mee:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Voer als daarom wordt gevraagd het Wi-Fi-wachtwoord in. NetworkManager bewaart de verbinding voor de volgende keer.

## Een statisch IP op Ethernet

Ethernet krijgt zijn adres automatisch. Als je een vast adres nodig hebt, bijvoorbeeld voor een server of een netwerk zonder DHCP, stel je dat vanaf de terminal in:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` herstelt automatische adressering, en `omarchy network ethernet status` toont de linksnelheid en het huidige adres. Als je DNS instelt met `--dns`, behoudt het bedrade profiel die instelling. Om automatische DNS in het hele systeem te herstellen, kies je _Instellingen > Netwerk > DNS > DHCP_.

## Netwerken vanaf de terminal

Alles wat het netwerkpaneel doet, heeft een opdracht, en dat is ook wat je agent gebruikt:

| Opdracht | Wat het doet |
| --- | --- |
| `omarchy network wifi status` | Radio, verbinding, signaal, band en IP |
| `omarchy network wifi list --rescan` | Nabijgelegen netwerken (`--known` voor opgeslagen netwerken) |
| `omarchy network wifi connect <ssid>` | Maak verbinding met een netwerk |
| `omarchy network wifi disconnect` | Verlaat het huidige netwerk |
| `omarchy network wifi forget <ssid>` | Verwijder een opgeslagen netwerk |
| `omarchy network wifi on`, `off`, `toggle` | De Wi-Fi-radio |
| `omarchy network ethernet status` | Bedrade interfaces, linksnelheid en IP |
| `omarchy network ethernet static`, `dhcp` | Vast of automatisch adres |

Voeg `--json` toe aan de meeste ervan voor uitvoer die een script kan lezen.

## DNS

Omarchy gebruikt de DNS die je netwerk via DHCP aanbiedt. Je kunt dat voor de hele machine overschrijven onder _Instellingen > Netwerk > DNS_, waar Cloudflare en Google één klik verwijderd zijn. Kies _Aangepast_ om je eigen servers in te typen.

Vanaf de terminal print `omarchy dns` de huidige provider en stelt `omarchy dns Cloudflare` er een in.

## De Wi-Fi-band vastzetten

Als je router 2.4GHz, 5GHz en 6GHz onder dezelfde netwerknaam aanbiedt, blijft je laptop soms hangen aan de trage. `omarchy network band` toont op welke band je zit, en `omarchy network band 5` zet die vast. Gebruik `auto` om hem weer zelf te laten kiezen.

Hiermee zet je de band vast in plaats van een specifiek toegangspunt, dus je blijft normaal roamen tussen AP's.

## Hoe snel is het?

_Trigger > Snelheidstest > Netwerksnelheidstest_ meet je werkelijke upload- en downloadsnelheid met een paar wijzerplaten. Vanaf de terminal is het `omarchy network speedtest down` of `up`. Het meet tegen de eigen service van Omarchy en telt alleen zijn eigen testoverdrachten, dus andere downloads die tegelijkertijd draaien, kunnen het resultaat vertragen, maar worden er niet bij opgeteld. (Er staat een schijfsnelheidstest naast in dat menu, als je de andere bottleneck aan het benchmarken bent.)

## Je computer hernoemen

De naam van je computer is wat andere machines zien op het netwerk en in Tailscale. Je hebt hem gekozen tijdens de installatie, en je wijzigt hem met _Instellingen > Netwerk > Hostnaam_ in het Omarchy-menu, of met `omarchy setup hostname workshop` in een terminal.

Een naam kan letters, cijfers en koppeltekens gebruiken, maximaal 63 tekens, en mag niet beginnen of eindigen met een koppelteken.

## De firewall

De firewall staat standaard aan en blokkeert al het inkomende verkeer, met één uitzondering: poort 53317, zodat bestandsdeling met LocalSend (zie [GUI's](20-guis.md)) direct uit de doos werkt.

SSH, om op afstand in te loggen op deze machine, staat uit totdat je het inschakelt met _Instellingen > Beveiliging > SSH > SSH-aanmeldingen toestaan_, wat de service start, poort 22 opent met snelheidsbeperking tegen brute force, en een sleutel autoriseert. Docker is ook afgeschermd, zodat containers zichzelf niet per ongeluk aan de wereld kunnen blootstellen. Zie [beveiliging](49-security.md#the-firewall) voor het hele verhaal.

## Tailscale

[Tailscale](https://tailscale.com/) is een mesh VPN die het eenvoudig en veilig maakt om al je computers en servers via het internet te bereiken. Installeer het met _Installeren > Dienst > Tailscale_.

Daarmee krijg je een Tailscale-paneel in de bovenbalk, waarmee je je tailnet (Tailscale's naam voor je privénetwerk van machines) verbindt en verbreekt, van account wisselt en een exit node kiest. Je eigen machines en Mullvad-regio's verschijnen beide in die lijst.

Het paneel doorzoekt ook je machines, en daar zit Taildrop, het versturen van bestanden van Tailscale:

| Toets | Op de geselecteerde machine |
| --- | --- |
| `s` | Stuur bestanden ernaartoe |
| `c` | Kopieer het IP ervan |
| `n` | Kopieer de naam ervan |
| `d` | Kopieer de volledige DNS-naam ervan |

Het terminalequivalent is `omarchy tailscale send <machine> [file...]`. Bestanden die naar jou worden gestuurd, belanden automatisch in `~/Downloads`, en de melding die een aankomst aankondigt, blijft wachten totdat je erop klikt om hem te openen of hem wegdoet, zodat een bestand dat arriveert terwijl je weg bent er nog steeds is als je terugkomt.

Het installeren ervan voegt ook een webapp toe voor de Tailscale-beheerconsole.

### Een ander tailnet bereiken

Tailscale zit op één tailnet tegelijk, dus werkmachines bereiken vanuit je thuistailnet betekent heen en weer schakelen. Een bridge bespaart je dat. Kies de andere verbinding in het Tailscale-paneel en druk op `b` (of de bridgeknop ervan), meld je er in de browser bij aan, en de machines ervan antwoorden via ssh op `<machine>.<tailnet>.local` terwijl Tailscale blijft waar het is:

```
ssh server.example.com.local
```

Dat dekt alles wat via ssh gaat, zoals git, rsync, scp en externe terminals. De websites ervan openen in Chromium, Chrome en Brave onder hun eigen namen, zoals `https://server.example.com` of de `ts.net`-naam van de machine, zodra de browser opnieuw is opgestart na het bridgen, wat Omarchy aanbiedt om voor je te doen. Terwijl de bridge uit staat, maken die sites rechtstreeks verbinding, dus ze openen nog steeds wanneer Tailscale zelf op dat tailnet zit. De bridge verschijnt in het andere tailnet als een machine op zichzelf, vernoemd naar deze met `-bridge` aan het einde, en hij start bij elke aanmelding opnieuw totdat je nogmaals op `b` drukt. Daarmee wordt hij afgemeld, waardoor hij in de machinelijst van het andere tailnet als offline achterblijft totdat iemand hem verwijdert in de beheerconsole. De machines ervan verschijnen ook onder Machines in het paneel, onder de naam waarop ssh ze bereikt, en Taildrop werkt daar in beide richtingen met je eigen apparaten: stuur ze bestanden vanuit het paneel, en wat zij naar de bridge sturen, belandt in `~/Downloads` net als al het andere. Het terminalequivalent is `omarchy tailscale bridge add|remove|list`.

## Andere VPN's

Tailscale en NordVPN hebben installatieprogramma's onder _Installeren > Dienst_ (zie [commerciële apps en diensten](22-commercial-apps-services.md)). Voor een VPN die je werkgever of provider je als configuratiebestand geeft, gebruik je NetworkManager rechtstreeks vanaf de terminal. Het netwerkpaneel toont geen VPN-verbindingen, dus het in- en uitschakelen ervan gebeurt daar ook.

**WireGuard** heeft niets nodig dat geïnstalleerd moet worden. Met het `.conf`-bestand dat je hebt gekregen:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

De verbinding wordt vernoemd naar het bestand. NetworkManager schakelt automatische verbinding in voor de geïmporteerde tunnel. Voor een verbinding die je met de hand wilt starten, voer je `nmcli connection modify work connection.autoconnect no` uit. Houd het originele configuratiebestand privé omdat het je privésleutel bevat.

**OpenVPN** heeft eerst de plug-in van NetworkManager nodig, die niet vooraf is geïnstalleerd:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` vraagt om de gebruikersnaam en het wachtwoord als de VPN die wil. `nmtui` kan beide soorten ook in- en uitschakelen, onder _Een verbinding activeren_.

## Wanneer het stopt met werken

Probeer voordat je opnieuw opstart het problematische onderdeel op zichzelf opnieuw op te starten: _Bijwerken > Hardware > Wi-Fi_ in het Omarchy-menu. Zie [probleemoplossing](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Om te controleren of de Wi-Fi- en Bluetooth-hardware überhaupt werkt, voer je `omarchy rollcall` uit. Zie [werkt al mijn hardware?](50-troubleshooting.md#is-all-my-hardware-working).
