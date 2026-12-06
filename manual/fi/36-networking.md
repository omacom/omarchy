# Verkkoyhteydet

Pääset Wi-Fi-verkkoon klikkaamalla verkkokuvaketta [yläpalkissa](09-the-top-bar.md) tai painamalla `Super + Ctrl + N`. Paneeli etsii Wi-Fi-verkkoja, näyttää signaalin voimakkuuden ja yhdistää verkkoon. Ethernet ei tarvitse mitään: kytke kaapeli ja se toimii.

Jos pysyt mieluummin päätteessä, `nmtui` tarjoaa samat säädöt, ja käytössä on myös `omarchy network` -komentoryhmä, jota käsitellään [alla](#networking-from-the-terminal). Kaiken taustalla on NetworkManager, Linuxin tavallinen verkkopalvelu.

## Kirjautuminen hotellin ja lentokentän Wi-Fi-verkkoon

Hotellit, lentokentät ja kahvilat antavat usein liittyä Wi-Fi-verkkoonsa, mutta estävät internetin käytön, kunnes olet kirjautunut sisään tai hyväksynyt niiden ehdot verkkosivulla. Omarchy huomaa, kun verkko toimii näin.

1. Yhdistä verkkoon tavalliseen tapaan verkkopaneelista (`Super + Ctrl + N`).
2. Verkko on merkitty tekstillä _Sign-in required_, ja paneelissa näkyy _Sign into network_ -painike. Klikkaa sitä.
3. Verkon kirjautumissivu avautuu pieneen kelluvaan ikkunaan. Kirjaudu sisään tai hyväksy ehdot.
4. Ikkuna sulkeutuu itsestään, kun olet verkossa.

Jos käytät [Tailscale](#tailscale) exit nodea, Omarchy keskeyttää sen kirjautumisesi ajaksi, koska kirjautumissivua ei voi tavoittaa tunnelin kautta, ja kytkee saman exit noden takaisin päälle, kun olet verkossa. Ilmoitus kertoo, kun se tekee kummankin.

Jos paneelissa lukee sen sijaan _Limited internet access_, verkolla ei ole tarjota kirjautumissivua. Se on yhdistetty, mutta sen takana oleva internet ei vastaa.

## Wi-Fi-verkkosi jakaminen

Sen sijaan, että lukisit pitkän salasanan ääneen, avaa Omarchy-valikosta (`Super + Space`) _Setup > Network > QR Code_, kun olet Wi-Fi-verkossa. Näytölle ilmestyy QR-koodi, jonka mikä tahansa puhelimen kamera voi skannata ja liittyä verkkoon. Se on yksi niistä asioista, joita käytät enemmän kuin uskoisitkaan, kun kerran tiedät sen olevan olemassa.

Jos tarvitset nimenomaan itse salasanan, `omarchy network password <interface>` tulostaa sen.

## Työpaikan ja yliopiston Wi-Fi

Noudata eduroamia tai työpaikan Wi-Fi-verkkoa varten oppilaitoksesi Linux-asennusohjeita. Käytä sen tarjoamaa yhteysprofiilia tai määritä NetworkManagerissa sen määrittämä todennusmenetelmä, luotettu varmenne ja palvelimen nimi.

Omarchyn verkkopaneeli ja sen Wi-Fi-komento voivat luoda PEAP/MSCHAPv2-profiilin käyttäjänimestä ja salasanasta. Kumpikin jättää palvelinvarmenteen asetukset tyhjiksi, joten tietokoneesi ei voi varmistaa, että verkko kuuluu oppilaitoksellesi.

## Piilotetut verkot

Verkko, joka ei lähetä nimeään, ei näy luettelossa, joten liityt siihen nimellä päätteestä:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Anna Wi-Fi-salasana, jos sitä kysytään. NetworkManager tallentaa yhteyden seuraavaa kertaa varten.

## Staattinen IP Ethernetissä

Ethernet saa osoitteensa automaattisesti. Jos tarvitset kiinteän osoitteen, esimerkiksi palvelinta tai DHCP:tä vailla olevaa verkkoa varten, aseta se päätteestä:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` palauttaa automaattisen osoitteenmuodostuksen, ja `omarchy network ethernet status` näyttää yhteysnopeuden ja nykyisen osoitteen. Jos asetat DNS:n valitsimella `--dns`, langallinen profiili säilyttää kyseisen asetuksen. Palauta automaattinen DNS koko järjestelmässä valitsemalla _Setup > Network > DNS > DHCP_.

## Verkkoyhteydet päätteestä

Kaikelle, mitä verkkopaneeli tekee, on komento, ja juuri niitä myös agenttisi käyttää:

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

Lisää useimpiin niistä `--json`, niin saat tulosteen, jonka skripti voi lukea.

## DNS

Omarchy käyttää sitä DNS:ää, jonka verkkosi jakaa DHCP:n kautta. Voit ohittaa sen koko koneen osalta kohdassa _Setup > Network > DNS_, jossa Cloudflare ja Google ovat yhden klikkauksen päässä. Valitse _Custom_, jos haluat kirjoittaa omat palvelimesi.

Päätteessä `omarchy dns` tulostaa nykyisen palveluntarjoajan ja `omarchy dns Cloudflare` asettaa sellaisen.

## Wi-Fi-taajuuskaistan lukitseminen

Jos reitittimesi laittaa 2.4GHz, 5GHz ja 6GHz samalle verkon nimelle, kannettavasi takertuu joskus hitaaseen kaistaan. `omarchy network band` näyttää, millä kaistalla olet, ja `omarchy network band 5` lukitsee sen. Käytä valintaa `auto`, jos annat sen taas valita itse.

Tämä lukitsee taajuuskaistan tietyn tukiaseman sijaan, joten liikut tukiasemien välillä edelleen normaalisti.

## Kuinka nopea se on?

_Trigger > Speed Test > Network Speed Test_ mittaa todellisen lähetys- ja latausnopeutesi kahdella mittarilla. Päätteessä se on `omarchy network speedtest down` tai `up`. Se mittaa Omarchyn omaa palvelua vasten ja laskee vain omat testisiirtonsa, joten muut samanaikaiset lataukset voivat hidastaa tulosta, mutta niitä ei lisätä siihen. (Samassa valikossa sen vieressä on levyn nopeustesti, jos mittaat toista pullonkaulaa.)

## Tietokoneen nimeäminen uudelleen

Tietokoneesi nimi on se, minkä muut koneet näkevät verkossa ja Tailscalessa. Valitsit sen asennuksen aikana, ja vaihdat sen Omarchy-valikossa kohdassa _Setup > Network > Hostname_ tai päätteessä komennolla `omarchy setup hostname workshop`.

Nimi voi sisältää kirjaimia, numeroita ja yhdysmerkkejä, enintään 63 merkkiä, eikä se voi alkaa tai päättyä yhdysmerkkiin.

## Palomuuri

Palomuuri on oletuksena päällä ja estää kaiken saapuvan liikenteen yhtä poikkeusta lukuun ottamatta: portti 53317, joten LocalSend-tiedostonjako (katso [graafiset käyttöliittymät](20-guis.md)) toimii suoraan pakasta vedettynä.

SSH, jolla kirjaudut tälle koneelle etänä, on pois päältä, kunnes kytket sen päälle kohdassa _Setup > Security > SSHD_, mikä käynnistää palvelun, avaa portin 22 rajoitettuna raakaa voimaa vastaan ja valtuuttaa avaimen. Myös Docker on lukittu, joten säiliöt eivät voi vahingossa paljastaa itseään maailmalle. Katso koko tarina kohdasta [tietoturva](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) on mesh VPN, joka tekee kaikkien tietokoneidesi ja palvelimiesi tavoittamisesta internetin kautta yksinkertaista ja turvallista. Asenna se kohdasta _Install > Service > Tailscale_.

Se antaa sinulle Tailscale-paneelin yläpalkkiin, joka yhdistää ja katkaisee tailnetisi (Tailscalen nimi yksityiselle koneverkollesi), vaihtaa tilejä ja valitsee exit noden. Omat koneesi ja Mullvad-alueet näkyvät kumpikin kyseisessä luettelossa.

Paneeli myös selaa koneitasi, ja juuri siellä Taildrop, Tailscalen tiedostojen lähetys, asuu:

| Näppäin | Valitulla koneella |
| --- | --- |
| `s` | Lähetä sille tiedostoja |
| `c` | Kopioi sen IP |
| `n` | Kopioi sen nimi |
| `d` | Kopioi sen täydellinen DNS-nimi |

Päätteessä vastaava komento on `omarchy tailscale send <machine> [file...]`. Sinulle lähetetyt tiedostot päätyvät automaattisesti kansioon `~/Downloads`, ja saapumisesta kertova ilmoitus odottaa, kunnes klikkaat sen auki tai hylkäät sen, joten poissa ollessasi saapunut tiedosto on yhä siellä, kun palaat.

Sen asentaminen lisää myös verkkosovelluksen Tailscalen hallintakonsolia varten.

## Muut VPN:t

Tailscalella ja NordVPN:llä on asennusohjelmat kohdassa _Install > Service_ (katso [kaupalliset sovellukset ja palvelut](22-commercial-apps-services.md)). VPN:ää varten, jonka työnantajasi tai palveluntarjoajasi antaa sinulle määritystiedostona, käytät NetworkManageria suoraan päätteestä. Verkkopaneeli ei luettele VPN-yhteyksiä, joten myös niiden kytkeminen päälle ja pois tapahtuu siellä.

**WireGuard** ei tarvitse mitään asennettavaa. Sinulle annetun `.conf`-tiedoston kanssa:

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

`--ask` kysyy käyttäjänimeä ja salasanaa, jos VPN haluaa ne. `nmtui` voi myös kytkeä kummankin lajin päälle ja pois kohdassa _Activate a connection_.

## Kun se lakkaa toimimasta

Ennen uudelleenkäynnistystä kokeile käynnistää uudelleen vain ongelman aiheuttava osa erikseen: Omarchy-valikossa _Update > Hardware > Wi-Fi_. Katso [vianmääritys](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Tarkistaaksesi, toimiiko Wi-Fi- ja Bluetooth-laitteisto ylipäätään, aja `omarchy rollcall`. Katso [toimiiko kaikki laitteistoni?](50-troubleshooting.md#is-all-my-hardware-working).
