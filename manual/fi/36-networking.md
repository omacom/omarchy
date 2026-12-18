# Verkko

Pääset Wi-Fi-verkkoon napsauttamalla verkkokuvaketta [yläpalkissa](09-the-top-bar.md) tai painamalla `Super + Ctrl + N`. Paneeli etsii Wi-Fi-verkkoja, näyttää signaalin voimakkuuden ja muodostaa yhteyden. Ethernet ei tarvitse mitään: kytke kaapeli, ja se toimii.

Jos pysyt mieluummin päätteessä, `nmtui` antaa samat säätimet, ja käytössä on myös `omarchy network` -komentoryhmä, jota käsitellään [alla](#networking-from-the-terminal). Kaiken takana on NetworkManager, Linuxin tavallinen verkkopalvelu.

## Kirjautuminen hotellin ja lentoaseman Wi-Fi-verkkoon

Hotellit, lentoasemat ja kahvilat antavat usein liittyä Wi-Fi-verkkoonsa, mutta estävät internetin, kunnes olet kirjautunut sisään tai hyväksynyt niiden ehdot verkkosivulla. Omarchy huomaa, kun verkko toimii näin.

1. Muodosta yhteys verkkoon tavalliseen tapaan verkkopaneelista (`Super + Ctrl + N`).
2. Verkko on merkitty tekstillä _Kirjautuminen vaaditaan_, ja paneeli näyttää _Kirjaudu verkkoon_ -painikkeen. Napsauta sitä.
3. Verkon kirjautumissivu avautuu pienessä kelluvassa ikkunassa. Kirjaudu sisään tai hyväksy ehdot.
4. Ikkuna sulkeutuu itsestään, kun olet verkossa.

Jos käytät [Tailscale](#tailscale)-poistumissolmua, Omarchy keskeyttää sen kirjautumisen ajaksi, koska kirjautumissivua ei voi saavuttaa tunnelin kautta, ja kytkee saman poistumissolmun takaisin päälle, kun olet verkossa. Ilmoitus kertoo, kun se tekee molemmat.

Jos paneeli sen sijaan sanoo _Rajoitettu internet-yhteys_, verkolla ei ole tarjota kirjautumissivua. Se on yhdistetty, mutta sen takana oleva internet ei vastaa.

## Wi-Fi-verkkosi jakaminen

Sen sijaan, että lukisit pitkän salasanan ääneen, avaa Omarchyn valikosta (`Super + Space`) _Asetukset > Verkko > QR-koodi_, kun olet Wi-Fi-verkossa. Näytölle tulee QR-koodi, jonka mikä tahansa puhelimen kamera voi skannata liittyäkseen verkkoon. Se on yksi niistä asioista, joita tulet käyttämään enemmän kuin uskoisitkaan, kun tiedät sen olevan olemassa.

Jos tarvitset itse salasanan, `omarchy network password <interface>` tulostaa sen.

## Työpaikan ja yliopiston Wi-Fi-verkot

eduroam- tai työpaikan Wi-Fi-verkkoa varten noudata oppilaitoksesi Linux-ohjeita. Käytä sen tarjoamaa yhteysprofiilia tai määritä NetworkManagerissa sen määrittämä todennusmenetelmä, luotettu varmenne ja palvelimen nimi.

Omarchyn verkkopaneeli ja sen Wi-Fi-komento voivat luoda PEAP/MSCHAPv2-profiilin käyttäjänimestä ja salasanalauseesta. Molemmat jättävät palvelimen varmenneasetukset tyhjiksi, joten tietokoneesi ei voi varmistaa, että verkko kuuluu oppilaitoksellesi.

## Piilotetut verkot

Verkko, joka ei lähetä nimeään, ei näy luettelossa, joten liityt siihen nimellä päätteestä:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jos sinulta kysytään, anna Wi-Fi-salasana. NetworkManager tallentaa yhteyden seuraavaa kertaa varten.

## Staattinen IP Ethernetissä

Ethernet saa osoitteensa automaattisesti. Jos tarvitset kiinteän osoitteen, esimerkiksi palvelinta tai verkkoa ilman DHCP:tä varten, aseta se päätteestä:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` palauttaa automaattisen osoitteenmuodostuksen, ja `omarchy network ethernet status` näyttää linkin nopeuden ja nykyisen osoitteen. Jos asetat DNS:n valitsimella `--dns`, langallisen verkon profiili säilyttää kyseisen asetuksen. Jos haluat palauttaa automaattisen DNS:n koko järjestelmässä, valitse _Asetukset > Verkko > DNS > DHCP_.

## Verkko päätteestä

Kaikelle, mitä verkkopaneeli tekee, on komento, ja sitä myös agenttisi käyttää:

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy network wifi status` | Radio, yhteys, signaali, kaista ja IP |
| `omarchy network wifi list --rescan` | Lähellä olevat verkot (`--known` tallennetuille) |
| `omarchy network wifi connect <ssid>` | Liity verkkoon |
| `omarchy network wifi disconnect` | Poistu nykyisestä verkosta |
| `omarchy network wifi forget <ssid>` | Poista tallennettu verkko |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi-radio |
| `omarchy network ethernet status` | Langalliset liitännät, linkin nopeus ja IP |
| `omarchy network ethernet static`, `dhcp` | Kiinteä tai automaattinen osoite |

Lisää `--json` useimpiin niistä, niin saat tulosteen, jonka komentosarja voi lukea.

## DNS

Omarchy käyttää mitä tahansa DNS:ää, jonka verkkosi jakaa DHCP:n kautta. Voit ohittaa sen koko koneelle kohdassa _Asetukset > Verkko > DNS_, jossa Cloudflare ja Google ovat yhden napsautuksen päässä. Valitse _Mukautettu_, kun haluat kirjoittaa omat palvelimesi.

Päätteestä `omarchy dns` tulostaa nykyisen palveluntarjoajan ja `omarchy dns Cloudflare` asettaa sellaisen.

## Wi-Fi-kaistan kiinnittäminen

Jos reitittimesi laittaa 2.4GHz, 5GHz ja 6GHz samaan verkon nimeen, kannettavasi takertuu joskus hitaaseen kaistaan. `omarchy network band` näyttää, millä kaistalla olet, ja `omarchy network band 5` kiinnittää sen. Käytä `auto`, kun haluat antaa sen valita uudelleen.

Tämä kiinnittää kaistan tietyn tukiaseman sijaan, joten jatkat verkkovierailua AP:ien välillä normaalisti.

## Kuinka nopea se on?

_Käynnistä > Nopeustesti > Verkon nopeustesti_ mittaa todellisen lähetys- ja latausnopeutesi kahdella mittarilla. Päätteestä se on `omarchy network speedtest down` tai `up`. Se mittaa Omarchyn omaa palvelua vasten ja laskee vain omat testisiirtonsa, joten muut samanaikaiset lataukset voivat hidastaa tulosta, mutta niitä ei lisätä siihen. (Siinä valikossa sen vieressä on levyn nopeustesti, jos vertailet toista pullonkaulaa.)

## Tietokoneesi nimen vaihtaminen

Tietokoneesi nimi on se, minkä muut koneet näkevät verkossa ja Tailscalessa. Valitsit sen asennuksen aikana, ja vaihdat sen Omarchyn valikon kohdassa _Asetukset > Verkko > Isäntänimi_ tai päätteessä komennolla `omarchy setup hostname workshop`.

Nimessä voi käyttää kirjaimia, numeroita ja yhdysmerkkejä, enintään 63 merkkiä, eikä se voi alkaa tai päättyä yhdysmerkillä.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen yhtä poikkeusta lukuun ottamatta: portti 53317, joten LocalSend-tiedostonjako (katso [graafiset käyttöliittymät](20-guis.md)) toimii suoraan.

SSH, jolla voit kirjautua tälle koneelle etänä, on pois päältä, kunnes kytket sen päälle kohdassa _Asetukset > Turvallisuus > SSH > Salli SSH-kirjautumiset_, mikä käynnistää palvelun, avaa portin 22 rajoitettuna raa'an voiman hyökkäyksiä vastaan ja valtuuttaa avaimen. Docker on myös lukittu, joten säiliöt eivät voi vahingossa paljastaa itseään maailmalle. Katso [turvallisuus](49-security.md#the-firewall) koko tarinaa varten.

## Tailscale

[Tailscale](https://tailscale.com/) on mesh-VPN, joka tekee kaikkien tietokoneidesi ja palvelimiesi saavuttamisesta internetin kautta yksinkertaista ja turvallista. Asenna se kohdasta _Asenna > Palvelu > Tailscale_.

Saat yläpalkkiin Tailscale-paneelin, joka yhdistää ja katkaisee yhteyden tailnetiisi (Tailscalen nimi yksityiselle koneverkollesi), vaihtaa tilejä ja valitsee poistumissolmun. Omat koneesi ja Mullvad-alueet näkyvät molemmat kyseisessä luettelossa.

Paneeli selaa myös koneitasi, ja siellä Taildrop, Tailscalen tiedostojen lähetystapa, sijaitsee:

| Näppäin | Valitulla koneella |
| --- | --- |
| `s` | Lähetä sille tiedostoja |
| `c` | Kopioi sen IP |
| `n` | Kopioi sen nimi |
| `d` | Kopioi sen täydellinen DNS-nimi |

Vastaava komento päätteessä on `omarchy tailscale send <machine> [file...]`. Sinulle lähetetyt tiedostot saapuvat automaattisesti kansioon `~/Downloads`, ja saapumisesta kertova ilmoitus odottaa, kunnes napsautat sen auki tai hylkäät sen, joten poissa ollessasi saapunut tiedosto on yhä siellä, kun palaat.

Sen asentaminen lisää myös verkkosovelluksen Tailscalen hallintakonsolia varten.

### Toisen tailnetin saavuttaminen

Tailscale on kerrallaan yhdessä tailnetissä, joten työkoneiden saavuttaminen kotisi tailnetistä tarkoittaa edestakaista vaihtamista. Silta säästää sinut siltä. Valitse toinen yhteys Tailscale-paneelista ja paina `b` (tai sen siltapainiketta), kirjaudu siihen selaimessa, ja sen koneet vastaavat ssh:n kautta osoitteessa `<machine>.<tailnet>.local`, kun Tailscale pysyy siellä missä on:

```
ssh server.example.com.local
```

Tämä kattaa kaiken, mikä kulkee ssh:n kautta, kuten git, rsync, scp ja etäpäätteet. Myös Git-etävarastot, kuten `https://server.example.com/app.git`, toimivat vakioportissa. Sen verkkosivustot avautuvat Chromiumissa, Chromessa ja Bravessa omilla nimillään, kuten `https://server.example.com` tai koneen `ts.net`-nimellä, kun selain on käynnistynyt uudelleen siltauksen jälkeen, minkä Omarchy tarjoaa tehdä puolestasi. Kun silta on poissa käytöstä, kyseiset sivustot muodostavat yhteyden suoraan, joten ne avautuvat yhä, kun Tailscale itse on kyseisessä tailnetissä. Silta näkyy toisessa tailnetissä omana koneenaan, nimettynä tämän koneen mukaan niin, että lopussa on `-bridge`, ja se käynnistyy uudelleen jokaisessa sisäänkirjautumisessa, kunnes painat `b` vielä kerran. Se kirjaa sen ulos, mikä jättää sen toisen tailnetin koneluetteloon ei-verkossa olevana, kunnes joku poistaa sen hallintakonsolista. Sen koneet näkyvät myös paneelin Koneet-kohdassa nimellä, jolla ssh ne saavuttaa, ja Taildrop toimii omien laitteidesi kanssa siellä molempiin suuntiin: lähetä niille tiedostoja paneelista, ja se, mitä ne lähettävät sillalle, saapuu kansioon `~/Downloads` kuten kaikki muukin. Vastaava komento päätteessä on `omarchy tailscale bridge add|remove|list`.

## Muut VPN:t

Tailscalella ja NordVPN:llä on asentimet kohdassa _Asenna > Palvelu_ (katso [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md)). VPN:ää varten, jonka työnantajasi tai palveluntarjoajasi antaa sinulle määritystiedostona, käytät NetworkManageria suoraan päätteestä. Verkkopaneeli ei luettele VPN-yhteyksiä, joten niiden kytkeminen päälle ja pois tapahtuu myös siellä.

**WireGuard** ei tarvitse mitään asennettua. Saamallasi `.conf`-tiedostolla:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Yhteys nimetään tiedoston mukaan. NetworkManager ottaa automaattisen yhteyden käyttöön tuodulle tunnelille. Yhteyttä varten, jonka haluat käynnistää käsin, aja `nmcli connection modify work connection.autoconnect no`. Säilytä alkuperäinen määritystiedosto yksityisenä, koska se sisältää yksityisen avaimesi.

**OpenVPN** tarvitsee ensin NetworkManagerin lisäosan, jota ei ole esiasennettu:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` kysyy käyttäjänimeä ja salasanaa, jos VPN niitä haluaa. `nmtui` voi kytkeä kummankin tyypin päälle ja pois myös kohdassa _Aktivoi yhteys_.

## Kun se lakkaa toimimasta

Ennen uudelleenkäynnistystä kokeile käynnistää viallinen osa uudelleen yksinään: Omarchyn valikon _Päivitys > Laitteisto > Wi-Fi_. Katso [vianmääritys](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Voit tarkistaa, toimiiko Wi-Fi- ja Bluetooth-laitteisto lainkaan, ajamalla `omarchy rollcall`. Katso [toimiiko kaikki laitteistoni?](50-troubleshooting.md#is-all-my-hardware-working).
