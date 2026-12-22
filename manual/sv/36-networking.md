# Nätverk

För att ansluta till Wi-Fi klickar du på nätverksikonen i [överlisten](09-the-top-bar.md) eller trycker på `Super + Ctrl + N`. Den panelen söker efter Wi-Fi-nätverk, visar signalstyrka och ansluter. Ethernet behöver ingenting alls: koppla in det så fungerar det.

Om du hellre stannar kvar i terminalen ger `nmtui` dig samma kontroller, och det finns också en kommandogrupp `omarchy network`, som beskrivs [nedan](#networking-from-the-terminal). Bakom allt detta ligger NetworkManager, den vanliga nätverkstjänsten i Linux.

## Logga in på Wi-Fi på hotell och flygplatser

Hotell, flygplatser och kaféer låter dig ofta ansluta till deras Wi-Fi men blockerar internet tills du har loggat in eller godkänt deras villkor på en webbsida. Omarchy märker när ett nätverk gör så här.

1. Anslut till nätverket som vanligt från nätverkspanelen (`Super + Ctrl + N`).
2. Nätverket markeras som _Sign-in required_, och panelen visar en knapp med texten _Sign into network_. Klicka på den.
3. Nätverkets inloggningssida öppnas i ett litet flytande fönster. Logga in eller godkänn villkoren.
4. Fönstret stängs av sig självt när du är online.

Om du använder en utgångsnod i [Tailscale](#tailscale) pausar Omarchy den medan du loggar in, eftersom inloggningssidan inte går att nå genom tunneln, och slår på samma utgångsnod igen när du är online. En avisering talar om för dig när den gör båda delarna.

Om panelen i stället säger _Limited internet access_ har nätverket ingen inloggningssida att erbjuda. Det är anslutet, men internet bakom det svarar inte.

## Dela ditt Wi-Fi

I stället för att läsa upp ett långt lösenord högt kör du _Setup > Network > QR Code_ i Omarchy-menyn (`Super + Space`) medan du är ansluten till Wi-Fi. Då visas en QR-kod på skärmen som vilken telefonkamera som helst kan skanna för att ansluta. Det är en av de där sakerna du kommer att använda oftare än du tror när du väl vet att den finns där.

Om du faktiskt behöver själva lösenordet skriver `omarchy network password <interface>` ut det.

## Wi-Fi på jobbet och universitetet

För eduroam eller Wi-Fi på jobbet följer du din institutions installationsanvisningar för Linux. Använd anslutningsprofilen som den tillhandahåller, eller konfigurera autentiseringsmetoden, det betrodda certifikatet och servernamnet som den anger i NetworkManager.

Nätverkspanelen i Omarchy och dess Wi-Fi-kommando kan skapa en PEAP/MSCHAPv2-profil utifrån ett användarnamn och en lösenfras. Båda lämnar inställningarna för servercertifikat tomma, så din dator kan inte verifiera att nätverket tillhör din institution.

## Dolda nätverk

Ett nätverk som inte sänder ut sitt namn finns inte med i listan, så du ansluter till det med namnet från terminalen:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ange Wi-Fi-lösenordet om du blir ombedd att göra det. NetworkManager sparar anslutningen till nästa gång.

## En statisk IP-adress på Ethernet

Ethernet får sin adress automatiskt. Om du behöver en fast adress, till exempel för en server eller ett nätverk utan DHCP, ställer du in den från terminalen:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` återställer automatisk adressering, och `omarchy network ethernet status` visar länkhastigheten och den aktuella adressen. Om du ställer in DNS med `--dns` behåller den trådbundna profilen den inställningen. För att återställa automatisk DNS i hela systemet väljer du _Setup > Network > DNS > DHCP_.

## Nätverk från terminalen

Allt som nätverkspanelen gör har ett kommando, vilket också är det din agent använder:

| Kommando | Vad det gör |
| --- | --- |
| `omarchy network wifi status` | Radio, anslutning, signal, band och IP |
| `omarchy network wifi list --rescan` | Närliggande nätverk (`--known` för sparade) |
| `omarchy network wifi connect <ssid>` | Anslut till ett nätverk |
| `omarchy network wifi disconnect` | Lämna det aktuella nätverket |
| `omarchy network wifi forget <ssid>` | Ta bort ett sparat nätverk |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi-radion |
| `omarchy network ethernet status` | Trådbundna gränssnitt, länkhastighet och IP |
| `omarchy network ethernet static`, `dhcp` | Fast eller automatisk adress |

Lägg till `--json` på de flesta av dem för att få utdata som ett skript kan läsa.

## DNS

Omarchy använder den DNS som ditt nätverk delar ut via DHCP. Du kan åsidosätta det för hela datorn under _Setup > Network > DNS_, där Cloudflare och Google finns ett klick bort. Välj _Custom_ för att skriva in dina egna servrar.

Från terminalen skriver `omarchy dns` ut den aktuella leverantören och `omarchy dns Cloudflare` ställer in en.

## Låsa Wi-Fi-bandet

Om din router lägger 2.4GHz, 5GHz och 6GHz på samma nätverksnamn kommer din bärbara dator ibland att hålla fast vid det långsamma. `omarchy network band` visar vilket band du är på, och `omarchy network band 5` låser det. Använd `auto` för att låta den välja igen.

Det här låser bandet snarare än en specifik åtkomstpunkt, så du fortsätter att röra dig mellan APs som vanligt.

## Hur snabbt är det?

_Trigger > Speed Test > Network Speed Test_ mäter din faktiska hastighet upp och ner med ett par mätare. Från terminalen är det `omarchy network speedtest down` eller `up`. Det mäter mot Omarchys egen tjänst och räknar bara sina egna testöverföringar, så andra nedladdningar som körs samtidigt kan göra resultatet långsammare men läggs inte till i det. (Det finns ett hastighetstest för disk alldeles bredvid i den menyn, om du mäter den andra flaskhalsen.)

## Byta namn på din dator

Din dators namn är det som andra datorer ser på nätverket och i Tailscale. Du valde det under installationen, och du ändrar det med _Setup > Network > Hostname_ i Omarchy-menyn, eller `omarchy setup hostname workshop` i en terminal.

Ett namn kan använda bokstäver, siffror och bindestreck, upp till 63 tecken, och får inte börja eller sluta med ett bindestreck.

## Brandväggen

Brandväggen är på som standard och blockerar all inkommande trafik, med ett undantag: port 53317, så att fildelning med LocalSend (se [GUI:er](20-guis.md)) fungerar direkt från start.

SSH, för att logga in på den här datorn på distans, är avstängt tills du slår på det med _Setup > Security > SSH > Allow SSH Logins_, vilket startar tjänsten, öppnar port 22 med hastighetsbegränsning mot brute force och auktoriserar en nyckel. Docker är också låst, så att containrar inte av misstag kan exponera sig för omvärlden. Se [säkerhet](49-security.md#the-firewall) för hela historien.

## Tailscale

[Tailscale](https://tailscale.com/) är ett mesh-VPN som gör det enkelt och säkert att nå alla dina datorer och servrar över internet. Installera det med _Install > Service > Tailscale_.

Det ger dig en Tailscale-panel i överlisten, som ansluter och kopplar från ditt tailnet (Tailscales namn för ditt privata nätverk av datorer), byter konto och väljer en utgångsnod. Både dina egna datorer och Mullvad-regioner visas i den listan.

Panelen bläddrar också bland dina datorer, och det är där Taildrop, Tailscales filsändning, finns:

| Tangent | På den valda datorn |
| --- | --- |
| `s` | Skicka filer till den |
| `c` | Kopiera dess IP |
| `n` | Kopiera dess namn |
| `d` | Kopiera dess fullständiga DNS-namn |

Terminalmotsvarigheten är `omarchy tailscale send <machine> [file...]`. Filer som skickas till dig hamnar automatiskt i `~/Downloads`, och aviseringen som meddelar att något har kommit väntar tills du klickar upp den eller avfärdar den, så att en fil som dyker upp medan du är borta fortfarande finns kvar när du kommer tillbaka.

Installationen lägger också till en webbapp för Tailscales administrationskonsol.

### Nå ett annat tailnet

Tailscale är på ett tailnet i taget, så att nå jobbdatorer från ditt tailnet hemma innebär att växla fram och tillbaka. En brygga besparar dig det. Välj den andra anslutningen i Tailscale-panelen och tryck på `b` (eller dess bryggknapp), logga in på den i webbläsaren, så svarar dess datorer över ssh på `<machine>.<tailnet>.local` medan Tailscale stannar där det är:

```
ssh server.example.com.local
```

Det täcker allt som går via ssh, som git, rsync, scp och fjärrterminaler. Git-remotes som `https://server.example.com/app.git` fungerar också, på standardporten. Dess webbplatser öppnas i Chromium, Chrome och Brave med sina egna namn, som `https://server.example.com` eller datorns `ts.net`-namn, när webbläsaren startar om efter bryggningen, vilket Omarchy erbjuder sig att göra åt dig. Medan bryggan är nere ansluter de webbplatserna direkt, så de öppnas fortfarande när Tailscale självt är på det tailnetet. Bryggan visas i det andra tailnetet som en egen dator, uppkallad efter den här med `-bridge` på slutet, och den startar igen vid varje inloggning tills du trycker på `b` en gång till. Det loggar ut den, vilket lämnar den i det andra tailnetets datorlista som offline tills någon tar bort den i administrationskonsolen. Dess datorer visas också under Machines i panelen, med det namn som ssh når dem på, och Taildrop fungerar med dina egna enheter där åt båda hållen: skicka filer till dem från panelen, och det de skickar till bryggan hamnar i `~/Downloads` som allt annat. Terminalmotsvarigheten är `omarchy tailscale bridge add|remove|list`.

## Andra VPN:er

Tailscale och NordVPN har installationsprogram under _Install > Service_ (se [kommersiella appar och tjänster](22-commercial-apps-services.md)). För ett VPN som din arbetsgivare eller leverantör ger dig som en konfigurationsfil använder du NetworkManager direkt från terminalen. Nätverkspanelen listar inte VPN-anslutningar, så att slå på och av dem sker också där.

**WireGuard** behöver inget installerat. Med `.conf`-filen du fick:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Anslutningen får namn efter filen. NetworkManager aktiverar automatisk anslutning för den importerade tunneln. För en anslutning som du vill starta för hand kör du `nmcli connection modify work connection.autoconnect no`. Håll den ursprungliga konfigurationsfilen privat eftersom den innehåller din privata nyckel.

**OpenVPN** behöver först NetworkManagers plugin, som inte är förinstallerad:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` frågar efter användarnamn och lösenord om VPN:et vill ha dem. `nmtui` kan också slå på och av båda typerna, under _Activate a connection_.

## När det slutar fungera

Innan du startar om, prova att starta om den krånglande delen för sig själv: _Update > Hardware > Wi-Fi_ i Omarchy-menyn. Se [felsökning](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

För att kontrollera om Wi-Fi- och Bluetooth-hårdvaran överhuvudtaget fungerar kör du `omarchy rollcall`. Se [fungerar all min hårdvara?](50-troubleshooting.md#is-all-my-hardware-working).
