# Komentotulkin funktiot

Omarchyssa on joukko komentotulkin funktioita, jotka yksinkertaistavat yleisiä tehtäviä ja kapseloivat monimutkaisia parametrikutsuja.

## Pakkaaminen

- `compress [file/dir]`: Luo tar.gz-arkisto tiedostosta/hakemistosta.
- `decompress [file.tar.gz]`: Pura tar.gz-tiedosto.

## Asemat

- `iso2sd [image.iso]`: Luo käynnistettävä asema SD-kortille käyttämällä viitattua iso-tiedostoa ja valitsemalla asema interaktiivisesti.
- `format-drive [device] [name]`: Alusta koko levy yhdellä exFAT-osiolla (joka toimii myös Windowsissa ja macOS:ssä). Suorita se ilman argumentteja, niin näet käytettävissä olevat asemat. Ole varovainen!

## Kehitysasettelut

Heti käyttövalmiit, usean ruudun kehitysasettelut tmuxiin:

- `tdl [ai]`: Luo Tmux Dev Layout editorisi, tekoälyagentin ja terminaalin kanssa. Käytä agenttien aliaksia, kuten `tdl c` opencodea varten tai `tdl cx` Claude Codea varten, tai anna toinen agentti suorittaaksesi molemmat, kuten `tdl c cx`. Aseta terminaalieditori, kuten Neovim, kohdassa _Setup > Defaults > Editor_, niin saat sen vasempaan ruutuun; Plain avautuu omaan ikkunaansa.
- `tds`: Luo Tmux Dev Square Neovimin, diff-seurannan (komennolla `hunk diff --watch`), terminaalin ja opencoden kanssa. Asenna ensin Hunk kohdasta _Install > CLI_ ja OpenCode kohdasta _Install > AI > CLI_.
- `tdlm [ai]`: Luo `tdl`-ikkuna jokaiselle nykyisen hakemiston alihakemistolle.
- `tsl [count] [command]`: Luo parvi ruudukkoon aseteltuja ruutuja, jotka kaikki suorittavat samaa komentoa (erinomainen tekoälyagenteille).

Samat asettelut ovat saatavilla Herdrille nimillä `hdl`, `hds`, `hdlm` ja `hsl`.

## Git-työpuut

- `ga [branch]`: Luo uusi työpuu ja haara nykyisen repositorion viereen ja hyppää siihen.
- `gd`: Poista nykyinen työpuu ja sen haara (pyytää ensin vahvistuksen).

## Rsync-tarkkailijat

- `rsw [source] [destination]`: Käynnistä taustalla toimiva tarkkailija, joka synkronoi lähteen kohteeseen rsyncillä aina, kun jokin muuttuu. Kohde voi olla etäisäntä, kuten `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Listaa kaikki aktiiviset tarkkailijat.
- `dsw`: Pysäytä kaikki aktiiviset tarkkailijat.

## SSH-porttiohjaus

Ihanteellinen web-kehitykseen localhostin secure-context-oikeuksilla etäkonetta vasten.

- `fip`: Ohjaa yksi tai useampi portti etäisännältä localhostiin SSH:n kautta.
- `dip`: Katkaise yksi tai useampi ohjattu portti.
- `lip`: Listaa kaikki aktiiviset SSH-porttiohjaukset.

Oletetaan, että käynnistät kehityspalvelimen portissa `3000` koneella, joka on tavoitettavissa nimellä `nyc-dev`. Silloin voit suorittaa komennon `fip nyc-dev 3000` ohjataksesi kyseisen portin, jolloin `localhost:3000` tavoittaa itse asiassa osoitteen `nyc-dev:3000`, mutta ilman SSL-varmenteiden tarvetta sen suojatun kontekstin luomiseksi, jota tarvitaan esimerkiksi web-sockettien testaamiseen.

## SSH:n uudelleenyhdistäminen

`ssh` itse on kääritty funktioon, joka siivoaa terminaalin, jos yhteys katkeaa, kun etäkoneen tmux, Herdr tai editori on kaapannut sen, ja yhdistää sitten automaattisesti uudelleen, kun interaktiivinen istunto katkeaa (Ctrl-C pysäyttää uudelleenyrityssilmukan).
