# Međuspremnik

Omarchy vam daje jedan skup prečaca za međuspremnik koji rade (gotovo) svugdje, uključujući terminal, plus povijest međuspremnika koja pohranjuje i tekst i slike.

| Prečac | Funkcija |
| ------- | ----------- |
| `Super + A` | Odaberi sve |
| `Super + C` | Kopiraj |
| `Super + X` | Izreži |
| `Super + V` | Zalijepi |
| `Super + Ctrl + V` | Povijest međuspremnika |

Obično na Linuxu trebate `Ctrl + Shift + C/V` za kopiranje i lijepljenje u terminalu i `Ctrl + C/V` da biste to radili svugdje drugdje. Na to se teško naviknuti svatko tko nije rođen i odgojen na Linuxu! Isto vrijedi i za prelazak sa Super na Ctrl, ako dolazite s Maca. Jedinstveni prečaci rješavaju oba problema.

Koristite `Super + A`, zatim `Super + C` da biste kopirali sve u fokusiranom tekstualnom polju ili drugoj aplikaciji koja podržava `Ctrl + A`. U terminalu `Ctrl + A` pomiče na početak naredbenog retka umjesto da odabire njegov tekst.

_Imajte na umu da će većina [agenata za kodiranje](32-ai.md) koristiti `Ctrl + V` za lijepljenje slika, ali `Super + V` za lijepljenje teksta._

### Povijest međuspremnika

`Super + Ctrl + V` otvara povijest međuspremnika, koju pruža Omarchy shell i koja radi i za tekst i za slike.

| Tipka | Funkcija |
| --- | --- |
| `Return` | Zalijepi unos izravno u aplikaciju u kojoj ste bili |
| `Shift + Return` | Samo ga kopiraj u međuspremnik |
| `Alt + Return` | Otvori ga |
| `Delete` | Ukloni ga iz povijesti |
| `Shift + Delete` | Izbriši cijelu povijest |

![Povijest međuspremnika s popisom nedavnih kopija i pregledom odabrane](images/clipboard-history.webp)

Povijest možete pretraživati i tako da jednostavno počnete tipkati:

![Povijest međuspremnika sužena na jedan unos tipkanjem "reminder"](images/clipboard-history-search.webp)
