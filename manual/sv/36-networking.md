# Nätverk

För att ansluta till Wi-Fi klickar du på nätverksikonen i [det övre fältet](09-the-top-bar.md) eller trycker på `Super + Ctrl + N`. Den panelen söker efter Wi-Fi-nätverk, visar signalstyrka och ansluter. Ethernet behöver ingenting alls: koppla in det så fungerar det.

Om du hellre stannar i terminalen ger `nmtui` dig samma kontroller, och det finns också en kommandogrupp med `omarchy network`, som beskrivs [nedan](#networking-from-the-terminal). Bakom allt detta ligger NetworkManager, den vanliga nätverkstjänsten i Linux.

## Logga in på Wi-Fi på hotell och flygplatser

Hotell, flygplatser och kaféer låter dig ofta ansluta till deras Wi-Fi men blockerar internet tills du har loggat in eller godkänt deras villkor på en webbsida. Omarchy upptäcker när ett nätverk gör detta.

1. Anslut till nätverket som vanligt från nätverkspanelen (`Super + Ctrl + N`).
2. Nätverket markeras som _Inloggning krävs_, och panelen visar en knapp med texten _Logga in på nätverket_. Klicka på den.
3. Nätverkets inloggningssida öppnas i ett litet flytande fönster. Logga in eller godkänn villkoren.
4. Fönstret stängs av sig självt när du är online.

Om du använder en utgångsnod i [Tailscale](#tailscale) pausar Omarchy den medan du loggar in, eftersom inloggningssidan inte kan nås genom tunneln, och slår på samma utgångsnod igen när du är online. En avisering berättar när den gör båda delarna.

Om panelen i stället säger _Begränsad internetåtkomst_ har nätverket ingen inloggningssida att erbjuda. Det är anslutet, men internet bakom det svarar inte.

## Dela ditt Wi-Fi

I stället för att läsa upp ett långt lösenord högt kör du _Inställningar > Nätverk > QR Code_ i Omarchy-menyn (`Super + Space`) medan du är ansluten till Wi-Fi. Då visas en QR-kod på skärmen som vilken telefonkamera som helst kan skanna för att ansluta. Det är en sådan sak som du kommer att använda oftare än du tror när du väl vet att den finns där.

Om du faktiskt behöver själva lösenordet skriver `omarchy network password <interface>` ut det.

## Wi-Fi på jobbet och universitetet

För eduroam eller Wi-Fi på jobbet följer du din institutions installationsanvisningar för Linux. Använd den anslutningsprofil den tillhandahåller, eller konfigurera den autentiseringsmetod, det betrodda certifikat och det servernamn som den anger i NetworkManager.

Nätverkspanelen i Omarchy och dess Wi-Fi-kommando kan skapa en PEAP/MSCHAPv2-profil från ett användarnamn och en lösenfras. Båda lämnar inställningarna för servercertifikat tomma, så din dator kan inte verifiera att nätverket tillhör din institution.

## Dolda nätverk

Ett nätverk som inte sänder ut sitt namn finns inte med i listan, så du ansluter till det med namn från terminalen:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Om du blir tillfrågad anger du Wi-Fi-lösenordet. NetworkManager sparar anslutningen till nästa gång.

## En statisk IP-adress på Ethernet

Ethernet får sin adress automatiskt. Om du behöver en fast adress, till exempel för en server eller ett nätverk utan DHCP, ställer du in den från terminalen:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` återställer automatisk adressering, och `omarchy network ethernet status` visar länkhastigheten och den aktuella adressen. Om du ställer in DNS med `--dns` behåller den trådbundna profilen den inställningen. För att återställa automatisk DNS i hela systemet väljer du _Inställningar > Nätverk > DNS > DHCP_.

## Nätverk från terminalen

Allt som nätverkspanelen gör har ett kommando, och det är också det som din agent använder:

| Kommando | Vad det gör |
| --- | --- |
| `omarchy network wifi status` | Radio, anslutning, signal, band och IP |
| `omarchy network wifi list --rescan` | Nätverk i närheten (`--known` för sparade) |
| `omarchy network wifi connect <ssid>` | Anslut till ett nätverk |
| `omarchy network wifi disconnect` | Lämna det aktuella nätverket |
| `omarchy network wifi forget <ssid>` | Ta bort ett sparat nätverk |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi-radion |
| `omarchy network ethernet status` | Trådbundna gränssnitt, länkhastighet och IP |
| `omarchy network ethernet static`, `dhcp` | Fast eller automatisk adress |

Lägg till `--json` i de flesta av dem för utdata som ett skript kan läsa.

## DNS

Omarchy använder den DNS som ditt nätverk delar ut via DHCP. Du kan åsidosätta det för hela datorn under _Inställningar > Nätverk > DNS_, där Cloudflare och Google finns ett klick bort. Välj _Anpassad_ för att skriva in dina egna servrar.

Från terminalen skriver `omarchy dns` ut den aktuella leverantören och `omarchy dns Cloudflare` ställer in en.

## Lås fast Wi-Fi-bandet

Om din router lägger 2.4GHz, 5GHz och 6GHz under samma nätverksnamn kommer din bärbara dator ibland att klamra sig fast vid det långsamma. `omarchy network band` visar vilket band du använder, och `omarchy network band 5` låser fast det. Använd `auto` för att låta det välja igen.

Detta låser bandet snarare än en specifik åtkomstpunkt, så du fortsätter att roama mellan APs som vanligt.

## Hur snabbt är det?

_Utlösare > Hastighetstest > Nätverkshastighetstest_ mäter din faktiska hastighet upp och ner med ett par mätare. Från terminalen är det `omarchy network speedtest down` eller `up`. Det mäter mot Omarchys egen tjänst och räknar bara sina egna testöverföringar, så andra nedladdningar som körs samtidigt kan göra resultatet långsammare men läggs inte till i det. (Det finns ett diskhastighetstest bredvid det i den menyn, om du benchmarkar den andra flaskhalsen.)

## Byta namn på din dator

Din dators namn är det som andra datorer ser på nätverket och i Tailscale. Du valde det under installationen, och du ändrar det med _Inställningar > Nätverk > Värdnamn_ i Omarchy-menyn, eller `omarchy setup hostname workshop` i en terminal.

Ett namn kan innehålla bokstäver, siffror och bindestreck, vara upp till 63 tecken långt och får inte börja eller sluta med ett bindestreck.

## Brandväggen

Brandväggen är på som standard och blockerar all inkommande trafik, med ett undantag: port 53317, så att LocalSend-fildelning (se [GUI:er](20-guis.md)) fungerar direkt från start.

SSH, för att logga in på den här datorn på distans, är avstängt tills du slår på det med _Inställningar > Säkerhet > SSH > Tillåt SSH-inloggningar_, vilket startar tjänsten, öppnar port 22 med hastighetsbegränsning mot brute force och auktoriserar en nyckel. Docker är också låst, så att containrar inte av misstag kan exponera sig för världen. Se [säkerhet](49-security.md#the-firewall) för hela historien.

## Tailscale

[Tailscale](https://tailscale.com/) är ett mesh-VPN som gör det enkelt och säkert att nå alla dina datorer och servrar via internet. Installera det med _Installera > Tjänst > Tailscale_.

Det ger dig en Tailscale-panel i det övre fältet, som ansluter till och kopplar från ditt tailnet (Tailscales namn för ditt privata nätverk av datorer), byter konto och väljer en utgångsnod. Både dina egna datorer och Mullvad-regioner visas i den listan.

Panelen bläddrar också bland dina datorer, och det är där Taildrop, Tailscales fildelning, finns:

| Tangent | På den valda datorn |
| --- | --- |
| `s` | Skicka filer till den |
| `c` | Kopiera dess IP |
| `n` | Kopiera dess namn |
| `d` | Kopiera dess fullständiga DNS-namn |

Motsvarigheten i terminalen är `omarchy tailscale send <machine> [file...]`. Filer som skickas till dig hamnar automatiskt i `~/Downloads`, och aviseringen som meddelar att något har kommit väntar tills du klickar på den för att öppna den eller avfärdar den, så en fil som dyker upp medan du är borta finns fortfarande kvar när du kommer tillbaka.

När du installerar det läggs också en webbapp för Tailscales administratörskonsol till.

## Andra VPN-tjänster

Tailscale och NordVPN har installationsprogram under _Installera > Tjänst_ (se [kommersiella appar och tjänster](22-commercial-apps-services.md)). För ett VPN som din arbetsgivare eller leverantör ger dig som en konfigurationsfil använder du NetworkManager direkt från terminalen. Nätverkspanelen listar inte VPN-anslutningar, så att slå på och av dem sker också där.

**WireGuard** behöver ingenting installerat. Med den `.conf`-fil du fick:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Anslutningen får namn efter filen. NetworkManager aktiverar automatisk anslutning för den importerade tunneln. För en anslutning som du vill starta för hand kör du `nmcli connection modify work connection.autoconnect no`. Förvara den ursprungliga konfigurationsfilen privat eftersom den innehåller din privata nyckel.

**OpenVPN** behöver först NetworkManagers plugin, som inte är förinstallerat:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` frågar efter användarnamnet och lösenordet om VPN:et vill ha dem. `nmtui` kan också slå på och av båda typerna, under _Aktivera en anslutning_.

## När det slutar fungera

Innan du startar om provar du att starta om den krånglande delen för sig: _Uppdatera > Maskinvara > Wi-Fi_ i Omarchy-menyn. Se [felsökning](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

För att kontrollera om Wi-Fi- och Bluetooth-maskinvaran fungerar över huvud taget kör du `omarchy rollcall`. Se [fungerar all min maskinvara?](50-troubleshooting.md#is-all-my-hardware-working).
