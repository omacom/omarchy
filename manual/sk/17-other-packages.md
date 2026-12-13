# Inštalácia a odstraňovanie softvéru

Omarchy je postavený na Arch, ktorý má úžasné množstvo softvéru zabaleného a pripraveného na inštaláciu. Existujú dva zdroje: oficiálne repozitáre Arch a Arch User Repository (AUR), kde komunita balí takmer všetko ostatné.

Všetko prebieha cez menu Omarchy (`Super + Space`):

| Čo chcete | Menu | Terminál |
| --- | --- | --- |
| Nainštalovať oficiálny balík | _Inštalovať > Balík_ | `omarchy pkg add [package]` |
| Nainštalovať z AUR | _Inštalovať > AUR_ | |
| Odstrániť balík | _Odstrániť > Balík_ | `omarchy pkg drop [package]` |

Každá položka menu otvorí zoznam balíkov a priebežne ho fuzzy filtruje podľa toho, čo píšete. Ak chcete odstrániť aplikáciu, ktorú vidíte v mriežke aplikácií, existuje rýchlejší spôsob: pozrite si [odinštalovanie aplikácie](#uninstalling-an-app). Odstránením balíka sa odstránia aj systémové konfiguračné súbory, ktoré nainštaloval, a všetky automaticky nainštalované závislosti, ktoré už žiadny iný balík nepotrebuje. Vaše vlastné nastavenia preň, vo vašom domovskom adresári, zostanú.

Len nezabudnite, že AUR nepreveruje tím Arch. Je to ako RubyGems alebo npm. Nahrať tam môže ktokoľvek.

Menu _Inštalovať_ má aj inštalátory na jedno kliknutie pre bežné voľby, nastavené tak, aby sedeli Omarchy: pozrite si [prehliadače](18-browsers.md), [vývojárske nástroje](31-development-tools.md), [AI](32-ai.md), [komerčné aplikácie a služby](22-commercial-apps-services.md), [webové aplikácie](19-web-apps.md) a [hranie](23-gaming.md). Ak chcete vyčistiť softvér, s ktorým Omarchy prišiel, pozrite si [Časté otázky](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy nenastavuje Flatpak hneď po inštalácii, pretože takmer všetko už je balík Arch alebo AUR a tie sa udržiavajú aktuálne tou istou aktualizáciou ako zvyšok systému. Niektoré aplikácie však prichádzajú len ako Flatpak a jeho pridanie zvládne jeden príkaz:

```
omarchy install flatpak
```

Potom `flatpak install` funguje rovnako ako kdekoľvek inde a aplikácie sa zobrazia v menu Omarchy a v mriežke aplikácií vedľa všetkého ostatného. Aktualizácie Omarchy sa ich nedotýkajú, takže občas sami spustite `flatpak update`. NVIDIA GeForce NOW, v časti _Inštalovať > Hranie_, prichádza ako Flatpak a nastaví to za vás.

## AppImages

AppImage je jeden súbor, ktorý je celou aplikáciou. Nie je čo inštalovať: spravte ho spustiteľným a spustite ho.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Ak sa sťažuje na FUSE, spustite ho s pridaným `--appimage-extract-and-run`, alebo nainštalujte chýbajúci kúsok príkazom `omarchy pkg add fuse2`.

Nebude v menu Omarchy ani v mriežke aplikácií a aktualizuje sa sám alebo vôbec. Ak je tá istá aplikácia v AUR, zvyčajne je to lepšia cesta.

## Odinštalovanie aplikácie

Najrýchlejší spôsob, ako odstrániť aplikáciu, je z mriežky aplikácií (`Super + Alt + Space`): kliknite na aplikáciu pravým tlačidlom, alebo ju vyberte a stlačte `Delete`. Funguje to bez ohľadu na to, či prišla z balíka, z Flatpaku, alebo je jednou z vašich [webových aplikácií](19-web-apps.md).

Väčšina toho, čo nainštalujete cez menu _Inštalovať_, má zodpovedajúcu položku v časti _Odstrániť_ a _Odstrániť > Balík_ si poradí so všetkým ostatným.
