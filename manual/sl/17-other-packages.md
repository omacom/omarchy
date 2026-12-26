# Namestitev in odstranitev programske opreme

Omarchy temelji na Archu, ki ima izjemno bogastvo programske opreme, zapakirane in pripravljene za namestitev. Obstajata dva vira: uradna skladišča Arch in Arch User Repository (AUR), kjer skupnost zapakira skoraj vse drugo.

Vse gre prek menija Omarchy (`Super + Space`):

| Kaj želite | Meni | Terminal |
| --- | --- | --- |
| Namestiti uradni paket | _Install > Package_ | `omarchy pkg add [package]` |
| Namestiti iz AUR | _Install > AUR_ | |
| Odstraniti paket | _Remove > Package_ | `omarchy pkg drop [package]` |

Vsak vnos v meniju odpre seznam paketov in ga med tipkanjem mehko filtrira. Za odstranitev aplikacije, ki jo vidite v mreži aplikacij, obstaja hitrejša pot: glejte [odstranitev aplikacije](#uninstalling-an-app). Z odstranitvijo paketa odstranite tudi konfiguracijske datoteke za celoten sistem, ki jih je namestil, in vse samodejno nameščene odvisnosti, ki jih ne potrebuje noben drug paket. Vaše lastne nastavitve zanj v vašem domačem imeniku ostanejo.

Samo zapomnite si, da AUR ne preverja ekipa Arch. Je kot RubyGems ali npm. Vsak lahko naloži.

Meni _Install_ ima tudi namestitvene programe z enim klikom za običajne izbire, nastavljene tako, da ustrezajo Omarchy: glejte [brskalniki](18-browsers.md), [razvojna orodja](31-development-tools.md), [AI](32-ai.md), [komercialne aplikacije in storitve](22-commercial-apps-services.md), [spletne aplikacije](19-web-apps.md) in [igranje iger](23-gaming.md). Za odstranitev programske opreme, ki ste jo dobili z Omarchy, glejte [pogosta vprašanja](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy privzeto ne nastavi Flatpak, ker je skoraj vse že paket Arch ali AUR, ti pa ostanejo posodobljeni z isto posodobitvijo kot preostali sistem. Nekatere aplikacije pa so na voljo samo kot Flatpak in za dodajanje je potreben en sam ukaz:

```
omarchy install flatpak
```

Po tem `flatpak install` deluje kot povsod drugje, aplikacije pa se prikažejo v meniju Omarchy in v mreži aplikacij ob vsem drugem. Posodobitev Omarchy se jih ne dotakne, zato občasno sami zaženite `flatpak update`. NVIDIA GeForce NOW pod _Install > Gaming_ je na voljo kot Flatpak in to nastavi namesto vas.

## AppImages

AppImage je ena sama datoteka, ki je celotna aplikacija. Ničesar ni treba namestiti: naredite jo izvedljivo in jo zaženite.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Če se pritožuje nad FUSE, jo zaženite z dodanim `--appimage-extract-and-run` ali namestite manjkajoči del z `omarchy pkg add fuse2`.

Ne bo v meniju Omarchy ali v mreži aplikacij, posodablja pa se sama ali pa se sploh ne. Če je ista aplikacija v AUR, je to običajno boljša pot.

## Odstranitev aplikacije

Najhitrejša pot za odstranitev aplikacije je iz mreže aplikacij (`Super + Alt + Space`): z desno tipko kliknite aplikacijo ali jo izberite in pritisnite `Delete`. To deluje ne glede na to, ali je prišla iz paketa, Flatpak ali je ena od vaših [spletnih aplikacij](19-web-apps.md).

Večina tega, kar namestite prek menija _Install_, ima ustrezen vnos pod _Remove_, _Remove > Package_ pa poskrbi za vse drugo. Odstranitev aplikacije zahteva vaše geslo in vam sporoči, ko je ni več.
