# Auðkenning með vélbúnaði

Þú þarft ekki að slá inn lykilorðið þitt í hvert skipti. Omarchy getur auðkennt þig með fingrafarsskynjara fartölvunnar þinnar eða FIDO2 öryggislykli. Bæði eru sett upp úr Omarchy valmyndinni (`Super + Space`).

| | Fingrafar | FIDO2 lykill |
| --- | --- | --- |
| Aflæsa af lásskjánum | Já | Nei |
| `sudo` í útstöðinni | Já | Já |
| Kerfisauðkenningarbeiðnir | Já | Já |

### Fingrafarsauðkenning

Keyrðu _Uppsetning > Öryggi > Fingrafar_ í Omarchy valmyndinni. Það opnar fingrafar í fullum skjá sem fyllist út þegar þú snertir skynjarann. Á bak við tjöldin setur Omarchy upp fingrafarspakkann, skráir fingrafarið þitt og staðfestir það.

 Upp frá því geturðu notað fingrafarið þitt til að aflæsa af lásskjánum (sem þú getur virkjað með `Super + Ctrl + L`), fara í sudo ham og heimila kerfisbeiðnir.

Nokkur atriði sem gott er að vita:

- Þegar lásskjárinn hefur slökkt á skjánum hvílir skynjarinn til að spara orku, svo vek þú skjáinn með hvaða lykli sem er eða snertiborðinu áður en þú snertir hann.
- Þegar lokið á fartölvunni er lokað er fingrafarsbeiðninni sleppt sjálfkrafa, svo þú ferð beint í lykilorðsbeiðnina í stað þess að bíða eftir skynjara sem þú nærð ekki til.
- Ef þú þarft annars að vinna á ytra lyklaborði sem er ekki með skynjara skaltu ýta á `Ctrl + C` þegar `sudo` biður um fingrafarið þitt.

Fjarlægðu fingrafarsauðkenningu með _Fjarlægja > Öryggi > Fingrafar_.

### FIDO2-auðkenning

Ef þú notar FIDO2 tæki skaltu setja það upp með _Uppsetning > Öryggi > Fido2_. Það nær yfir `sudo` og kerfisauðkenningarbeiðnir, en ekki að aflæsa tölvunni þinni.

Fjarlægðu það með _Fjarlægja > Öryggi > Fido2_.
