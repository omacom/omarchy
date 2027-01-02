# Kuvakaappaukset ja tallentaminen

Kaikki, mitä voit napata näytöltä, kulkee `Print Screen` -näppäimen kautta. Yksi näppäin yksinään ottaa kuvan, ja muokkausnäppäimet ottavat tallenteen, värin tai alueen sisällä olevan tekstin. Jos näppäimistössäsi ei ole lainkaan `Print Screen` -näppäintä, `Super + Ctrl + Alt + C` ottaa saman kuvakaappauksen, ja `Super + Ctrl + C` avaa koko joukon valikkona.

| Pikanäppäin | Toiminto |
| ------ | -------- |
| `Print Screen` | Kuvakaappaus |
| `Super + Ctrl + Alt + C` | Kuvakaappaus |
| `Alt + Print Screen` | Näytön tallennus (tai käynnissä olevan tallennuksen pysäyttäminen) |
| `Super + Shift + Ctrl + Alt + C` | Näytön tallennus ilman ääntä, valikko ohittaen (pysäytä painamalla uudelleen) |
| `Super + Print Screen` | Värinpoimija |
| `Super + Ctrl + Print Screen` | Tekstin poimiminen alueelta |
| `Super + Ctrl + C` | Kaappausvalikko |
| `Super + Ctrl + .` | Kuvan tai videon muuntaminen toiseen muotoon |

## Kuvakaappaukset

Paina `Print Screen` (tai `Super + Ctrl + Alt + C`), niin Omasnap, Omarchyn kuvakaappaustyökalu, kaappaa kohdistetun näytön ennen kuin sen peittokuva tulee näkyviin, joten mikään ei siirry allasi, kun tähtäät. Raahaa vapaamuotoinen alue, napsauta ikkunaa kaapataksesi sen tai napsauta tyhjää tilaa kaapataksesi koko näytön. Paina `S` ennen piirtämistä kaapataksesi vieritettävän alueen. Muutitko mielesi? Paina samaa näppäintä uudelleen sulkeaksesi Omasnapin.

Kun olet valinnut alueen, Omasnap tallentaa kaappauksen, kopioi sen leikepöydälle ja näyttää ilmoituksen, jossa on sen esikatselukuva, kuten tallennettu näytön tallenne tekee. Valitse Open nähdäksesi tallennetun otoksen kuvankatseluohjelmassasi tai Edit lisätäksesi siihen merkintöjä.

Merkintäeditorilla voi piirtää nuolia, viivoja, muotoja, korostuksia, numeroituja merkkejä, tekstiä ja turvallisia peittoja. Se voi myös rajata tai leikata osan kuvasta, poimia sen tekstin ja lisätä taustan. Editorissa paina `Return` kopioidaksesi ja tallentaaksesi valmiin PNG:n, `Ctrl + C` kopioidaksesi sen tallentamatta tai `Ctrl + S` tallentaaksesi sen kopioimatta.

Tallennetut kuvakaappaukset päätyvät oletuksena kansioon `~/Pictures/Screenshots`, ja niiden nimi on esimerkiksi `screenshot-2026-08-13_14-22-05-firefox.png`. Aseta `OMASNAP_SCREENSHOT_DIR`-ympäristömuuttuja käyttääksesi toista kansiota. Katso [UKK](51-faq.md), niin näet, mihin ympäristömuuttujat laitetaan. Omasnap luo kansion, kun se tallentaa ensimmäisen otoksen. Aseta `[output] autosave = false` tiedostoon `~/.config/omasnap/omasnap.conf` poistaaksesi automaattisen tallennuksen käytöstä; kaappaukset kopioidaan silloin vain, ja ne näytetään 7 sekunnin ajan esikatselussa, jonka voit pitää näytöllä sen kiinnityspainikkeella tai näppäimillä `Ctrl + P`.

Päätteestä `omarchy screenshot` avaa saman peittokuvan, ja voit valita sen aloitustilan: `omarchy capture screenshot region`, `windows`, `fullscreen` tai `scroll`. Toinen argumentti `copy` tai `save` lähettää otoksen suoraan kyseiseen kohteeseen. Jos haluat muokata ennen tulostamista, käytä komentoa `omarchy screenshot --editor=overlay` koko näytön editoriin tai komentoa `omarchy screenshot --editor=window` erilliseen ikkunaan.

### Valitsimen käyttäminen näppäimistöllä

Kun valinta on näkyvissä, sinun ei tarvitse käyttää hiirtä lainkaan:

