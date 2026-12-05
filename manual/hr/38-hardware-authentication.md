# Hardverska autentikacija

Ne morate svaki put upisivati lozinku. Omarchy vas može autentificirati senzorom otiska prsta vašeg prijenosnog računala ili FIDO2 sigurnosnim ključem. Oboje se postavlja iz izbornika Omarchy (`Super + Space`).

| | Otisak prsta | FIDO2 ključ |
| --- | --- | --- |
| Otključavanje sa zaključanog zaslona | Da | Ne |
| `sudo` u terminalu | Da | Da |
| Upiti za autorizaciju sustava | Da | Da |

### Autentikacija otiskom prsta

Pokrenite _Postavljanje > Sigurnost > Otisak prsta_ u izborniku Omarchy. To otvara otisak prsta preko cijelog zaslona koji se popunjava dok dodirujete senzor. U pozadini Omarchy instalira paket za otisak prsta, uzima vaš otisak i provjerava ga.

Od tada možete koristiti otisak prsta za otključavanje sa zaključanog zaslona (koji možete pokrenuti kombinacijom `Super + Ctrl + L`), ulazak u sudo način i autorizaciju upita sustava.

Nekoliko stvari koje treba znati:

- Kad zaključani zaslon isključi zaslon, senzor miruje radi uštede energije, pa probudite zaslon bilo kojom tipkom ili dodirnom pločicom prije nego što dodirnete senzor.
- Kad je poklopac prijenosnog računala zatvoren, upit za otisak prsta automatski se preskače, pa idete izravno na upit za lozinku umjesto da čekate senzor koji ne možete dosegnuti.
- Ako inače morate raditi na vanjskoj tipkovnici koja nema senzor, pritisnite `Ctrl + C` kad `sudo` zatraži vaš otisak prsta.

Autentikaciju otiskom prsta uklonite putem _Ukloni > Sigurnost > Otisak prsta_.

### FIDO2 autentikacija

Ako koristite FIDO2 uređaj, postavite ga putem _Postavljanje > Sigurnost > Fido2_. Pokriva `sudo` i upite za autorizaciju sustava, ali ne i otključavanje računala.

Uklonite ga putem _Ukloni > Sigurnost > Fido2_.
