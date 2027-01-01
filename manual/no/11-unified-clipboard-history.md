# Utklippstavle

Omarchy gir deg ett sett med hurtigtaster for utklippstavlen som fungerer (nesten) overalt, også i terminalen, pluss en utklippstavlehistorikk som inneholder både tekst og bilder.

| Hurtigtast | Funksjon |
| ------- | ----------- |
| `Super + A` | Velg alt |
| `Super + C` | Kopier |
| `Super + X` | Klipp ut |
| `Super + V` | Lim inn |
| `Super + Ctrl + V` | Utklippstavlehistorikk |

Vanligvis på Linux må du bruke `Ctrl + Shift + C/V` for å kopiere og lime inn i terminalen og `Ctrl + C/V` for å gjøre det alle andre steder. Det er vanskelig å venne seg til for alle som ikke er født og oppvokst med Linux! Det samme gjelder byttet fra Super til Ctrl hvis du kommer fra Mac. De samlede hurtigtastene løser begge problemene.

Bruk `Super + A` og deretter `Super + C` for å kopiere alt i et fokusert tekstfelt eller en annen app som støtter `Ctrl + A`. I en terminal flytter `Ctrl + A` til starten av kommandolinjen i stedet for å velge teksten i den.

_Merk at de fleste [kodeagenter](32-ai.md) bruker `Ctrl + V` for å lime inn bilder, men `Super + V` for å lime inn tekst._

### Utklippstavlehistorikk

`Super + Ctrl + V` åpner utklippstavlehistorikken, som leveres av Omarchy-skallet og fungerer for både tekst og bilder.

| Tast | Funksjon |
| --- | --- |
| `Return` | Lim inn oppføringen rett i appen du var i |
| `Shift + Return` | Bare kopier den til utklippstavlen |
| `Alt + Return` | Åpne den |
| `Delete` | Fjern den fra historikken |
| `Shift + Delete` | Tøm hele historikken |

![Utklippstavlehistorikken som viser nylige kopier med en forhåndsvisning av den valgte](images/clipboard-history.webp)

Du kan også søke i historikken bare ved å begynne å skrive:

![Utklippstavlehistorikken avgrenset til én oppføring ved å skrive "reminder"](images/clipboard-history-search.webp)
