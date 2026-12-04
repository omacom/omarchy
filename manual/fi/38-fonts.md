# Fontit

Omarchy käyttää JetBrainsMono Nerd Fontia oletuksena sekä pääte- että järjestelmäfonttina, paitsi yksinkertaistetulla kiinalla asennettuna, jolloin aloitusfonttina on Maple Mono CN (katso alla).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Voit muuttaa tätä Omarchy-valikon kohdasta _Ulkoasu > Fontti_ (`Super + Space`). Se asettaa tasavälisen fontin kaikkialle: päätteeseen, palkkiin ja kaikkeen muuhun, mikä sitä pyytää.

Voit asentaa muita suosittuja ohjelmointifontteja Omarchy-valikon kohdasta _Asenna > Tyyli > Fontti_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka ja Maple Mono CN ovat kaikki yhden napsautuksen päässä Nerd Font -versioinaan, jotta palkin ja päätteen kuvakkeet toimivat edelleen. Jonkin niistä asentaminen vaihtaa myös koko järjestelmän käyttämään sitä, ja voit vaihtaa takaisin milloin tahansa kohdasta _Ulkoasu > Fontti_.

## Kiina, japani ja korea

Kiina, japani ja korea jakavat monia merkkejä, mutta piirtävät osan niistä eri tavoin, joten sama merkki näyttää yhdelle lukijalle oikealta ja toiselle vieraalta. Jonkin näistä kielistä valitseminen kohdasta _Asetukset > Alue > Kieli_ tai sen syöttömenetelmän valitseminen asettaa vastaavat muodot. Valitse ne itse ajamalla päätteessä `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) tai `hk` (Hongkong); `omarchy font cjk default` palauttaa järjestelmän valinnan, joka on japanilaiset muodot. Teksti, jonka verkkosivu tai asiakirja merkitsee omalla kielellään, ja koko työpöytä sen ollessa jollakin näistä kielistä, säilyttää kyseisen kielen muodot.

Päätteessä, joka näyttää kiinaa, Maple Mono CN piirtää Han-merkit itse, jokaisen täsmälleen kahden solun levyisenä, samalla tyylillä kuin sen latinalaiset kirjaimet ja kuvakkeet. Yksinkertaistetulla kiinalla asennettu Omarchy aloittaa sillä; kielen vaihtaminen myöhemmin ei muuta fonttia. Koska se piirtää Han-merkit itse Manner-Kiinan muodoissa, yllä oleva muotoasetus ja kieli, jolla sivu tai asiakirja merkitsee tekstinsä, ulottuvat vain varafontteihin: kaikkialla, missä Maple Mono on tasavälinen fontti, tasavälisen tekstin Han piirretään sen tavalla.
