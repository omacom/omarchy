# Schránka

Omarchy vám dáva jednu sadu klávesových skratiek pre schránku, ktoré fungujú (takmer) všade vrátane terminálu, plus históriu schránky, ktorá uchováva text aj obrázky.

| Klávesová skratka | Funkcia |
| ------- | ----------- |
| `Super + A` | Vybrať všetko |
| `Super + C` | Kopírovať |
| `Super + X` | Vystrihnúť |
| `Super + V` | Prilepiť |
| `Super + Ctrl + V` | História schránky |

Na Linuxe zvyčajne potrebujete `Ctrl + Shift + C/V` na kopírovanie a prilepovanie v termináli a `Ctrl + C/V` na to isté všade inde. Na to si ťažko zvykne každý, kto sa na Linuxe nenarodil a nevyrástol na ňom! Rovnako aj na prechod zo Super na Ctrl, ak prichádzate z Macu. Jednotné klávesové skratky riešia oba tieto problémy.

Použite `Super + A` a potom `Super + C`, ak chcete skopírovať všetko v zameranom textovom poli alebo v inej aplikácii, ktorá podporuje `Ctrl + A`. V termináli `Ctrl + A` presunie kurzor na začiatok príkazového riadka namiesto toho, aby vybralo jeho text.

_Upozorňujeme, že väčšina [kódovacích agentov](32-ai.md) bude používať `Ctrl + V` na prilepovanie obrázkov, ale `Super + V` na prilepovanie textu._

### História schránky

`Super + Ctrl + V` otvorí históriu schránky, ktorú poskytuje shell Omarchy a ktorá funguje pre text aj obrázky.

| Kláves | Funkcia |
| --- | --- |
| `Return` | Prilepiť položku priamo do aplikácie, v ktorej ste boli |
| `Shift + Return` | Len ju skopírovať do schránky |
| `Alt + Return` | Otvoriť ju |
| `Delete` | Odstrániť ju z histórie |
| `Shift + Delete` | Vymazať celú históriu |

![História schránky so zoznamom nedávnych kópií a ukážkou vybranej položky](images/clipboard-history.webp)

V histórii môžete aj vyhľadávať, stačí začať písať:

![História schránky zúžená na jednu položku zadaním výrazu "reminder"](images/clipboard-history-search.webp)
