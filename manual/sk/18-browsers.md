# Prehliadače

Omarchy sa dodáva s [Google Chrome](https://www.google.com/chrome/) ako predvoleným prehliadačom. `Super + Shift + Return` (alebo `Super + Shift + B`) ho otvorí a `Super + Shift + Alt + B` otvorí súkromné okno. Má tému prispôsobenú zvyšku vášho systému a práve v ňom beží každá [webová aplikácia](19-web-apps.md).

![Google Chrome v téme Omarchy zobrazujúci omarchy.org](images/browsers-chrome.webp)

Chrome sa otvorí rovno do okna prehliadača: žiadna uvítacia obrazovka ani výzva na prihlásenie, štatistiky používania a hlásenia o zlyhaní sa neodosielajú do Google a výzvy týkajúce sa súkromia pri reklamách sú vypnuté. Do svojho účtu Google sa stále môžete prihlásiť pomocou tlačidla profilu, kedykoľvek chcete synchronizáciu.

Ak vám Chrome nevyhovuje, nie ste naň odkázaní. V časti _Install > Browser_ v ponuke Omarchy nájdete [Chromium](https://www.chromium.org/) (čistú open-source verziu, z ktorej Chrome vychádza), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) a [Ladybird](https://ladybird.org/) (Edge len na počítačoch s architektúrou x86). Vyberte si jeden a Omarchy ho nainštaluje, nastaví ho s rozumnými predvolenými hodnotami a použije naň vašu aktuálnu tému.

## Nastavenie predvoleného prehliadača

Nainštalovanie prehliadača z neho neurobí predvolený. Ak ho chcete zmeniť, prejdite na _Setup > Defaults > Browser_ a vyberte si jeden. Aktuálny predvolený je označený fajkou a ak vyberiete prehliadač, ktorý ešte nemáte, najskôr sa nainštaluje.

Z terminálu je to:

```bash
omarchy default browser firefox
```

Spustite ho bez argumentu a oznámi vám aktuálny predvolený prehliadač. Týmto nastavíte predvolenie pre celý systém, takže sa podľa toho neriadia len klávesové skratky Omarchy. Všetko, čo otvára odkaz, od chatovacej aplikácie po príkaz v termináli, prejde do prehliadača, ktorý ste si vybrali.

## Copy URL a Download Video

Prehliadače z rodiny Chromium (samotné Chromium, Chrome, Edge, Brave a Brave Origin) sa dodávajú s tromi rozšíreniami Omarchy: dve siahajú von z prehliadača do zvyšku vášho systému a jedno upratuje WhatsApp.

**Copy URL** umiestni adresu aktuálnej karty do vašej schránky pomocou `Alt + Shift + L`. Je to rýchlejšie než klikať do panela s adresou a kopírovať, a pretože to prechádza cez systémovú schránku, nie cez schránku prehliadača, dostanete potvrdenie cez notifikáciu Omarchy a URL je okamžite k dispozícii v [histórii schránky](11-unified-clipboard-history.md) a v každej inej aplikácii. K dispozícii je aj tlačidlo na paneli nástrojov, ak radšej klikáte.

**Download Video** stiahne video prehrávané na stránke, ktorú si práve prezeráte, pomocou `Alt + Shift + D`. URL odovzdá nástroju [yt-dlp](https://github.com/yt-dlp/yt-dlp), takže funguje na oveľa viac než len na YouTube, a stiahnutý súbor skončí v `~/Videos`. Notifikácia sleduje sťahovanie spolu s jeho názvom a veľkosťou a po kliknutí na ňu na konci video prehrá. Ak sťahovanie zlyhá, povie vám prečo a ponúkne opakovaný pokus. Ak chcete, aby súbory išli niekam inam, nastavte `OMARCHY_YTDLP_DIR`. Pozrite si [často kladené otázky](51-faq.md), kde nájdete, kam umiestniť premenné prostredia.

Obe rozšírenia komunikujú s Omarchy prostredníctvom malého pomocníka, ktorý sa vám nainštaluje spolu s prehliadačom. Práve ten umožňuje, aby video z webovej stránky skončilo vo vašom domovskom adresári a URL vo vašej histórii schránky, čo bežné rozšírenie samo nedokáže.

**WhatsApp Slim** zabezpečí, aby WhatsApp Web nasledoval vašu systémovú tému, a zbalí jeho zoznam chatov, keď je okno úzke.

Tie sú len pre rodinu Chromium. Firefox a Zen ich nedostanú.

## Firefox a Zen

Firefox a Zen patria do inej rodiny, takže sa s nimi zaobchádza inak: Omarchy ich nastaví s rozumnými predvolenými hodnotami a prepne ich do natívneho režimu Wayland (Wayland je zobrazovací systém, na ktorom Omarchy beží), ktorý chcete pre zlomkové škálovanie a plynulé posúvanie trackpadom.

Nedostanú vyššie uvedené rozšírenia pre Chromium a Omarchy na ne neuplatňuje tému, takže tie časti zážitku si musíte nastaviť sami.

## Ladybird

Ladybird je prehliadač napísaný od nuly, s vlastným enginom namiesto enginu Chromium alebo Firefox. Stále je v alfe, takže počítajte so stránkami, ktoré ešte nefungujú, a Omarchy ho inštaluje tak, ako je: bez rozšírení, bez témy, bez politík. Nemá ani súkromné okno, takže `Super + Shift + Alt + B` ho otvorí s dočasným profilom, ktorý sa po zatvorení vymaže. [Webové aplikácie](19-web-apps.md) naďalej bežia v Chrome alebo Chromium.

## Odstránenie prehliadača

Ktorýkoľvek z týchto prehliadačov vrátane Chrome môžete znova odinštalovať v časti _Remove > Browser_. Odkazy potom prejdú do Chrome alebo Chromium, ak je ten druhý stále nainštalovaný.
