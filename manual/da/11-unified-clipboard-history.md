# Udklipsholder

Omarchy giver dig ét sæt genveje til udklipsholderen, der virker (næsten) overalt, også i terminalen, plus en historik for udklipsholderen, der gemmer både tekst og billeder.

| Genvej | Funktion |
| ------- | ----------- |
| `Super + A` | Markér alt |
| `Super + C` | Kopiér |
| `Super + X` | Klip |
| `Super + V` | Sæt ind |
| `Super + Ctrl + V` | Historik for udklipsholderen |

Normalt på Linux skal du bruge `Ctrl + Shift + C/V` til at kopiere og sætte ind i terminalen og `Ctrl + C/V` til at gøre det alle andre steder. Det er svært at vænne sig til for alle, der ikke er født og opvokset med Linux! Det samme gælder skiftet fra Super til Ctrl, hvis du kommer fra Mac. De fælles genveje løser begge problemer.

Brug `Super + A` og derefter `Super + C` til at kopiere alt i et fokuseret tekstfelt eller en anden app, der understøtter `Ctrl + A`. I en terminal flytter `Ctrl + A` til starten af kommandolinjen i stedet for at markere dens tekst.

_Bemærk, at de fleste [kodningsagenter](32-ai.md) bruger `Ctrl + V` til at indsætte billeder, men `Super + V` til at indsætte tekst._

### Historik for udklipsholderen

`Super + Ctrl + V` åbner historikken for udklipsholderen, som leveres af Omarchy-skallen og virker til både tekst og billeder.

| Tast | Funktion |
| --- | --- |
| `Return` | Sæt posten direkte ind i den app, du var i |
| `Shift + Return` | Kopiér den kun til udklipsholderen |
| `Alt + Return` | Åbn den |
| `Delete` | Fjern den fra historikken |
| `Shift + Delete` | Ryd hele historikken |

![Historikken for udklipsholderen viser seneste kopier med en forhåndsvisning af den valgte](images/clipboard-history.webp)

Du kan også søge i historikken blot ved at begynde at skrive:

![Historikken for udklipsholderen indsnævret til én post ved at skrive "reminder"](images/clipboard-history-search.webp)