| Näppäin | Toiminto |
| --- | -------- |
| `S` | Vieritettävän alueen tilan kytkeminen päälle ja pois |
| `Super + Arrow keys` | Ikkunoiden välillä siirtyminen Ikkuna-tilassa |
| `Return` | Korostetun ikkunan kaappaaminen |
| `Ctrl + A` | Koko kohdistetun näytön kaappaaminen |
| `R` | Tässä istunnossa viimeksi piirretyn alueen palauttaminen |
| `Esc` | Omasnapin sulkeminen |

Nämä sidonnat ovat olemassa vain, kun Omasnap on auki, joten ne eivät voi törmätä mihinkään omassa konfiguraatiossasi.

## Näytön tallentaminen

`Alt + Print Screen` avaa kohdan _Trigger > Capture > Screenrecord_, joka kysyy, mitä ääniraidalle haluat: ei ääntä, työpöydän äänen, työpöydän ja mikrofonin äänen tai työpöydän, mikrofonin ja verkkokameran äänen. Viimeinen vaihtoehto näkyy vain, jos sinulla on oikeasti kamera liitettynä. Valitse yksi, niin Omarchyn tallennusvalitsin antaa sinun raahata alueen tai napsauttaa ikkunaa tai näyttöä. Ohita valikko ja tallenna ilman ääntä heti painamalla `Super + Shift + Ctrl + Alt + C`.

Tulos on MP4-tiedosto kansiossa `~/Videos`, nimeltään `screenrecording-2026-08-13_14-22-05.mp4`. Aseta `OMARCHY_SCREENRECORD_DIR` muuttaaksesi sitä, mutta huomaa, että toisin kuin kuvakaappausten kansio, tämän on oltava jo olemassa, tai tallennus kieltäytyy käynnistymästä.

Tallennus toimii gpu-screen-recorderilla, joka koodaa GPU:lla 60fps:n nopeudella ja palaa CPU:hun, jos sen on pakko. Kaikki 4K:ta suurempi tallennetaan 4K:na, joten tiedosto toistuu kaikkialla. GPU:illa, joita se ei tue, kuten Apple Siliconilla, Omarchy tallentaa sen sijaan wf-recorderilla.

Kun tallennat, yläpalkkiin ilmestyy pieni ilmaisin. Napsauta sitä pysäyttääksesi tallennuksen. Voit myös pysäyttää painamalla uudelleen `Alt + Print Screen` tai kohdasta _Stop Screenrecording_ valikossa _Trigger > Capture > Screenrecord_, joka näkyy vain, kun jotain todella tallennetaan.

Pysäyttäminen tekee hieman siistimistä ennen kuin se luovuttaa tiedoston sinulle: ensimmäinen ruutu trimmataan pois, ja jos ääntä on, sen äänenvoimakkuus tasoitetaan (-14 LUFS:iin) ja aivan alussa oleva pamaus vaimennetaan pois. Sitten näkyviin tulee ilmoitus, jossa on esikatselukuva tallenteesta. Valitse _Open_ toistaaksesi tiedoston Omaview'ssa tai _Cut_ trimmataaksesi sen Omacutissa.

### Näkyvät pikanäppäimet

Teetkö ruudunkaappausvideota? Kytke päälle _Trigger > Toggle > Visible Hotkeys On_ (tai suorita `omarchy toggle visible-hotkeys`), niin jokainen painamasi pikanäppäin näkyy näytöllä näppäinrivinä. Vain yhdistelmät, joissa on `Super`, `Ctrl` tai `Alt`, näytetään, ei koskaan sitä, mitä kirjoitat, joten salasana ei päädy tallenteeseen. _Visible Hotkeys Off_ samassa paikassa kytkee sen taas pois päältä.

### Verkkokameran peittokuva

Kun tallennat verkkokameran kanssa, kamera näkyy kiinnitettynä, rajattuna muotokuvaikkunana tallentamasi kohteen oikeassa alakulmassa. Jos se on jonkin tarvitsemasi asian päällä, muuta sen kokoa lennossa:

| Pikanäppäin | Toiminto |
| ------ | -------- |
| `Super + Alt + [` | Verkkokameran peittokuvan pienentäminen |
| `Super + Alt + ]` | Verkkokameran peittokuvan suurentaminen |

Kokoja on kolme (pieni, keskikokoinen ja suuri), ja pikanäppäimet askeltavat niiden välillä. Keskikoko on oletus. Ne ovat suhteellisia tallenteeseen, joten kamera vie saman osuuden ruudusta, tallensitpa sitten 1080p-näyttöä tai 6K-näyttöä. Ja jos tallensit alueen etkä koko näyttöä, peittokuva ankkuroituu kyseisen alueen nurkkaan näytön nurkan sijaan, joten se pysyy kuvan sisällä.

