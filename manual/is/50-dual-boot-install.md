# Uppsetning með tvöfaldri ræsingu

Þú getur sett Omarchy upp á eina disksneið við hliðina á Windows eða öðrum uppsetningum.

Þessi uppsetningaraðferð dulritar disksneiðina samt með LUKS, svo hún er í raun ekkert öðruvísi en uppsetning á öllum diskinum og krefst einfaldlega þess að laust pláss sé tiltækt á diskinum.

## Að gera pláss á Windows

Til að setja upp við hliðina á Windows skaltu slá inn `disk management` í upphafsvalmyndinni og velja valkostinn **Búa til og forsníða disksneiðar á harða diski**.

 ![dual-boot-1](images/dual-boot-1.webp)

Ef Windows notar BitLocker skaltu [slökkva á því](#bitlocker) fyrst. Hægri-smelltu síðan á disksneiðina og veldu **Minnka bindi**.

![dual-boot-2](images/dual-boot-2.webp)

 Sláðu inn hversu mikið þú vilt minnka bindið. Athugaðu að þetta verður stærð framtíðaruppsetningar þinnar á Omarchy, að ræsdisksneiðinni meðtalinni.

 ![dual-boot-3](images/dual-boot-3.webp)

Þegar þú ert búinn ættirðu að sjá eitthvað á þessa leið, þar sem 50GB hlutinn er þar sem við setjum Omarchy upp í þessu dæmi.

 ![dual-boot-4](images/dual-boot-4.webp)

## Að setja upp Omarchy

Uppsetningarferlið fyrir Omarchy er í raun það sama og venjulega. Eftir að þú velur diskinn þinn færðu valkostinn **Uppsetning á lausu plássi**. Veldu þann valkost til að koma í veg fyrir að allur diskurinn sé þurrkaður út.

 ![dual-boot-5](images/dual-boot-5.webp)

Staðfestu að allt líti vel út og bíddu eftir að uppsetningunni ljúki eins og venjulega.
 ![dual-boot-6](images/dual-boot-6.webp)

## Að velja stýrikerfi við ræsingu

Keyrðu `omarchy-boot-backend` til að sjá hvaða ræsivalmynd þú ert með:

- **`systemd-boot`:** Windows birtist sjálfkrafa í valmyndinni. Ef valmyndin birtist ekki skaltu halda `Space` inni á meðan tölvan ræsist. Ef Windows er ekki á listanum skaltu í staðinn velja Windows Boot Manager í ræsivalmynd tölvunnar sjálfrar.
- **`limine`:** Keyrðu `limine-scan` til að bæta Windows við valmyndina. Ýttu á einhvern lykil um leið og Limine ræsist til að opna valmyndina.

## BitLocker

Uppsetningarforritið stöðvast ef diskurinn notar enn BitLocker. Í Windows skaltu slökkva á BitLocker fyrir hvert drif á þeim diski í **Stjórnborð > BitLocker Drive Encryption**, eða slökkva á **Stillingar > Friðhelgi og öryggi > Dulritun tækis**. Bíddu þangað til afkóðun er lokið áður en þú minnkar bindið. Það er ekki nóg að setja BitLocker í bið.

 ![dual-boot-7](images/dual-boot-7.webp)

Ef þú kveikir á BitLocker aftur síðar skaltu ræsa Windows úr ræsivalmynd tölvunnar sjálfrar frekar en Omarchy. Ef Windows er ræst úr valmynd Omarchy biður það um endurheimtarlykil BitLocker. Og [settu BitLocker í bið](48-security.md#windows-and-bitlocker) áður en þú setur upp Secure Boot.

## Að setja Windows upp aftur

Ef þessi tölva var afhent með Windows er vörulykillinn geymdur í fastbúnaðinum. Keyrðu `omarchy windows key` til að prenta hann út, svo þú getir virkjað Windows aftur ef þú setur það einhvern tímann upp aftur á þessari vél.
