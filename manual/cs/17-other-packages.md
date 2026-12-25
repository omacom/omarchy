# Instalace a odebrání softwaru

Omarchy je postavené na Archu, který má úžasné množství softwaru zabaleného a připraveného k instalaci. Jsou dva zdroje: oficiální repozitáře Archu a Arch User Repository (AUR), kde komunita balí téměř všechno ostatní.

Vše prochází přes nabídku Omarchy (`Super + Space`):

| Chcete | Nabídka | Terminál |
| --- | --- | --- |
| Instalovat oficiální balíček | _Instalovat > Balíček_ | `omarchy pkg add [package]` |
| Instalovat z AUR | _Instalovat > AUR_ | |
| Odebrat balíček | _Odebrat > Balíček_ | `omarchy pkg drop [package]` |

Každá položka nabídky otevře seznam balíčků a při psaní jej fuzzy filtruje. Pokud chcete odebrat aplikaci, kterou vidíte v mřížce aplikací, existuje rychlejší způsob: viz [odinstalování aplikace](#uninstalling-an-app). Odebrání balíčku také odebere systémové konfigurační soubory, které nainstaloval, a všechny automaticky nainstalované závislosti, které už žádný jiný balíček nepotřebuje. Vaše vlastní nastavení pro něj ve vašem domovském adresáři zůstanou.

Jen pamatujte, že AUR neprověřuje tým Archu. Je to jako RubyGems nebo npm. Nahrát tam může kdokoli.

Nabídka _Instalovat_ má také instalátory na jedno kliknutí pro běžné volby, nastavené tak, aby seděly do Omarchy: viz [prohlížeče](18-browsers.md), [vývojářské nástroje](31-development-tools.md), [AI](32-ai.md), [komerční aplikace a služby](22-commercial-apps-services.md), [webové aplikace](19-web-apps.md) a [hraní](23-gaming.md). Pokud chcete vyčistit software, se kterým Omarchy přišlo, viz [časté dotazy](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy nenastavuje Flatpak hned po instalaci, protože téměř vše už existuje jako balíček pro Arch nebo AUR a ty jsou udržovány aktuální stejnou aktualizací jako zbytek systému. Ale některé aplikace existují jen jako Flatpak a jeho přidání zabere jeden příkaz:

```
omarchy install flatpak
```

Poté `flatpak install` funguje stejně jako kdekoli jinde a aplikace se zobrazí v nabídce Omarchy a v mřížce aplikací vedle všeho ostatního. Aktualizace Omarchy se jich nedotýkají, takže občas sami spusťte `flatpak update`. NVIDIA GeForce NOW v nabídce _Instalovat > Hraní_ přichází jako Flatpak a nastaví to za vás.

## AppImages

AppImage je jeden soubor, který je celou aplikací. Není co instalovat: udělejte jej spustitelným a spusťte ho.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Pokud si stěžuje na FUSE, spusťte jej s přidaným `--appimage-extract-and-run`, nebo nainstalujte chybějící část pomocí `omarchy pkg add fuse2`.

Nebude v nabídce Omarchy ani v mřížce aplikací a aktualizuje se sám, nebo vůbec. Pokud je stejná aplikace v AUR, je to obvykle lepší cesta.

## Odinstalování aplikace

Nejrychlejší způsob, jak aplikaci odebrat, je z mřížky aplikací (`Super + Alt + Space`): klikněte na aplikaci pravým tlačítkem, nebo ji vyberte a stiskněte `Delete`. To funguje, ať už pochází z balíčku, z Flatpaku, nebo je jednou z vašich [webových aplikací](19-web-apps.md).

Většina toho, co nainstalujete přes nabídku _Instalovat_, má odpovídající položku v nabídce _Odebrat_ a _Odebrat > Balíček_ zvládne cokoli dalšího.
