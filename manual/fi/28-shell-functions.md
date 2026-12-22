# Shell-funktiot

Omarchyssa on joukko shell-funktioita: lyhyitä komentoja, jotka kirjoitat terminaaliin ja jotka yksinkertaistavat yleisiä tehtäviä ja paketovat monimutkaiset parametrikutsut siististi.

## Pakkaaminen

- `compress [file/dir]`: Luo tiedostosta/hakemistosta tar.gz-arkisto.
- `decompress [file.tar.gz]`: Pura tar.gz-tiedosto.

## Asemat

- `iso2sd [image.iso]`: Luo käynnistettävä asema SD-kortille käyttämällä viitattua iso-tiedostoa ja valitsemalla asema vuorovaikutteisesti.
- `format-drive [device] [name]`: Alusta koko levy yhdellä exFAT-osiolla (joka toimii myös Windowsissa ja macOS:ssä). Aja se ilman argumentteja nähdäksesi käytettävissä olevat asemat. Ole varovainen!

## Kehitysasettelut

Välittömät moniruutuiset kehitysasettelut Tmuxille. Katso [Tmux-asettelufunktiot](25-terminal.md#tmux-layout-functions) nähdäksesi, miltä kukin niistä näyttää.

- `tdl [ai]`: Luo Tmux Dev Layout editorillasi, tekoälyagentilla ja terminaalilla. Käytä agenttialiaksia, kuten `tdl c` opencodelle tai `tdl cx` Claude Codelle, tai anna toinen agentti, jotta voit ajaa molemmat, kuten `tdl c cx`. Aseta terminaalieditori, kuten Neovim, kohdassa _Setup > Defaults > Editor_, jotta saat sen vasempaan ruutuun; Plain avautuu omaan ikkunaansa.
- `tds`: Luo Tmux Dev Square Neovimilla, diff-valvonnalla (`hunk diff --watch` -komennon kautta), terminaalilla ja opencodella. Asenna Hunk ensin kohdasta _Install > CLI_ ja OpenCode kohdasta _Install > AI > CLI_.
- `tdlm [ai]`: Luo `tdl`-ikkuna jokaiselle nykyisen hakemiston alihakemistolle.
- `tsl [count] [command]`: Luo parvi ruutuun laatoitettuja ruutuja ruudukkoon, kaikki ajavat samaa komentoa (mainio tekoälyagenteille).

Samat asettelut ovat saatavilla [Herdrille](29-tuis.md#herdr) nimillä `hdl`, `hds`, `hdlm` ja `hsl`.

## Git-worktreet

Worktree on saman repositorion toinen checkout omassa hakemistossaan, joten voit työskennellä kahdella haaralla yhtä aikaa.

- `ga [branch]`: Luo uusi worktree ja haara nykyisen repositorion viereen ja siirry siihen.
- `gd`: Poista nykyinen worktree ja sen haara (kysyy vahvistuksen ensin).

## Rsync-valvojat

- `rsw [source] [destination]`: Käynnistä taustavalvoja, joka rsync-kopioi lähteen kohteeseen aina, kun jokin muuttuu. Kohde voi olla etäisäntä, kuten `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Listaa kaikki aktiiviset valvojat.
- `dsw`: Pysäytä kaikki aktiiviset valvojat.

## SSH-porttiohjaus

Ihanteellinen web-kehitykseen localhostin secure-context-oikeuksilla etäkonetta vasten.

- `fip`: Ohjaa yksi tai useampi portti etäisännältä localhostiin SSH:n kautta.
- `dip`: Katkaise yksi tai useampi ohjattu portti.
- `lip`: Listaa kaikki aktiiviset SSH-porttiohjaukset.

Oletetaan, että käynnistät kehityspalvelimen portissa `3000` koneella, johon pääsee nimellä `nyc-dev`; silloin voit ajaa komennon `fip nyc-dev 3000` ohjataksesi kyseisen portin, jolloin `localhost:3000` tavoittaa itse asiassa kohteen `nyc-dev:3000`, mutta ilman tarvetta SSL-sertifikaateille sen secure-contextin muodostamiseen, jota tarvitaan web-sockettien tai vastaavien testaamiseen.

## SSH:n uudelleenyhdistäminen

`ssh` itse on paketoitu funktioon, joka siivoaa terminaalin, jos yhteys katkeaa, kun etäkoneen Tmux, Herdr tai editori on kaapannut sen, ja yhdistää sitten automaattisesti uudelleen, kun vuorovaikutteinen istunto katkeaa (`Ctrl + C` pysäyttää uudelleenyrityssilmukan).
