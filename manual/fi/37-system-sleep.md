# Virta, lepotila ja horrostila

Tämä luku käsittelee sitä, miten koneesi säästää virtaa: virtaprofiilia, jolla se toimii, lepotilaa (uni, jossa istuntosi säilyy muistissa) ja horrostilaa (istuntosi tallennetaan levylle ja kone sammutetaan). Lepotila on oletuksena päällä. Horrostilan käyttöönotto vaatii yhden komennon. Jos jompikumpi toimii laitteistollasi huonosti, voit kytkeä sen pois päältä.

### Virtaprofiiilit

Virtaprofiili vaihtaa suorituskykyä akun kestoon. Kannettavalla Omarchy muistaa profiilisi erikseen verkkovirtaan kytkettynä ja akulla, ja vaihtaa näiden kahden välillä, kun kytket ja irrotat laturin. Oletuksena se tarkoittaa suorituskykyä verkkovirralla ja tasapainotettua tilaa akulla.

Nopein tapa vaihtaa se on yläpalkin virtapaneeli (`Super + Ctrl + P`), joka luettelee koneesi tarjoamat profiilit. Tuettuilla kannettavilla se asettaa myös latausrajan, ja matkoja varten on mahdollisuus ladata akku 100 %:iin.

![Virtapaneeli, jossa näkyvät akun varaus, kunto, yhden päivän akkuhistoria ja kolme virtaprofiilia](images/power-panel.webp)

Terminaalista:

| Komento | Mitä se tekee |
| --- | --- |
| `omarchy powerprofiles list` | Näyttää koneesi tarjoamat profiilit |
| `omarchy powerprofiles set autodetect power-saver` | Asettaa profiilin tilalle, jossa olet parhaillaan |
| `omarchy powerprofiles set battery power-saver` | Asettaa profiilin tilalle nimeltä, irrottamatta mitään |

Mitä tahansa valitsetkin, saat sen takaisin seuraavan kerran, kun olet kyseisessä tilassa.

Koneella, jossa on hyvin vähän muistia, tai koneella, jonka pitäisi antaa kaikki voimansa yhdelle työlle, voit ajaa Omarchyä kokonaan ilman yläpalkkia, paneeleja ja animaatioita. Katso [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Lepotilan kytkeminen päälle ja pois

Lepotila löytyy järjestelmävalikosta, Omarchy-valikon kohdasta _System_ tai näppäinyhdistelmällä `Super + Esc`. Kannettavan kannen sulkeminen akulla siirtää koneen myös lepotilaan (katso [näytöt](34-monitors.md#extending-and-mirroring-laptop-displays), mitä kansi tekee, kun olet verkkovirrassa).

Jos lepotila ei toimi koneellasi johdonmukaisesti, aja terminaalissa `omarchy toggle suspend` piilottaaksesi vaihtoehdon järjestelmävalikosta. Sama komento tuo sen takaisin.

### Horrostilan kytkeminen päälle ja pois

Horrostilaa ei ole otettu käyttöön, ennen kuin pyydät sitä:

1. Varmista, että sinulla on levytilaa. Horrostila luo käynnistysasemallesi `/swap`-osion RAM-muistisi kokoisena, joten 32GB:n koneella tarvitset siihen aina yli 32GB vapaata tilaa.
2. Aja terminaalissa `omarchy hibernation setup`.
3. Etsi horrostilavaihtoehto järjestelmävalikosta (_System_ tai `Super + Esc`) ja katso, toimiiko se järjestelmässäsi johdonmukaisesti.

Jos ei toimi, poista se uudelleen komennolla `omarchy hibernation remove`.

Horrostila toimii kummallakin käynnistyslataajalla (systemd-boot tai Limine), mutta ei silloin, kun [Secure Boot](49-security.md#secure-boot) on päällä, eikä se ole saatavilla Apple Silicon Maceilla.

### NVIDIA DGX Spark ja muut GB10-koneet

NVIDIA GB10 -koneilla, kuten DGX Spark ja ASUS Ascent GX10, lepotila ja horrostila on kytketty pois päältä, aivan kuten NVIDIA:n DGX OS:ssä, koska unen ei ole vielä osoitettu toimivan kyseisellä laitteistolla. Lepotilan kytkin ja horrostilan käyttöönotto eivät koske niitä.

Jos haluat kytkeä unen silti takaisin päälle, poista `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` komennolla `sudo rm`. Lepotila palaa tällöin valikkoon, ja horrostilan voi ottaa käyttöön kuten muillakin koneilla. Komennon `sudo omarchy apply hardware --install-user "$USER"` ajaminen palauttaa tiedoston.
