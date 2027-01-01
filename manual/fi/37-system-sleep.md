# Virta, lepotila ja horrostila

Tämä luku käsittelee sitä, miten koneesi säästää virtaa: mitä virtaprofiilia se käyttää, lepotilaa (uni, jossa istuntosi pysyy muistissa) ja horrostilaa (istuntosi tallennetaan levylle ja kone sammutetaan). Lepotila on oletuksena käytössä. Horrostilan käyttöönotto vaatii yhden komennon. Jos jompikumpi toimii laitteistollasi huonosti, voit poistaa sen käytöstä.

### Virtapoliilit

Virtaprofiili on kompromissi suorituskyvyn ja akunkeston välillä. Kannettavalla Omarchy muistaa profiilisi erikseen verkkovirralla ja akulla käytettäessä ja vaihtaa niiden välillä, kun kytket laitteen verkkovirtaan tai irrotat sen. Oletuksena se tarkoittaa suorituskykyä verkkovirralla ja tasapainotettua tilaa akulla.

Nopein tapa vaihtaa profiilia on yläpalkin virtapaneeli (`Super + Ctrl + P`), jossa luetellaan koneesi tarjoamat profiilit. Jos kannettavassasi on suorituskykynäppäin, se selaa profiileja läpi. Tuettuilla kannettavilla se myös asettaa latausrajan sekä mahdollisuuden ladata akku täyteen 100 %:iin matkalle lähtiessä.

![Virtapaneeli, jossa näkyvät akun varaus, akun kunto, päivän akkuhistoria ja kolme virtaprofiilia](images/power-panel.webp)

Terminaalista:

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy powerprofiles list` | Näyttää koneesi tarjoamat profiilit |
| `omarchy powerprofiles set autodetect power-saver` | Asettaa profiilin tilaan, jossa parhaillaan olet |
| `omarchy powerprofiles set battery power-saver` | Asettaa profiilin nimettyyn tilaan irrottamatta mitään verkkovirrasta |

Valitsitpa minkä tahansa, saat saman takaisin, kun seuraavan kerran olet kyseisessä tilassa.

Koneella, jossa on hyvin vähän muistia, tai koneella, jonka pitäisi antaa kaikkensa yhdelle työlle, voit käyttää Omarchya kokonaan ilman yläpalkkia, paneeleita ja animaatioita. Katso [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Lepotilan kytkeminen

Lepotila löytyy järjestelmävalikosta kohdasta _System_ Omarchy-valikossa tai painamalla `Super + Esc`. Kannettavan kannen sulkeminen akkuvirralla asettaa koneen myös lepotilaan (katso kohdasta [näytöt](34-monitors.md#extending-and-mirroring-laptop-displays), mitä kansi tekee, kun olet kytkettynä verkkovirtaan).

Jos lepotila ei toimi koneellasi luotettavasti, piilota vaihtoehto järjestelmävalikosta suorittamalla terminaalissa `omarchy toggle suspend`. Sama komento tuo sen takaisin.

### Horrostilan kytkeminen

Horrostilaa ei oteta käyttöön, ennen kuin pyydät sitä:

1. Varmista, että sinulla on levytilaa. Horrostila luo käynnistysasemallesi RAM-muistisi kokoisen `/swap`-osion, joten 32GB:n koneella tarvitset sitä varten aina yli 32GB vapaata tilaa.
2. Suorita terminaalissa `omarchy hibernation setup`.
3. Etsi horrostilavaihtoehto järjestelmävalikosta (_System_ tai `Super + Esc`) ja katso, toimiiko se järjestelmässäsi luotettavasti.

Jos se ei toimi, poista se uudelleen komennolla `omarchy hibernation remove`.

Horrostila toimii kummallakin käynnistyslataajalla (systemd-boot tai Limine), mutta ei silloin, kun [Secure Boot](49-security.md#secure-boot) on käytössä, eikä se ole saatavilla Apple Silicon -Maceilla.

### NVIDIA DGX Spark ja muut GB10-koneet

NVIDIA GB10 -koneilla, kuten DGX Spark ja ASUS Ascent GX10, lepotila ja horrostila on poistettu käytöstä, kuten ne ovat myös NVIDIAn DGX OS:ssä, koska lepotilan ei ole vielä osoitettu toimivan kyseisellä laitteistolla. Lepotilan kytkin ja horrostilan käyttöönotto eivät koske niitä.

Jos haluat ottaa lepotilan silti takaisin käyttöön, poista `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` komennolla `sudo rm`. Lepotila palaa sen jälkeen valikkoon, ja horrostilan voi ottaa käyttöön kuten muillakin koneilla. Komennon `sudo omarchy apply hardware --install-user "$USER"` suorittaminen palauttaa tiedoston.
