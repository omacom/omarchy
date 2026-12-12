# Pozadia

Každá téma sa dodáva s vlastnou sadou pozadí. Stlačením `Super + Ctrl + W` si vyberiete medzi tými pre vašu aktuálnu tému. Téma bez vlastných pozadí dostane jedno vykreslené z jej farieb: logo Omarchy v akcentovej farbe témy na jej farbe pozadia.

## Pridávanie vlastných

Ďalšie pozadia sa ukladajú pre každú tému zvlášť, takže pozadie, ktoré pridáte, sa zobrazí len pri téme, ku ktorej ste ho pridali. Ak chcete jedno pridať:

1. V menu Omarchy (`Super + Space`) prejdite na _Install > Style > Background_. Otvorí sa priečinok, v ktorom sú uložené pozadia pre vašu aktuálnu tému.
2. Stlačte `Super + Shift + F`, čím spustíte ďalší správca súborov, nájdite svoje pozadie a skopírujte ho tam.
3. Stlačte `Super + Ctrl + W` a bude zahrnuté medzi možnosťami.

Pridanie vlastného pozadia k téme, ktorá žiadne nemala, nahradí vykreslené pozadie s logom.

Obrovskú zbierku skvelých starostlivo vybraných pozadí nájdete v [dharmx/walls](https://github.com/dharmx/walls).

## Video pozadia

Pozadia môžu byť videá aj statické obrázky. Vložte súbor `mp4`, `m4v`, `mov`, `webm`, `mkv` alebo `avi` do rovnakého priečinka a zobrazí sa vedľa obrázkov.

Videá prehráva engine pozadí OWE. Video dekóduje raz pre všetky monitory, jeho zvuk prehráva cez predvolený zvukový výstup a prehrávanie zastaví vždy, keď ho nič nevidí. Video pozadie stále spotrebúva oveľa viac energie ako statické.

Zamykacia obrazovka zobrazí statický snímok video pozadia, rovnako ako zobrazí statický snímok animovaného GIF.

## Úvodné videá a slučky

Téma môže statickému pozadiu poskytnúť dva druhy sprievodného videa. Ani jedno sa nezobrazuje vo výbere pozadí.

| | Úvod | Slučka |
| --- | --- | --- |
| Čo to je | Krátke video, ktoré sa prehrá raz a potom sa vráti k statickému obrázku | Tichá verzia toho istého obrázka, ktorá sa stále pohybuje a zobrazuje sa namiesto statického obrázka |
| Súbor pre `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kedy sa prehráva | Pri spustení, pri prepnutí na tému s vybraným tým pozadím a pri výbere toho pozadia. Nie pri obnovení témy. | Stále, po úvodnom videu, ak nejaké existuje. Na batériu sa namiesto toho zobrazí statický obrázok a slučka sa vráti, keď zariadenie zapojíte do siete. |

Výber _Appearance > Animations Off_ vypne úvodné videá aj slučky a Omarchy to robí predvolene vo virtuálnom počítači. Ak chcete vypnúť len úvodné videá, spustite `omarchy theme bg intro toggle`.
