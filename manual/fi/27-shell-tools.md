# Komentorivityökalut

Tavallisten Linux-työkalujen lisäksi Omarchy toimittaa mukanaan myös kasan parannettuja työkaluja shelliin, siihen komentoriviin, johon kirjoitat terminaalissa. Tässä tärkeimmät.

| Työkalu | Mitä se tekee |
| --- | --- |
| `ff` (fzf) | Etsi tiedostoja sumealla haulla |
| `cd` (Zoxide) | Hyppää hakemistoihin, joissa olet käynyt |
| `rg` (ripgrep) | Etsi tiedostojen sisällöstä |
| `ls` (eza) | Listaa hakemistoja |
| `fd` | Etsi tiedostoja nimen perusteella |
| `bat` | Näytä tiedosto syntaksikorostuksella |
| `tldr` | Lyhyitä esimerkkejä mille tahansa komennolle |
| `yt-dlp` | Lataa videoita |
| `try` | Pidä ohjelmointikokeilut järjestyksessä |

## fzf

[fzf](https://junegunn.github.io/fzf/) antaa käyttöösi tiedostojen sumean haun `ff`-aliaksen kautta. Mene mihin tahansa hakemistoon, kirjoita `ff`, ja voit etsiä sumealla haulla minkä tahansa tiedoston kyseisestä hakemistopuusta samalla, kun näet oikealla puolella esikatselun tiedostoista, joihin olet rajaamassa hakua.

Voit käyttää näppäinyhdistelmää `Ctrl + R` etsiäksesi fzf:llä sumealla haulla komentohistoriastasi.

Neovimissa on sisäänrakennettuna samanlainen sumea tiedostohaku näppäinyhdistelmällä `Space Space`.

Koko manuaalin löydät komennolla `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) on korvaaja cd:lle. Se muistaa hakemistot, joissa olet käynyt, joten voit seuraavalla kerralla hypätä niihin helpommin. Sanotaan, että teet kerran komennon `cd ~/.config/omarchy`. Seuraavalla kerralla voit tehdä vain komennon `cd omarchy` (tai jopa vain `cd oma`), ja Zoxide vie sinut suoraan sinne.

Koko manuaalin löydät komennolla `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) etsii tiedostojen sisällöstä komennolla `rg <pattern> <path>`, esimerkiksi `rg Controller app/` löytää kaikki `Controller`-maininnat hakemistosta app.

Neovim käyttää tätä työkalua myös, kun kirjoitat `Space S G`.

Koko manuaalin löydät komennolla `man rg`.

## eza

[eza](https://eza.rocks/) on korvaaja ls:lle. Se antaa sinulle hakemistolistaukset, joissa on enemmän tietoa, värejä ja kuvakkeita. Oletuksena eza on aliaksena ls:lle. Voit myös käyttää komentoa `lt`, kun haluat listauksen kahden tason syvyydeltä. `lsa` antaa sinulle listauksen, joka sisältää myös piilotetut tiedostot. Ja `lta` antaa sisäkkäisen listauksen piilotettuine tiedostoineen.

Koko manuaalin löydät komennolla `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) on helpompi käyttää kuin korvaaja `find`-komennolle. Käytä komentoa `fd person.rb`, kun haluat etsiä tiedoston nimeltä `person.rb` nykyisestä hakemistopuusta. `fd person.rb /` etsii koko tiedostojärjestelmästä. `fd person.rb / -H` etsii koko tiedostojärjestelmästä, myös piilotetuista hakemistoista.

Koko manuaalin löydät komennolla `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) on `cat`, jossa on syntaksikorostus, rivinumerot ja sivutus. Aja `bat somefile.rb`, niin ymmärrät, miksi siitä on vaikea palata takaisin. Se tekee myös hiljaisesti työtä puolestasi muualla: se värjää man-sivusi (manuaalit, jotka avaat komennolla `man`) ja renderöi esikatselut komennossa `ff`.

Koko manuaalin löydät komennolla `man bat`.

## tldr

[tldr](https://tldr.sh/) on vastalääke man-sivuille, jotka alkavat kolmen ruudullisen verran historiaa ennen kuin näyttävät yhtäkään esimerkkiä. `tldr tar` antaa sinulle ne muutamat käyttötavat, joita oikeasti halusit.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) lataa videoita YouTubesta ja sadoilta muilta sivustoilta. `yt-dlp <url>` nappaa parhaan saatavilla olevan laadun nykyiseen hakemistoon.

Koko manuaalin löydät komennolla `man yt-dlp`.

## try

[try](https://github.com/tobi/try) tekee ohjelmointikokeilujen hallinnasta helppoa päivämääräleimattujen hakemistojen avulla. Kaikki kokeilut sijaitsevat paikassa `~/Work/tries`, ja pääset niihin käsiksi komennolla `try`.

## Projektin bin-hakemistot

Omarchy ei lisää projektin `bin/`-hakemistoa automaattisesti `PATH`-muuttujaan. Aja luotettavia projektikohtaisia työkaluja eksplisiittisellä suhteellisella polulla, kuten `bin/rails` tai `./bin/dev`.
