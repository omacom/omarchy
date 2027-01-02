# Maci tugi

Omarchy töötab mõlemat tüüpi Macidel, kuid neil kahel installil on vähe ühist:

- **[Apple Silicon Macid](#omarchy-for-apple-silicon)** (M1, M2, M3 ja MacBook Neo) installitakse macOS-ist ning Omarchy elab macOS-i kõrval.
- **[Intel Macid](#intel-macs)** installitakse USB-mälupulgalt nagu PC, ning Omarchy asendab macOS-i.

Kas said teate Omarchy Maci kohta? Mine jaotisse [Omarchy Macilt tulek](#coming-from-omarchy-mac).

## Omarchy Apple Siliconile

Omarchy Apple Siliconile on ametlik Omacomi lahendus. See installitakse macOS-i kõrvale ning Maci käivitumisel valid nende kahe vahel.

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

M4 ja uuemaid Mace veel ei toetata. M4 tugi on edge-kanalis testimisel ja tuleb järgmisena. Installer kontrollib sinu Maci enne, kui see midagi muudab.

Igal Apple Silicon Macil, sh M4 ja uuematel, saad Omarchyt virtuaalmasinas käitada tööriistaga [Try Omarchy](https://github.com/omacom/try-omarchy).

### Mida sul vaja on

- macOS 15 Sequoia või uuem ning administraatori konto
- Omarchy jaoks vaba kettaruumi. Installer soovitab suuruse ja laseb sul seda muuta.
- Maci varukoopia, toide ja internetiühendus. Install laadib alla mitu gigabaiti.

### Installimine

Installid macOS-ist. macOS jääb kettale alles ja USB-ketast pole vaja.

1. Hangi Omarchy Installer. Kas installi see tööriistaga [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Või laadi see alla saidilt [omarchy.org](https://omarchy.org/#install) ja ava.

2. Käivita installer. See kontrollib sinu Maci, näitab sulle plaani ja teeb Omarchyle ruumi, kahandades macOS-i partitsiooni.
3. Kui esimene etapp on valmis, lõpeta seadistamine macOS Recovery-s, nagu installer sind juhendab: lülita välja, hoia toitenuppu all, kuni ilmub "Loading startup options", vali Omarchy ja järgi samme.
4. Esimesel käivitamisel vali parool, mis krüpteerib Omarchy ketta. Taastevõtit pole: kui parooli unustad, ei saa sinu Omarchy faile taastada.

### Omarchy ja macOS-i vahel vahetamine

Lülita välja, seejärel hoia toitenuppu all, kuni ilmuvad käivitusvalikud, ja vali üks.

### Hea teada

- M1 ja M2 MacBookidel ärata unerežiimist kaane avamise või toitenupu vajutamisega.
- Uued installid alustavad edge-[kanalil](47-updates.md#four-channels). Stabiilne kanal on olemas nagu igal teisel Omarchy masinal: vaheta Omarchy menüüs jaotises _Update > Channel_.
- Talveuni ja Secure Boot pole Apple Silicon Macidel saadaval.
- Küsimused või probleemid: küsi [Discordis](https://discord.gg/tXFUdasqhY).

[Installeri README](https://github.com/omacom/omarchy-mac-installer#readme) käsitleb väljalaskekanaleid, installeri värskendamist ja Omarchy eemaldamist.

## Intel Macid

Lihtsas testis sai 2019. aasta MacBook Pro ainuüksi Omarchy installimisega 36% jõudlust juurde.

![Sama testikomplekt lõpetab macOS-is 396 sekundiga ja Omarchys 253 sekundiga](images/macbook-omarchy.webp)

Intel Macil peab Omarchy olema **ainus** installitud OS. Installimise ajal ketas pühitakse ja macOS ei ole enam käivitatav. Soovi korral saad macOS-i hiljem Internet Recovery kaudu siiski taastada.

### Installimine Intel Macile

Loe esmalt läbi [Omarchy installimine](02-getting-started.md) ja hoia x86 ISO-ga USB-mälupulk valmis. Seejärel on kaks Macile omast osa: lasta Macil USB-lt käivituda ja mälupulgalt alustada.

#### 1. Lülita Secure Boot välja

Apple'i Secure Boot peab olema välja lülitatud, et käivituda nii USB-mälupulgalt kui ka Omarchy ise:

1. Lülita Mac välja.
2. Lülita see sisse ja vajuta _kohe_ ning hoia all `Cmd + R`, kuni näed laadimisekraani ilmumist.
3. Vali oma kasutaja ja sisesta vajaduse korral parool.
4. Kui oled taasteekraanil, vali menüüribalt _Utilities > Startup Security Utility_.
5. Autentimiseks sisesta küsimise korral parool.
6. Vali Secure Boot valikutest **No Security**.
7. Vali External Boot valikutest **Allow booting from external or removable media**.

#### 2. Alusta installimist

1. Sisesta USB-mälupulk.
2. Taaskäivita Mac ja vajuta _kohe_ ning hoia all `Option`, kuni näed käivitusseadmete ekraani.
3. Vali oranž EFI Boot seade.
4. Jätka [installiga nagu tavaliselt](02-getting-started.md).

Installer tuvastab Maci riistvara ja rakendab vajalikud parandused automaatselt:

- Broadcomi Wi-Fi draiverid ja püsivara.
- FaceTime HD kaamera draiver Broadcom 1570-ga masinatel. Selle püsivara laaditakse Apple'ilt alla, kui Mac on võrgus, kuna installer töötab võrguühenduseta.
- SPI klaviatuuridraiver neil MacBooki mudelitel, mis seda vajavad, ning NVMe peatamise parandus samadele mudelitele.

### Millised Intel Macid töötavad ja kui hästi

Mis töötab, sõltub enamasti sellest, milline Apple'i turvakiip Macil on.

| Mac | Mudel | Kiip | Mida oodata |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2011) | A1278 (MacBookPro8,1) | Puudub | Seadistatakse automaatselt |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar ja heli ei tööta |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar ja heli ei tööta |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar ja heli ei tööta |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | Puudub | Vt [allpool](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Seadistatakse automaatselt |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Seadistatakse automaatselt |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Seadistatakse automaatselt |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Seadistatakse automaatselt |
| Mac mini (2018) | A1998 | T2 | Seadistatakse automaatselt |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Seadistatakse automaatselt |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Seadistatakse automaatselt |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Seadistatakse automaatselt |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Seadistatakse automaatselt |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Seadistatakse automaatselt |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Seadistatakse automaatselt |

T1 kiipi kasutati ainult Touch Bariga esimese põlvkonna MacBook Pro mudelites alates 2016. aasta lõpust. T2 kiip järgnes 2017. aastal ja püsis kuni üleminekuni Apple Siliconile 2020. aastal.

T2 mudelitel seadistab installer automaatselt paigatud `linux-t2` kerneli, T2 heli konfiguratsiooni, Apple'i Broadcomi Wi-Fi/Bluetooth püsivara ja ventilaatori juhtimise tööriista `t2fanrd` kaudu. Touch Bar töötab kerneli sisseehitatud Boot Campi stiilis toel.

Kogukond töötab pidevalt ülejäänud lünkade kallal, nii et kui mõni neist on sulle probleem, liitu [Discordis](https://discord.gg/tXFUdasqhY) kanaliga #omarchy-on-other ja vaata, kas ajakohane parandus on olemas.

#### iMac Retina 5K (2017)

2017. aasta 27-inch iMacil pole T2 kiipi, nii et installer seadistab selle nagu teised Intel Macid. Sellel on need teadaolevad probleemid:

- Ekraan ei tööta oma loomulikul eraldusvõimel 5120×2880: paneel koosneb kahest plaadist ja tavapärane draiver süütab ainult ühe.
- Heli ei tööta.
- Heleduse juhtimisel pole mingit mõju.
- Unerežiim paneb masina hanguma ja ainult toitetsükkel taastab selle.

Selle mudeli kogukonna paigaja parandab ekraani, heli ja heleduse: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD kaamera

Intel Macide sisseehitatud kaamera kohta tasub teada kahte asja:

**See töötab alles siis, kui Mac on võrgus olnud.** Kaamera püsivara laaditakse Apple'ilt alla. Allalaadimine algab käivitamisel ja seda proovitakse iga 15 minuti järel uuesti, kuni probleem on võrgus; kui Apple'i fail on muutunud, see peatub ja ootab Omarchy värskendust. Kui kaamerat ei ilmu:

| Käsk | Mida see teeb |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Ütleb, miks allalaadimine nurjus |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Proovib uuesti alla laadida |

Kui allalaadimine lõppes, kuid kaamerat ikka pole, taaskäivita draiveri laadimiseks.

**Sulge kaamerarakendused enne talveunne panemist.** Kaamera draiver paneb masina hanguma, kui see on Maci talveunne mineku ajal laaditud, nii et Omarchy laadib selle esmalt maha ja seda ei saa maha laadida, kuni rakendusel on kaamera avatud. Sel juhul tühistatakse talveuni teatega, mis nimetab rakenduse: sulge see ja pane uuesti talveunne. See hõlmab automaatset talveunne panemist kriitilise aku korral ning peatamist-ja-seejärel-talveund, millest keeldutakse enne peatamist. Tavalisest peatamisest keeldub draiver ise, kuni kaamera on avatud, ilma teavituseta.

## Omarchy Macilt tulek

Omarchy Mac, varasem Omarchy Apple Silicon Macidele, on nüüd osa Omarchy for Apple Siliconist ning iga Mac, mis seda käitas, on toetatud. Sinu praegune install töötab edasi ja selle süsteemipaketid värskenevad endiselt, kuid see ei saa enam Omarchy värskendusi.

Tähtaega pole ja kohapealset uuendamist pole: teed varukoopia, eemaldad vana installi, installid värskelt ja taastad. Sammud 2 kuni 5 toimuvad macOS-is, nii et ava see leht oma telefonis enne taaskäivitamist.

1. **Tee varukoopia Omarchyst, Macist välja.** Vana installi eemaldamine kustutab selle ja macOS ei saa Omarchy ketast lugeda. Kopeeri oma kodukaust välisele kettale või teise arvutisse, sh SSH ja GPG võtmed, brauseri profiilid ja üles laadimata töö. Salvesta oma paketiloend käsuga `pacman -Qqe > ~/packages.txt`. Tee varukoopia ka macOS-ist, kuna nii eemaldamine kui ka installimine muudavad selle ketta suurust.
2. **Käivita Mac macOS-is.** Lülita välja, hoia toitenuppu all, kuni ilmuvad käivitusvalikud, ja vali macOS.
3. **Installi Omarchy Installer**, nagu on näidatud jaotises [Installimine](#installing).
4. **Eemalda vana install.** Ava Omarchy Installer ja vali _Installation > Remove Omarchy_. See näitab, mida see kustutab, ja tagastab ruumi macOS-ile. Kui see sinu installi ära ei tunne, peatub see ketast muutmata. Küsi abi [Discordist](https://discord.gg/tXFUdasqhY), mitte ära kustuta partitsioone käsitsi, mis võib macOS-i kustutada.
5. **Installi Omarchy Apple Siliconile** installeriga.
6. **Taasta oma failid.** Too oma seaded tagasi tükkhaaval, mitte ei kopeeri kogu `~/.config` uute vaikeseadete peale, kuna vanad seaded võivad need üle kirjutada.
