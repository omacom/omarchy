# Strojna avtentikacija

Gesla vam ni treba vnašati vsakič. Omarchy vas lahko avtenticira s senzorjem prstnih odtisov na vašem prenosniku ali z varnostnim ključem FIDO2. Oboje nastavite v meniju Omarchy (`Super + Space`).

| | Prstni odtis | Ključ FIDO2 |
| --- | --- | --- |
| Odklepanje z zaklenjenega zaslona | Da | Ne |
| `sudo` v terminalu | Da | Da |
| Pozivi za sistemsko avtorizacijo | Da | Da |

### Avtentikacija s prstnim odtisom

V meniju Omarchy zaženite _Setup > Security > Fingerprint_. S tem se odpre prstni odtis čez celoten zaslon, ki se zapolnjuje ob dotikanju senzorja. V ozadju Omarchy namesti paket za prstne odtise, zabeleži vaš odtis in ga preveri.

Odtlej lahko s prstnim odtisom odklenete računalnik z zaklenjenega zaslona (ki ga lahko sprožite s `Super + Ctrl + L`), vstopite v način sudo in potrdite sistemske pozive.

Nekaj stvari, ki jih je dobro vedeti:

- Ko zaklenjeni zaslon izklopi prikazovalnik, senzor počiva zaradi varčevanja z energijo, zato zaslon pred dotikom senzorja zbudite s katero koli tipko ali s sledilno ploščico.
- Ko je pokrov prenosnika zaprt, se poziv za prstni odtis samodejno preskoči, zato greste naravnost na poziv za geslo, namesto da čakate na senzor, ki ga ne morete doseči.
- Če morate sicer delati na zunanji tipkovnici brez senzorja, pritisnite `Ctrl + C`, ko vas `sudo` pozove k prstnemu odtisu.

Avtentikacijo s prstnim odtisom odstranite z _Remove > Security > Fingerprint_.

### Avtentikacija FIDO2

Če uporabljate napravo FIDO2, jo nastavite z _Setup > Security > Fido2_. Pokriva `sudo` in pozive za sistemsko avtorizacijo, ne pa tudi odklepanja računalnika.

Odstranite jo z _Remove > Security > Fido2_.
