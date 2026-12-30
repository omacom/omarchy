# Fontit

Omarchy käyttää yhtä monospace-fonttia kaikkeen: päätteeseen, yläpalkkiin ja kaikkeen muuhun, mikä sellaista pyytää. Oletuksena se on JetBrainsMono Nerd Font, paitsi yksinkertaistetun kiinan asennuksessa, joka alkaa Maple Mono CN -fontilla (katso alta).

![Neovim näyttää Ruby-koodia JetBrainsMono Nerd Font -fontilla](images/fonts-jetbrainsmono.webp)

Vaihda se Omarchy-valikon kohdasta _Ulkoasu > Fontti_ (`Super + Space`).

Asenna muita suosittuja ohjelmointifontteja kohdasta _Ulkoasu > Fontti > Asenna_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka ja Maple Mono CN ovat kaikki yhden napsautuksen päässä. Ne tulevat Nerd Font -versioina, jotka lisäävät kuvakeglyyfit, joihin yläpalkki ja pääte nojaavat. Yhden asentaminen vaihtaa myös koko järjestelmän käyttämään sitä, ja voit vaihtaa takaisin milloin tahansa kohdasta _Ulkoasu > Fontti_.

## Kiina, japani ja korea

Kiina, japani ja korea jakavat monia merkkejä, mutta piirtävät osan niistä eri tavalla, joten sama merkki näyttää yhdelle lukijalle oikealta ja toiselle vieraalta. Jonkin näistä kielistä valitseminen kohdasta _Asetukset > Alue > Kieli_ tai sen syöttömenetelmästä asettaa vastaavat muodot puolestasi.

Valitse ne itse ajamalla päätteessä `omarchy font cjk` ja yksi näistä:

| Argumentti | Muodot |
| --- | --- |
| `jp` | japanilaiset |
| `kr` | korealaiset |
| `sc` | yksinkertaistettu kiina |
| `tc` | perinteinen kiina (Taiwan) |
| `hk` | perinteinen kiina (Hongkong) |
| `default` | Järjestelmän valinta, joka on japanilaiset muodot |

Kaksi asiaa säilyttävät omat muotonsa asetuksestasi riippumatta: teksti, jonka verkkosivu tai asiakirja merkitsee omalla kielellään, ja koko työpöytä, kun sen kieli on jokin näistä kolmesta.

Käytä kiinaa näyttävään päätteeseen Maple Mono CN -fonttia. Se piirtää Han-merkit itse, jokaisen tarkalleen kahden solun levyisenä, samalla tyylillä kuin sen latinalaiset kirjaimet ja kuvakkeet. Yksinkertaistetulla kiinalla asennettu Omarchy alkaa sillä, eikä kielen vaihtaminen myöhemmin vaihda fonttia.

Maple Mono CN piirtää Han-merkit aina Manner-Kiinan muodoissa. Joten missä tahansa se on monospace-fonttisi, monospace-Han-teksti näyttää sen tavalla, eikä sitä muuta yllä oleva muotoasetus eikä sivun oma kielitunniste. Ne vaikuttavat vain muihin fontteihin.
