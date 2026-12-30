# Vélbúnaðarauðkenning

Þú þarft ekki að slá inn lykilorðið þitt í hvert skipti. Omarchy getur auðkennt þig með fingrafarsskynjara fartölvunnar eða FIDO2 öryggislykli. Bæði eru sett upp úr Omarchy valmyndinni (`Super + Space`).

| | Fingrafar | FIDO2 lykill |
| --- | --- | --- |
| Opna frá læsiskjánum | Já | Nei |
| `sudo` í skelinni | Já | Já |
| Beiðnir um kerfisheimild | Já | Já |

### Fingrafarsauðkenning

Keyrðu _Setup > Security > Fingerprint_ í Omarchy valmyndinni. Það opnar fingrafar í fullum skjá sem fyllist út þegar þú snertir skynjarann. Á bak við tjöldin setur Omarchy upp fingrafarspakkann, safnar fingrafarinu þínu og staðfestir það.

Frá þeim tíma getur þú notað fingrafarið þitt til að opna frá læsiskjánum (sem þú getur virkjað með `Super + Ctrl + L`), fara í sudo ham og heimila kerfisbeiðnir.

Nokkur atriði sem gott er að vita:

- Þegar læsiskjárinn hefur slökkt á skjánum hvílir skynjarinn til að spara orku, svo vekju skjáinn með hvaða lykli sem er eða snertiborðinu áður en þú snertir hann.
- Þegar lokið á fartölvunni er lokað er fingrafarsbeiðninni sleppt sjálfkrafa, svo þú ferð beint í lykilorðsbeiðni í stað þess að bíða eftir skynjara sem þú nærð ekki til.
- Ef þú þarft að vinna á ytra lyklaborði sem er ekki með skynjara skaltu ýta á `Ctrl + C` þegar `sudo` biður um fingrafarið þitt.

Fjarlægðu fingrafarsauðkenningu með _Remove > Security > Fingerprint_.

### FIDO2 auðkenning

Ef þú notar FIDO2 tæki skaltu setja það upp með _Setup > Security > Security Key_. Það nær yfir `sudo` og beiðnir um kerfisheimild, en ekki að opna tölvuna.

Fjarlægðu það með _Remove > Security > Security Key_.
