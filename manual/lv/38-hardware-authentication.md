# Aparatūras autentifikācija

Tev parole nav jāievada katru reizi. Omarchy var tevi autentificēt ar klēpjdatora pirksta nospieduma sensoru vai FIDO2 drošības atslēgu. Abus iestata no Omarchy izvēlnes (`Super + Space`).

| | Pirksta nospiedums | FIDO2 atslēga |
| --- | --- | --- |
| Atbloķēšana no bloķēšanas ekrāna | Jā | Nē |
| `sudo` terminālī | Jā | Jā |
| Sistēmas autorizācijas uzvednes | Jā | Jā |

### Autentifikācija ar pirksta nospiedumu

Omarchy izvēlnē palaid _Iestatīšana > Drošība > Pirksta nospiedums_. Tiks atvērts pilnekrāna pirksta nospiedums, kas aizpildās, tev pieskaroties sensoram. Fonā Omarchy instalē pirksta nospieduma pakotni, nolasa tavu nospiedumu un to pārbauda.

No tā brīža ar pirksta nospiedumu vari atbloķēt bloķēšanas ekrānu (ko vari izsaukt ar `Super + Ctrl + L`), ieslēgt sudo režīmu un autorizēt sistēmas uzvednes.

Dažas lietas, kas jāzina:

- Kad bloķēšanas ekrāns ir izslēdzis displeju, sensors atpūšas, lai taupītu enerģiju, tāpēc pirms pieskaršanās tam pamodini ekrānu ar jebkuru taustiņu vai skārienpaliktni.
- Kad klēpjdatora vāks ir aizvērts, pirksta nospieduma uzvedne tiek automātiski izlaista, tāpēc tu uzreiz nonāc pie paroles uzvednes, nevis gaidi sensoru, kuram nevari piekļūt.
- Ja tev citādi jāstrādā ar ārēju tastatūru, kurai nav sensora, nospied `Ctrl + C`, kad `sudo` prasa tavu pirksta nospiedumu.

Noņem autentifikāciju ar pirksta nospiedumu ar _Noņemšana > Drošība > Pirksta nospiedums_.

### FIDO2 autentifikācija

Ja lieto FIDO2 ierīci, iestati to ar _Iestatīšana > Drošība > Fido2_. Tā darbojas `sudo` un sistēmas autorizācijas uzvednēm, bet ne datora atbloķēšanai.

Noņem to ar _Noņemšana > Drošība > Fido2_.
