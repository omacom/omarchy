# Fontit

Omarchy käyttää yhtä tasalevyistä fonttia kaikkeen: päätteeseen, yläpalkkiin ja kaikkeen muuhun, mikä sellaista pyytää. Oletuksena se on JetBrainsMono Nerd Font, paitsi yksinkertaistetun kiinan asennuksessa, joka alkaa Maple Mono CN:llä (katso alta).

![Neovim näyttämässä Ruby-koodia JetBrainsMono Nerd Font -fontilla](images/fonts-jetbrainsmono.webp)

Vaihda se Omarchy-valikon kohdassa _Ulkoasu > Fontti_ (`Super + Space`).

Asenna muita suosittuja ohjelmointifontteja kohdassa _Asenna > Tyyli > Fontti_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka ja Maple Mono CN ovat kaikki yhden napsautuksen päässä. Ne tulevat Nerd Font -versioinaan, jotka lisäävät kuvakeglyyfit, joihin yläpalkki ja pääte nojaavat. Yhden asentaminen myös vaihtaa koko järjestelmän siihen, ja voit vaihtaa takaisin milloin tahansa kohdassa _Ulkoasu > Fontti_.

## Kiina, japani ja korea

Kiina, japani ja korea jakavat monia merkkejä, mutta piirtävät osan niistä eri tavoin, joten sama merkki näyttää yhdelle lukijalle oikealta ja toiselle vieraalta. Jonkin näistä kielistä valitseminen kohdassa _Asetukset > Alue > Kieli_ tai sen syöttötapa asettaa vastaavat muodot puolestasi.

Valitse ne itse ajamalla päätteessä `omarchy font cjk` yhdellä näistä:

| Argumentti | Muodot |
| --- | --- |
| `jp` | japanilaiset |
| `kr` | korealaiset |
| `sc` | yksinkertaistettu kiina |
| `tc` | perinteinen kiina (Taiwan) |
| `hk` | perinteinen kiina (Hongkong) |
| `default` | Järjestelmän valinta, joka on japanilaiset muodot |

Kaksi asiaa säilyttää omat muotonsa asetuksestasi riippumatta: teksti, jonka verkkosivu tai asiakirja merkitsee omalla kielellään, ja koko työpöytä, kun sen kieli on jokin näistä kolmesta.

Käytä Maple Mono CN:ää päätteeseen, joka näyttää kiinaa. Se piirtää Han-merkit itse, jokaisen täsmälleen kahden solun levyisenä, samalla tyylillä kuin sen latinalaiset kirjaimet ja kuvakkeet. Yksinkertaistetulla kiinalla asennettu Omarchy alkaa sillä, eikä kielen vaihtaminen myöhemmin vaihda fonttia.

Maple Mono CN piirtää Han-merkit aina Manner-Kiinan muodoissa. Joten kaikkialla, missä se on tasalevyinen fonttisi, tasalevyinen Han-teksti näyttää sen tavalta, eikä sitä muuta yllä oleva muotoasetus eikä sivun oma kielitunniste. Ne ulottuvat vain muihin fontteihin.
