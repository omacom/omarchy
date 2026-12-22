# Vágólap

Az Omarchy egyetlen vágólap-gyorsbillentyűkészletet ad, amely (szinte) mindenhol működik, a terminált is beleértve, plusz egy vágólap-előzményt, amely szöveget és képeket is tárol.

| Gyorsbillentyű | Funkció |
| ------- | ----------- |
| `Super + A` | Mindent kijelöl |
| `Super + C` | Másolás |
| `Super + X` | Kivágás |
| `Super + V` | Beillesztés |
| `Super + Ctrl + V` | Vágólap-előzmények |

Linuxon általában `Ctrl + Shift + C/V` kell a másoláshoz és beillesztéshez a terminálban, `Ctrl + C/V` pedig mindenhol máshol. Ebbe nehéz beleszokni annak, aki nem Linuxon született és nevelkedett! Ahogy a Super billentyűről a Ctrl billentyűre váltásba is, ha Macről érkezel. Az egységes gyorsbillentyűk mindkét problémát megoldják.

Használd a `Super + A`, majd a `Super + C` billentyűkombinációt, hogy mindent kimásolj egy fókuszban lévő szövegmezőben vagy más olyan alkalmazásban, amely támogatja a `Ctrl + A` billentyűkombinációt. A terminálban a `Ctrl + A` a parancssor elejére ugrik a szövege kijelölése helyett.

_Vedd figyelembe, hogy a legtöbb [kódoló ügynök](32-ai.md) a `Ctrl + V` billentyűkombinációt használja képek beillesztéséhez, a `Super + V` billentyűkombinációt viszont szöveg beillesztéséhez._

### Vágólap-előzmények

A `Super + Ctrl + V` megnyitja a vágólap-előzményeket, amelyet az Omarchy shell biztosít, és amely szöveggel és képekkel is működik.

| Billentyű | Funkció |
| --- | --- |
| `Return` | A bejegyzés beillesztése egyenesen abba az alkalmazásba, amelyben voltál |
| `Shift + Return` | Csak a vágólapra másolása |
| `Alt + Return` | Megnyitása |
| `Delete` | Eltávolítása az előzményekből |
| `Shift + Delete` | Az összes előzmény törlése |

![A vágólap-előzmények a legutóbbi másolatokkal és a kiválasztott elem előnézetével](images/clipboard-history.webp)

Az előzményekben egyszerűen úgy is kereshetsz, hogy elkezdesz gépelni:

![A vágólap-előzmények egyetlen bejegyzésre szűkítve a „reminder” beírásával](images/clipboard-history-search.webp)
