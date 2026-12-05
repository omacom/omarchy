# Järjestelmän lepotila

Omarchy ottaa keskeytystilan käyttöön oletuksena ja horrostilan, kun se on määritetty, mutta jos sinulla on ongelmia jommankumman kanssa koneellasi, voit kytkeä ne pois päältä.

NVIDIA GB10 -koneilla, kuten DGX Spark ja ASUS Ascent GX10, keskeytystila ja horrostila on kytketty pois päältä, kuten NVIDIA:n DGX OS:ssäkin, koska lepotilan ei ole vielä osoitettu toimivan kyseisellä laitteistolla. Keskeytystilan kytkin ja horrostilan määritys eivät koske niitä. Saat lepotilan takaisin käyttöön poistamalla `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` komennolla `sudo rm`; Keskeytystila palaa silloin valikkoon ja horrostilan voi määrittää kuten muillakin koneilla. Komennon `sudo omarchy apply hardware --install-user "$USER"` suorittaminen palauttaa tiedoston.

### Virtaprofiiilit

Kannettavalla Omarchy muistaa virtaprofiilisi erikseen verkkovirtaa käytettäessä ja akulla käytettäessä ja vaihtaa näiden kahden välillä, kun kytket tai irrotat virtajohdon. Oletuksena se tarkoittaa suorituskykyä verkkovirralla ja tasapainotettua tilaa akulla.

Nopein tapa muuttaa sitä on yläpalkin virtapaneeli (`Super + Ctrl + P`), jossa luetellaan koneesi tarjoamat profiilit. Tuettuilla kannettavilla se asettaa myös latausrajan sekä mahdollisuuden ladata akku täyteen 100 %:iin matkoja varten.

Näet, mitä koneesi tarjoaa, komennolla `omarchy powerprofiles list`, ja asetat haluamasi profiilin parhaillaan käyttämällesi tilalle komennolla `omarchy powerprofiles set autodetect power-saver`. Aseta toinen tila irrottamatta mitään nimeämällä se suoraan: `omarchy powerprofiles set battery power-saver`. Minkä tahansa valitsetkin, saat saman takaisin seuraavan kerran, kun olet kyseisessä tilassa.

### Keskeytystilan kytkeminen päälle/pois

Kytket keskeytystilan päälle tai pois suorittamalla `omarchy toggle suspend` päätteessä. Se vain näyttää tai piilottaa vaihtoehdon kohdassa _System_ (tai `Super + Esc`), ja sen jälkeen voit kokeilla, toimiiko se järjestelmässäsi luotettavasti. Jos ei toimi, voit piilottaa sen uudelleen samalla komennolla.

### Horrostilan kytkeminen päälle/pois

Määrität horrostilan suorittamalla `omarchy hibernation setup` päätteessä (se ei ole käytettävissä Apple Silicon -Maceilla). Horrostila luo käynnistysasemallesi /swap-alitaltion, jonka koko vastaa fyysisen RAM-muistisi määrää, joten varmista, että sinulla on reilusti tilaa vapaana. 32GB koneella tarvitset tälle taltiolle aina 32GB+ vapaata tilaa. Horrostila toimii sekä systemd-bootin että Liminen kanssa, mutta ei silloin, kun [Secure Boot](48-security.md#secure-boot) on käytössä.

Kun se on määritetty, näet horrostila-vaihtoehdon kohdassa _System_ (tai `Super + Esc`), ja sen jälkeen voit kokeilla, toimiiko se järjestelmässäsi luotettavasti. Jos ei toimi, voit poistaa sen uudelleen suorittamalla `omarchy hibernation remove`.
