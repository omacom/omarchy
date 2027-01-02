# Maitinimas, miego režimas ir hibernacija

Šiame skyriuje aptariama, kaip jūsų kompiuteris taupo energiją: energijos profilis, kuriuo jis veikia, pristabdymas (miego režimas, kai jūsų seansas išlieka atmintyje) ir hibernacija (jūsų seansas įrašomas į diską, o kompiuteris išjungiamas). Pristabdymas pagal numatytuosius nustatymus yra įjungtas. Hibernacijai nustatyti pakanka vienos komandos. Jei kuri nors iš šių funkcijų jūsų aparatinėje įrangoje veikia netinkamai, galite ją išjungti.

### Energijos profiliai

Energijos profilis subalansuoja našumą ir baterijos veikimo trukmę. Nešiojamajame kompiuteryje Omarchy atskirai įsimena jūsų profilį, kai kompiuteris prijungtas prie maitinimo ir kai veikia naudodamas bateriją, ir perjungia tarp jų, kai prijungiate ir atjungiate maitinimą. Iš karto tai reiškia našumo režimą veikiant iš AC ir subalansuotą režimą veikiant iš baterijos.

Greičiausias būdas jį pakeisti yra energijos skydelis viršutinėje juostoje (`Super + Ctrl + P`), kuriame išvardyti profiliai, kuriuos siūlo jūsų kompiuteris. Jei jūsų nešiojamasis kompiuteris turi našumo klavišą, jis juos perjungia paeiliui. Palaikomuose nešiojamuosiuose kompiuteriuose jis taip pat nustato įkrovimo ribą, su papildymu iki 100% tam kartui, kai keliaujate.

![Energijos skydelis, kuriame rodoma baterijos įkrova, būklė, vienos dienos baterijos istorija ir trys energijos profiliai](images/power-panel.webp)

Iš terminalo:

| Komanda | Ką ji daro |
| --- | --- |
| `omarchy powerprofiles list` | Rodo profilius, kuriuos siūlo jūsų kompiuteris |
| `omarchy powerprofiles set autodetect power-saver` | Nustato profilį būsenai, kurioje šiuo metu esate |
| `omarchy powerprofiles set battery power-saver` | Nustato profilį būsenai pagal pavadinimą, nieko neatjungiant |

Kad ir ką pasirinktumėte, būtent tai ir gausite kitą kartą, kai būsite toje būsenoje.

Kompiuteryje, kuriame yra labai mažai atminties, arba tokiame, kuris viską, ką turi, turėtų atiduoti vienai užduočiai, Omarchy galite paleisti iš viso be viršutinės juostos, skydelių ir animacijų. Žr. [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Pristabdymo perjungimas

Pristabdymas yra sistemos meniu, skiltyje _System_ Omarchy meniu arba paspaudus `Super + Esc`. Uždarius nešiojamojo kompiuterio dangtį veikiant iš baterijos, kompiuteris taip pat pristabdomas (žr. [monitoriai](34-monitors.md#extending-and-mirroring-laptop-displays), ką dangtis daro, kai esate prisijungę prie maitinimo).

Jei pristabdymas jūsų kompiuteryje veikia nenuosekliai, terminale paleiskite `omarchy toggle suspend`, kad paslėptumėte šią parinktį iš sistemos meniu. Ta pati komanda ją grąžina atgal.

### Hibernacijos perjungimas

Hibernacija nėra nustatyta, kol jos nepaprašote:

1. Įsitikinkite, kad turite pakankamai vietos diske. Hibernacija jūsų įkrovos diske sukuria `/swap` tomą, kurio dydis lygus jūsų RAM dydžiui, todėl 32GB kompiuteryje jai visada reikės 32GB+ laisvos vietos.
2. Terminale paleiskite `omarchy hibernation setup`.
3. Sistemos meniu (_System_ arba `Super + Esc`) ieškokite hibernacijos parinkties ir patikrinkite, ar ji jūsų sistemoje veikia nuosekliai.

Jei neveikia, vėl ją pašalinkite su `omarchy hibernation remove`.

Hibernacija veikia su abiem įkrovos tvarkyklėmis (systemd-boot arba Limine), bet ne tada, kai įjungta [Secure Boot](49-security.md#secure-boot), ir ji nepasiekiama Apple Silicon Mac kompiuteriuose.

### NVIDIA DGX Spark ir kiti GB10 kompiuteriai

NVIDIA GB10 kompiuteriuose, pavyzdžiui, DGX Spark ir ASUS Ascent GX10, pristabdymas ir hibernacija yra išjungti, kaip ir NVIDIA DGX OS, nes dar neįrodyta, kad miego režimas toje aparatinėje įrangoje veiktų. Pristabdymo perjungimas ir hibernacijos nustatymas ten netaikomi.

Jei vis tiek norite vėl įjungti miego režimą, su `sudo rm` pašalinkite `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf`. Tada pristabdymas grįš į meniu, o hibernaciją bus galima nustatyti kaip ir kituose kompiuteriuose. Paleidus `sudo omarchy apply hardware --install-user "$USER"`, failas grąžinamas atgal.
