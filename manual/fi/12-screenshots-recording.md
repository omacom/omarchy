# Kuvakaappaukset & nauhoitus

Kaikki, mitä voit napata näytöltä, kulkee Print Screen -näppäimen kautta. Näppäin yksinään ottaa kuvan, ja muuntimet ottavat tallenteen, värin tai alueen sisällä olevan tekstin. Jos näppäimistössäsi ei ole Print Screen -näppäintä ollenkaan, `Super + Ctrl + Alt + C` ottaa saman kuvakaappauksen, ja `Super + Ctrl + C` avaa koko kokonaisuuden valikkona.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Kuvakaappaus |
| `Super + Ctrl + Alt + C` | Kuvakaappaus |
| `Alt + Print Screen` | Näyttötallennus (tai pysäytä käynnissä oleva) |
| `Super + Shift + Ctrl + Alt + C` | Näyttötallennus ilman ääntä, valikko ohittaen (pysäytä painamalla uudelleen) |
| `Super + Print Screen` | Värinvalitsin |
| `Super + Ctrl + Print Screen` | Poimi teksti alueelta |
| `Super + Ctrl + C` | Kaappausvalikko |
| `Super + Ctrl + .` | Muunna kuva tai video toiseen muotoon |

## Kuvakaappaukset

Paina `Print Screen` (tai `Super + Ctrl + Alt + C`), niin Omasnap kaappaa kohdistetun näytön ennen kuin sen päällyskuva ilmestyy, joten mikään ei siirry altasi tähtäillessäsi. Vedä vapaamuotoinen alue, napsauta ikkunaa kaapataksesi sen tai napsauta tyhjää tilaa kaapataksesi koko näytön. Paina `S` ennen piirtämistä kaapataksesi vierivän alueen. Muutitko mielesi? Paina samaa näppäintä uudelleen sulkeaksesi Omasnapin.

Kun olet valinnut alueen, Omasnap tallentaa kaappauksen, kopioi sen leikepöydälle ja näyttää ilmoituksen sen pienoiskuvalla, kuten tallennettu näyttötallennekin tekee. Valitse Open nähdäksesi tallennetun otoksen kuvankatseluohjelmassasi tai Edit lisätäksesi siihen merkintöjä.

Merkintäeditori osaa piirtää nuolia, viivoja, muotoja, korostuksia, numeroituja merkkejä, tekstiä ja turvallisia peittoja; rajata tai leikata osan kuvasta pois; poimia sen tekstin OCR:llä; ja lisätä taustan. Editorissa paina `Enter` kopioidaksesi ja tallentaaksesi valmiin PNG:n, `Ctrl + C` kopioidaksesi sen tallentamatta tai `Ctrl + S` tallentaaksesi sen kopioimatta.

Tallennetut kuvakaappaukset päätyvät oletuksena kansioon `~/Pictures/Screenshots` nimellä, kuten `screenshot-2026-08-13_14-22-05-firefox.png`. Aseta `OMASNAP_SCREENSHOT_DIR` käyttääksesi toista kansiota — katso [UKK](46-faq.md), minne istunnon ympäristömuuttujat laitetaan. Omasnap luo kansion tallentaessaan ensimmäisen otoksen. Aseta `[output] autosave = false` tiedostossa `~/.config/omasnap/omasnap.conf` poistaaksesi automaattisen tallennuksen käytöstä; kaappaukset sitten vain kopioidaan ja näytetään 7 sekuntia esikatselussa, jonka voit pitää näytöllä sen kiinnityspainikkeella tai näppäimillä `Ctrl + P`.

Terminaalista `omarchy screenshot` avaa saman päällyskuvan, ja voit valita sen aloitustilan: `omarchy capture screenshot region`, `windows`, `fullscreen` tai `scroll`. Toinen argumentti `copy` tai `save` lähettää otoksen suoraan kyseiseen kohteeseen. Muokataksesi ennen tulostusta käytä komentoa `omarchy screenshot --editor=overlay` koko näytön editoriin tai `omarchy screenshot --editor=window` erilliseen ikkunaan.

### Valitsimen käyttö näppäimistöltä

Valinnan ollessa näkyvissä sinun ei tarvitse käyttää hiirtä ollenkaan:

| Key | Function |
| --- | -------- |
| `S` | Vaihda vierivän alueen tilaa |
| `Super + Arrow keys` | Liiku ikkunoiden välillä Window-tilassa |
| `Return` | Kaappaa korostettu ikkuna |
| `Ctrl + A` | Kaappaa koko kohdistettu näyttö |
| `R` | Palauta viimeksi tässä istunnossa piirretty alue |
| `Esc` | Sulje Omasnap |

Nämä sidokset ovat olemassa vain Omasnapin ollessa auki, joten ne eivät voi törmätä mihinkään omassa konfiguraatiossasi.

## Näytön nauhoitus

`Alt + Print Screen` avaa valikon _Trigger > Capture > Screenrecord_, joka kysyy, mitä haluat ääniraidalle: ei ääntä, työpöydän ääni, työpöytä plus mikrofoni tai työpöytä plus mikrofoni plus verkkokamera. Viimeinen näkyy vain, jos sinulla on oikeasti kamera kytkettynä. Valitse yksi, ja Omarchyn tallennusvalitsin antaa vetää alueen tai napsauttaa ikkunaa tai näyttöä. Ohita valikko ja tallenna heti ilman ääntä painamalla `Super + Shift + Ctrl + Alt + C`.

