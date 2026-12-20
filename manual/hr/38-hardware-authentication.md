# Hardverska provjera autentičnosti

Ne moraš svaki put upisivati lozinku. Omarchy te može provjeriti pomoću senzora otiska prsta na tvom prijenosnom računalu ili FIDO2 sigurnosnog ključa. Oboje se postavlja iz Omarchy izbornika (`Super + Space`).

| | Otisak prsta | FIDO2 ključ |
| --- | --- | --- |
| Otključavanje sa zaključanog zaslona | Da | Ne |
| `sudo` u terminalu | Da | Da |
| Sistemski upiti za autorizaciju | Da | Da |

### Provjera autentičnosti otiskom prsta

Pokreni _Setup > Security > Fingerprint_ u Omarchy izborniku. Time se otvara otisak prsta preko cijelog zaslona koji se popunjava dok dodiruješ senzor. U pozadini Omarchy instalira paket za otisak prsta, prikuplja tvoj otisak i provjerava ga.

Od tada nadalje otiskom prsta možeš otključati sa zaključanog zaslona (koji možeš pokrenuti sa `Super + Ctrl + L`), ući u sudo način rada i autorizirati sistemske upite.

Nekoliko stvari koje treba znati:

- Nakon što zaključani zaslon isključi zaslon, senzor miruje radi uštede energije, pa probudi zaslon bilo kojom tipkom ili touchpadom prije nego što ga dodirneš.
- Kada je poklopac prijenosnog računala zatvoren, upit za otisak prsta automatski se preskače, pa ideš izravno na upit za lozinku umjesto da čekaš senzor koji ne možeš doseći.
- Ako inače moraš raditi na vanjskoj tipkovnici koja nema senzor, pritisni `Ctrl + C` kada `sudo` zatraži tvoj otisak prsta.

Ukloni provjeru autentičnosti otiskom prsta pomoću _Remove > Security > Fingerprint_.

### FIDO2 provjera autentičnosti

Ako koristiš FIDO2 uređaj, postavi ga pomoću _Setup > Security > Security Key_. Pokriva `sudo` i sistemske upite za autorizaciju, ali ne i otključavanje računala.

Ukloni ga pomoću _Remove > Security > Security Key_.
