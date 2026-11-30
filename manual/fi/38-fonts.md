# Fontit

Omarchy käyttää oletuksena JetBrainsMono Nerd Fontia sekä päätteen että järjestelmän fonttina, paitsi Manner-Kiinaan tehdyssä asennuksessa (`cn`-alue), joka alkaa Maple Mono CN:llä (katso alla).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Voit vaihtaa tämän Omarchy-valikon _Ulkoasu > Fontti_ -valikosta (`Super + Space`). Se asettaa monospace-fontin kaikkialle: päätteeseen, palkkiin ja kaikkeen muuhun, mikä sitä pyytää.

Voit asentaa muita suosittuja ohjelmointifontteja Omarchy-valikon kohdasta _Asenna > Tyyli > Fontti_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka ja Maple Mono CN ovat kaikki yhden napsautuksen päässä Nerd Font -versioinaan, jotta palkin ja päätteen merkit toimivat edelleen. Yhden niistä asentaminen vaihtaa myös koko järjestelmän käyttämään sitä, ja voit vaihtaa takaisin milloin tahansa kohdassa _Ulkoasu > Fontti_.

## Kiina, japani ja korea

Kiinalla, japanilla ja korealla on monia yhteisiä merkkejä, mutta osa niistä piirretään eri tavalla, joten sama merkki näyttää yhdelle lukijalle oikealta ja toiselle vieraalta. Jonkin näistä kielistä valitseminen kohdassa _Asetukset > Alue > Kieli_ tai sen syöttötapa asettaa vastaavat muodot. Jos haluat valita ne itse, aja päätteessä `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) tai `hk` (Hongkong); `omarchy font cjk default` palaa järjestelmän valintaan, joka on japanilaiset muodot. Teksti, jonka verkkosivu tai asiakirja merkitsee omalla kielellään, ja koko työpöytä sen ollessa jollakin näistä kielistä, säilyttää kyseisen kielen muodot.

Kiinaa näyttävässä päätteessä Maple Mono CN piirtää Han-merkit itse, jokaisen tarkalleen kahden solun levyisenä, samaan tyyliin kuin sen latinalaiset kirjaimet ja kuvakkeet. Manner-Kiinaan tehty asennus alkaa sillä. Koska se piirtää Han-merkit itse Manner-Kiinan muodoissa, yllä oleva muotoasetus ja kieli, jolla sivu tai asiakirja merkitsee tekstinsä, ulottuvat vain varafontteihin: kaikkialla, missä Maple Mono on monospace-fontti, monospace-tekstin Han-merkit piirretään sen tavalla.
