# Shell-työkalut

Tavallisten Linux-työkalujen lisäksi Omarchy toimitetaan myös joukon paranneltuja shell-työkaluja. Tässä tärkeimmät.

## fzf

[fzf](https://junegunn.github.io/fzf/) antaa käyttöösi tiedostojen sumean haun `ff`-aliaksen kautta. Siirry mihin tahansa hakemistoon, kirjoita `ff`, niin voit hakea sumeasti minkä tahansa tiedoston kyseisestä hakemistopuusta samalla, kun näet oikealla puolella esikatselun tiedostoista, joihin hakua rajaat.

Voit käyttää näppäinyhdistelmää `Ctrl + R` etsiäksesi fzf:n avulla sumeasti komentohistoriastasi.

Neovimissa on samanlainen sumea tiedostohaku sisäänrakennettuna näppäinyhdistelmällä `Space Space`.

Koko manuaalin löydät komennolla `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) korvaa cd:n. Se muistaa hakemistot, joissa olet käynyt, joten pääset niihin seuraavalla kerralla helpommin. Oletetaan, että teet kerran `cd ~/.config/omarchy`. Seuraavalla kerralla voit tehdä pelkästään `cd omarchy` (tai jopa vain `cd oma`), ja Zoxide vie sinut suoraan sinne.

Koko manuaalin löydät komennolla `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) etsii tiedostojen sisällöstä käyttämällä komentoa `rg <pattern> <path>`, kuten `rg Controller app/` löytääkseen kaikki `Controller`-maininnat hakemistosta app.

Neovim käyttää tätä työkalua myös, kun kirjoitat `Space S G`.

Koko manuaalin löydät komennolla `man rg`.

## eza

[eza](https://eza.rocks/) korvaa ls:n. Se antaa hakemistolistaukset, joissa on enemmän tietoa, värejä ja kuvakkeita. Oletuksena eza on aliaksena ls:lle. Voit myös käyttää komentoa `lt` saadaksesi listauksen kahden tason syvyydellä olevasta sisäkkäisyydestä. `lsa` antaa listauksen piilotiedostot mukaan lukien. Ja `lta` sisäkkäisen listauksen piilotiedostoineen.

Koko manuaalin löydät komennolla `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) on helpommin käytettävä korvaaja komennolle `find`. Käytä komentoa `fd person.rb` löytääksesi tiedoston nimeltä `person.rb` nykyisestä hakemistopuusta. `fd person.rb /` etsii koko tiedostojärjestelmästä. `fd person.rb / -H` etsii koko tiedostojärjestelmästä, mukaan lukien piilohakemistot.

Koko manuaalin löydät komennolla `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) on `cat` syntaksikorostuksella, rivinumeroilla ja sivutuksella. Aja `bat somefile.rb`, niin näet, miksi paluu vanhaan on vaikeaa. Se tekee myös hiljaisesti työtä puolestasi muualla: se värjää man-sivusi ja renderöi esikatselut komennossa `ff`.

Koko manuaalin löydät komennolla `man bat`.

## tldr

[tldr](https://tldr.sh/) on vastalääke man-sivuille, jotka alkavat kolmella ruudullisella historiaa ennen kuin näyttävät sinulle yhtäkään esimerkkiä. `tldr tar` antaa sinulle ne muutamat käyttötavat, jotka oikeasti halusit.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) lataa videon YouTubesta ja sadoilta muilta sivustoilta. `yt-dlp <url>` hakee parhaan saatavilla olevan laadun nykyiseen hakemistoon.

Koko manuaalin löydät komennolla `man yt-dlp`.

## try

[try](https://github.com/tobi/try) helpottaa ohjelmointikokeilujen hallintaa päivämäärällä leimattujen hakemistojen avulla. Kaikki kokeilut sijaitsevat hakemistossa `~/Work/tries`, ja pääset niihin käsiksi komennolla `try`.

Omarchy ei lisää projektin `bin/`-hakemistoa automaattisesti `PATH`-muuttujaan. Aja luotettavia projektikohtaisia työkaluja eksplisiittisellä suhteellisella polulla, kuten `bin/rails` tai `./bin/dev`.
