# Uppsetning með tvöfaldri ræsingu

Þú getur sett upp Omarchy á einni disksneið við hlið Windows eða annarra uppsetninga.

Þessi uppsetningaraðferð er samt með LUKS-dulkóðun fyrir disksneiðina sjálfgefið, svo hún er í raun ekkert öðruvísi en fyrir heilan disk og krefst einfaldlega þess að laust pláss sé tiltækt á diskinum.

## Að losa pláss í Windows

Til að setja upp við hlið Windows skaltu slá inn `disk management` í Start-valmyndinni og velja valkostinn **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Ef Windows notar BitLocker skaltu [slökkva á því](#bitlocker) fyrst. Hægrismelltu síðan á disksneiðina og veldu **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 Sláðu inn hversu mikið þú vilt minnka eininguna. Athugaðu að þetta verður stærð framtíðaruppsetningar þinnar á Omarchy, þar með talin ræsidisksneiðin.

 ![dual-boot-3](images/dual-boot-3.webp)

Þegar þú ert búinn ættirðu að sjá eitthvað á þessa leið, þar sem 50GB hlutinn er sá sem við munum setja Omarchy upp á í þessu dæmi.

 ![dual-boot-4](images/dual-boot-4.webp)

## Að setja upp Omarchy

Uppsetningarferlið fyrir Omarchy er í raun það sama og venjulega. Eftir að þú velur diskinn þinn færðu valkostinn **Free space install**. Veldu þann valkost til að koma í veg fyrir að allur diskurinn sé þurrkaður út.

 ![dual-boot-5](images/dual-boot-5.webp)

Staðfestu að allt líti vel út og bíddu eftir að uppsetningunni ljúki eins og venjulega.
 ![dual-boot-6](images/dual-boot-6.webp)

## Að velja stýrikerfi við ræsingu

Keyrðu `omarchy-boot-backend` til að sjá hvaða rævivalmynd þú ert með:

- **`systemd-boot`:** Windows birtist sjálfkrafa í valmyndinni. Ef valmyndin birtist ekki skaltu halda inni `Space` á meðan tölvan ræsir. Ef Windows er ekki á listanum skaltu velja Windows Boot Manager úr eigin rævivalmynd tölvunnar í staðinn.
- **`limine`:** Keyrðu `limine-scan` til að bæta Windows við valmyndina. Ýttu á einhvern lykil um leið og Limine ræsir til að opna valmyndina.

## BitLocker

Uppsetningarforritið stöðvast ef diskurinn notar enn BitLocker. Í Windows skaltu slökkva á BitLocker fyrir hvert drif á þeim diski í **Control Panel > BitLocker Drive Encryption**, eða slökkva á **Settings > Privacy & security > Device encryption**. Bíddu þar til afkóðuninni er lokið áður en þú minnkar eininguna. Það er ekki nóg að setja BitLocker í bið.

 ![dual-boot-7](images/dual-boot-7.webp)

Ef þú kveikir á BitLocker aftur síðar skaltu [setja það í bið](48-security.md#windows-and-bitlocker) áður en þú setur upp Secure Boot.

## Að setja Windows upp aftur

Ef þessi tölva var afhent með Windows er vörulykillinn hennar geymdur í fastbúnaðinum. Keyrðu `omarchy windows key` til að prenta hann út, svo þú getir virkjað Windows aftur ef þú setur það einhvern tímann upp aftur á þessari vél.