Tallennus pyörii gpu-screen-recorderilla, joka koodaa GPU:lla 60fps nopeudella ja turvautuu CPU:hun, jos sen on pakko. Kaikki 4K:ta suurempi tallennetaan 4K:na, joten tiedosto toistuu kaikkialla. GPU:illa, joita se ei tue, kuten Apple Siliconilla, Omarchy tallentaa sen sijaan wf-recorderilla. Tuloksena on MP4 kansiossa `~/Videos` nimellä `screenrecording-2026-08-13_14-22-05.mp4`. Aseta `OMARCHY_SCREENRECORD_DIR` muuttaaksesi sitä — mutta huomaa, että toisin kuin kuvakaappauskansio, tämän on oltava jo olemassa, tai tallennus kieltäytyy käynnistymästä.

Tallentaessasi palkkiin ilmestyy pieni ilmaisin. Napsauta sitä pysäyttääksesi. Voit pysäyttää myös painamalla uudelleen `Alt + Print Screen` tai valitsemalla _Stop Screenrecording_ -kohdan valikosta _Trigger > Capture > Screenrecord_, joka näkyy vain, kun jotain todella tallennetaan.

Pysäyttäminen tekee hieman siivousta ennen kuin se luovuttaa tiedoston: ensimmäinen ruutu trimmataan pois, ja jos ääntä on, se normalisoidaan -14 LUFS -tasoon ja PipeWire-kaappauksen poksahdus aivan alussa mykistetään. Sitten ilmestyy ilmoitus tallenteen pienoiskuvalla. Valitse _Open_ toistaaksesi tiedoston Omaviewissa tai _Cut_ trimmattaksesi sitä Omacutissa.

### Verkkokameran päällyskuva

Kun tallennat verkkokameran kanssa, kamera ilmestyy kiinnitettynä, rajattuna muotokuvaikkunana tallentamasi sisällön oikeaan alakulmaan. Jos se on jonkin tarvitsemasi päällä, muuta sen kokoa lennossa:

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Tee verkkokameran päällyskuvasta pienempi |
| `Super + Alt + ]` | Tee verkkokameran päällyskuvasta suurempi |

Kokoja on kolme — pieni, keskikokoinen ja suuri — ja pikanäppäimet askeltavat niiden välillä. Keskikokoinen on oletus. Ne ovat suhteessa tallenteeseen, joten kamera vie saman osuuden ruudusta tallensitpa 1080p-näyttöä tai 6K-näyttöä. Ja jos tallensit alueen koko näytön sijaan, päällyskuva ankkuroituu kyseisen alueen kulmaan näytön kulman sijaan, joten se pysyy otoksen sisällä.

Voit myös kutsua sitä suoraan komennolla `omarchy-capture-webcam-resize small` tai `reset` palataksesi keskikokoiseen.

## Teksti, QR-koodit ja värit

`Super + Ctrl + Print Screen` valitsee alueen ja OCR:ää sen leikepöydälle. Se käsitellään kunnolla kohdassa [Tekstin poiminta ja sanelu](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ tekee saman tempun QR-koodeille. Valitse alue, jossa koodi on, ja purettu arvo menee leikepöydälle. Se etsii vain QR-koodeja — tiheällä näytön sisällöllä on muuten tapana tuottaa vääriä viivakoodihavaintoja. Tietämisen arvoista: purettu arvo menee leikepöydälle eikä minnekään muualle. Sitä ei tulosteta, sitä ei ole ilmoituksessa, ja se on merkitty arkaluontoiseksi, joten se ei jää roikkumaan [leikepöydän historiaan](08-unified-clipboard-history.md). QR-koodit kantavat rutiininomaisesti salaisuuksia — esimerkiksi 2FA-asennuskoodin takana oleva `otpauth://`-URI — etkä halua sitä lokiin. Liittäminen toimii silti hyvin.

`Super + Print Screen` (tai _Trigger > Capture > Color_) muuttaa kohdistimen pipetiksi. Napsauta mitä tahansa näytöllä, ja väri päätyy leikepöydälle. Paina pikanäppäintä uudelleen perääntyäksesi valitsematta.

## Muuntaminen ennen jakamista

4K-näyttötallenne tai raaka HEIC puhelimestasi on usein liian iso vain lähetettäväksi. `Super + Ctrl + .` (tai _Trigger > Transcode_) korjaa sen. Se tarjoaa sumean tiedostonvalitsimen kansioista `~/Pictures` ja `~/Videos` ja kysyy sitten muotoa ja kokoa.

Kuvat menevät jpg- tai png-muotoon tasoilla high, medium tai low, jotka rajoittavat leveyden 3160, 2160 ja 1080 pikseliin. Videot menevät mp4-muotoon tai animoiduksi gif-tiedostoksi tarkkuudella 4k, 1080p tai 720p. Muunnettu tiedosto kirjoitetaan alkuperäisen viereen tarkkuus nimessä — `demo-1080p.mp4` — ja polku kopioidaan leikepöydälle tiedoston URI:na, joten voit liittää sen suoraan sovellukseen, joka ottaa vastaan tiedostopudotuksia.

Se toimii myös terminaalista, jos tiedät jo, mitä haluat: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. On myös `omarchy transcode ascii`, joka muuttaa kuvan ASCII-taiteeksi — se on lähinnä [brändäykseen](41-branding.md).

## Lähettäminen jonnekin

Kun tiedosto on hallussasi, `Super + Ctrl + S` avaa Share-valikon ja lähettää sen toiseen laitteeseen verkossasi LocalSendin kautta. Katso siihen liittyen [Graafiset käyttöliittymät](22-guis.md).
