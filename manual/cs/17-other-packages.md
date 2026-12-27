# Instalace a odebírání softwaru

Omarchy je postavené na Archu, který má úžasné množství softwaru zabaleného a připraveného k instalaci. Zdroje jsou dva: oficiální repozitáře Archu a Arch User Repository (AUR), kam komunita balí téměř všechno ostatní.

Všechno probíhá přes nabídku Omarchy (`Super + Space`):

| Co chcete | Nabídka | Terminál |
| --- | --- | --- |
| Nainstalovat oficiální balíček | _Install > Package_ | `omarchy pkg add [package]` |
| Nainstalovat z AUR | _Install > AUR_ | |
| Odebrat balíček | _Remove > Package_ | `omarchy pkg drop [package]` |

Každá položka nabídky otevře seznam balíčků a při psaní jej fuzzy filtruje. Pokud chcete odebrat aplikaci, kterou vidíte v mřížce aplikací, existuje rychlejší způsob: viz [odinstalování aplikace](#uninstalling-an-app). Odebrání balíčku odebere i systémové konfigurační soubory, které nainstaloval, a všechny automaticky nainstalované závislosti, které už žádný jiný balíček nepotřebuje. Vaše vlastní nastavení ve vašem domovském adresáři zůstane.

Jen pamatujte, že AUR tým Archu nekontroluje. Je to jako RubyGems nebo npm. Nahrávat může kdokoli.

Nabídka _Install_ obsahuje i instalátory na jedno kliknutí pro běžné volby, nastavené tak, aby seděly do Omarchy: viz [prohlížeče](18-browsers.md), [vývojářské nástroje](31-development-tools.md), [AI](32-ai.md), [komerční aplikace a služby](22-commercial-apps-services.md), [webové aplikace](19-web-apps.md) a [hraní](23-gaming.md). Pokud chcete vyčistit software, se kterým Omarchy přišlo, viz [FAQ](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy Flatpak ve výchozím stavu nenastavuje, protože téměř všechno už existuje jako balíček pro Arch nebo AUR a ty se udržují aktuální stejnou aktualizací jako zbytek systému. Některé aplikace ale existují jen jako Flatpak a jeho přidání zabere jeden příkaz:

```
omarchy install flatpak
```

Potom `flatpak install` funguje stejně jako kdekoli jinde a aplikace se vedle všeho ostatního zobrazí v nabídce Omarchy i v mřížce aplikací. Aktualizace Omarchy se jich nedotýkají, takže čas od času sami spusťte `flatpak update`. NVIDIA GeForce NOW v _Install > Gaming_ se dodává jako Flatpak a nastaví to za vás.

## AppImages

AppImage je jediný soubor, který obsahuje celou aplikaci. Není co instalovat: udělejte ho spustitelným a spusťte ho.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Pokud si stěžuje na FUSE, spusťte ho s přidaným `--appimage-extract-and-run`, nebo chybějící část nainstalujte pomocí `omarchy pkg add fuse2`.

Nebude v nabídce Omarchy ani v mřížce aplikací a aktualizuje se sám, nebo vůbec. Pokud je stejná aplikace v AUR, je to obvykle lepší cesta.

## Odinstalování aplikace

Nejrychlejší způsob, jak aplikaci odebrat, je z mřížky aplikací (`Super + Alt + Space`): klikněte na aplikaci pravým tlačítkem, nebo ji vyberte a stiskněte `Delete`. Funguje to bez ohledu na to, zda pochází z balíčku, z Flatpaku, nebo je to jedna z vašich [webových aplikací](19-web-apps.md).

Většina toho, co nainstalujete přes nabídku _Install_, má odpovídající položku v _Remove_ a _Remove > Package_ zvládne všechno ostatní. Odinstalování aplikace si vyžádá vaše heslo a oznámí vám, až bude pryč.
