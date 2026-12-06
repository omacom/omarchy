# Kuvakaappaukset & tallentaminen

Kaikki, mitä voit kaapata näytöltä, kulkee `Print Screen` -näppäimen kautta. Näppäin yksinään ottaa kuvan, ja muuntimet ottavat tallenteen, värin tai alueen sisällä olevan tekstin. Jos näppäimistössäsi ei ole `Print Screen` -näppäintä lainkaan, `Super + Ctrl + Alt + C` ottaa saman kuvakaappauksen, ja `Super + Ctrl + C` avaa koko valikoiman valikkona.

| Pikanäppäin | Toiminto |
| ------ | -------- |
| `Print Screen` | Kuvakaappaus |
| `Super + Ctrl + Alt + C` | Kuvakaappaus |
| `Alt + Print Screen` | Näyttötallennus (tai pysäytä käynnissä oleva) |
| `Super + Shift + Ctrl + Alt + C` | Näyttötallennus ilman ääntä, valikko ohittaen (pysäytä painamalla uudelleen) |
| `Super + Print Screen` | Värinvalitsin |
| `Super + Ctrl + Print Screen` | Poimi teksti alueelta |
| `Super + Ctrl + C` | Kaappausvalikko |
| `Super + Ctrl + .` | Muunna kuvan tai videon koodaus |

## Kuvakaappaukset

Paina `Print Screen` (tai `Super + Ctrl + Alt + C`), niin Omasnap, Omarchyn kuvakaappaustyökalu, kaappaa kohdistetun näytön ennen kuin sen peittokuva ilmestyy, joten mikään ei siirry altasi tähtäillessäsi. Raahaa vapaamuotoinen alue, napsauta ikkunaa kaapataksesi sen tai napsauta tyhjää tilaa kaapataksesi koko näytön. Paina `S` ennen piirtämistä kaapataksesi vierivän alueen. Muutitko mielesi? Paina samaa näppäintä uudelleen sulkeaksesi Omasnapin.

Kun olet valinnut alueen, Omasnap tallentaa kaappauksen, kopioi sen leikepöydälle ja näyttää ilmoituksen sen pienoiskuvan kanssa, samalla tavalla kuin tallennettu näyttötallenne tekee. Valitse Avaa nähdäksesi tallennetun kuvan kuvankatseluohjelmassasi tai Muokkaa lisätäksesi siihen merkintöjä.

Merkintäeditori osaa piirtää nuolia, viivoja, muotoja, korostuksia, numeroituja merkkejä, tekstiä ja turvallisia peittoja. Se voi myös rajata tai leikata pois osan kuvasta, poimia sen tekstin ja lisätä taustan. Paina editorissa `Return` kopioidaksesi ja tallentaaksesi valmiin PNG-tiedoston, `Ctrl + C` kopioidaksesi sen tallentamatta tai `Ctrl + S` tallentaaksesi sen kopioimatta.

Tallennetut kuvakaappaukset päätyvät oletuksena kansioon `~/Pictures/Screenshots` nimellä kuten `screenshot-2026-08-13_14-22-05-firefox.png`. Aseta ympäristömuuttuja `OMASNAP_SCREENSHOT_DIR` käyttääksesi toista kansiota. Katso [usein kysytyt kysymykset](51-faq.md), minne ympäristömuuttujat laitetaan. Omasnap luo kansion, kun se tallentaa ensimmäisen kuvan. Aseta `[output] autosave = false` tiedostossa `~/.config/omasnap/omasnap.conf` poistaaksesi automaattisen tallennuksen käytöstä; kaappaukset vain kopioidaan silloin, ja ne näytetään esikatselussa 7 sekunnin ajan, jonka voit pitää näytöllä sen kiinnityspainikkeella tai näppäimillä `Ctrl + P`.

Päätteestä `omarchy screenshot` avaa saman peittokuvan, ja voit valita sen aloitustilan: `omarchy capture screenshot region`, `windows`, `fullscreen` tai `scroll`. Toinen argumentti `copy` tai `save` lähettää kuvan suoraan kyseiseen kohteeseen. Jos haluat muokata ennen tulostusta, käytä komentoa `omarchy screenshot --editor=overlay` koko näytön editoriin tai `omarchy screenshot --editor=window` erilliseen ikkunaan.

