# Prehliadače

Omarchy sa dodáva s [Google Chrome](https://www.google.com/chrome/) ako predvoleným prehliadačom. `Super + Shift + Return` (alebo `Super + Shift + B`) ho otvorí a `Super + Shift + Alt + B` otvorí súkromné okno. Je tematicky zladený so zvyškom vášho systému a práve v ňom beží každá [webová aplikácia](19-web-apps.md).

![Google Chrome v téme Omarchy zobrazujúci omarchy.org](images/browsers-chrome.webp)

Chrome sa otvára rovno do okna prehliadača: žiadna uvítacia obrazovka ani výzva na prihlásenie, štatistiky používania a hlásenia o zlyhaní sa neposielajú do Google a výzvy týkajúce sa súkromia pri reklamách sú vypnuté. Do svojho účtu Google sa stále môžete prihlásiť tlačidlom profilu, kedykoľvek budete chcieť synchronizáciu.

Ak vám Chrome nevyhovuje, nie ste naň odkázaní. V ponuke Omarchy pod _Install > Browser_ nájdete [Chromium](https://www.chromium.org/) (čistú open-source verziu, z ktorej je Chrome vyrobený), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) a [Ladybird](https://ladybird.org/) (Edge len na počítačoch x86). Vyberte si jeden a Omarchy ho nainštaluje, nastaví s rozumnými predvolenými nastaveniami a použije naň vašu aktuálnu tému.

## Nastavenie jedného ako predvoleného

Nainštalovanie prehliadača z neho neurobí predvolený. Ak chcete prepnúť, prejdite do _Setup > Defaults > Browser_ a jeden si vyberte. Aktuálny predvolený je označený fajkou a výber prehliadača, ktorý ešte nemáte, ho najprv nainštaluje.

Z terminálu je to:

```bash
omarchy default browser firefox
```

Spustite ho bez argumentu a povie vám aktuálny predvolený prehliadač. Tým sa nastaví predvolený prehliadač pre celý systém, takže sa podľa toho neriadia len klávesové skratky Omarchy. Čokoľvek, čo otvára odkaz, od chatovacej aplikácie po príkaz v termináli, prejde do prehliadača, ktorý ste si vybrali.

## Copy URL a Download Video

Prehliadače z rodiny Chromium (samotné Chromium, Chrome, Edge, Brave a Brave Origin) sa dodávajú s tromi rozšíreniami Omarchy: dvomi, ktoré siahajú von z prehliadača do zvyšku vášho systému, a jedným, ktoré upratuje WhatsApp.

**Copy URL** uloží adresu aktuálnej karty do vašej schránky pomocou `Alt + Shift + L`. To je rýchlejšie než klikať do panela s adresou a kopírovať, a keďže to ide cez systémovú schránku namiesto schránky prehliadača, dostanete potvrdenie notifikáciou Omarchy a URL je okamžite dostupná v [histórii schránky](11-unified-clipboard-history.md) a v každej inej aplikácii. Ak radšej klikáte, je tu aj tlačidlo na paneli nástrojov.

**Download Video** chytí video prehrávané na stránke, na ktorú sa pozeráte, pomocou `Alt + Shift + D`. Odovzdá URL programu [yt-dlp](https://github.com/yt-dlp/yt-dlp), takže funguje na oveľa viac než len na YouTube, a stiahnutý súbor pristane v `~/Videos`. Priebeh sa zobrazuje v tom istom zobrazení na obrazovke, ktoré používajú hlasitosť a jas, a aktualizuje sa na mieste namiesto hromadenia notifikácií. Nastavte `OMARCHY_YTDLP_DIR`, ak chcete, aby súbory išli niekam inam. Pozrite si [FAQ](51-faq.md), kam dať premenné prostredia.

Obe rozšírenia komunikujú s Omarchy cez malého pomocníka, ktorý sa vám nainštaluje spolu s prehliadačom. To je ten diel, ktorý umožňuje, aby video z webovej stránky skončilo vo vašom domovskom adresári a URL vo vašej histórii schránky, čo bežné rozšírenie samo nedokáže.

**WhatsApp Slim** zabezpečí, aby WhatsApp Web nasledoval vašu systémovú tému, a zbalí jeho zoznam chatov, keď je okno úzke.

Tie sú len pre rodinu Chromium. Firefox a Zen ich nedostanú.

## Firefox a Zen

Firefox a Zen sú iná rodina, takže dostávajú iné zaobchádzanie: Omarchy ich nastaví s rozumnými predvolenými nastaveniami a prepne ich do natívneho režimu Wayland (Wayland je zobrazovací systém, na ktorom Omarchy beží), ktorý chcete pre zlomkové škálovanie a plynulé posúvanie trackpadom.

Nedostanú vyššie uvedené rozšírenia pre Chromium a Omarchy ich netémuje, takže tie časti zážitku si musíte nastaviť sami.

## Ladybird

Ladybird je prehliadač napísaný od nuly, s vlastným enginom namiesto enginu Chromium alebo Firefoxu. Stále je v alfe, takže očakávajte stránky, ktoré zatiaľ nefungujú, a Omarchy ho inštaluje tak, ako prichádza: žiadne rozšírenia, žiadna téma, žiadne politiky. Nemá ani súkromné okno, takže `Super + Shift + Alt + B` ho otvorí s dočasným profilom, ktorý sa pri zatvorení vymaže. [Webové aplikácie](19-web-apps.md) naďalej bežia v Chrome alebo Chromium.

## Opätovné odstránenie jedného

Ktorýkoľvek z týchto prehliadačov, vrátane Chrome, môžete znova odstrániť pod _Remove > Browser_. Odkazy potom prejdú do Chrome alebo Chromium, ak je ten druhý stále nainštalovaný.
