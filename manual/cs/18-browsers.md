# Prohlížeče

Omarchy se dodává s [Google Chrome](https://www.google.com/chrome/) jako výchozím prohlížečem. `Super + Shift + Return` (nebo `Super + Shift + B`) ho otevře a `Super + Shift + Alt + B` otevře soukromé okno. Má motiv sladěný se zbytkem vašeho systému a běží v něm každá [webová aplikace](19-web-apps.md).

![Google Chrome v motivu Omarchy zobrazující omarchy.org](images/browsers-chrome.webp)

Chrome se otevře rovnou do okna prohlížeče: žádná uvítací obrazovka ani výzva k přihlášení, statistiky používání ani hlášení o pádech se Googlu neodesílají a výzvy ohledně soukromí u reklam jsou vypnuté. Ke svému účtu Google se přesto můžete kdykoli přihlásit tlačítkem profilu, když budete chtít synchronizaci.

Pokud vám Chrome nevyhovuje, nejste na něj odkázáni. V nabídce Omarchy pod _Install > Browser_ najdete [Chromium](https://www.chromium.org/) (prostou open-source verzi, ze které Chrome vychází), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) a [Ladybird](https://ladybird.org/) (Edge pouze na počítačích x86). Vyberte si jeden a Omarchy ho nainstaluje, nastaví ho s rozumnými výchozími nastaveními a použije na něj váš aktuální motiv.

## Nastavení jednoho jako výchozího

Nainstalování prohlížeče ho nepovýší na výchozí. Pro přepnutí přejděte do _Setup > Defaults > Browser_ a jeden vyberte. Aktuální výchozí je označen zaškrtnutím a výběr prohlížeče, který ještě nemáte, ho nejprve nainstaluje.

Z terminálu je to:

```bash
omarchy default browser firefox
```

Spusťte ho bez argumentu a řekne vám aktuální výchozí prohlížeč. Tím se nastaví výchozí prohlížeč pro celý systém, takže se tím neřídí jen klávesové zkratky Omarchy. Cokoli, co otevírá odkaz, od chatovací aplikace po příkaz v terminálu, půjde do prohlížeče, který jste si vybrali.

## Copy URL a Download Video

Prohlížeče z rodiny Chromium (samotné Chromium, Chrome, Edge, Brave a Brave Origin) se dodávají se třemi rozšířeními Omarchy: dvěma, která sahají ven z prohlížeče do zbytku vašeho systému, a jedním, které uklízí WhatsApp.

**Copy URL** vloží adresu aktuální karty do vaší schránky pomocí `Alt + Shift + L`. Je to rychlejší než klikat do adresního řádku a kopírovat, a protože to prochází systémovou schránkou, a ne schránkou prohlížeče, dostanete potvrzení v podobě oznámení Omarchy a URL je okamžitě k dispozici v [historii schránky](11-unified-clipboard-history.md) a každé další aplikaci. Pokud raději klikáte, je tu také tlačítko na panelu nástrojů.

**Download Video** pomocí `Alt + Shift + D` vezme video přehrávané na stránce, na kterou se díváte. Předá URL nástroji [yt-dlp](https://github.com/yt-dlp/yt-dlp), takže funguje na mnohem více než jen YouTube, a stažený soubor skončí v `~/Videos`. Průběh se zobrazuje ve stejném zobrazení na obrazovce, které používají hlasitost a jas, a aktualizuje se na místě, místo aby se hromadila oznámení. Pokud chcete, aby soubory šly jinam, nastavte `OMARCHY_YTDLP_DIR`. Kde nastavovat proměnné prostředí, najdete v [FAQ](51-faq.md).

Obě rozšíření komunikují s Omarchy prostřednictvím malého pomocníka, který se vám nainstaluje spolu s prohlížečem. To je ta část, díky které může video z webové stránky skončit ve vašem domovském adresáři a URL ve vaší historii schránky, což běžné rozšíření samo o sobě nedokáže.

**WhatsApp Slim** zajistí, že WhatsApp Web následuje motiv vašeho systému, a sbalí jeho seznam chatů, když je okno úzké.

Ta jsou pouze pro rodinu Chromium. Firefox a Zen je nedostanou.

## Firefox a Zen

Firefox a Zen patří do jiné rodiny, takže se k nim přistupuje jinak: Omarchy je nastaví s rozumnými výchozími nastaveními a přepne je do nativního režimu Wayland (Wayland je zobrazovací systém, na kterém Omarchy běží), který chcete kvůli frakčnímu škálování a plynulému posouvání trackpadem.

Nedostanou výše uvedená rozšíření pro Chromium a Omarchy na ně nepoužívá motiv, takže tyto části zážitku si musíte nastavit sami.

## Ladybird

Ladybird je prohlížeč napsaný od nuly, s vlastním enginem, a ne s enginem Chromia nebo Firefoxu. Je stále v alfě, takže počítejte s weby, které ještě nefungují, a Omarchy ho instaluje tak, jak je: žádná rozšíření, žádný motiv, žádné zásady. Nemá ani soukromé okno, takže `Super + Shift + Alt + B` ho otevře s dočasným profilem, který se po zavření smaže. [Webové aplikace](19-web-apps.md) dál běží v Chrome nebo Chromiu.

## Odebrání prohlížeče

Kterýkoli z těchto prohlížečů, včetně Chrome, lze znovu odebrat pod _Remove > Browser_. Odkazy pak půjdou do Chrome nebo Chromia, pokud je ten druhý stále nainstalovaný.
