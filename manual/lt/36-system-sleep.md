# Sistemos miego režimas

Omarchy pagal numatytuosius nustatymus įjungia pristabdymą, o hibernaciją – kai ji sukonfigūruota, bet jei jūsų kompiuteryje kyla problemų dėl kurio nors iš jų, galite juos išjungti.

Kompiuteriuose su NVIDIA GB10, tokiuose kaip DGX Spark ir ASUS Ascent GX10, pristabdymas ir hibernacija yra išjungti, kaip ir NVIDIA DGX OS, nes dar nebuvo parodyta, kad miego režimas veiktų su šia aparatine įranga. Pristabdymo perjungimas ir hibernacijos konfigūravimas ten netaikomi. Norėdami vėl įjungti miego režimą, pašalinkite `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` su `sudo rm`; tada pristabdymas grįš į meniu, o hibernaciją bus galima sukonfigūruoti kaip ir kituose kompiuteriuose. Paleidus `sudo omarchy apply hardware --install-user "$USER"`, failas bus grąžintas.

### Maitinimo profiliai

Nešiojamajame kompiuteryje Omarchy atskirai atsimena jūsų maitinimo profilį, kai jis įjungtas į maitinimą ir kai veikia naudodamas bateriją, ir persijungia tarp šių dviejų, kai įjungiate ir atjungiate maitinimą. Iš karto įdiegus tai reiškia našumą prijungus prie AC ir subalansuotą režimą naudojant bateriją.

Greičiausias būdas tai pakeisti – maitinimo skydelis viršutinėje juostoje (`Super + Ctrl + P`), kuriame išvardijami jūsų kompiuterio siūlomi profiliai. Palaikomuose nešiojamuosiuose kompiuteriuose jis taip pat nustato įkrovimo ribą, su papildymu iki 100 %, kai keliaujate.

Su `omarchy powerprofiles list` galite pamatyti, ką siūlo jūsų kompiuteris, o su `omarchy powerprofiles set autodetect power-saver` galite nustatyti norimą profilį būsenai, kurioje šiuo metu esate. Norėdami nustatyti kitą būseną nieko neatjungdami, pavadinkite ją tiesiogiai: `omarchy powerprofiles set battery power-saver`. Kad ir ką pasirinktumėte, būtent tai ir gausite kitą kartą, kai būsite toje būsenoje.

### Pristabdymo perjungimas

Pristabdymą perjungiate paleisdami `omarchy toggle suspend` iš terminalo. Tai tiesiog parodo / paslepia parinktį po _System_ (arba `Super + Esc`), ir tada galite patikrinti, ar tai jūsų sistemoje veikia nuosekliai. Jei ne, galite ją vėl paslėpti ta pačia komanda.

### Hibernacijos perjungimas

Hibernaciją sukonfigūruojate paleisdami `omarchy hibernation setup` iš terminalo (ji negalima Apple Silicon Mac kompiuteriuose). Hibernacija jūsų paleidimo diske sukuria /swap poskyrį, kurio dydis lygus jūsų fizinės RAM paskirstymui, todėl įsitikinkite, kad turite daug laisvos vietos. 32GB kompiuteryje šiam tomui visada reikės 32GB+ laisvos vietos. Hibernacija veikia ir su systemd-boot, ir su Limine, bet ne tada, kai įjungtas [Secure Boot](48-security.md#secure-boot).

Sukonfigūravę matysite hibernacijos parinktį po _System_ (arba `Super + Esc`), ir tada galite patikrinti, ar tai jūsų sistemoje veikia nuosekliai. Jei ne, galite ją vėl pašalinti paleisdami `omarchy hibernation remove`.