### Valitsimen käyttäminen näppäimistöllä

Valinnan ollessa näkyvissä sinun ei tarvitse käyttää hiirtä lainkaan:

| Näppäin | Toiminto |
| --- | -------- |
| `S` | Vaihda vierivän alueen tila |
| `Super + Arrow keys` | Siirry ikkunoiden välillä Ikkuna-tilassa |
| `Return` | Kaappaa korostettu ikkuna |
| `Ctrl + A` | Kaappaa koko kohdistettu näyttö |
| `R` | Palauta viimeksi tässä istunnossa piirretty alue |
| `Esc` | Sulje Omasnap |

Nämä sidonnat ovat olemassa vain Omasnapin ollessa auki, joten ne eivät voi törmätä mihinkään omassa asetuksessasi.

## Näyttötallennus

`Alt + Print Screen` avaa kohdan _Trigger > Capture > Screenrecord_, joka kysyy, mitä haluat ääniraidalle: ei ääntä, työpöydän äänen, työpöydän ja mikrofonin tai työpöydän, mikrofonin ja web-kameran. Viimeinen vaihtoehto näkyy vain, jos sinulla on oikeasti kamera kytkettynä. Valitse yksi, niin Omarchyn tallennusvalitsin antaa sinun raahata alueen tai napsauttaa ikkunaa tai näyttöä. Ohita valikko ja tallenna heti ilman ääntä painamalla `Super + Shift + Ctrl + Alt + C`.

Tuloksena on MP4-tiedosto kansiossa `~/Videos` nimellä `screenrecording-2026-08-13_14-22-05.mp4`. Muuta sitä asettamalla `OMARCHY_SCREENRECORD_DIR`, mutta huomaa, että toisin kuin kuvakaappauskansio, tämän on oltava olemassa jo valmiiksi, tai tallennus kieltäytyy käynnistymästä.

Tallennus toimii gpu-screen-recorderilla, joka koodaa GPU:lla nopeudella 60fps ja turvautuu CPU:hun, jos sen on pakko. Kaikki 4K:ta suurempi tallennetaan 4K:na, joten tiedosto toistuu kaikkialla. GPU:illa, joita se ei tue, kuten Apple Siliconilla, Omarchy tallentaa sen sijaan wf-recorderilla.

Tallentaessasi pieni ilmaisinkuvake ilmestyy yläpalkkiin. Pysäytä napsauttamalla sitä. Voit pysäyttää myös painamalla `Alt + Print Screen` uudelleen tai kohdasta _Trigger > Capture > Screenrecord_ löytyvällä _Pysäytä näyttötallennus_ -merkinnällä, joka näkyy vain, kun jotain todella tallennetaan.

Pysäyttäminen siistii hieman ennen tiedoston luovuttamista: ensimmäinen ruutu leikataan pois, ja jos ääntä on, sen äänekkyys tasoitetaan (-14 LUFS:iin) ja aivan alussa oleva poksahdus vaimennetaan. Sitten näkyviin tulee ilmoitus, jossa on pienoiskuva tallenteesta. Valitse _Avaa_ toistaaksesi tiedoston Omaview-ohjelmassa tai _Leikkaa_ trimmataaksesi sitä Omacut-ohjelmassa.

### Web-kameran peittokuva

Kun tallennat web-kameralla, kamera näkyy kiinnitettynä, rajattuna pystyikkunana tallentamasi sisällön oikeassa alakulmassa. Jos se on jonkin tarvitsemasi asian päällä, muuta sen kokoa lennossa:

| Pikanäppäin | Toiminto |
| ------ | -------- |
| `Super + Alt + [` | Pienennä web-kameran peittokuvaa |
| `Super + Alt + ]` | Suurenna web-kameran peittokuvaa |

