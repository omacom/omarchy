# Aparatūras autentifikācija

Tev nav katru reizi jāievada parole. Omarchy var tevi autentificēt ar klēpjdatora pirksta nospieduma sensoru vai FIDO2 drošības atslēgu. Abus iestata no Omarchy izvēlnes (`Super + Space`).

| | Pirksta nospiedums | FIDO2 atslēga |
| --- | --- | --- |
| Atbloķēšana no bloķēšanas ekrāna | Jā | Nē |
| `sudo` terminālī | Jā | Jā |
| Sistēmas autorizācijas uzvednes | Jā | Jā |

### Autentifikācija ar pirksta nospiedumu

Palaid _Iestatīšana > Drošība > Pirksta nospiedums_ Omarchy izvēlnē. Tas atver pilnekrāna pirksta nospiedumu, kas aizpildās, tev pieskaroties sensoram. Fonā Omarchy instalē pirksta nospieduma pakotni, reģistrē tavu nospiedumu un to pārbauda.

No tā brīža vari izmantot pirksta nospiedumu, lai atbloķētu no bloķēšanas ekrāna (ko vari izsaukt ar `Super + Ctrl + L`), izmantotu sudo un apstiprinātu sistēmas uzvednes.

Dažas lietas, kas jāzina:

- Kad bloķēšanas ekrāns ir izslēdzis displeju, sensors atpūšas, lai taupītu enerģiju, tāpēc pirms pieskaršanās tam pamodini ekrānu ar jebkuru taustiņu vai skārienpaliktni.
- Kad klēpjdatora vāks ir aizvērts, pirksta nospieduma uzvedne tiek automātiski izlaista, tāpēc tu uzreiz nonāc pie paroles uzvednes, nevis gaidi sensoru, kuram nevari piekļūt.
- Ja citādi tev jāstrādā ar ārēju tastatūru, kurai nav sensora, spied `Ctrl + C`, kad `sudo` prasa tavu pirksta nospiedumu.

Autentifikāciju ar pirksta nospiedumu noņem ar _Noņemt > Drošība > Pirksta nospiedums_.

### FIDO2 autentifikācija

Ja izmanto FIDO2 ierīci, iestati to ar _Iestatīšana > Drošība > Drošības atslēga_. Tā attiecas uz `sudo` un sistēmas autorizācijas uzvednēm, bet ne datora atbloķēšanu.

Noņem to ar _Noņemt > Drošība > Drošības atslēga_.
