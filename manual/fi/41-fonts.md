# Fontit

Omarchy käyttää yhtä tasalevyistä fonttia kaikkeen: terminaaliin, yläpalkkiin ja kaikkeen muuhun, mikä sellaista pyytää. Oletuksena se on JetBrainsMono Nerd Font, paitsi yksinkertaistetun kiinan asennuksessa, joka alkaa fontilla Maple Mono CN (katso alta).

![Neovim, jossa näkyy Ruby-koodia JetBrainsMono Nerd Font -fontilla](images/fonts-jetbrainsmono.webp)

Vaihda se Omarchy-valikon kohdasta _Appearance > Font_ (`Super + Space`).

Listalla on myös muita suosittuja ohjelmointifontteja: Cascadia Mono (nimellä CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (nimellä BitstromWera), Iosevka ja Maple Mono CN. Valitse sellainen, jota sinulla ei vielä ole, niin Omarchy lataa sen ennen siihen vaihtamista. Ne toimitetaan Nerd Font -versioina, jotka lisäävät kuvakeglyyfit, joihin yläpalkki ja terminaali nojaavat.

## Kiina, japani ja korea

Kiina, japani ja korea jakavat monia merkkejä, mutta piirtävät osan niistä eri tavalla, joten sama merkki näyttää yhdelle lukijalle oikealta ja toiselle vieraalta. Kun valitset jonkin näistä kielistä kohdasta _Setup > Region > Language_ tai sen syöttötavan, vastaavat muodot asetetaan puolestasi.

Jos haluat valita ne itse, aja terminaalissa `omarchy font cjk` yhdellä näistä:

| Argumentti | Muodot |
| --- | --- |
| `jp` | japani |
| `kr` | korea |
| `sc` | yksinkertaistettu kiina |
| `tc` | perinteinen kiina (Taiwan) |
| `hk` | perinteinen kiina (Hongkong) |
| `default` | järjestelmän valinta, joka on japanin muodot |

Kaksi asiaa säilyttää omat muotonsa asetuksestasi riippumatta: teksti, jonka verkkosivu tai dokumentti merkitsee omalla kielellään, ja koko työpöytä niin kauan kuin sen kieli on yksi näistä kolmesta.

Kiinaa näyttävään terminaaliin kannattaa käyttää fonttia Maple Mono CN. Se piirtää Han-merkit itse, kukin täsmälleen kahden solun levyisenä, samalla tyylillä kuin sen latinalaiset kirjaimet ja kuvakkeet. Yksinkertaistetulla kiinalla asennettu Omarchy aloittaa sillä, eikä kielen vaihtaminen myöhemmin vaihda fonttia.

Maple Mono CN piirtää Han-merkit aina Manner-Kiinan muodoissa. Joten kaikkialla, missä se on tasalevyinen fonttisi, tasalevyinen Han-teksti näyttää sen tavalta, eikä sitä muuta yllä oleva muotoasetus eikä sivun oma kielitunniste. Ne vaikuttavat vain muihin fontteihin.