Kokoja on kolme (pieni, keskikokoinen ja suuri), ja pikanäppäimet siirtyvät niiden välillä. Keskikokoinen on oletus. Ne ovat suhteessa tallenteeseen, joten kamera vie saman osuuden ruudusta, tallensitpa 1080p-näyttöä tai 6K-näyttöä. Ja jos tallensit alueen koko näytön sijaan, peittokuva ankkuroituu kyseisen alueen kulmaan näytön kulman sijaan, joten se pysyy kuvan sisällä.

Voit kutsua sitä myös suoraan komennolla `omarchy capture webcam resize small` tai komennolla `reset` palataksesi keskikokoiseen.

## Näytön jakaminen puhelussa

Kun painat jakamispainiketta videopuhelussa, olipa se Google Meet, Zoom, Teams tai Slack selaimessa tai verkkosovelluksena, Omarchy avaa oman valitsimensa ja kysyy, mitä toisen osapuolen pitäisi nähdä. Se noudattaa teemaasi ja näyttää esikatselun jokaisesta vaihtoehdosta.

1. Aloita jakaminen puhelusta samalla tavalla kuin millä tahansa muulla järjestelmällä.
2. Valitse, mitä jaat: yksi näytöistäsi (valitsin avautuu tälle välilehdelle), yksi ikkuna tai alue, jonka raahaat esiin.
3. Napsauta esikatselua. Yksi napsautus riittää.

Lopeta jakaminen itse puhelusta.

Sama valitsin tulee esiin mille tahansa muulle sovellukselle, joka pyytää kaappaamaan näyttösi.

## Teksti, QR-koodit ja värit

`Super + Ctrl + Print Screen` valitsee alueen ja laittaa sen tekstin leikepöydälle. Sitä käsitellään kohdassa [tekstin poiminta](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ tekee saman tempun QR-koodeille. Valitse alue, jossa koodi on, niin purettu arvo menee leikepöydälle. Se etsii vain QR-koodeja, ei muita viivakoodeja.

Purettu arvo menee leikepöydälle eikä minnekään muualle. Sitä ei tulosteta, se ei ole ilmoituksessa eikä se jää [leikepöydän historiaan](11-unified-clipboard-history.md#clipboard-history). QR-koodit kantavat tavallisesti salaisuuksia, kuten kaksivaiheisen todennuksen määrityskoodin, etkä halua sellaista lokiin. Liittäminen toimii silti hyvin.

`Super + Print Screen` (tai _Trigger > Capture > Color_) muuttaa kursorin pipetiksi. Napsauta mitä tahansa näytöllä, niin väri päätyy leikepöydälle. Paina pikanäppäintä uudelleen perääntyäksesi valitsematta.

## Koodausmuunnos ennen jakamista

4K-näyttötallenne tai raaka HEIC puhelimestasi on usein liian suuri vain lähetettäväksi. `Super + Ctrl + .` (tai _Trigger > Transcode_) korjaa sen. Se tarjoaa sinulle sumean tiedostonvalitsimen kansioiden `~/Pictures` ja `~/Videos` yli ja kysyy sitten muodon ja koon.

Kuvat menevät jpg- tai png-muotoon tasolla korkea, keskitaso tai matala, mikä rajoittaa leveyden enintään 3160, 2160 ja 1080 pikseliin. Videot menevät mp4-muotoon tai animoiduksi gif-tiedostoksi tarkkuudella 4k, 1080p tai 720p. Muunnettu tiedosto kirjoitetaan alkuperäisen viereen niin, että tarkkuus on nimessä (`demo-1080p.mp4`), ja polku kopioidaan leikepöydälle tiedoston URI:na, joten voit liittää sen suoraan sovellukseen, joka ottaa vastaan tiedostojen pudotuksia.

Se toimii myös päätteestä, jos tiedät jo, mitä haluat: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. On myös `omarchy transcode ascii`, joka muuttaa kuvan ASCII-taiteeksi. Se on lähinnä tarkoitettu [brändäykseen](42-branding.md).

## Sen lähettäminen jonnekin

Kun sinulla on tiedosto, `Super + Ctrl + S` avaa Jaa-valikon ja lähettää sen toiselle laitteelle verkossasi LocalSendin kautta. Katso siitä [LocalSend](20-guis.md#localsend).
