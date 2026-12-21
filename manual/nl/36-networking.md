# Netwerken

Om op Wi-Fi te komen, klik je op het netwerkpictogram in de [bovenbalk](09-the-top-bar.md) of druk je op `Super + Ctrl + N`. Dat paneel scant naar Wi-Fi-netwerken, toont de signaalsterkte en maakt verbinding. Ethernet heeft helemaal niets nodig: steek de kabel erin en het werkt.

Als je liever in de terminal blijft, geeft `nmtui` je dezelfde bediening, en er is ook een `omarchy network`-commandogroep, die [hieronder](#networking-from-the-terminal) wordt besproken. Achter dit alles zit NetworkManager, de standaard Linux-netwerkdienst.

## Inloggen op hotel- en luchthaven-Wi-Fi

Hotels, luchthavens en koffiezaken laten je vaak toe op hun Wi-Fi, maar blokkeren het internet totdat je je hebt aangemeld of hun voorwaarden hebt geaccepteerd op een webpagina. Omarchy merkt het wanneer een netwerk dit doet.

1. Maak zoals gebruikelijk verbinding met het netwerk vanuit het netwerkpaneel (`Super + Ctrl + N`).
2. Het netwerk is gemarkeerd als _Aanmelding vereist_, en het paneel toont een knop _Aanmelden bij netwerk_. Klik erop.
3. De aanmeldpagina van het netwerk opent in een klein zwevend venster. Meld je aan of accepteer de voorwaarden.
4. Het venster sluit vanzelf zodra je online bent.

Als je een [Tailscale](#tailscale) exit node gebruikt, pauzeert Omarchy die terwijl je je aanmeldt, omdat de aanmeldpagina niet via de tunnel kan worden bereikt, en zet dezelfde exit node weer aan zodra je online bent. Een melding laat je weten wanneer beide gebeuren.

Als het paneel in plaats daarvan _Beperkte internettoegang_ zegt, heeft het netwerk geen aanmeldpagina om aan te bieden. Het is verbonden, maar het internet erachter antwoordt niet.

## Je Wi-Fi delen

In plaats van een lang wachtwoord hardop voor te lezen, voer je _Instellingen > Netwerk > QR Code_ uit in het Omarchy-menu (`Super + Space`) terwijl je op Wi-Fi zit. Dat zet een QR-code op het scherm die elke telefooncamera kan scannen om verbinding te maken. Het is een van die dingen die je vaker gebruikt dan je zou verwachten zodra je weet dat het er is.

Als je echt het wachtwoord zelf nodig hebt, drukt `omarchy network password <interface>` het af.

## Wi-Fi op werk en universiteit

Voor eduroam of Wi-Fi op het werk volg je de Linux-installatie-instructies van je instelling. Gebruik het verbindingsprofiel dat zij verstrekt, of configureer de authenticatiemethode, het vertrouwde certificaat en de servernaam die zij specificeert in NetworkManager.

Het netwerkpaneel van Omarchy en het bijbehorende Wi-Fi-commando kunnen een PEAP/MSCHAPv2-profiel maken van een gebruikersnaam en wachtwoordzin. Beide laten de servercertificaatinstellingen leeg, zodat je computer niet kan verifiëren dat het netwerk bij je instelling hoort.

## Verborgen netwerken

Een netwerk dat zijn naam niet uitzendt, staat niet in de lijst, dus je maakt er op naam verbinding mee vanaf de terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Voer het Wi-Fi-wachtwoord in als daarom wordt gevraagd. NetworkManager bewaart de verbinding voor de volgende keer.

## Een statisch IP op Ethernet

Ethernet krijgt zijn adres automatisch. Als je een vast adres nodig hebt, bijvoorbeeld voor een server of een netwerk zonder DHCP, stel je het in vanaf de terminal:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` herstelt automatische adressering, en `omarchy network ethernet status` toont de linksnelheid en het huidige adres. Als je DNS instelt met `--dns`, behoudt het bedrade profiel die instelling. Om automatische DNS in het hele systeem te herstellen, kies je _Instellingen > Netwerk > DNS > DHCP_.

## Netwerken vanaf de terminal

Alles wat het netwerkpaneel doet, heeft een commando, en dat is ook wat je agent gebruikt:

| Commando | Wat het doet |
| --- | --- |
| `omarchy network wifi status` | Radio, verbinding, signaal, band en IP |
| `omarchy network wifi list --rescan` | Netwerken in de buurt (`--known` voor opgeslagen netwerken) |
| `omarchy network wifi connect <ssid>` | Verbinding maken met een netwerk |
| `omarchy network wifi disconnect` | Het huidige netwerk verlaten |
| `omarchy network wifi forget <ssid>` | Een opgeslagen netwerk verwijderen |
| `omarchy network wifi on`, `off`, `toggle` | De Wi-Fi-radio |
| `omarchy network ethernet status` | Bedrade interfaces, linksnelheid en IP |
| `omarchy network ethernet static`, `dhcp` | Vast of automatisch adres |

Voeg `--json` toe aan de meeste ervan voor uitvoer die een script kan lezen.

## DNS

Omarchy gebruikt de DNS die je netwerk via DHCP uitdeelt. Je kunt dat voor de hele machine overschrijven onder _Instellingen > Netwerk > DNS_, waar Cloudflare en Google één klik verwijderd zijn. Kies _Aangepast_ om je eigen servers in te typen.

Vanaf de terminal drukt `omarchy dns` de huidige provider af en stelt `omarchy dns Cloudflare` er een in.

## De Wi-Fi-band vastpinnen

Als je router 2.4GHz, 5GHz en 6GHz onder dezelfde netwerknaam plaatst, blijft je laptop soms hangen aan de trage. `omarchy network band` toont op welke band je zit, en `omarchy network band 5` pinnt hem vast. Gebruik `auto` om hem weer zelf te laten kiezen.

Hiermee pin je de band vast in plaats van een specifiek toegangspunt, zodat je normaal blijft roamen tussen APs.

## Hoe snel is het?

_Trigger > Snelheidstest > Netwerksnelheidstest_ meet je werkelijke upload- en downloadsnelheid met een paar wijzerplaten. Vanaf de terminal is het `omarchy network speedtest down` of `up`. Het meet tegen Omarchy's eigen dienst en telt alleen zijn eigen testoverdrachten, zodat andere downloads die tegelijk lopen het resultaat kunnen vertragen, maar er niet bij worden opgeteld. (Er staat een schijfsnelheidstest naast in dat menu, als je de andere bottleneck aan het benchmarken bent.)

## Je computer hernoemen

De naam van je computer is wat andere machines zien op het netwerk en in Tailscale. Je koos hem tijdens de installatie, en je wijzigt hem met _Instellingen > Netwerk > Hostnaam_ in het Omarchy-menu, of `omarchy setup hostname workshop` in een terminal.

Een naam kan letters, cijfers en koppeltekens gebruiken, tot 63 tekens, en kan niet beginnen of eindigen met een koppelteken.

## De firewall

De firewall staat standaard aan en blokkeert al het inkomende verkeer, met één uitzondering: poort 53317, zodat LocalSend-bestandsdeling (zie [GUIs](20-guis.md)) meteen werkt.

SSH, om op afstand in te loggen op deze machine, staat uit totdat je het aanzet met _Instellingen > Beveiliging > SSH > SSH-aanmeldingen toestaan_, wat de dienst start, poort 22 opent met snelheidsbeperking tegen brute force, en een sleutel autoriseert. Docker is ook afgeschermd, zodat containers zichzelf niet per ongeluk aan de wereld kunnen blootstellen. Zie [beveiliging](49-security.md#the-firewall) voor het hele verhaal.

## Tailscale

[Tailscale](https://tailscale.com/) is een mesh VPN die het eenvoudig en veilig maakt om al je computers en servers via internet te bereiken. Installeer het met _Installeren > Dienst > Tailscale_.

Dat geeft je een Tailscale-paneel in de bovenbalk, dat je tailnet (Tailscale's naam voor je privénetwerk van machines) verbindt en verbreekt, van account wisselt en een exit node kiest. Je eigen machines en Mullvad-regio's verschijnen beide in die lijst.

Het paneel doorbladert ook je machines, en daar woont Taildrop, de bestandsverzending van Tailscale:

| Toets | Op de geselecteerde machine |
| --- | --- |
| `s` | Bestanden ernaartoe sturen |
| `c` | Zijn IP kopiëren |
| `n` | Zijn naam kopiëren |
| `d` | Zijn volledige DNS-naam kopiëren |

Het terminalequivalent is `omarchy tailscale send <machine> [file...]`. Bestanden die naar jou worden gestuurd, landen automatisch in `~/Downloads`, en de melding die een aankomst aankondigt, wacht totdat je erop klikt om hem te openen of hem weggooit, zodat een bestand dat verschijnt terwijl je weg bent er nog steeds is als je terugkomt.

Door het te installeren wordt er ook een webapp toegevoegd voor de Tailscale-beheerconsole.

### Een andere tailnet bereiken

Tailscale zit op één tailnet tegelijk, dus om werkmachines te bereiken vanaf je thuistailnet moet je heen en weer schakelen. Een bridge bespaart je dat. Kies de andere verbinding in het Tailscale-paneel en druk op `b` (of de bijbehorende bridge-knop), meld je er in de browser bij aan, en zijn machines antwoorden via ssh op `<machine>.<tailnet>.local` terwijl Tailscale blijft waar hij is:

```
ssh server.example.com.local
```

Dat dekt alles wat via ssh gaat, zoals git, rsync, scp en externe terminals. Git-remotes zoals `https://server.example.com/app.git` werken ook, op de standaardpoort. Zijn websites openen in Chromium, Chrome en Brave onder hun eigen namen, zoals `https://server.example.com` of de `ts.net`-naam van de machine, zodra de browser opnieuw start na het bridgen, wat Omarchy aanbiedt voor je te doen. Terwijl de bridge uitstaat, maken die sites rechtstreeks verbinding, zodat ze nog steeds openen wanneer Tailscale zelf op die tailnet zit. De bridge verschijnt in de andere tailnet als een eigen machine, genoemd naar deze met `-bridge` aan het einde, en start bij elke aanmelding opnieuw totdat je nogmaals op `b` drukt. Dat meldt hem af, wat hem in de machinelijst van de andere tailnet als offline laat staan totdat iemand hem verwijdert in de beheerconsole. Zijn machines verschijnen ook onder Machines in het paneel, onder de naam waarop ssh ze bereikt, en Taildrop werkt daar met je eigen apparaten in beide richtingen: stuur ze bestanden vanuit het paneel, en wat zij naar de bridge sturen, landt in `~/Downloads` zoals elk ander bestand. Het terminalequivalent is `omarchy tailscale bridge add|remove|list`.

## Andere VPN's

Tailscale en NordVPN hebben installatieprogramma's onder _Installeren > Dienst_ (zie [commerciële apps en diensten](22-commercial-apps-services.md)). Voor een VPN die je werkgever of provider je als configuratiebestand geeft, gebruik je NetworkManager rechtstreeks vanaf de terminal. Het netwerkpaneel toont geen VPN-verbindingen, dus het in- en uitschakelen ervan gebeurt daar ook.

**WireGuard** heeft niets nodig om te installeren. Met het `.conf`-bestand dat je kreeg:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

De verbinding wordt genoemd naar het bestand. NetworkManager schakelt automatische verbinding in voor de geïmporteerde tunnel. Voor een verbinding die je met de hand wilt starten, voer je `nmcli connection modify work connection.autoconnect no` uit. Bewaar het originele configuratiebestand privé, omdat het je privésleutel bevat.

**OpenVPN** heeft eerst de plugin van NetworkManager nodig, die niet vooraf is geïnstalleerd:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` vraagt om de gebruikersnaam en het wachtwoord als de VPN die wil. `nmtui` kan beide soorten ook in- en uitschakelen, onder _Een verbinding activeren_.

## Als het niet meer werkt

Probeer voordat je opnieuw opstart het storende onderdeel op zichzelf opnieuw te starten: _Bijwerken > Hardware > Wi-Fi_ in het Omarchy-menu. Zie [probleemoplossing](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Om te controleren of de Wi-Fi- en Bluetooth-hardware überhaupt werkt, voer je `omarchy rollcall` uit. Zie [werkt al mijn hardware?](50-troubleshooting.md#is-all-my-hardware-working).
