# Tvöfalt ræsiskerfi með Windows

Þú getur sett upp Omarchy við hliðina á Windows (eða öðru stýrikerfi) á sama drifi og valið á milli þeirra þegar tölvan ræsir. Omarchy þarf aðeins óúthlutað pláss, sem þú býrð til með því að minnka Windows. Omarchy-hlutinn er dulkóðaður nákvæmlega eins og uppsetning á heilu drifi, með LUKS, staðlaðri dulkóðun diska í Linux.

Allt ferlið eru fjögur skref:

1. Slökktu á [BitLocker](#bitlocker) í Windows, ef kveikt er á því.
2. [Búðu til pláss](#making-space-on-windows) með því að minnka Windows-skiptinguna.
3. [Settu upp Omarchy](#installing-omarchy) í lausa plássið.
4. [Veldu stýrikerfið þitt](#choosing-your-os-at-boot) við ræsingu.

Taktu öryggisafrit af öllu sem þú hefur ekki efni á að tapa áður en þú byrjar. Að breyta stærð skiptinga er rútína, en þetta er samt skurðaðgerð á drifinu þínu.

## BitLocker

BitLocker er dulkóðun diska í Windows og Omarchy-uppsetningarforritið stoppar ef diskurinn notar hana enn. Slökktu því á henni fyrst:

1. Í Windows skaltu slökkva á BitLocker fyrir hvert drif á þeim diski í **Control Panel > BitLocker Drive Encryption**, eða slökkva á **Settings > Privacy & security > Device encryption**.
2. Bíddu þangað til afkóðun er lokið áður en þú minnkar rúmmálið.

Að setja BitLocker á bið er ekki nóg hér. (Að setja á bið er það sem þú gerir áður en þú [setur upp Secure Boot](49-security.md#windows-and-bitlocker), sem er annað verk.)

![Stillingar í Windows með slökkt á dulkóðun tækis](images/dual-boot-7.webp)

## Að búa til pláss í Windows

1. Sláðu inn `disk management` í Start-valmyndina og veldu valkostinn fyrir **Create and format hard disk partitions**.

![Leitað að „disk management“ í Start-valmynd Windows](images/dual-boot-1.webp)

2. Hægrismelltu á Windows-skiptinguna og veldu **Shrink Volume**.

![Hægrismellt á C:-skiptinguna í Disk Management og Shrink Volume valið](images/dual-boot-2.webp)

3. Sláðu inn magnið sem þú vilt minnka rúmmálið um. Þetta verður stærð framtíðaruppsetningar þinnar á Omarchy, þar með talin ræsiskipting hennar.

![Shrink-glugginn með 51200 MB slegin inn sem magnið sem á að minnka um](images/dual-boot-3.webp)

Þegar þú ert búinn ættir þú að sjá eitthvað á þessa leið, þar sem 50GB-hlutinn er sá staður þar sem Omarchy verður sett upp í þessu dæmi.

![Disk Management sýnir 50 GB af óúthlutuðu plássi á eftir C:-skiptingunni](images/dual-boot-4.webp)

## Að setja upp Omarchy

Ræstu Omarchy USB-lykilinn og farðu í gegnum uppsetningarforritið eins og lýst er í [Að setja upp Omarchy](02-getting-started.md). Eini munurinn kemur eftir að þú velur diskinn þinn: þú færð valkostinn **Free space install**. Veldu hann til að koma í veg fyrir að uppsetningarforritið þurrki allan diskinn.

![Uppsetningarforritið með „Free space install (alongside existing data)“ valið](images/dual-boot-5.webp)

Staðfestu að allt líti vel út og bíddu eftir að uppsetningunni ljúki eins og venjulega.

![Uppsetningarforritið biður um staðfestingu á að setja Omarchy upp í 50 GB af lausu plássi](images/dual-boot-6.webp)

## Að velja stýrikerfið þitt við ræsingu

Hvernig þú velur á milli Omarchy og Windows fer eftir ræsiforritinu þínu, litla forritinu sem ræsir stýrikerfið. Keyrðu `omarchy boot backend` til að sjá hvort þú ert með:

| Það prentar | Hvernig þú kemst í Windows |
| --- | --- |
| `systemd-boot` | Windows birtist sjálft í ræsivalmyndinni. Ef valmyndin birtist ekki skaltu halda inni `Space` á meðan tölvan ræsir. Ef Windows er ekki á listanum skaltu í staðinn velja Windows Boot Manager úr eigin ræsivalmynd tölvunnar. |
| `limine` | Keyrðu `limine-scan` til að bæta Windows við valmyndina. Ýttu á einhvern lykil um leið og Limine ræsir til að opna valmyndina. |

## Að kveikja aftur á BitLocker

Ef þú kveikir aftur á BitLocker síðar skaltu ræsa Windows úr eigin ræsivalmynd tölvunnar frekar en úr valmynd Omarchy. Ef Windows er ræst úr valmynd Omarchy biður það um endurheimtarlykil BitLocker.

Og ef þú setur upp Secure Boot á eftir skaltu [setja BitLocker á bið](49-security.md#windows-and-bitlocker) áður en þú gerir það.

## Að setja Windows upp aftur

Ef þessi tölva kom með Windows er vörulykill hennar geymdur í fastbúnaðinum. Keyrðu `omarchy windows key` til að prenta hann, svo þú getir virkjað Windows aftur ef þú setur það einhvern tímann upp aftur á þessari vél.