Voit myös kutsua sitä suoraan komennolla `omarchy capture webcam resize small` tai komennolla `reset` palataksesi keskikokoon.

## Näytön jakaminen puhelussa

Kun painat jakopainiketta videopuhelussa, olipa se sitten Google Meetissä, Zoomissa, Teamsissa tai Slackissa selaimessa tai verkkosovelluksena, Omarchy avaa oman valitsimensa ja kysyy, mitä toisen osapuolen pitäisi nähdä. Se seuraa teemaasi ja näyttää esikatselun jokaisesta vaihtoehdosta.

1. Aloita jakaminen puhelusta, samalla tavalla kuin missä tahansa muussa järjestelmässä.
2. Valitse, mitä jaat: yksi näytöistäsi (se on välilehti, jolle valitsin avautuu), yksittäinen ikkuna tai raahaamasi alue.
3. Napsauta esikatselua. Yksi napsautus riittää.

Lopeta jakaminen itse puhelusta.

Sama valitsin tulee esiin mille tahansa muulle sovellukselle, joka pyytää kaappaamaan näyttösi.

## Teksti, QR-koodit ja värit

`Super + Ctrl + Print Screen` valitsee alueen ja laittaa sen sisällä olevan tekstin leikepöydälle. Se käsitellään kohdassa [tekstin poiminta](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ tekee saman tempun QR-koodeille. Valitse alue, jossa koodi on, niin dekoodattu arvo menee leikepöydälle. Se etsii vain QR-koodeja, ei muita viivakoodeja.

Dekoodattu arvo menee leikepöydälle eikä minnekään muualle. Sitä ei tulosteta, se ei ole ilmoituksessa, eikä se jää [leikepöydän historiaan](11-unified-clipboard-history.md#clipboard-history). QR-koodit kantavat rutiininomaisesti salaisuuksia, kuten kaksivaiheisen todennuksen asetuskoodin, etkä halua sitä lokiin. Liittäminen toimii silti hyvin.

`Super + Print Screen` (tai _Trigger > Capture > Color_) muuttaa kohdistimen pipetiksi. Napsauta mitä tahansa näytöllä, niin väri päätyy leikepöydälle. Paina pikanäppäintä uudelleen perääntyäksesi valitsematta mitään.

## Muuntaminen toiseen muotoon ennen jakamista

4K-näytön tallenne tai raaka HEIC puhelimestasi on usein liian suuri vain lähetettäväksi. `Super + Ctrl + .` (tai _Trigger > Transcode_) korjaa sen. Se tarjoaa sinulle sumean tiedostovalitsimen kansioiden `~/Pictures` ja `~/Videos` yli ja kysyy sitten muotoa ja kokoa.

Kuvat menevät jpg- tai png-muotoon korkealla, keskitasoisella tai matalalla tasolla, jotka rajoittavat leveyden 3160, 2160 ja 1080 pikseliin. Videot menevät mp4-muotoon tai animoiduksi gif:iksi tarkkuudella 4k, 1080p tai 720p. Muunnettu tiedosto kirjoitetaan alkuperäisen viereen niin, että resoluutio on nimessä (`demo-1080p.mp4`), ja polku kopioidaan leikepöydälle tiedoston URI:na, joten voit liittää sen suoraan sovellukseen, joka ottaa vastaan tiedostojen pudotuksia.

Se toimii myös päätteestä, jos tiedät jo, mitä haluat: `omarchy transcode ~/Videos/demo.mov mp4 1080p`. On myös `omarchy transcode ascii`, joka muuttaa kuvan ASCII-taiteeksi. Se on lähinnä [brändäystä](42-branding.md) varten.

### Suurentaminen ja litterointi

Kaksi muuta komentoa käyttää [paikallisia malleja](32-ai.md#local-models), joten mikään ei lähde koneeltasi:

- `omarchy media upscale photo.png --5k` suurentaa kuvaa ja tallentaa sen alkuperäisen viereen. Ota malli ensin käyttöön komennolla `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` tulostaa, mitä tallenteessa tai videossa sanotaan, ja `omarchy media transcribe talk.mp4 -o talk.srt` tekee tekstitykset. Ota malli ensin käyttöön komennolla `omarchy models use best voice`.

## Sen lähettäminen jonnekin

Kun sinulla on tiedosto, `Super + Ctrl + S` avaa Share-valikon ja lähettää sen toiselle laitteelle verkossasi LocalSendin kautta. Katso sitä varten kohta [LocalSend](20-guis.md#localsend).
