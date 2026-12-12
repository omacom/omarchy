# Maci tugi

Omarchy töötab mõlemat tüüpi Macidel, kuid kahel installil on vähe ühist:

- **[Apple Silicon Macid](#omarchy-for-apple-silicon)** (M1, M2, M3 ja MacBook Neo) installitakse macOS-ist ja Omarchy elab macOS-i kõrval.
- **[Inteli Macid](#intel-macs)** installitakse USB-mälupulgalt nagu PC ja Omarchy asendab macOS-i.

Said teate Omarchy Maci kohta? Mine jaotisse [Omarchy Macilt tulemine](#coming-from-omarchy-mac).

## Omarchy Apple Siliconile

Omarchy Apple Siliconile on ametlik Omacomi lahendus. See installitakse macOS-i kõrvale ja sa valid nende kahe vahel, kui Mac käivitub.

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

M4 ja uuemaid Mace veel ei toetata. M4 tuge testitakse edge-kanalil ja see tuleb järgmisena. Installer kontrollib sinu Maci enne, kui see midagi muudab.

Igal Apple Silicon Macil, sealhulgas M4 ja uuematel, saad Omarchy käitada virtuaalmasinas rakendusega [Try Omarchy](https://github.com/omacom/try-omarchy).

### Mida sul vaja on

- macOS 15 Sequoia või uuem ja administraatori konto
- Omarchy jaoks vaba kettaruumi. Installer soovitab suuruse ja laseb sul seda muuta.
- Oma Maci varukoopia, toide ja internetiühendus. Install laadib alla mitu gigabaiti.

### Installimine

Sa installid macOS-ist. macOS jääb kettale alles ja USB-draivi pole vaja.

1. Hangi Omarchy Installer. Installi see kas [Homebrew](https://brew.sh) abil:

   ```sh
   brew install omacom/mac/omarchy
   ```

   Või laadi see alla aadressilt [omarchy.org](https://omarchy.org/#install) ja ava see.

2. Käivita installer. See kontrollib sinu Maci, näitab sulle plaani ja teeb Omarchy jaoks ruumi, kahandades macOS-i partitsiooni.
3. Kui esimene etapp on valmis, vii seadistus lõpule macOS Recovery keskkonnas, nagu installer sind juhendab: lülita välja, hoia toitenuppu all, kuni ilmub "Loading startup options", vali Omarchy ja järgi juhiseid.
4. Esimesel käivitamisel vali parool, mis krüpteerib Omarchy ketta. Taastevõtit pole: kui unustad parooli, ei saa sinu Omarchy faile taastada.

### Omarchy ja macOS-i vahel vahetamine

Lülita välja, seejärel hoia toitenuppu all, kuni ilmuvad käivitusvalikud, ja vali üks.

### Hea teada

- M1 ja M2 MacBookidel ärata unerežiimist kaane avamise või toitenupu vajutamisega.
- Uued installid alustavad edge-[kanalil](47-updates.md#four-channels). Stabiilne kanal on olemas nagu igal teisel Omarchy masinal: vaheta Omarchy menüüs jaotuses _Update > Channel_.
- Talveuni ja Secure Boot pole Apple Silicon Macidel saadaval.
- Küsimused või probleemid: küsi [Discordis](https://discord.gg/tXFUdasqhY).

[Installeri README](https://github.com/omacom/omarchy-mac-installer#readme) käsitleb väljalaskekanaleid, installeri uuendamist ja Omarchy eemaldamist.

## Inteli Macid

Lihtsas testis sai 2019. aasta MacBook Pro ainuüksi Omarchy installimisega 36% jõudlust juurde.

![Sama testikomplekt lõpetab macOS-is 396 sekundiga ja Omarchys 253 sekundiga](images/macbook-omarchy.webp)

Inteli Macil peab Omarchy olema **ainus** installitud OS. Installimise ajal ketas pühitakse ja macOS ei ole enam käivitatav. Soovi korral saad macOS-i hiljem Internet Recovery kaudu siiski taastada.

### Inteli Macile installimine

Loe esmalt [Omarchy installimine](02-getting-started.md) ja pane oma x86 ISO-ga USB-mälupulk valmis. Seejärel on kaks Macile omast osa: Maci USB-lt käivituma lubamine ja pulgalt alustamine.

#### 1. Keela Secure Boot

Apple'i Secure Boot peab olema välja lülitatud, et käivitada nii USB-mälupulk kui ka Omarchy ise:

1. Lülita oma Mac välja.
2. Lülita see sisse ja vajuta _kohe_ ning hoia all `Cmd + R`, kuni näed laadimiskuva.
3. Vali oma kasutaja ja sisesta küsimisel parool.
4. Kui oled taastekuval, vali menüüribalt _Utilities > Startup Security Utility_.
5. Sisesta autentimiseks küsimisel oma parool.
6. Vali Secure Booti valikutest **No Security**.
7. Vali External Booti valikutest **Allow booting from external or removable media**.

#### 2. Alusta installimist

1. Sisesta USB-mälupulk.
2. Taaskäivita oma Mac ja vajuta _kohe_ ning hoia all `Option`, kuni näed käivitusseadmete kuva.
3. Vali oranž EFI Boot seade.
4. Jätka [tavapärase installiga](02-getting-started.md).

Installer tuvastab Maci riistvara ja rakendab vajalikud parandused automaatselt:

- Broadcomi Wi-Fi draiverid ja püsivara.
- FaceTime HD kaamera draiver masinatel, millel on Broadcom 1570. Selle püsivara laaditakse Apple'ilt alla, kui Mac on võrgus, kuna installer töötab võrguühenduseta.
- SPI klaviatuuri draiver MacBooki mudelitel, mis seda vajavad, ja NVMe unerežiimi parandus neilsamadel mudelitel.

### Millised Inteli Macid töötavad ja kui hästi

Mis töötab, sõltub enamasti sellest, milline Apple'i turvakiip Macil on.

| Mac | Mudel | Kiip | Mida oodata |
| --- | --- | --- | --- |
| MacBook Pro 13-tolline (2016, kaks Thunderbolt 3 porti) | A1706 | T1 | Touch Bar ja heli ei tööta |
| MacBook Pro 13-tolline (2016, neli Thunderbolt 3 porti) | A1708 | T1 | Touch Bar ja heli ei tööta |
| MacBook Pro 15-tolline (2016) | A1707 | T1 | Touch Bar ja heli ei tööta |
| iMac (Retina 5K, 27-tolline, 2017) | A1419 | Puudub | Vaata [allpool](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Seadistatakse automaatselt |
| MacBook Pro 13-tolline (2018, neli Thunderbolt 3 porti) | A1989 | T2 | Seadistatakse automaatselt |
| MacBook Pro 15-tolline (2018) | A1990 | T2 | Seadistatakse automaatselt |
| MacBook Air (Retina, 13-tolline, 2018) | A1932 | T2 | Seadistatakse automaatselt |
| Mac mini (2018) | A1998 | T2 | Seadistatakse automaatselt |
| MacBook Pro 13-tolline (2019, kaks Thunderbolt 3 porti) | A2159 | T2 | Seadistatakse automaatselt |
| MacBook Pro 13-tolline (2019, neli Thunderbolt 3 porti) | A2178 | T2 | Seadistatakse automaatselt |
| MacBook Pro 15-tolline (2019) | A1990 | T2 | Seadistatakse automaatselt |
| iMac (Retina 5K, 27-tolline, 2020) | A2115 (iMac20,1 ja iMac20,2) | T2 | Seadistatakse automaatselt |
| MacBook Pro 13-tolline (2020, kaks Thunderbolt 3 porti) | A2265 | T2 | Seadistatakse automaatselt |
| MacBook Pro 15-tolline (2020) | A1990 | T2 | Seadistatakse automaatselt |

T1 kiipi kasutati ainult Touch Bariga MacBook Pro esimese põlvkonna mudelites alates 2016. aasta lõpust. T2 kiip järgnes 2017. aastal ja kestis kuni üleminekuni Apple Siliconile 2020. aastal.

T2 mudelitel seadistab installer automaatselt paigatud `linux-t2` kerneli, T2 heli konfiguratsiooni, Apple'i Broadcomi Wi-Fi/Bluetoothi püsivara ja ventilaatori juhtimise `t2fanrd` kaudu. Touch Bar töötab kerneli sisseehitatud Boot Campi stiilis toel.

Kogukond töötab pidevalt ülejäänud lünkade kallal, nii et kui mõni on sinu jaoks probleem, liitu [Discordis](https://discord.gg/tXFUdasqhY) kanaliga #omarchy-on-other ja vaata, kas on olemas ajakohane parandus.

#### iMac Retina 5K (2017)

2017. aasta 27-tollisel iMacil pole T2 kiipi, nii et installer seadistab selle nagu teised Inteli Macid. Sellel on need teadaolevad probleemid:

- Ekraan ei tööta oma loomulikul eraldusvõimel 5120×2880: paneel on kaks plaati ja tavaline draiver valgustab ainult ühte.
- Heli ei tööta.
- Heleduse reguleerimisel pole mingit mõju.
- Unerežiim paneb masina kinni jooksma ja ainult toitetsükkel taastab selle.

Selle mudeli kogukonna parandaja parandab ekraani, heli ja heleduse: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD kaamera

Kaks asja, mida Inteli Macide sisseehitatud kaamera kohta teada:

**See töötab ainult siis, kui Mac on olnud võrgus.** Kaamera püsivara laaditakse Apple'ilt alla. Allalaadimine algab käivitamisel ja seda proovitakse iga 15 minuti järel uuesti, kuni probleem on võrgus; kui Apple'i fail on muutunud, see peatub ja ootab Omarchy uuendust. Kui kaamerat ei ilmu:

| Käsk | Mida see teeb |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Ütleb, miks allalaadimine ebaõnnestus |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Proovib uuesti alla laadida |

Kui allalaadimine lõppes, kuid kaamerat ikka pole, taaskäivita draiveri laadimiseks.

**Sulge kaamerarakendused enne talveunne jäämist.** Kaamera draiver paneb masina kinni jooksma, kui see on laetud, kui Mac jääb talveunne, nii et Omarchy laadib selle esmalt maha ja seda ei saa maha laadida, kuni rakendusel on kaamera avatud. Sel juhul tühistatakse talveuni teatega, mis nimetab rakenduse: sulge see ja jää uuesti talveunne. See hõlmab automaatset talveunne jäämist kriitilisel akul ja suspend-then-hibernate režiimi, millest keeldutakse enne selle peatumist. Tavalise unerežiimi keelab draiver ise, kuni kaamera on avatud, ilma teavituseta.

## Omarchy Macilt tulemine

Omarchy Mac, varasem Omarchy Apple Silicon Macidele, on nüüd osa Omarchy Apple Siliconile programmist ja iga Mac, mis seda käitas, on toetatud. Sinu praegune install töötab edasi ja selle süsteemipaketid uuenevad endiselt, kuid see ei saa enam Omarchy uuendusi.

Tähtaega pole ja kohapealset uuendust ei toimu: sa teed varukoopia, eemaldad vana installi, installid värskelt ja taastad. Sammud 2 kuni 5 toimuvad macOS-is, nii et ava see leht oma telefonis enne taaskäivitamist.

1. **Tee varukoopia Omarchyst, Macist välja.** Vana installi eemaldamine kustutab selle ja macOS ei saa Omarchy ketast lugeda. Kopeeri oma kodukaust välisele draivile või teise arvutisse, sealhulgas SSH ja GPG võtmed, brauseri profiilid ja üles laadimata töö. Salvesta oma pakettide loend käsuga `pacman -Qqe > ~/packages.txt`. Tee varukoopia ka macOS-ist, kuna nii eemaldamine kui installimine muudavad selle ketta suurust.
2. **Käivita oma Mac macOS-is.** Lülita välja, hoia toitenuppu all, kuni ilmuvad käivitusvalikud, ja vali macOS.
3. **Installi Omarchy Installer**, nagu on näidatud jaotises [Installimine](#installing).
4. **Eemalda vana install.** Ava Omarchy Installer ja vali _Installation > Remove Omarchy_. See näitab, mida see kustutab, ja tagastab ruumi macOS-ile. Kui see ei tunne sinu installi ära, peatub see ketast muutmata. Küsi abi [Discordis](https://discord.gg/tXFUdasqhY), selle asemel et partitsioone käsitsi kustutada, mis võib macOS-i kustutada.
5. **Installi Omarchy Apple Siliconile** installeriga.
6. **Taasta oma failid.** Too oma seaded tagasi tükkhaaval, selle asemel et kopeerida kogu `~/.config` uute vaikeväärtuste peale, kuna vanad seaded võivad need üle kirjutada.
