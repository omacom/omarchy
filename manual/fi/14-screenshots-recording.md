# Kuvakaappaukset & tallennus

Kaikki, mitä voit kaapata ruudulta, löytyy `Print Screen` -näppäimen takaa. Pelkkä näppäin ottaa kuvan, ja muokkausnäppäimet antavat tallenteen, värin tai alueen sisällä olevan tekstin. Jos näppäimistössäsi ei ole lainkaan `Print Screen` -näppäintä, `Super + Ctrl + Alt + C` ottaa saman kuvakaappauksen, ja `Super + Ctrl + C` avaa koko valikoiman valikkona.

| Pikanäppäin | Toiminto |
| ------ | -------- |
| `Print Screen` | Kuvakaappaus |
| `Super + Ctrl + Alt + C` | Kuvakaappaus |
| `Alt + Print Screen` | Näyttötallennus (tai käynnissä olevan tallennuksen pysäyttäminen) |
| `Super + Shift + Ctrl + Alt + C` | Näyttötallennus ilman ääntä, valikko ohittaen (pysäytä painamalla uudelleen) |
| `Super + Print Screen` | Värinvalitsin |
| `Super + Ctrl + Print Screen` | Poimi teksti alueelta |
| `Super + Ctrl + C` | Kaappausvalikko |
| `Super + Ctrl + .` | Transkoodaa kuva tai video |

## Kuvakaappaukset

Paina `Print Screen` (tai `Super + Ctrl + Alt + C`), niin Omasnap, Omarchyn kuvakaappaustyökalu, kaappaa kohdistetun näytön ennen kuin sen peittokuva ilmestyy, joten mikään ei siirry altasi pois tähtäämisen aikana. Vedä vapaamuotoinen alue, napsauta ikkunaa kaapataksesi sen tai napsauta tyhjää tilaa kaapataksesi koko näytön. Paina `S` ennen piirtämistä kaapataksesi vierivän alueen. Muutitko mielesi? Paina samaa näppäintä uudelleen sulkeaksesi Omasnapin.

Kun olet valinnut alueen, Omasnap tallentaa kaappauksen, kopioi sen leikepöydälle ja näyttää ilmoituksen, jossa on sen esikatselukuva, kuten tallennettu näyttötallennekin tekee. Valitse Open nähdäksesi tallennetun kuvan kuvankatseluohjelmassasi tai Edit lisätäksesi siihen merkintöjä.

Merkintäeditorilla voit piirtää nuolia, viivoja, muotoja, korostuksia, numeroituja merkkejä ja tekstiä sekä tehdä turvallisia peittoalueita. Sillä voit myös rajata tai leikata pois osan kuvasta, poimia sen tekstin ja lisätä taustan. Editorissa paina `Return` kopioidaksesi ja tallentaaksesi valmiin PNG:n, `Ctrl + C` kopioidaksesi sen tallentamatta tai `Ctrl + S` tallentaaksesi sen kopioimatta.

Tallennetut kuvakaappaukset päätyvät oletuksena kansioon `~/Pictures/Screenshots` nimellä, kuten `screenshot-2026-08-13_14-22-05-firefox.png`. Aseta ympäristömuuttuja `OMASNAP_SCREENSHOT_DIR` käyttääksesi toista hakemistoa. Katso [UKK](51-faq.md), mistä näet, mihin ympäristömuuttujat sijoitetaan. Omasnap luo hakemiston, kun se tallentaa ensimmäisen kuvan. Aseta `[output] autosave = false` tiedostoon `~/.config/omasnap/omasnap.conf` poistaaksesi automaattisen tallennuksen käytöstä; kaappaukset kopioidaan silloin vain, ja ne näytetään 7 sekunnin ajan esikatselussa, jonka voit pitää ruudulla sen kiinnityspainikkeella tai näppäimillä `Ctrl + P`.

Terminaalista `omarchy screenshot` avaa saman peittokuvan, ja voit valita sen aloitustilan: `omarchy capture screenshot region`, `windows`, `fullscreen` tai `scroll`. Toinen argumentti `copy` tai `save` lähettää kuvan suoraan kyseiseen kohteeseen. Jos haluat muokata ennen tulostusta, käytä komentoon `omarchy screenshot --editor=overlay` koko ruudun editoria tai komentoon `omarchy screenshot --editor=window` erillistä ikkunaa.

