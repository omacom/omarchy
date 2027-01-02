# Verkko

Pääset Wi-Fi-verkkoon napsauttamalla verkkokuvaketta [yläpalkissa](09-the-top-bar.md) tai painamalla `Super + Ctrl + N`. Paneeli etsii Wi-Fi-verkkoja, näyttää signaalin voimakkuuden ja muodostaa yhteyden. Ethernet ei tarvitse mitään: kytke kaapeli, ja se toimii.

Jos pysyt mieluummin päätteessä, `nmtui` tarjoaa samat säädöt, ja käytössä on myös `omarchy network` -komentoryhmä, jota käsitellään [alla](#networking-from-the-terminal). Kaiken takana on NetworkManager, Linuxin tavallinen verkkopalvelu.

## Kirjautuminen hotellin ja lentokentän Wi-Fi-verkkoon

Hotellit, lentokentät ja kahvilat antavat usein liittyä Wi-Fi-verkkoonsa, mutta estävät internetin käytön, kunnes olet kirjautunut sisään tai hyväksynyt niiden ehdot verkkosivulla. Omarchy huomaa, kun verkko tekee näin.

1. Muodosta yhteys verkkoon tavalliseen tapaan verkkopaneelista (`Super + Ctrl + N`).
2. Verkko on merkitty tekstillä _Kirjautuminen vaaditaan_, ja paneelissa näkyy _Kirjaudu verkkoon_ -painike. Napsauta sitä.
3. Verkon kirjautumissivu avautuu pieneen kelluvaan ikkunaan. Kirjaudu sisään tai hyväksy ehdot.
4. Ikkuna sulkeutuu itsestään, kun olet verkossa.

Jos käytät [Tailscale](#tailscale)-poistumissolmua, Omarchy keskeyttää sen kirjautumisen ajaksi, koska kirjautumissivua ei voi tavoittaa tunnelin kautta, ja ottaa saman poistumissolmun takaisin käyttöön, kun olet verkossa. Ilmoitus kertoo molemmista.

Jos paneelissa lukee sen sijaan _Rajoitettu internetyhteys_, verkolla ei ole tarjota kirjautumissivua. Se on yhdistetty, mutta sen takana oleva internet ei vastaa.

## Wi-Fi-verkkosi jakaminen

Sen sijaan, että lukisit pitkän salasanan ääneen, avaa Omarchy-valikosta (`Super + Space`) _Asetukset > Verkko > QR Code_, kun olet Wi-Fi-verkossa. Näytölle ilmestyy QR Code, jonka mikä tahansa puhelimen kamera voi skannata ja liittyä sen avulla. Tätä tulet käyttämään enemmän kuin arvaatkaan, kun kerran tiedät sen olevan olemassa.

Jos tarvitset itse salasanan, `omarchy network password <interface>` tulostaa sen.

## Työpaikan ja yliopiston Wi-Fi

Noudata eduroam- tai työpaikan Wi-Fi-verkossa oppilaitoksesi Linux-ohjeita. Käytä sen tarjoamaa yhteysprofiilia tai määritä NetworkManagerissa sen ilmoittama todennusmenetelmä, luotettu varmenne ja palvelimen nimi.

Omarchyn verkkopaneeli ja sen Wi-Fi-komento voivat luoda PEAP/MSCHAPv2-profiilin käyttäjänimestä ja salasanalauseesta. Molemmat jättävät palvelimen varmenneasetukset tyhjiksi, joten tietokoneesi ei voi varmistaa, että verkko kuuluu oppilaitoksellesi.

## Piilotetut verkot

Verkko, joka ei lähetä nimeään, ei näy luettelossa, joten liityt siihen nimellä päätteestä:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Anna Wi-Fi-salasana, jos sitä kysytään. NetworkManager tallentaa yhteyden seuraavaa kertaa varten.

## Staattinen IP Ethernetissä

Ethernet saa osoitteensa automaattisesti. Jos tarvitset kiinteän osoitteen, esimerkiksi palvelinta varten tai verkossa, jossa ei ole DHCP:tä, aseta se päätteestä:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` palauttaa automaattisen osoitteenmuodostuksen, ja `omarchy network ethernet status` näyttää yhteysnopeuden ja nykyisen osoitteen. Jos asetat DNS:n valitsimella `--dns`, langallisen yhteyden profiili säilyttää asetuksen. Palauta automaattinen DNS koko järjestelmässä valitsemalla _Asetukset > Verkko > DNS > DHCP_.

## Verkko päätteestä

Kaikelle, mitä verkkopaneeli tekee, on komento, jota myös agenttisi käyttää:

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy network wifi status` | Radio, yhteys, signaali, taajuuskaista ja IP |
| `omarchy network wifi list --rescan` | Lähellä olevat verkot (`--known` tallennetuille) |
| `omarchy network wifi connect <ssid>` | Liity verkkoon |
| `omarchy network wifi disconnect` | Poistu nykyisestä verkosta |
| `omarchy network wifi forget <ssid>` | Poista tallennettu verkko |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi-radio |
| `omarchy network ethernet status` | Langalliset liitännät, yhteysnopeus ja IP |
| `omarchy network ethernet static`, `dhcp` | Kiinteä tai automaattinen osoite |

Lisää useimpiin niistä `--json`, niin saat tulosteen, jota skripti voi lukea.

## DNS

Omarchy käyttää mitä tahansa DNS:ää, jonka verkkosi jakaa DHCP:n kautta. Voit ohittaa sen koko koneen osalta kohdassa _Asetukset > Verkko > DNS_, jossa Cloudflare ja Google ovat yhden napsautuksen päässä. Valitse _Mukautettu_, jos haluat kirjoittaa omat palvelimesi.

Päätteessä `omarchy dns` tulostaa nykyisen palveluntarjoajan ja `omarchy dns Cloudflare` asettaa sellaisen.

## Wi-Fi-taajuuskaistan kiinnittäminen

Jos reitittimesi käyttää samaa verkon nimeä 2.4GHz-, 5GHz- ja 6GHz-taajuuksilla, kannettavasi takertuu joskus hitaaseen niistä. `omarchy network band` näyttää, millä taajuuskaistalla olet, ja `omarchy network band 5` kiinnittää sen. Valitse `auto`, kun haluat antaa sen valita uudelleen.

Tämä kiinnittää taajuuskaistan eikä tiettyä tukiasemaa, joten liikut AP:ien välillä normaalisti.

## Kuinka nopea se on?

_Käynnistä > Nopeustesti > Verkko_ mittaa todellisen lähetys- ja latausnopeutesi kahdella mittarilla. Päätteessä se on `omarchy network speedtest down` tai `up`. Se mittaa Omarchyn omaa palvelua vasten ja laskee mukaan vain omat testisiirtonsa, joten muut samanaikaiset lataukset voivat hidastaa tulosta, mutta niitä ei lisätä siihen. (Samassa valikossa sen vieressä on levyn nopeustesti, jos vertailet toista pullonkaulaa.)

## Tietokoneesi uudelleennimeäminen

Tietokoneesi nimi on se, jonka muut koneet näkevät verkossa ja Tailscalessa. Valitsit sen asennuksen aikana, ja vaihdat sen Omarchy-valikon kohdassa _Asetukset > Verkko > Koneen nimi_ tai päätteessä komennolla `omarchy setup hostname workshop`.

Nimi voi sisältää kirjaimia, numeroita ja yhdysmerkkejä, enintään 63 merkkiä, eikä se voi alkaa tai päättyä yhdysmerkkiin.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen yhdellä poikkeuksella: portti 53317, jotta LocalSend-tiedostonjako (katso [graafiset käyttöliittymät](20-guis.md)) toimii suoraan.

SSH, jolla kirjaudut tälle koneelle etänä, on pois päältä, kunnes otat sen käyttöön kohdassa _Asetukset > Tietoturva > SSH > Salli kirjautumiset_. Se käynnistää palvelun, avaa portin 22 rajoitettuna raa'an voiman hyökkäyksiä vastaan ja valtuuttaa avaimen. Docker on myös lukittu, joten kontit eivät voi vahingossa paljastaa itseään maailmalle. Koko tarina on kohdassa [tietoturva](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) on mesh-VPN, joka tekee kaikkien tietokoneidesi ja palvelimiesi tavoittamisesta internetin kautta yksinkertaista ja turvallista. Asenna se kohdasta _Asenna > Palvelu > Tailscale_.

Saat yläpalkkiin Tailscale-paneelin, joka yhdistää ja katkaisee yhteyden tailnetiisi (Tailscalen nimi yksityiselle koneverkollesi), vaihtaa tilejä ja valitsee poistumissolmun. Sekä omat koneesi että Mullvad-alueet näkyvät luettelossa.

Paneelissa voit myös selata koneitasi, ja siellä Taildrop, Tailscalen tiedostojen lähetys, asuu:

| Näppäin | Valitulla koneella |
| --- | --- |
| `s` | Lähetä sille tiedostoja |
| `c` | Kopioi sen IP |
| `n` | Kopioi sen nimi |
| `d` | Kopioi sen koko DNS-nimi |

Päätettä vastaava komento on `omarchy tailscale send <machine> [file...]`. Sinulle lähetetyt tiedostot päätyvät automaattisesti kansioon `~/Downloads`, ja saapumisesta kertova ilmoitus odottaa, kunnes napsautat sen auki tai hylkäät sen, joten tiedosto, joka saapuu poissa ollessasi, on yhä siellä palatessasi.

Asennus lisää myös verkkosovelluksen Tailscalen hallintakonsolia varten.

### Toisen tailnetin tavoittaminen

Tailscale on kerrallaan yhdessä tailnetissä, joten työkoneiden tavoittaminen kotisi tailnetistä edellyttää edestakaista vaihtamista. Silta säästää sinut siltä. Valitse toinen yhteys Tailscale-paneelista ja paina `b` (tai sen siltapainiketta), kirjaudu siihen selaimessa, ja sen koneet vastaavat ssh:n kautta osoitteessa `<machine>.<tailnet>.local`, kun Tailscale pysyy siellä missä on:

```
ssh server.example.com.local
```

Tämä kattaa kaiken, mikä kulkee ssh:n kautta, kuten git, rsync, scp ja etäpäätteet. Myös Git-etävarastot, kuten `https://server.example.com/app.git`, toimivat vakioportissa. Sen verkkosivustot avautuvat Chromiumissa, Chromessa ja Bravessa omilla nimillään, kuten `https://server.example.com` tai koneen `ts.net`-nimellä, kun selain on käynnistynyt uudelleen sillan muodostamisen jälkeen. Omarchy tarjoaa tehdä sen puolestasi. Kun silta on alhaalla, sivustot muodostavat yhteyden suoraan, joten ne avautuvat yhä, kun Tailscale itse on kyseisessä tailnetissä. Silta näkyy toisessa tailnetissä omana koneenaan, nimettynä tämän koneen mukaan niin, että nimen perässä on `-bridge`, ja se käynnistyy uudelleen jokaisella kirjautumisella, kunnes painat `b` vielä kerran. Se kirjaa sen ulos, mikä jättää sen toisen tailnetin koneluetteloon offline-tilaan, kunnes joku poistaa sen hallintakonsolista. Sen koneet näkyvät myös paneelin Koneet-kohdassa nimellä, jolla ssh tavoittaa ne, ja Taildrop toimii omien laitteidesi kanssa siellä molempiin suuntiin: lähetä niille tiedostoja paneelista, ja se, mitä ne lähettävät sillalle, päätyy kansioon `~/Downloads` kuten kaikki muukin. Päätettä vastaava komento on `omarchy tailscale bridge add|remove|list`.

## Muut VPN:t

Tailscalella ja NordVPN:llä on asentimet kohdassa _Asenna > Palvelu_ (katso [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md)). VPN:ää, jonka työnantajasi tai palveluntarjoajasi antaa sinulle asetustiedostona, käytät NetworkManagerin kautta suoraan päätteestä. Verkkopaneeli ei luettele VPN-yhteyksiä, joten niiden ottaminen käyttöön ja poistaminen käytöstä tapahtuu myös siellä.

**WireGuard** ei tarvitse mitään asennettavaksi. Käytä saamaasi `.conf`-tiedostoa:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Yhteys nimetään tiedoston mukaan. NetworkManager ottaa tuodulle tunnelille automaattisen yhteyden käyttöön. Jos haluat käynnistää yhteyden käsin, aja `nmcli connection modify work connection.autoconnect no`. Pidä alkuperäinen asetustiedosto yksityisenä, koska se sisältää yksityisen avaimesi.

**OpenVPN** tarvitsee ensin NetworkManagerin lisäosan, jota ei ole esiasennettu:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` kysyy käyttäjänimeä ja salasanaa, jos VPN niitä haluaa. `nmtui` voi myös ottaa kumman tahansa käyttöön ja pois käytöstä kohdassa _Aktivoi yhteys_.

## Kun se lakkaa toimimasta

Ennen uudelleenkäynnistystä kokeile käynnistää uudelleen vain ongelman aiheuttava osa: Omarchy-valikon _Päivitys > Laitteisto > Wi-Fi_. Katso [vianmääritys](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Tarkista, toimiiko Wi-Fi- ja Bluetooth-laitteisto ylipäänsä, ajamalla `omarchy rollcall`. Katso [toimiiko kaikki laitteistoni?](50-troubleshooting.md#is-all-my-hardware-working).
