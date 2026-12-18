# Verkkoyhteydet

Pääset Wi-Fi-verkkoon napsauttamalla verkkokuvaketta [yläpalkissa](09-the-top-bar.md) tai painamalla `Super + Ctrl + N`. Paneeli etsii Wi-Fi-verkkoja, näyttää signaalin voimakkuuden ja muodostaa yhteyden. Ethernet ei vaadi mitään: kytke kaapeli, ja se toimii.

Jos pysyt mieluummin päätteessä, `nmtui` tarjoaa samat säätimet, ja käytössä on myös `omarchy network` -komentoryhmä, jota käsitellään [alla](#networking-from-the-terminal). Kaiken takana on NetworkManager, Linuxin tavallinen verkkopalvelu.

## Kirjautuminen hotellin ja lentokentän Wi-Fi-verkkoon

Hotellit, lentokentät ja kahvilat antavat usein liittyä Wi-Fi-verkkoonsa, mutta estävät internetin käytön, kunnes olet kirjautunut sisään tai hyväksynyt niiden ehdot verkkosivulla. Omarchy huomaa, kun verkko toimii näin.

1. Muodosta yhteys verkkoon tavalliseen tapaan verkkopaneelista (`Super + Ctrl + N`).
2. Verkko on merkitty tekstillä _Kirjautuminen vaaditaan_, ja paneelissa näkyy _Kirjaudu verkkoon_ -painike. Napsauta sitä.
3. Verkon kirjautumissivu avautuu pieneen kelluvaan ikkunaan. Kirjaudu sisään tai hyväksy ehdot.
4. Ikkuna sulkeutuu itsestään, kun olet verkossa.

Jos käytät [Tailscale](#tailscale)-poistumissolmua, Omarchy keskeyttää sen kirjautumisen ajaksi, koska kirjautumissivua ei voi tavoittaa tunnelin kautta, ja kytkee saman poistumissolmun takaisin päälle, kun olet verkossa. Ilmoitus kertoo sinulle molemmista.

Jos paneelissa lukee sen sijaan _Rajoitettu internetyhteys_, verkolla ei ole tarjota kirjautumissivua. Yhteys on muodostettu, mutta sen takana oleva internet ei vastaa.

## Wi-Fi-verkkosi jakaminen

Sen sijaan, että lukisit pitkän salasanan ääneen, aja Omarchy-valikossa (`Super + Space`) _Asetukset > Verkko > QR-koodi_, kun olet Wi-Fi-verkossa. Näin näytölle tulee QR-koodi, jonka mikä tahansa puhelimen kamera voi skannata liittymistä varten. Tämä on yksi niistä asioista, joita käytät odotettua enemmän, kun tiedät sen olevan olemassa.

Jos tarvitset itse salasanan, `omarchy network password <interface>` tulostaa sen.

## Työpaikan ja yliopiston Wi-Fi

Noudata eduroam- tai työpaikan Wi-Fi-verkossa organisaatiosi Linux-asennusohjeita. Käytä sen tarjoamaa yhteysprofiilia tai määritä NetworkManagerissa sen ilmoittama todennusmenetelmä, luotettu varmenne ja palvelimen nimi.

Omarchyn verkkopaneeli ja sen Wi-Fi-komento voivat luoda PEAP/MSCHAPv2-profiilin käyttäjänimestä ja salasanalauseesta. Molemmat jättävät palvelimen varmenneasetukset tyhjiksi, joten tietokoneesi ei voi varmistaa, että verkko kuuluu organisaatiollesi.

## Piilotetut verkot

Verkko, joka ei lähetä nimeään, ei näy luettelossa, joten liityt siihen nimellä päätteestä:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jos sinua pyydetään, anna Wi-Fi-salasana. NetworkManager tallentaa yhteyden seuraavaa kertaa varten.

## Staattinen IP-osoite Ethernetissä

Ethernet saa osoitteensa automaattisesti. Jos tarvitset kiinteän osoitteen, esimerkiksi palvelinta tai verkkoa ilman DHCP:tä varten, aseta se päätteestä:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` palauttaa automaattisen osoitteenmuodostuksen, ja `omarchy network ethernet status` näyttää yhteysnopeuden ja nykyisen osoitteen. Jos asetat DNS:n valitsimella `--dns`, langallisen verkon profiili säilyttää kyseisen asetuksen. Kun haluat palauttaa automaattisen DNS:n koko järjestelmässä, valitse _Asetukset > Verkko > DNS > DHCP_.

## Verkon käyttö päätteestä

Kaikelle, mitä verkkopaneeli tekee, on komento, jota myös agenttisi käyttää:

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy network wifi status` | Radio, yhteys, signaali, taajuusalue ja IP-osoite |
| `omarchy network wifi list --rescan` | Lähellä olevat verkot (`--known` tallennetuille) |
| `omarchy network wifi connect <ssid>` | Liity verkkoon |
| `omarchy network wifi disconnect` | Poistu nykyisestä verkosta |
| `omarchy network wifi forget <ssid>` | Poista tallennettu verkko |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi-radio |
| `omarchy network ethernet status` | Langalliset liitännät, yhteysnopeus ja IP-osoite |
| `omarchy network ethernet static`, `dhcp` | Kiinteä tai automaattinen osoite |

Lisää useimpiin `--json`, niin saat tulosteen, jota skripti voi lukea.

## DNS

Omarchy käyttää mitä tahansa DNS:ää, jonka verkkosi jakaa DHCP:n kautta. Voit ohittaa sen koko koneessa kohdassa _Asetukset > Verkko > DNS_, jossa Cloudflare ja Google ovat yhden napsautuksen päässä. Valitse _Mukautettu_, kun haluat kirjoittaa omat palvelimesi.

Päätteestä `omarchy dns` tulostaa nykyisen palveluntarjoajan ja `omarchy dns Cloudflare` asettaa sellaisen.

## Wi-Fi-taajuusalueen kiinnittäminen

Jos reitittimesi käyttää samaa verkon nimeä taajuuksilla 2.4GHz, 5GHz ja 6GHz, kannettavasi takertuu joskus hitaaseen vaihtoehtoon. `omarchy network band` näyttää, millä taajuusalueella olet, ja `omarchy network band 5` kiinnittää sen. Käytä valintaa `auto`, kun haluat antaa sen valita uudelleen.

Tämä kiinnittää taajuusalueen eikä tiettyä tukiasemaa, joten siirryt jatkossakin AP:iden välillä normaalisti.

## Kuinka nopea se on?

_Käynnistin > Nopeustesti > Verkon nopeustesti_ mittaa todellisen lähetys- ja latausnopeutesi kahdella mittarilla. Päätteestä se on `omarchy network speedtest down` tai `up`. Se mittaa Omarchyn omaa palvelua vasten ja laskee vain omat testisiirtonsa, joten muut samanaikaisesti käynnissä olevat lataukset voivat hidastaa tulosta, mutta niitä ei lasketa siihen mukaan. (Samassa valikossa sen vieressä on levyn nopeustesti, jos mittaat toista pullonkaulaa.)

## Tietokoneesi uudelleennimeäminen

Tietokoneesi nimi on se, jonka muut koneet näkevät verkossa ja Tailscalessa. Valitsit sen asennuksen aikana, ja vaihdat sen Omarchy-valikossa kohdassa _Asetukset > Verkko > Isäntänimi_ tai päätteessä komennolla `omarchy setup hostname workshop`.

Nimessä voi olla kirjaimia, numeroita ja yhdysmerkkejä, enintään 63 merkkiä, eikä se voi alkaa tai päättyä yhdysmerkillä.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen yhtä poikkeusta lukuun ottamatta: portti 53317, joten LocalSend-tiedostonjako (katso [GUI-käyttöliittymät](20-guis.md)) toimii suoraan.

SSH, jolla kirjaudut tälle koneelle etänä, on pois päältä, kunnes kytket sen päälle kohdassa _Asetukset > Tietoturva > SSH > Salli SSH-kirjautumiset_. Se käynnistää palvelun, avaa portin 22 rajoitettuna raa'an voiman hyökkäyksiä vastaan ja valtuuttaa avaimen. Myös Docker on lukittu, joten kontit eivät voi vahingossa paljastaa itseään maailmalle. Koko tarina löytyy kohdasta [tietoturva](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) on mesh-VPN, joka tekee kaikkien tietokoneidesi ja palvelimiesi tavoittamisesta internetin kautta yksinkertaista ja turvallista. Asenna se kohdasta _Asenna > Palvelu > Tailscale_.

Se lisää Tailscale-paneelin yläpalkkiin. Paneelista voit yhdistää ja katkaista yhteyden tailnetiisi (Tailscalen nimi yksityiselle koneverkollesi), vaihtaa tilejä ja valita poistumissolmun. Sekä omat koneesi että Mullvadin alueet näkyvät kyseisessä luettelossa.

Paneelissa voit myös selata koneitasi, ja sieltä löytyy Taildrop, Tailscalen tiedostojen lähetystoiminto:

| Näppäin | Valitulla koneella |
| --- | --- |
| `s` | Lähetä sille tiedostoja |
| `c` | Kopioi sen IP |
| `n` | Kopioi sen nimi |
| `d` | Kopioi sen koko DNS-nimi |

Päätteessä vastaava komento on `omarchy tailscale send <machine> [file...]`. Sinulle lähetetyt tiedostot päätyvät automaattisesti kansioon `~/Downloads`, ja saapumisesta kertova ilmoitus odottaa, kunnes napsautat sen auki tai hylkäät sen, joten poissa ollessasi saapunut tiedosto on edelleen siellä, kun palaat.

Sen asentaminen lisää myös verkkosovelluksen Tailscalen hallintakonsolia varten.

### Toisen tailnetin tavoittaminen

Tailscale on kerrallaan yhdessä tailnetissä, joten työkoneiden tavoittaminen kotitailnetistä tarkoittaa edestakaista vaihtamista. Silta säästää sinut siltä. Valitse toinen yhteys Tailscale-paneelissa ja paina `b` (tai sen siltapainiketta), kirjaudu siihen selaimessa, ja sen koneet vastaavat ssh:n kautta osoitteessa `<machine>.<tailnet>.local`, kun Tailscale pysyy siellä, missä se on:

```
ssh server.example.com.local
```

Tämä kattaa kaiken, mikä kulkee ssh:n kautta, kuten gitin, rsyncin, scp:n ja etäpäätteet. Sen verkkosivustot avautuvat Chromiumissa, Chromessa ja Bravessa omilla nimillään, kuten `https://server.example.com` tai koneen `ts.net`-nimellä, kun selain käynnistyy uudelleen siltauksen jälkeen. Omarchy tarjoaa tehdä sen puolestasi. Kun silta on alhaalla, kyseiset sivustot muodostavat yhteyden suoraan, joten ne avautuvat edelleen, kun Tailscale itse on kyseisessä tailnetissä. Silta näkyy toisessa tailnetissä omana koneenaan, nimettynä tämän koneen mukaan niin, että lopussa on `-bridge`, ja se käynnistyy uudelleen jokaisessa kirjautumisessa, kunnes painat uudelleen `b`. Se kirjaa sen ulos, mikä jättää sen toisen tailnetin koneluetteloon offline-tilassa, kunnes joku poistaa sen hallintakonsolista. Sen koneet näkyvät myös paneelissa kohdassa Koneet sillä nimellä, jolla ssh tavoittaa ne, ja Taildrop toimii omien laitteidesi kanssa siellä molempiin suuntiin: lähetä niille tiedostoja paneelista, ja se, mitä ne lähettävät sillalle, päätyy kansioon `~/Downloads` kuten kaikki muukin. Päätteessä vastaava komento on `omarchy tailscale bridge add|remove|list`.

## Muut VPN:t

Tailscalelle ja NordVPN:lle on asennusohjelmat kohdassa _Asenna > Palvelu_ (katso [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md)). Jos työnantajasi tai palveluntarjoajasi antaa VPN:n määritystiedostona, käytät NetworkManageria suoraan päätteestä. Verkkopaneelissa ei ole VPN-yhteyksiä, joten myös niiden kytkeminen päälle ja pois tapahtuu siellä.

**WireGuard** ei vaadi mitään asennettavaa. Käytä saamaasi `.conf`-tiedostoa:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Yhteys nimetään tiedoston mukaan. NetworkManager ottaa automaattisen yhteyden käyttöön tuodulle tunnelille. Jos haluat käynnistää yhteyden käsin, aja `nmcli connection modify work connection.autoconnect no`. Pidä alkuperäinen määritystiedosto yksityisenä, koska se sisältää yksityisen avaimesi.

**OpenVPN** tarvitsee ensin NetworkManagerin lisäosan, jota ei ole esiasennettu:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` kysyy käyttäjänimeä ja salasanaa, jos VPN niitä haluaa. `nmtui` voi myös kytkeä molemmat tyypit päälle ja pois kohdassa _Aktivoi yhteys_.

## Kun se lakkaa toimimasta

Ennen uudelleenkäynnistystä yritä käynnistää viallinen osa uudelleen yksinään: _Päivitä > Laitteisto > Wi-Fi_ Omarchy-valikossa. Katso [vianmääritys](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Tarkistaaksesi, toimivatko Wi-Fi- ja Bluetooth-laitteet lainkaan, aja `omarchy rollcall`. Katso [toimiiko kaikki laitteistoni?](50-troubleshooting.md#is-all-my-hardware-working).
