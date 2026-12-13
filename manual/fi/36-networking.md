# Verkko

Wi-Fiin pääset napsauttamalla verkkokuvaketta [yläpalkissa](09-the-top-bar.md) tai painamalla `Super + Ctrl + N`. Paneeli etsii Wi-Fi-verkkoja, näyttää signaalin voimakkuuden ja muodostaa yhteyden. Ethernet ei tarvitse mitään: kytke se ja se toimii.

Jos pysyt mieluummin terminaalissa, `nmtui` tarjoaa samat säätimet, ja käytössä on myös `omarchy network` -komentoryhmä, josta lisää [alla](#networking-from-the-terminal). Kaiken takana on NetworkManager, Linuxin tavallinen verkkopalvelu.

## Kirjautuminen hotellin ja lentokentän Wi-Fi-verkkoon

Hotellit, lentokentät ja kahvilat antavat usein liittyä Wi-Fi-verkkoonsa, mutta estävät internetin, kunnes olet kirjautunut tai hyväksynyt niiden ehdot verkkosivulla. Omarchy huomaa, kun verkko tekee näin.

1. Muodosta yhteys verkkoon tavalliseen tapaan verkkopaneelista (`Super + Ctrl + N`).
2. Verkko on merkitty _Kirjautuminen vaaditaan_, ja paneelissa näkyy _Kirjaudu verkkoon_ -painike. Napsauta sitä.
3. Verkon kirjautumissivu avautuu pienessä kelluvassa ikkunassa. Kirjaudu sisään tai hyväksy ehdot.
4. Ikkuna sulkeutuu itsestään, kun olet verkossa.

Jos käytät [Tailscale](#tailscale)-poistumissolmua, Omarchy keskeyttää sen kirjautumisen ajaksi, koska kirjautumissivua ei voi tavoittaa tunnelin kautta, ja kytkee saman poistumissolmun takaisin päälle, kun olet verkossa. Ilmoitus kertoo sinulle molemmista.

Jos paneelissa lukee sen sijaan _Rajallinen internet-yhteys_, verkolla ei ole kirjautumissivua tarjottavana. Se on yhdistetty, mutta sen takana oleva internet ei vastaa.

## Wi-Fi-verkkosi jakaminen

Sen sijaan että lukisit pitkän salasanan ääneen, suorita Omarchy-valikossa (`Super + Space`) kohta _Asetukset > Verkko > QR-koodi_, kun olet Wi-Fi-verkossa. Näin ruudulle tulee QR-koodi, jonka mikä tahansa puhelimen kamera voi skannata liittyäkseen. Se on yksi niistä asioista, joita käytät odotettua enemmän, kun tiedät sen olevan olemassa.

Jos tarvitset itse salasanan, `omarchy network password <interface>` tulostaa sen.

## Työpaikan ja yliopiston Wi-Fi

Noudata eduroam- tai työpaikan Wi-Fi-verkkoa varten oppilaitoksesi Linux-ohjeita. Käytä sen tarjoamaa yhteysprofiilia tai määritä NetworkManagerissa sen määrittämä todennusmenetelmä, luotettu varmenne ja palvelimen nimi.

Omarchyn verkkopaneeli ja sen Wi-Fi-komento voivat luoda PEAP/MSCHAPv2-profiilin käyttäjänimestä ja salalauseesta. Molemmat jättävät palvelimen varmenneasetukset tyhjiksi, joten tietokoneesi ei voi varmistaa, että verkko kuuluu oppilaitoksellesi.

## Piilotetut verkot

Verkko, joka ei lähetä nimeään, ei ole luettelossa, joten liityt siihen nimellä terminaalista:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jos sinulta kysytään, syötä Wi-Fi-salasana. NetworkManager tallentaa yhteyden seuraavaa kertaa varten.

## Staattinen IP Ethernetissä

Ethernet saa osoitteensa automaattisesti. Jos tarvitset kiinteän osoitteen, esimerkiksi palvelinta tai verkkoa ilman DHCP:tä varten, aseta se terminaalista:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` palauttaa automaattisen osoitteenmuodostuksen, ja `omarchy network ethernet status` näyttää yhteysnopeuden ja nykyisen osoitteen. Jos asetat DNS:n `--dns`-valinnalla, kiinteä profiili säilyttää kyseisen asetuksen. Jos haluat palauttaa automaattisen DNS:n koko järjestelmässä, valitse _Asetukset > Verkko > DNS > DHCP_.

## Verkko terminaalista

Kaikelle, mitä verkkopaneeli tekee, on komento, jota myös agenttisi käyttää:

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy network wifi status` | Radio, yhteys, signaali, taajuusalue ja IP |
| `omarchy network wifi list --rescan` | Lähellä olevat verkot (`--known` tallennetuille) |
| `omarchy network wifi connect <ssid>` | Liity verkkoon |
| `omarchy network wifi disconnect` | Poistu nykyisestä verkosta |
| `omarchy network wifi forget <ssid>` | Poista tallennettu verkko |
| `omarchy network wifi on`, `off`, `toggle` | Wi-Fi-radio |
| `omarchy network ethernet status` | Langalliset liitännät, yhteysnopeus ja IP |
| `omarchy network ethernet static`, `dhcp` | Kiinteä tai automaattinen osoite |

Lisää useimpiin niistä `--json`, kun haluat tulosteen, jonka skripti voi lukea.

## DNS

Omarchy käyttää sitä DNS:ää, jonka verkkosi jakaa DHCP:n kautta. Voit ohittaa sen koko koneelle kohdassa _Asetukset > Verkko > DNS_, jossa Cloudflare ja Google ovat yhden napsautuksen päässä. Valitse _Mukautettu_, kun haluat kirjoittaa omat palvelimesi.

Terminaalista `omarchy dns` tulostaa nykyisen palveluntarjoajan ja `omarchy dns Cloudflare` asettaa sellaisen.

## Wi-Fi-taajuusalueen kiinnittäminen

Jos reitittimesi laittaa 2.4GHz, 5GHz ja 6GHz samaan verkon nimeen, kannettavasi takertuu joskus hitaaseen. `omarchy network band` näyttää, millä taajuusalueella olet, ja `omarchy network band 5` kiinnittää sen. Käytä `auto`-arvoa, kun haluat sen valitsevan taas itse.

Tämä kiinnittää taajuusalueen tietyn tukiaseman sijaan, joten liikut tukiasemien välillä normaalisti.

## Kuinka nopea se on?

_Käynnistin > Nopeustesti > Verkon nopeustesti_ mittaa todellisen lähetys- ja latausnopeutesi mittariparilla. Terminaalista se on `omarchy network speedtest down` tai `up`. Se mittaa Omarchyn omaa palvelua vasten ja laskee vain omat testisiirtonsa, joten muut samanaikaiset lataukset voivat hidastaa tulosta, mutta niitä ei lisätä siihen. (Levyn nopeustesti on sen vieressä samassa valikossa, jos mittaat toista pullonkaulaa.)

## Tietokoneesi uudelleennimeäminen

Tietokoneesi nimi on se, mitä muut koneet näkevät verkossa ja Tailscalessa. Valitsit sen asennuksen aikana, ja vaihdat sen Omarchy-valikossa kohdassa _Asetukset > Verkko > Isäntänimi_ tai terminaalissa komennolla `omarchy setup hostname workshop`.

Nimi voi sisältää kirjaimia, numeroita ja väliviivoja, enintään 63 merkkiä, eikä se voi alkaa tai päättyä väliviivalla.

## Palomuuri

Palomuuri on päällä oletuksena ja estää kaiken saapuvan liikenteen yhtä poikkeusta lukuun ottamatta: portti 53317, jotta LocalSend-tiedostonjako (katso [GUI-ohjelmat](20-guis.md)) toimii suoraan.

SSH, jolla kirjaudutaan tähän koneeseen etänä, on pois päältä, kunnes kytket sen päälle kohdassa _Asetukset > Turvallisuus > SSH > Salli SSH-kirjautumiset_, mikä käynnistää palvelun, avaa portin 22 rajoitettuna väsytyshyökkäyksiä vastaan ja valtuuttaa avaimen. Myös Docker on lukittu, joten säiliöt eivät voi vahingossa paljastaa itseään maailmalle. Katso koko tarina kohdasta [turvallisuus](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) on mesh-VPN, joka tekee kaikkien tietokoneidesi ja palvelimiesi tavoittamisesta internetin kautta yksinkertaista ja turvallista. Asenna se kohdasta _Asenna > Palvelu > Tailscale_.

Se antaa sinulle Tailscale-paneelin yläpalkkiin, joka yhdistää ja katkaisee tailnetisi (Tailscalen nimi koneidesi yksityiselle verkolle), vaihtaa tilejä ja valitsee poistumissolmun. Omat koneesi ja Mullvad-alueet näkyvät molemmat kyseisessä luettelossa.

Paneeli myös selaa koneitasi, ja siellä Taildrop, Tailscalen tiedostojen lähetys, elää:

| Näppäin | Valitulla koneella |
| --- | --- |
| `s` | Lähetä sille tiedostoja |
| `c` | Kopioi sen IP |
| `n` | Kopioi sen nimi |
| `d` | Kopioi sen täysi DNS-nimi |

Terminaalivastaavuus on `omarchy tailscale send <machine> [file...]`. Sinulle lähetetyt tiedostot saapuvat `~/Downloads`-kansioon automaattisesti, ja saapumisesta kertova ilmoitus odottaa, kunnes napsautat sen auki tai hylkäät sen, joten tiedosto, joka saapuu poissa ollessasi, on yhä siellä, kun palaat.

Sen asentaminen lisää myös verkkosovelluksen Tailscalen hallintakonsolia varten.

## Muut VPN:t

Tailscalella ja NordVPN:llä on asennusohjelmat kohdassa _Asenna > Palvelu_ (katso [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md)). Kun haluat käyttää VPN:ää, jonka työnantajasi tai palveluntarjoajasi antaa sinulle asetustiedostona, käytät NetworkManageria suoraan terminaalista. Verkkopaneeli ei luettele VPN-yhteyksiä, joten niiden kytkeminen päälle ja pois tapahtuu myös siellä.

**WireGuard** ei tarvitse mitään asennettua. Sinulle annetun `.conf`-tiedoston kanssa:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Yhteys on nimetty tiedoston mukaan. NetworkManager ottaa automaattisen yhteyden käyttöön tuodulle tunnelille. Jos haluat käynnistää yhteyden käsin, suorita `nmcli connection modify work connection.autoconnect no`. Pidä alkuperäinen asetustiedosto yksityisenä, koska se sisältää yksityisen avaimesi.

**OpenVPN** tarvitsee ensin NetworkManagerin laajennuksen, jota ei ole esiasennettu:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` kysyy käyttäjänimeä ja salasanaa, jos VPN haluaa ne. `nmtui` voi myös kytkeä kummankin lajin päälle ja pois kohdassa _Aktivoi yhteys_.

## Kun se lakkaa toimimasta

Ennen uudelleenkäynnistystä yritä käynnistää viallinen osa uudelleen yksinään: _Päivitä > Laitteisto > Wi-Fi_ Omarchy-valikossa. Katso [vianmääritys](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Tarkistaaksesi, toimivatko Wi-Fi- ja Bluetooth-laitteistot ylipäätään, suorita `omarchy rollcall`. Katso [toimiiko kaikki laitteistoni?](50-troubleshooting.md#is-all-my-hardware-working).
