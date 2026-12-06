# Urklipp

Omarchy ger dig en uppsättning kortkommandon för urklipp som fungerar (nästan) överallt, inklusive i terminalen, plus en urklippshistorik som lagrar både text och bilder.

| Kortkommando | Funktion |
| ------- | ----------- |
| `Super + A` | Markera allt |
| `Super + C` | Kopiera |
| `Super + X` | Klipp ut |
| `Super + V` | Klistra in |
| `Super + Ctrl + V` | Urklippshistorik |

Vanligtvis på Linux behöver du `Ctrl + Shift + C/V` för att kopiera och klistra in i terminalen och `Ctrl + C/V` för att göra det överallt annars. Det är svårt att vänja sig vid för alla som inte har fötts och vuxit upp med Linux! Detsamma gäller växlingen från Super till Ctrl om du kommer från Mac. De enhetliga kortkommandona löser båda problemen.

Använd `Super + A` och sedan `Super + C` för att kopiera allt i ett fokuserat textfält eller en annan app som stöder `Ctrl + A`. I en terminal flyttar `Ctrl + A` till början av kommandoraden i stället för att markera dess text.

_Observera att de flesta [kodagenter](32-ai.md) använder `Ctrl + V` för att klistra in bilder, men `Super + V` för att klistra in text._

### Urklippshistorik

`Super + Ctrl + V` öppnar urklippshistoriken, som tillhandahålls av Omarchy-skalet och fungerar för både text och bilder.

| Tangent | Funktion |
| --- | --- |
| `Return` | Klistra in posten direkt i appen du var i |
| `Shift + Return` | Kopiera den bara till urklipp |
| `Alt + Return` | Öppna den |
| `Delete` | Ta bort den från historiken |
| `Shift + Delete` | Rensa hela historiken |

![Urklippshistoriken med de senaste kopiorna och en förhandsgranskning av den markerade](images/clipboard-history.webp)

Du kan också söka i historiken bara genom att börja skriva:

![Urklippshistoriken avgränsad till en post genom att skriva "reminder"](images/clipboard-history-search.webp)
