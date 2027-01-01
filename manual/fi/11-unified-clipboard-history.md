# Leikepöytä

Omarchy antaa sinulle yhden leikepöydän pikanäppäinsarjan, joka toimii (melkein) kaikkialla, myös terminaalissa, sekä leikepöydän historian, joka säilyttää sekä tekstiä että kuvia.

| Pikanäppäin | Toiminto |
| ------- | ----------- |
| `Super + A` | Valitse kaikki |
| `Super + C` | Kopioi |
| `Super + X` | Leikkaa |
| `Super + V` | Liitä |
| `Super + Ctrl + V` | Leikepöydän historia |

Linuxissa tarvitset yleensä `Ctrl + Shift + C/V` kopioimiseen ja liittämiseen terminaalissa ja `Ctrl + C/V` tehdäksesi sen kaikkialla muualla. Siihen on vaikea tottua kenenkään, joka ei ole syntynyt ja kasvanut Linuxilla! Niin on myös Superista Ctrliin vaihtaminen, jos tulet Macista. Yhtenäiset pikanäppäimet ratkaisevat molemmat ongelmat.

Käytä `Super + A` ja sitten `Super + C` kopioidaksesi kaiken kohdistetussa tekstikentässä tai muussa sovelluksessa, joka tukee `Ctrl + A`:ta. Terminaalissa `Ctrl + A` siirtää komentorivin alkuun sen tekstin valitsemisen sijaan.

_Huomaa, että useimmat [koodausagentit](32-ai.md) käyttävät `Ctrl + V`:tä kuvien liittämiseen, mutta `Super + V`:tä tekstin liittämiseen._

### Leikepöydän historia

`Super + Ctrl + V` avaa leikepöydän historian, jonka tarjoaa Omarchy shell ja joka toimii sekä tekstille että kuville.

| Näppäin | Toiminto |
| --- | --- |
| `Return` | Liitä merkintä suoraan sovellukseen, jossa olit |
| `Shift + Return` | Kopioi se vain leikepöydälle |
| `Alt + Return` | Avaa se |
| `Delete` | Poista se historiasta |
| `Shift + Delete` | Tyhjennä koko historia |

![Leikepöydän historia, jossa luetellaan viimeisimmät kopiot ja näytetään valitun esikatselu](images/clipboard-history.webp)

Voit myös hakea historiasta yksinkertaisesti alkamalla kirjoittaa:

![Leikepöydän historia rajattuna yhteen merkintään kirjoittamalla "reminder"](images/clipboard-history-search.webp)
