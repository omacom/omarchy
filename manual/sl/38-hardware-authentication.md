# Strojna avtentikacija

Gesla vam ni treba vnašati vsakič. Omarchy vas lahko overi s senzorjem prstnih odtisov na prenosniku ali z varnostnim ključem FIDO2. Oboje nastavite v meniju Omarchy (`Super + Space`).

| | Prstni odtis | Ključ FIDO2 |
| --- | --- | --- |
| Odklepanje z zaklenjenega zaslona | Da | Ne |
| `sudo` v terminalu | Da | Da |
| Sistemski pozivi za avtorizacijo | Da | Da |

### Avtentikacija s prstnim odtisom

V meniju Omarchy zaženite _Nastavitev > Varnost > Prstni odtis_. Odpre se celozaslonski prstni odtis, ki se zapolni, ko se dotaknete senzorja. V ozadju Omarchy namesti paket za prstne odtise, zabeleži vaš odtis in ga preveri.

Od takrat lahko prstni odtis uporabite za odklepanje z zaklenjenega zaslona (ki ga sprožite s `Super + Ctrl + L`), za vstop v način sudo in za avtorizacijo sistemskih pozivov.

Nekaj stvari, ki jih je dobro vedeti:

- Ko zaklenjeni zaslon izklopi prikaz, senzor za varčevanje z energijo počiva, zato zaslon pred dotikom senzorja zbudite s katero koli tipko ali s sledilno ploščico.
- Ko je pokrov prenosnika zaprt, se poziv za prstni odtis samodejno preskoči, tako da greste naravnost v poziv za geslo, namesto da čakate na senzor, ki ga ne morete doseči.
- Če morate sicer delati na zunanji tipkovnici, ki nima senzorja, pritisnite `Ctrl + C`, ko `sudo` zahteva vaš prstni odtis.

Avtentikacijo s prstnim odtisom odstranite z _Odstrani > Varnost > Prstni odtis_.

### Avtentikacija FIDO2

Če uporabljate napravo FIDO2, jo nastavite z _Nastavitev > Varnost > Varnostni ključ_. Pokriva `sudo` in sistemske pozive za avtorizacijo, ne pa tudi odklepanja računalnika.

Odstranite jo z _Odstrani > Varnost > Varnostni ključ_.
