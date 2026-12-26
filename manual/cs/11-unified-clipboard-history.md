# Schránka

Omarchy vám dává jednu sadu klávesových zkratek pro schránku, které fungují (téměř) všude, včetně terminálu, a navíc historii schránky, která uchovává text i obrázky.

| Klávesová zkratka | Funkce |
| ------- | ----------- |
| `Super + A` | Vybrat vše |
| `Super + C` | Kopírovat |
| `Super + X` | Vyjmout |
| `Super + V` | Vložit |
| `Super + Ctrl + V` | Historie schránky |

Obvykle na Linuxu potřebujete `Ctrl + Shift + C/V` ke kopírování a vkládání v terminálu a `Ctrl + C/V` kdekoli jinde. Na to si těžko zvyká každý, kdo se na Linuxu nenarodil a nevyrostl na něm! Stejně tak na přechod ze Super na Ctrl, pokud přicházíte z Macu. Jednotné klávesové zkratky řeší oba problémy.

Použijte `Super + A` a pak `Super + C` ke zkopírování všeho v aktivním textovém poli nebo jiné aplikaci, která podporuje `Ctrl + A`. V terminálu `Ctrl + A` místo výběru textu přesune kurzor na začátek příkazového řádku.

_Všimněte si, že většina [programovacích agentů](32-ai.md) bude používat `Ctrl + V` pro vkládání obrázků, ale `Super + V` pro vkládání textu._

### Historie schránky

`Super + Ctrl + V` otevře historii schránky, kterou poskytuje shell Omarchy a která funguje pro text i obrázky.

| Klávesa | Funkce |
| --- | --- |
| `Return` | Vložit položku rovnou do aplikace, ve které jste byli |
| `Shift + Return` | Pouze ji zkopírovat do schránky |
| `Alt + Return` | Otevřít ji |
| `Delete` | Odebrat ji z historie |
| `Shift + Delete` | Vymazat celou historii |

![Historie schránky se seznamem nedávných kopií a náhledem vybrané položky](images/clipboard-history.webp)

V historii můžete také vyhledávat pouhým začátkem psaní:

![Historie schránky zúžená na jednu položku napsáním „reminder“](images/clipboard-history-search.webp)