### Valitsimen ohjaaminen näppäimistöllä

Kun valinta on näkyvissä, sinun ei tarvitse käyttää hiirtä lainkaan:

| Näppäin | Toiminto |
| --- | -------- |
| `S` | Vaihda vierivän alueen tilaa |
| `Super + Arrow keys` | Liiku ikkunoiden välillä Ikkuna-tilassa |
| `Return` | Kaappaa korostettu ikkuna |
| `Ctrl + A` | Kaappaa koko kohdistettu näyttö |
| `R` | Palauta tässä istunnossa viimeksi piirretty alue |
| `Esc` | Sulje Omasnap |

Nämä sidonnat ovat olemassa vain, kun Omasnap on auki, joten ne eivät voi törmätä mihinkään omassa konfiguraatiossasi.

## Näyttötallennus

`Alt + Print Screen` avaa kohdan _Trigger > Capture > Screenrecord_, joka kysyy, mitä haluat ääniraidalle: ei ääntä, työpöydän äänen, työpöydän äänen ja mikrofonin tai työpöydän äänen, mikrofonin ja verkkokameran. Viimeinen vaihtoehto näkyy vain, jos sinulla on oikeasti kamera kytkettynä. Valitse yksi, niin Omarchyn tallennusvalitsin antaa sinun vetää alueen tai napsauttaa ikkunaa tai näyttöä. Jos haluat ohittaa valikon ja tallentaa heti ilman ääntä, paina `Super + Shift + Ctrl + Alt + C`.

Tuloksena on MP4-tiedosto kansiossa `~/Videos` nimeltään `screenrecording-2026-08-13_14-22-05.mp4`. Vaihda se asettamalla `OMARCHY_SCREENRECORD_DIR`, mutta huomaa, että toisin kuin kuvakaappaushakemiston, tämän on oltava jo olemassa, tai tallennus kieltäytyy käynnistymästä.

Tallennus toimii gpu-screen-recorderilla, joka enkoodaa GPU:lla nopeudella 60fps ja siirtyy CPU:hun, jos sen on pakko. Kaikki 4K:ta suurempi tallennetaan 4K:na, joten tiedosto toistuu kaikkialla. GPU:illa, joita se ei tue, kuten Apple Siliconilla, Omarchy tallentaa sen sijaan wf-recorderilla.

Tallentaessasi yläpalkkiin ilmestyy pieni ilmaisin. Pysäytä napsauttamalla sitä. Voit pysäyttää myös painamalla uudelleen `Alt + Print Screen` tai kohdasta _Trigger > Capture > Screenrecord_ löytyvällä kohdalla _Stop Screenrecording_, joka näkyy vain, kun jotain oikeasti tallennetaan.

Pysäyttäminen siistii hieman ennen kuin se antaa tiedoston sinulle: ensimmäinen ruutu leikataan pois, ja jos ääntä on, sen äänenvoimakkuus tasataan (tasolle -14 LUFS) ja aivan alussa oleva napsahdus vaimennetaan pois. Sitten ilmestyy ilmoitus, jossa on tallenteesta otettu esikatselukuva. Valitse _Open_ toistaaksesi tiedoston Omaviewissa tai _Cut_ leikataksesi sitä Omacutissa.

### Näkyvät pikanäppäimet

Teetkö screencastia? Kytke päälle _Trigger > Toggle > Visible Hotkeys On_ (tai aja `omarchy toggle visible-hotkeys`), niin jokainen painamasi pikanäppäin näkyy ruudulla näppäinrivinä. Vain yhdistelmät, joissa on `Super`, `Ctrl` tai `Alt`, näytetään, ei koskaan sitä, mitä kirjoitat, joten salasana ei päädy tallenteeseen. _Visible Hotkeys Off_ samassa paikassa kytkee sen taas pois päältä.

### Verkkokameran peittokuva

Kun tallennat verkkokameran kanssa, kamera näkyy kiinnitettynä, rajattuna muotokuvaikkunana tallentamasi sisällön oikeassa alakulmassa. Jos se on jonkin tarvitsemasi päällä, muuta sen kokoa lennossa:

| Pikanäppäin | Toiminto |
| ------ | -------- |
| `Super + Alt + [` | Pienennä verkkokameran peittokuvaa |
| `Super + Alt + ]` | Suurenna verkkokameran peittokuvaa |

