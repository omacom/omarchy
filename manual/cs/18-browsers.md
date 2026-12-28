# Prohlížeče

Omarchy se dodává s prohlížečem [Google Chrome](https://www.google.com/chrome/) jako výchozím prohlížečem. Klávesová zkratka `Super + Shift + Return` (nebo `Super + Shift + B`) ho otevře a `Super + Shift + Alt + B` otevře soukromé okno. Má motiv přizpůsobený zbytku vašeho systému a běží v něm každá [webová aplikace](19-web-apps.md).

![Google Chrome v motivu Omarchy zobrazující omarchy.org](images/browsers-chrome.webp)

Chrome se otevírá rovnou do okna prohlížeče: žádná uvítací obrazovka ani výzva k přihlášení, statistiky používání a hlášení o pádech se neodesílají společnosti Google a výzvy týkající se soukromí u reklam jsou vypnuté. Kdykoli budete chtít synchronizaci, stále se můžete přihlásit ke svému účtu Google pomocí tlačítka profilu.

Pokud Chrome není podle vašeho gusta, nejste na něj odkázáni. V nabídce Omarchy v části _Install > Browser_ najdete [Chromium](https://www.chromium.org/) (prostou open-source verzi, ze které je Chrome vytvořen), Edge, Brave, Brave Origin, Firefox, [Zen](https://zen-browser.app/) a [Ladybird](https://ladybird.org/) (Edge pouze na počítačích s architekturou x86). Vyberte si jeden a Omarchy ho nainstaluje, nastaví ho s rozumnými výchozími hodnotami a použije na něj váš aktuální motiv.

## Jak z jednoho udělat výchozí

Nainstalování prohlížeče z něj ještě nedělá výchozí. Chcete-li přepnout, přejděte do _Setup > Defaults > Browser_ a jeden vyberte. Aktuální výchozí prohlížeč je označen zaškrtnutím a výběrem prohlížeče, který ještě nemáte, se daný prohlížeč nejprve nainstaluje.

Z terminálu to jde takto:

```bash
omarchy default browser firefox
```

Spusťte ho bez argumentu a řekne vám, který je aktuálně výchozí. Tím se nastaví výchozí prohlížeč pro celý systém, takže se tím neřídí jen klávesové zkratky Omarchy. Cokoli, co otevírá odkaz, od chatovací aplikace po příkaz v terminálu, půjde do prohlížeče, který jste si vybrali.

## Copy URL a Download Video

Prohlížeče z rodiny Chromium (samotné Chromium, Chrome, Edge, Brave a Brave Origin) se dodávají se třemi rozšířeními Omarchy: dvěma, která zasahují ven z prohlížeče do zbytku vašeho systému, a jedním, které dává do pořádku WhatsApp.

**Copy URL** vloží adresu aktuální karty do vaší schránky pomocí `Alt + Shift + L`. Je to rychlejší než klikat do adresního řádku a kopírovat, a protože to jde přes systémovou schránku, a ne přes schránku prohlížeče, dostanete oznámení Omarchy, které to potvrdí, a adresa URL je okamžitě dostupná v [historii schránky](11-unified-clipboard-history.md) a v každé další aplikaci. K dispozici je i tlačítko na panelu nástrojů, pokud raději klikáte.

**Download Video** pomocí `Alt + Shift + D` stáhne video přehrávané na stránce, na kterou se díváte. Předá adresu URL nástroji [yt-dlp](https://github.com/yt-dlp/yt-dlp), takže funguje na mnohem více webech než jen na YouTube, a stažené video skončí ve složce `~/Videos`. Oznámení stahování sleduje a uvádí jeho název a velikost a po kliknutí na konci video přehraje. Pokud stahování selže, oznámí proč a nabídne, že to zkusí znovu. Pokud chcete, aby soubory šly jinam, nastavte `OMARCHY_YTDLP_DIR`. Kam umístit proměnné prostředí, se dozvíte v [FAQ](51-faq.md).

Obě rozšíření komunikují s Omarchy prostřednictvím malého pomocníka, který se vám nainstaluje spolu s prohlížečem. To je ta část, která umožňuje, aby video z webové stránky skončilo ve vašem domovském adresáři a adresa URL ve vaší historii schránky, což běžné rozšíření samo o sobě nedokáže.

**WhatsApp Slim** zajistí, že WhatsApp Web následuje váš systémový motiv, a když je okno úzké, sbalí jeho seznam chatů.

Tato rozšíření jsou pouze pro rodinu Chromium. Firefox a Zen je nedostávají.

## Firefox a Zen

Firefox a Zen jsou jiná rodina, takže se s nimi zachází jinak: Omarchy je nastaví s rozumnými výchozími hodnotami a přepne je do nativního režimu Wayland (Wayland je zobrazovací systém, na kterém Omarchy běží), který chcete kvůli zlomkovému škálování a plynulému posouvání pomocí trackpadu.

Nedostávají výše uvedená rozšíření pro Chromium a Omarchy je nemění motivem, takže tyto části prostředí si musíte nastavit sami.

## Ladybird

Ladybird je prohlížeč napsaný od nuly, s vlastním jádrem místo jádra Chromia nebo Firefoxu. Stále je ve verzi alfa, takže počítejte s weby, které zatím nefungují, a Omarchy ho instaluje tak, jak přichází: bez rozšíření, bez motivu, bez zásad. Nemá ani soukromé okno, takže ho `Super + Shift + Alt + B` otevře s dočasným profilem, který se po zavření smaže. [Webové aplikace](19-web-apps.md) nadále běží v prohlížeči Chrome nebo Chromium.

## Opětovné odstranění prohlížeče

Kterýkoli z těchto prohlížečů, včetně Chrome, lze znovu odebrat v části _Remove > Browser_. Odkazy pak budou směřovat do Chrome nebo Chromia, pokud je ten druhý stále nainstalován.
