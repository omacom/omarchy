# Netwerk

Om op Wi-Fi te komen, klik je op het netwerkpictogram in de [bovenbalk](09-the-top-bar.md) of druk je op `Super + Ctrl + N`. Dat paneel zoekt naar Wi-Fi-netwerken, toont de signaalsterkte en maakt verbinding. Ethernet heeft helemaal niets nodig: steek de kabel erin en het werkt.

Als je liever in de terminal blijft, geeft `nmtui` je dezelfde bediening, en er is ook een opdrachtengroep `omarchy network`, die [hieronder](#networking-from-the-terminal) wordt behandeld. Achter dit alles zit NetworkManager, de standaard Linux-netwerkservice.

## Inloggen op Wi-Fi van hotels en luchthavens

Hotels, luchthavens en koffiezaken laten je vaak toe op hun Wi-Fi, maar blokkeren het internet totdat je je hebt aangemeld of hun voorwaarden hebt geaccepteerd op een webpagina. Omarchy merkt het wanneer een netwerk dit doet.

1. Maak zoals gewoonlijk verbinding met het netwerk vanuit het netwerkpaneel (`Super + Ctrl + N`).
2. Het netwerk is gemarkeerd als _Sign-in required_, en het paneel toont een knop _Sign into network_. Klik erop.
3. De aanmeldpagina van het netwerk opent in een klein zwevend venster. Meld je aan of accepteer de voorwaarden.
4. Het venster sluit vanzelf zodra je online bent.

Als je een [Tailscale](#tailscale) exit node gebruikt, pauzeert Omarchy die terwijl je je aanmeldt, omdat de aanmeldpagina niet via de tunnel kan worden bereikt, en zet Omarchy dezelfde exit node weer aan zodra je online bent. Een melding laat je weten wanneer beide gebeuren.

Als het paneel in plaats daarvan _Limited internet access_ zegt, heeft het netwerk geen aanmeldpagina om aan te bieden. Het is verbonden, maar het internet erachter reageert niet.

## Je Wi-Fi delen

In plaats van een lang wachtwoord hardop voor te lezen, voer je _Setup > Network > QR Code_ uit in het Omarchy-menu (`Super + Space`) terwijl je op Wi-Fi zit. Daarmee zet je een QR-code op het scherm die elke telefooncamera kan scannen om verbinding te maken. Het is een van die dingen die je vaker zult gebruiken dan je zou verwachten zodra je weet dat het er is.

Als je echt het wachtwoord zelf nodig hebt, print `omarchy network password <interface>` het.

## Wi-Fi op het werk en aan de universiteit

Volg voor eduroam of Wi-Fi op het werk de Linux-installatie-instructies van je instelling. Gebruik het verbindingsprofiel dat zij verstrekt, of configureer in NetworkManager de authenticatiemethode, het vertrouwde certificaat en de servernaam die zij opgeeft.

Het netwerkpaneel van Omarchy en de Wi-Fi-opdracht ervan kunnen een PEAP/MSCHAPv2-profiel maken op basis van een gebruikersnaam en een wachtwoordzin. Beide laten de instellingen voor het servercertificaat leeg, zodat je computer niet kan verifiëren dat het netwerk bij je instelling hoort.

## Verborgen netwerken

Een netwerk dat zijn naam niet uitzendt, staat niet in de lijst, dus je maakt er op naam verbinding mee vanuit de terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Voer het Wi-Fi-wachtwoord in als daarom wordt gevraagd. NetworkManager bewaart de verbinding voor de volgende keer.

## Een statisch IP op Ethernet

Ethernet krijgt zijn adres automatisch. Als je een vast adres nodig hebt, bijvoorbeeld voor een server of een netwerk zonder DHCP, stel je het in vanuit de terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` herstelt automatische adressering, en `omarchy network ethernet status` toont de linksnelheid en het huidige adres. Als je DNS instelt met `--dns`, behoudt het bekabelde profiel die instelling. Om automatische DNS in het hele systeem te herstellen, kies je _Setup > Network > DNS > DHCP_.

## Netwerken vanuit de terminal

Alles wat het netwerkpaneel doet, heeft een opdracht, en dat is ook wat je agent gebruikt:

| Opdracht | Wat het doet |
| --- | --- |
| `omarchy network wifi status` | Radio, verbinding, signaal, band en IP |
| `omarchy network wifi list --rescan` | Netwerken in de buurt (`--known` voor opgeslagen netwerken) |
| `omarchy network wifi connect <ssid>` | Verbinding maken met een netwerk |
| `omarchy network wifi disconnect` | Het huidige netwerk verlaten |
| `omarchy network wifi forget <ssid>` | Een opgeslagen netwerk verwijderen |
| `omarchy network wifi on`, `off`, `toggle` | De Wi-Fi-radio |
| `omarchy network ethernet status` | Bekabelde interfaces, linksnelheid en IP |
| `omarchy network ethernet static`, `dhcp` | Vast of automatisch adres |

Voeg `--json` toe aan de meeste ervan voor uitvoer die een script kan lezen.

## DNS

Omarchy gebruikt de DNS die je netwerk via DHCP uitdeelt. Je kunt dat voor de hele machine overschrijven onder _Setup > Network > DNS_, waar Cloudflare en Google één klik verwijderd zijn. Kies _Custom_ om je eigen servers in te typen.

Vanuit de terminal print `omarchy dns` de huidige provider en stelt `omarchy dns Cloudflare` er een in.

## De Wi-Fi-band vastzetten

Als je router 2.4GHz, 5GHz en 6GHz onder dezelfde netwerknaam aanbiedt, blijft je laptop soms hangen aan de trage band. `omarchy network band` toont op welke band je zit, en `omarchy network band 5` zet die vast. Gebruik `auto` om hem weer zelf te laten kiezen.

Hiermee zet je de band vast in plaats van een specifiek toegangspunt, dus je blijft normaal roamen tussen AP's.

## Hoe snel is het?

_Trigger > Speed Test > Network Speed Test_ meet je werkelijke upload- en downloadsnelheid met een paar wijzerplaten. Vanuit de terminal is het `omarchy network speedtest down` of `up`. Het meet tegen Omarchy's eigen service en telt alleen zijn eigen testoverdrachten, dus andere downloads die tegelijkertijd lopen, kunnen het resultaat vertragen, maar worden er niet bij opgeteld. (Er staat een schijfsnelheidstest naast in dat menu, als je de andere bottleneck aan het benchmarken bent.)

## Je computer hernoemen

De naam van je computer is wat andere machines op het netwerk en in Tailscale zien. Je hebt hem tijdens de installatie gekozen, en je wijzigt hem met _Setup > Network > Hostname_ in het Omarchy-menu, of met `omarchy setup hostname workshop` in een terminal.

Een naam kan letters, cijfers en koppeltekens gebruiken, tot 63 tekens, en kan niet beginnen of eindigen met een koppelteken.

## De firewall

De firewall staat standaard aan en blokkeert al het inkomende verkeer, met één uitzondering: poort 53317, zodat bestandsdeling met LocalSend (zie [GUIs](20-guis.md)) meteen werkt.

SSH, om op afstand op deze machine in te loggen, staat uit totdat je het aanzet met _Setup > Security > SSHD_, wat de service start, poort 22 opent met snelheidsbeperking tegen brute force, en een sleutel autoriseert. Docker is ook afgeschermd, zodat containers zichzelf niet per ongeluk aan de wereld kunnen blootstellen. Zie [beveiliging](49-security.md#the-firewall) voor het hele verhaal.

## Tailscale

[Tailscale](https://tailscale.com/) is een mesh-VPN die het bereiken van al je computers en servers via het internet eenvoudig en veilig maakt. Installeer het met _Install > Service > Tailscale_.

Dat geeft je een Tailscale-paneel in de bovenbalk, waarmee je je tailnet (Tailscale's naam voor je privénetwerk van machines) verbindt en verbreekt, van account wisselt en een exit node kiest. Zowel je eigen machines als Mullvad-regio's verschijnen in die lijst.

Het paneel doorzoekt ook je machines, en daar bevindt zich Taildrop, het versturen van bestanden van Tailscale:

| Toets | Op de geselecteerde machine |
| --- | --- |
| `s` | Bestanden ernaartoe sturen |
| `c` | Het IP kopiëren |
| `n` | De naam kopiëren |
| `d` | De volledige DNS-naam kopiëren |

Het equivalent in de terminal is `omarchy tailscale send <machine> [file...]`. Bestanden die naar jou worden gestuurd, belanden automatisch in `~/Downloads`, en de melding die een aankomst aankondigt, blijft wachten totdat je erop klikt om hem te openen of hem wegklikt, zodat een bestand dat verschijnt terwijl je weg bent er nog steeds is wanneer je terugkomt.

Het installeren voegt ook een webapp toe voor de beheerconsole van Tailscale.

## Andere VPN's

Tailscale en NordVPN hebben installatieprogramma's onder _Install > Service_ (zie [commerciële apps en diensten](22-commercial-apps-services.md)). Voor een VPN die je werkgever of provider je als configuratiebestand aanlevert, gebruik je NetworkManager rechtstreeks vanuit de terminal. Het netwerkpaneel vermeldt geen VPN-verbindingen, dus het aan- en uitzetten ervan gebeurt daar ook.

Voor **WireGuard** hoeft er niets geïnstalleerd te worden. Met het `.conf`-bestand dat je hebt gekregen:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

De verbinding wordt naar het bestand genoemd. NetworkManager schakelt automatische verbinding in voor de geïmporteerde tunnel. Voor een verbinding die je handmatig wilt starten, voer je `nmcli connection modify work connection.autoconnect no` uit. Houd het originele configuratiebestand privé, omdat het je privésleutel bevat.

Voor **OpenVPN** is eerst de plug-in van NetworkManager nodig, die niet vooraf is geïnstalleerd:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` vraagt om de gebruikersnaam en het wachtwoord als de VPN die wil. `nmtui` kan beide soorten ook aan- en uitzetten, onder _Activate a connection_.

## Wanneer het stopt met werken

Probeer voordat je opnieuw opstart het problematische onderdeel op zichzelf opnieuw te starten: _Update > Hardware > Wi-Fi_ in het Omarchy-menu. Zie [probleemoplossing](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Om te controleren of de Wi-Fi- en Bluetooth-hardware überhaupt werkt, voer je `omarchy rollcall` uit. Zie [werkt al mijn hardware?](50-troubleshooting.md#is-all-my-hardware-working).