Kokoja on kolme (pieni, keskikokoinen ja suuri), ja pikanäppäimet siirtyvät niiden välillä askelittain. Keskikokoinen on oletus. Ne ovat suhteessa tallenteeseen, joten kamera vie saman osuuden kuvasta riippumatta siitä, tallennatko 1080p-näyttöä vai 6K-näyttöä. Ja jos tallensit alueen etkä koko näyttöä, peittokuva ankkuroituu kyseisen alueen kulmaan näytön kulman sijaan, joten se pysyy kuvan sisällä.

Voit kutsua sitä myös suoraan komennolla `omarchy capture webcam resize small` tai komennolla `reset` palataksesi keskikokoiseen.

## Ruudun jakaminen puhelussa

Kun painat jakopainiketta videopuhelussa, olipa se Google Meetissä, Zoomissa, Teamsissa tai Slackissa selaimessa tai verkkosovelluksena, Omarchy avaa oman valitsimensa ja kysyy, mitä toisen osapuolen pitäisi nähdä. Se noudattaa teemaasi ja näyttää esikatselun jokaisesta vaihtoehdosta.

1. Aloita jakaminen puhelusta samalla tavalla kuin millä tahansa muulla järjestelmällä.
2. Valitse, mitä jaat: yksi näytöistäsi (valitsin avautuu kyseiseen välilehteen), yksi ikkuna tai vetämällä valitsemasi alue.
3. Napsauta esikatselua. Yksi napsautus riittää.

Lopeta jakaminen puhelusta itsestään.

Sama valitsin tulee esiin kaikille muillekin sovelluksille, jotka pyytävät kaappaamaan ruutusi.

## Teksti, QR-koodit ja värit

`Super + Ctrl + Print Screen` valitsee alueen ja sijoittaa siinä olevan tekstin leikepöydälle. Se on käsitelty kohdassa [tekstin poiminta](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ tekee saman tempun QR-koodeille. Valitse alue, jossa koodi on, niin purettu arvo menee leikepöydälle. Se etsii vain QR-koodeja, ei muita viivakoodeja.

Purettu arvo menee leikepöydälle eikä minnekään muualle. Sitä ei tulosteta, se ei ole ilmoituksessa eikä se jää [leikepöydän historiaan](11-unified-clipboard-history.md#clipboard-history). QR-koodit kuljettavat rutiininomaisesti salaisuuksia, kuten kaksivaiheisen todennuksen määrityskoodin, etkä halua sellaista lokiin. Liittäminen toimii silti hyvin.

`Super + Print Screen` (tai _Trigger > Capture > Color_) muuttaa kohdistimen pipetiksi. Napsauta mitä tahansa ruudulla, niin väri päätyy leikepöydälle. Paina pikanäppäintä uudelleen perääntyäksesi valitsematta.

## Transkoodaus ennen jakamista

4K-näyttötallenne tai raaka HEIC puhelimestasi on usein liian suuri vain lähetettäväksi. `Super + Ctrl + .` (tai _Trigger > Transcode_) korjaa sen. Se tarjoaa sinulle sumean tiedostovalitsimen kansioiden `~/Pictures` ja `~/Videos` yli ja kysyy sitten muotoa ja kokoa.

Kuvista tulee jpg tai png korkealla, keskitasoisella tai matalalla asetuksella, jotka rajoittavat leveyden 3160, 2160 ja 1080 pikseliin. Videoista tulee mp4 tai animoitu gif tarkkuudella 4k, 1080p tai 720p. Muunnettu tiedosto kirjoitetaan alkuperäisen viereen tarkkuus nimessä (`demo-1080p.mp4`), ja polku kopioidaan leikepöydälle tiedoston URI:na, joten voit liittää sen suoraan sovellukseen, joka hyväksyy tiedostojen pudotuksia.

Se toimii myös terminaalista, jos tiedät jo, mitä haluat: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Tarjolla on myös `omarchy transcode ascii`, joka muuttaa kuvan ASCII-taiteeksi. Se on enimmäkseen [brändäystä](42-branding.md) varten.

## Lähettäminen jonnekin

Kun sinulla on tiedosto, `Super + Ctrl + S` avaa Share-valikon ja lähettää sen verkossasi olevalle toiselle laitteelle LocalSendin kautta. Katso siitä kohdasta [LocalSend](20-guis.md#localsend).
