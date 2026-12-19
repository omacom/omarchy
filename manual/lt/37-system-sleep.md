# Maitinimas, miegas ir hibernacija

Šiame skyriuje aprašoma, kaip jūsų kompiuteris taupo energiją: kokį maitinimo profilį jis naudoja, pristabdymą (miego režimą, kai jūsų sesija lieka atmintyje) ir hibernaciją (jūsų sesija įrašoma į diską, o kompiuteris išjungiamas). Pristabdymas pagal numatytuosius nustatymus yra įjungtas. Hibernacijai nustatyti pakanka vienos komandos. Jei kuris nors iš jų jūsų aparatinėje įrangoje veikia netinkamai, galite jį išjungti.

### Maitinimo profiliai

Maitinimo profilis — tai kompromisas tarp našumo ir baterijos veikimo trukmės. Nešiojamajame kompiuteryje Omarchy atskirai atsimena jūsų profilį, kai jis prijungtas prie maitinimo ir kai veikia nuo baterijos, ir perjungia juos, kai prijungiate ir atjungiate maitinimą. Iš karto tai reiškia našumą prijungus prie kintamosios srovės ir subalansuotą režimą veikiant nuo baterijos.

Greičiausias būdas jį pakeisti — maitinimo skydelis viršutinėje juostoje (`Super + Ctrl + P`), kuriame išvardyti jūsų kompiuterio siūlomi profiliai. Palaikomuose nešiojamuosiuose kompiuteriuose jis taip pat nustato įkrovimo ribą, su papildymu iki 100 % keliaujant.

![Maitinimo skydelis, kuriame rodoma baterijos įkrova, būklė, vienos dienos baterijos istorija ir trys maitinimo profiliai](images/power-panel.webp)

Iš terminalo:

| Komanda | Ką ji daro |
| --- | --- |
| `omarchy powerprofiles list` | Rodo jūsų kompiuterio siūlomus profilius |
| `omarchy powerprofiles set autodetect power-saver` | Nustato profilį būsenai, kurioje šiuo metu esate |
| `omarchy powerprofiles set battery power-saver` | Nustato profilį būsenai pagal pavadinimą, nieko neatjungiant |

Kad ir ką pasirinksite, tą ir gausite kitą kartą būdami toje būsenoje.

Kompiuteryje su labai mažai atminties arba tokiame, kuris viską, ką turi, turėtų atiduoti vienai užduočiai, galite paleisti Omarchy apskritai be viršutinės juostos, skydelių ir animacijų. Žr. [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Pristabdymo perjungimas

Pristabdymas yra sistemos meniu, skiltyje _System_ Omarchy meniu arba paspaudus `Super + Esc`. Uždarius nešiojamojo kompiuterio dangtį veikiant nuo baterijos, jis taip pat pristabdomas (žr. [ekranus](34-monitors.md#extending-and-mirroring-laptop-displays), ką dangtis daro, kai esate prijungę maitinimą).

Jei pristabdymas jūsų kompiuteryje veikia nenuosekliai, terminale paleiskite `omarchy toggle suspend`, kad paslėptumėte šią parinktį iš sistemos meniu. Ta pati komanda ją sugrąžina.

### Hibernacijos perjungimas

Hibernacija nenustatyta, kol jos paprašysite:

1. Įsitikinkite, kad turite vietos diske. Hibernacija jūsų įkrovos diske sukuria `/swap` tomą, kurio dydis lygus jūsų RAM, taigi 32GB kompiuteryje tam visada reikės 32GB+ laisvos vietos.
2. Terminale paleiskite `omarchy hibernation setup`.
3. Sistemos meniu (_System_ arba `Super + Esc`) ieškokite hibernacijos parinkties ir patikrinkite, ar ji jūsų sistemoje veikia nuosekliai.

Jei neveikia, pašalinkite ją vėl su `omarchy hibernation remove`.

Hibernacija veikia su abiem įkrovos tvarkyklėmis (systemd-boot arba Limine), bet ne tada, kai įjungta [Secure Boot](49-security.md#secure-boot), ir ji nepasiekiama Apple Silicon Mac kompiuteriuose.

### NVIDIA DGX Spark ir kiti GB10 kompiuteriai

NVIDIA GB10 kompiuteriuose, pavyzdžiui, DGX Spark ir ASUS Ascent GX10, pristabdymas ir hibernacija yra išjungti, kaip ir NVIDIA DGX OS, nes dar neįrodyta, kad miego režimas toje aparatinėje įrangoje veikia. Pristabdymo perjungimas ir hibernacijos nustatymas ten netaikomi.

Norėdami vis tiek vėl įjungti miego režimą, pašalinkite `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` su `sudo rm`. Tada pristabdymas grįžta į meniu, o hibernaciją galima nustatyti kaip kituose kompiuteriuose. Paleidus `sudo omarchy apply hardware --install-user "$USER"`, failas sugrąžinamas.
