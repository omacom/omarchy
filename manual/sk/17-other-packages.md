# Inštalácia a odstraňovanie softvéru

Omarchy je postavené na systéme Arch, ktorý má úžasné množstvo softvéru zabaleného a pripraveného na inštaláciu. Existujú dva zdroje: oficiálne repozitáre Archu a Arch User Repository (AUR), kde komunita balí takmer všetko ostatné.

Všetko prebieha cez ponuku Omarchy (`Super + Space`):

| Chcete | Ponuka | Terminál |
| --- | --- | --- |
| Nainštalovať oficiálny balíček | _Inštalovať > Balíček_ | `omarchy pkg add [package]` |
| Nainštalovať z AUR | _Inštalovať > AUR_ | |
| Odstrániť balíček | _Odstrániť > Balíček_ | `omarchy pkg drop [package]` |

Každá položka ponuky otvorí zoznam balíčkov a priebežne ho fuzzy filtruje podľa toho, čo píšete. Ak chcete odstrániť aplikáciu, ktorú vidíte v mriežke aplikácií, existuje rýchlejší spôsob: pozrite si [odinštalovanie aplikácie](#uninstalling-an-app). Odstránenie balíčka odstráni aj konfiguračné súbory pre celý systém, ktoré nainštaloval, a všetky automaticky nainštalované závislosti, ktoré už žiadny iný balíček nepotrebuje. Vaše vlastné nastavenia preň vo vašom domovskom priečinku zostanú.

Len nezabudnite, že AUR nepreveruje tím Archu. Je to ako RubyGems alebo npm. Nahrať tam môže ktokoľvek.

Ponuka _Inštalovať_ má aj inštalátory na jeden klik pre bežné voľby, nastavené tak, aby sedeli do Omarchy: pozrite si [prehliadače](18-browsers.md), [vývojárske nástroje](31-development-tools.md), [AI](32-ai.md), [komerčné aplikácie a služby](22-commercial-apps-services.md), [webové aplikácie](19-web-apps.md) a [hranie](23-gaming.md). Ak chcete vyčistiť softvér, s ktorým Omarchy prišlo, pozrite si [často kladené otázky](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy nenastavuje Flatpak hneď po inštalácii, pretože takmer všetko už existuje ako balíček pre Arch alebo AUR a tie sa udržiavajú aktuálne tou istou aktualizáciou ako zvyšok systému. Niektoré aplikácie však existujú len ako Flatpak a jeho pridanie zvládne jeden príkaz:

```
omarchy install flatpak
```

Potom `flatpak install` funguje rovnako ako kdekoľvek inde a aplikácie sa zobrazia v ponuke Omarchy aj v mriežke aplikácií vedľa všetkého ostatného. Aktualizácie Omarchy sa ich nedotýkajú, takže si občas sami spustite `flatpak update`. NVIDIA GeForce NOW v ponuke _Inštalovať > Hranie_ prichádza ako Flatpak a nastaví to za vás.

## AppImages

AppImage je jeden súbor, ktorý je celou aplikáciou. Nie je čo inštalovať: nastavte mu právo na spustenie a spustite ho.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Ak sa sťažuje na FUSE, spustite ho s pridaným `--appimage-extract-and-run`, alebo nainštalujte chýbajúci kúsok pomocou `omarchy pkg add fuse2`.

V ponuke Omarchy ani v mriežke aplikácií nebude a aktualizuje sa sám, alebo vôbec. Ak je tá istá aplikácia v AUR, zvyčajne je to lepšia cesta.

## Odinštalovanie aplikácie

Najrýchlejší spôsob, ako odstrániť aplikáciu, je z mriežky aplikácií (`Super + Alt + Space`): kliknite na aplikáciu pravým tlačidlom, alebo ju vyberte a stlačte `Delete`. Funguje to bez ohľadu na to, či pochádza z balíčka, z Flatpaku, alebo je to jedna z vašich [webových aplikácií](19-web-apps.md).

Väčšina toho, čo nainštalujete cez ponuku _Inštalovať_, má zodpovedajúcu položku v ponuke _Odstrániť_ a _Odstrániť > Balíček_ zvládne všetko ostatné. Odinštalovanie aplikácie si vyžiada vaše heslo a dá vám vedieť, keď je preč.
