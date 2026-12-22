# Nameščanje in odstranjevanje programske opreme

Omarchy temelji na Archu, ki ima neverjetno bogastvo programske opreme, zapakirane in pripravljene na namestitev. Obstajata dva vira: uradni repozitoriji Arch in Arch User Repository (AUR), v katerem skupnost zapakira skoraj vse ostalo.

Vse gre skozi meni Omarchy (`Super + Space`):

| Želite | Meni | Terminal |
| --- | --- | --- |
| Namestiti uradni paket | _Namesti > Paket_ | `omarchy pkg add [package]` |
| Namestiti iz AUR | _Namesti > AUR_ | |
| Odstraniti paket | _Odstrani > Paket_ | `omarchy pkg drop [package]` |

Vsak vnos v meniju odpre seznam paketov in ga med tipkanjem mehko filtrira. Za odstranitev aplikacije, ki jo vidite v mreži aplikacij, obstaja hitrejši način: glejte [odstranjevanje aplikacije](#uninstalling-an-app). Odstranitev paketa odstrani tudi sistemske konfiguracijske datoteke, ki jih je namestil, in vse samodejno nameščene odvisnosti, ki jih ne potrebuje noben drug paket. Vaše lastne nastavitve zanj, v vašem domačem imeniku, ostanejo.

Samo zapomnite si, da AUR ni preverjen s strani ekipe Arch. Je kot RubyGems ali npm. Nalaga lahko vsak.

Meni _Namesti_ ima tudi namestitvene programe z enim klikom za pogoste izbire, nastavljene tako, da ustrezajo Omarchyju: glejte [brskalniki](18-browsers.md), [razvojna orodja](31-development-tools.md), [AI](32-ai.md), [komercialne aplikacije in storitve](22-commercial-apps-services.md), [spletne aplikacije](19-web-apps.md) in [igranje iger](23-gaming.md). Za odstranitev programske opreme, ki je priložena Omarchyju, glejte [pogosta vprašanja](51-faq.md#how-do-i-get-rid-of-all-the-extra-software).

## Flatpak

Omarchy privzeto ne nastavi Flatpaka, ker je skoraj vse že paket Arch ali AUR, ti pa se posodabljajo z isto posodobitvijo kot preostali sistem. Nekatere aplikacije pa so na voljo le kot Flatpak, dodajanje pa zahteva en sam ukaz:

```
omarchy install flatpak
```

Po tem `flatpak install` deluje kot povsod drugje, aplikacije pa se prikažejo v meniju Omarchy in v mreži aplikacij ob vsem ostalem. Lastne posodobitve Omarchyja se jih ne dotaknejo, zato občasno sami zaženite `flatpak update`. NVIDIA GeForce NOW, pod _Namesti > Igranje iger_, je na voljo kot Flatpak in to nastavi namesto vas.

## AppImages

AppImage je ena sama datoteka, ki je celotna aplikacija. Nič ni treba namestiti: naredite jo izvedljivo in jo zaženite.

```
chmod +x ~/Downloads/Something.AppImage
~/Downloads/Something.AppImage
```

Če se pritožuje nad FUSE, jo zaženite z dodanim `--appimage-extract-and-run` ali namestite manjkajoči del z `omarchy pkg add fuse2`.

Ne bo je v meniju Omarchy ali v mreži aplikacij, sama pa se posodobi ali pa sploh ne. Če je ista aplikacija v AUR, je to običajno boljša pot.

## Odstranjevanje aplikacije

Najhitrejši način za odstranitev aplikacije je iz mreže aplikacij (`Super + Alt + Space`): z desno tipko miške kliknite aplikacijo ali jo izberite in pritisnite `Delete`. To deluje ne glede na to, ali je prišla iz paketa, Flatpaka ali je ena od vaših [spletnih aplikacij](19-web-apps.md).

Večina tega, kar namestite prek menija _Namesti_, ima ustrezen vnos pod _Odstrani_, _Odstrani > Paket_ pa poskrbi za vse ostalo.
