# Pozadia

Každá téma sa dodáva s vlastnou sadou pozadí. Stlačte `Super + Ctrl + W` a vyberte si z tých, ktoré patria k vašej aktuálnej téme. Téma, ktorá nemá žiadne vlastné pozadia, dostane jedno nakreslené z jej farieb: logo Omarchy v zvýrazňujúcej farbe témy na jej farbe pozadia.

## Pridanie vlastných

Ďalšie pozadia sa uchovávajú zvlášť pre každú tému, takže pozadie, ktoré pridáte, sa zobrazí iba pri téme, ku ktorej ste ho pridali. Ak chcete nejaké pridať:

1. Prejdite na _Vzhľad > Pozadie > Inštalovať_ v menu Omarchy (`Super + Space`). Tým sa otvorí priečinok, v ktorom sú uložené pozadia pre vašu aktuálnu tému.
2. Stlačte `Super + Shift + F`, čím spustíte ďalší správca súborov, nájdite svoje pozadie a skopírujte ho tam.
3. Stlačte `Super + Ctrl + W` a bude zahrnuté medzi možnosťami.

Pridaním vlastného pozadia k téme, ktorá žiadne nemala, nahradíte nakreslené pozadie s logom.

Obrovskú zbierku skvelých starostlivo vybraných pozadí nájdete v [dharmx/walls](https://github.com/dharmx/walls).

## Videopozadia

Pozadia môžu byť aj videá, nielen statické obrázky. Stačí do rovnakého priečinka vložiť súbor `mp4`, `m4v`, `mov`, `webm`, `mkv` alebo `avi` a zobrazí sa popri obrázkoch.

Videá prehráva wallpaper engine OWE. Video dekóduje raz pre všetky monitory, jeho zvuk prehráva cez predvolený zvukový výstup a prehrávanie zastaví vždy, keď ho nič nevidí. Videopozadie aj tak spotrebuje oveľa viac energie než statické.

Na uzamknutej obrazovke sa zobrazí statický snímok videopozadia, rovnako ako sa zobrazí statický snímok animovaného GIF.

## Intrá a slučky

Téma môže dať statickému pozadiu dva druhy sprievodného videa. Ani jeden sa nezobrazuje vo výbere pozadí.

| | Intro | Slučka |
| --- | --- | --- |
| Čo to je | Krátke video, ktoré sa prehrá raz, a potom sa vráti statický obrázok | Tichá verzia toho istého obrázka, ktorá sa stále hýbe, zobrazená namiesto statického obrázka |
| Súbor pre `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kedy sa prehráva | Pri štarte, pri prepnutí na tému s vybraným týmto pozadím a pri výbere tohto pozadia. Nie pri obnovení témy. | Celý čas, po intre, ak nejaké existuje. Pri napájaní z batérie sa namiesto toho zobrazí statický obrázok a slučka sa vráti, hneď ako zariadenie pripojíte k napájaniu. |

Výberom _Vzhľad > Animácie vypnuté_ vypnete intrá aj slučky a Omarchy to robí predvolene vo virtuálnom stroji. Ak chcete vypnúť iba intrá, spustite `omarchy theme bg intro toggle`.
