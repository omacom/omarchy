# Maci tugi

## Omarchy Apple Siliconile

Omarchy Apple Siliconile on Omacomi ametlik lahendus, mis ilmus esimest korda koos Omarchy 4.5-ga. See paigaldatakse macOS-i kõrvale ja Maci käivitumisel valid nende kahe vahel.

Said teate Omarchy Maci kohta? Mine jaotisse [Kui tuled Omarchy Macilt](#coming-from-omarchy-mac).

See töötab neil Macidel:

| Mac | Kiibid |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 ja uuemaid Mace veel ei toetata. M4 tugi on edge-kanalil testimises ja tuleb järgmisena. Paigaldaja kontrollib su Maci, enne kui midagi muudab.

Igal Apple Siliconiga Macil, ka M4-l ja uuematel, saad Omarchyt virtuaalmasinas käitada [Try Omarchy](https://github.com/omacom/try-omarchy) abil.

### Mida sul vaja on

- macOS 15 Sequoia või uuemat ja administraatori kontot
- Omarchy jaoks vaba kettaruumi. Paigaldaja soovitab suuruse ja laseb sul seda muuta.
- Maci varukoopiat, toidet ja internetiühendust. Paigaldus laadib alla mitu gigabaiti.

### Paigaldamine

Paigaldad macOS-ist. Paigalda Omarchy Installer [Homebrew](https://brew.sh) abil:

```sh
brew install omacom/mac/omarchy
```

Või laadi Omarchy Installer alla saidilt [omarchy.org](https://omarchy.org/#install) ja ava see.

Paigaldaja kontrollib su Maci, näitab sulle plaani ja teeb Omarchyle ruumi, kahandades macOS-i partitsiooni. macOS jääb kettale alles ja USB-draivi pole vaja. Kui esimene etapp on valmis, juhendab see sind seadistuse lõpetamisel macOS Recovery's: lülita arvuti välja, hoia toitenuppu all, kuni ilmub "Loading startup options", vali Omarchy ja järgi juhiseid.

Esimesel käivitamisel küsib Omarchy parooli, mis krüpteerib selle ketta. Taastevõtit pole: kui parooli unustad, ei saa su Omarchy faile taastada.

Et hiljem Omarchy ja macOS-i vahel vahetada, lülita arvuti välja, seejärel hoia toitenuppu all, kuni käivitusvalikud ilmuvad, ja vali üks.

### Kui tuled Omarchy Macilt

Omarchy Mac on nüüd osa Omarchy for Apple Siliconist ja iga Mac, millel see töötas, on toetatud. Su praegune paigaldus töötab edasi ja selle süsteemipakette uuendatakse endiselt, kuid Omarchy uuendusi see enam ei saa. Tähtaega pole ja kohapealset uuendamist pole: teed varukoopia, eemaldad vana paigalduse, paigaldad puhtalt ja taastad. Sammud 2–5 tehakse macOS-is, nii et ava see leht telefonis enne taaskäivitamist.

1. **Tee varukoopia Omarchyst, Macist väljapoole.** Vana paigalduse eemaldamine kustutab selle ja macOS ei oska Omarchy ketast lugeda. Kopeeri oma kodukataloog välisele draivile või teise arvutisse, kaasa arvatud SSH- ja GPG-võtmed, brauseri profiilid ja üles saatmata töö. Salvesta oma pakettide loend käsuga `pacman -Qqe > ~/packages.txt`. Tee varukoopia ka macOS-ist, sest nii eemaldamine kui ka paigaldamine muudavad selle ketta suurust.
2. **Käivita Mac macOS-is.** Lülita välja, hoia toitenuppu all, kuni käivitusvalikud ilmuvad, ja vali macOS.
3. **Paigalda Omarchy Installer**, nagu on näidatud jaotises [Paigaldamine](#installing).
4. **Eemalda vana paigaldus.** Ava Omarchy Installer ja vali Installation > Remove Omarchy. See näitab, mida see kustutab, ja tagastab ruumi macOS-ile. Kui see su paigaldust ära ei tunne, peatub see ketast muutmata. Küsi abi [Discordist](https://discord.gg/tXFUdasqhY) selle asemel, et partitsioone käsitsi kustutada, mis võib macOS-i kustutada.
5. **Paigalda Omarchy for Apple Silicon** paigaldaja abil.
6. **Taasta oma failid.** Too sätted tagasi tükkhaaval, selle asemel et kopeerida kogu `~/.config` uute vaikesätete peale, sest vanad sätted võivad need üle kirjutada.

### Hea teada

- M1- ja M2-MacBookidel ärata arvuti unerežiimist kaane avamise või toitenupu vajutamisega.
- Küsimused või probleemid: küsi meie [Discordis](https://discord.gg/tXFUdasqhY).

[Paigaldaja README](https://github.com/omacom/omarchy-mac-installer#readme) käsitleb väljalaskekanaleid, paigaldaja uuendamist ja Omarchy eemaldamist.

## Inteli Macid

Lihtsas testis saavutasime 2019. aasta MacBook Prol ainuüksi Omarchy paigaldamisega 36% jõudluse kasvu.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Omarchy paigaldamine Macile

Omarchy toetab praegu ainult paigaldust ainsa operatsioonisüsteemina. Paigaldamise ajal pühitakse draiv puhtaks ja macOS ei ole enam käivitatav.

Soovi korral saad selle hiljem Internet Recovery kaudu siiski taastada.

Selle osa huvides eeldame, et oled juba tutvunud jaotisega [Alustamine](02-getting-started.md) ja su USB-draiv on valmis. Kui ei ole, tee seda kohe.

#### Secure Booti keelamine

Käivitava USB käivitamiseks ja ka operatsioonisüsteemi käivitamiseks on vaja Apple'i Secure Boot keelata. Selle keelamiseks tee järgmist:

1. Lülita Mac välja
2. Lülita see sisse ja vajuta _kohe_ Command-R ning hoia seda all, kuni näed laadimisekraani ilmumist
3. Vali oma kasutaja ja sisesta küsimisel parool
4. Kui oled taasteekraanil, vali menüüribalt **Utilities > Startup Security Utility**
5. Autentimiseks küsimisel sisesta parool
6. Vali Secure Booti valikutest "No Security"
7. Vali External Booti valikutest "Allow booting from external or removable media"

#### Paigalduse alustamine

1. Sisesta USB-draiv
2. Taaskäivita Mac ja vajuta _kohe_ Option ning hoia seda all, kuni näed käivitusseadmete ekraani
3. Vali oranž EFI Boot seade
4. Jätka [tavalise paigaldusega](02-getting-started.md)

Paigaldaja tuvastab Maci riistvara ja rakendab vajalikud parandused automaatselt: Broadcomi Wi-Fi draiverid ja püsivara, FaceTime HD kaamera draiver Broadcom 1570-ga masinatel (selle püsivara laaditakse Apple'ilt alla, kui Mac on võrgus, sest paigaldaja töötab võrguühenduseta), SPI klaviatuuridraiver MacBooki mudelitel, mis seda vajavad, ja NVMe unerežiimi parandus samadele mudelitele.

### Teadaolevad piirangud

Kogukonna liikmed töötavad pidevalt nende probleemide lahenduste kallal, nii et kui need tekitavad sulle probleeme, liitu meie [Discordis](https://discord.gg/tXFUdasqhY) kanaliga #omarchy-on-other ja vaata, kas nende lahendamiseks on ajakohaseid meetodeid.

#### FaceTime HD kaamera

Kaamera draiver paneb masina hanguma, kui see on Maci talveunne jäämise ajal laaditud, seega laaditakse see enne maha. Seda ei saa maha laadida, kui mõnel rakendusel on kaamera avatud, seega tühistatakse talveuni teavitusega, milles nimetatakse rakendus: sulge see ja jää uuesti talveunne. See hõlmab ka automaatset talveunne jäämist kriitilise aku taseme korral ja suspend-then-hibernate'i, millest keeldutakse enne unerežiimi jäämist. Tavalise unerežiimi lükkab draiver ise tagasi, kui kaamera on avatud, ilma teavituseta.

Kaamera püsivara laaditakse Apple'ilt alla, seega töötab kaamera alles siis, kui Mac on võrgus olnud. Allalaadimine algab käivitamisel ja seda proovitakse iga 15 minuti tagant uuesti, kui probleem on võrgus; kui Apple'i fail on muutunud, see peatub ja ootab Omarchy uuendust. Kui kaamerat ei ilmu, ütleb `journalctl -u facetimehd-firmware-fetcher`, miks, `sudo systemctl restart facetimehd-firmware-fetcher` proovib uuesti ja taaskäivitamine laadib draiveri, kui allalaadimine lõppes, kuid kaamerat ikka pole.

#### T1-kiibiga seadmed

Apple'i T1-kiip tutvustati 2016. aasta lõpus ja seda kasutati ainult Touch Bariga esimese põlvkonna MacBook Pro mudelites.
- MacBook Pro 13-tolline (2016, kaks Thunderbolt 3 porti) – Mudel: A1706
- MacBook Pro 13-tolline (2016, neli Thunderbolt 3 porti) – Mudel: A1708
- MacBook Pro 15-tolline (2016) – Mudel: A1707

#### Teadaolevad probleemid

- Touch Bar ei tööta
- Heli ei tööta

#### T2-kiibiga seadmed

Apple'i T2 turvakiip tutvustati 2017. aastal. T2-kiibi tootmine lõpetati üleminekuga Apple siliconile (M-seeria kiibid) alates 2020. aastast.

- iMac Pro (2017) – Mudel: A1862
- MacBook Pro 13-tolline (2018, neli Thunderbolt 3 porti) – Mudel: A1989
- MacBook Pro 15-tolline (2018) – Mudel: A1990
- MacBook Air (Retina, 13-tolline, 2018) – Mudel: A1932
- Mac mini (2018) – Mudel: A1998
- MacBook Pro 13-tolline (2019, kaks Thunderbolt 3 porti) – Mudel: A2159
- MacBook Pro 13-tolline (2019, neli Thunderbolt 3 porti) – Mudel: A2178
- MacBook Pro 15-tolline (2019) – Mudel: A1990
- iMac (Retina 5K, 27-tolline, 2020) – Mudel: A2115 (iMac20,1 ja iMac20,2)
- MacBook Pro 13-tolline (2020, kaks Thunderbolt 3 porti) – Mudel: A2265
- MacBook Pro 15-tolline (2020) – Mudel: A1990

Neil mudelitel seadistab paigaldaja automaatselt paigatud `linux-t2` kerneli, T2 heli konfiguratsiooni, Apple'i Broadcomi Wi-Fi/Bluetoothi püsivara ja ventilaatori juhtimise `t2fanrd` kaudu. Touch Bar töötab kerneli sisseehitatud Boot Campi stiilis toega.

#### iMac Retina 5K (2017)

2017. aasta 27-tollisel iMacil pole T2-kiipi, seega seadistab paigaldaja selle nagu teised Inteli Macid.

- iMac (Retina 5K, 27-tolline, 2017) – Mudel: A1419

#### Teadaolevad probleemid

- Ekraan ei tööta oma loomulikul resolutsioonil 5120×2880: paneel koosneb kahest plaadist ja tavapärane draiver lülitab sisse ainult ühe
- Heli ei tööta
- Heleduse reguleerimine ei mõju
- Unerežiim paneb masina hanguma; seda taastab ainult toite välja- ja sisselülitamine

Selle mudeli kogukonna parandustööriist parandab ekraani, heli ja heleduse: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
