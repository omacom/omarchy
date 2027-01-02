# Tosú Dúbailte le Windows

Is féidir leat Omarchy a shuiteáil taobh le Windows (nó OS eile) ar an aon tiomántán amháin, agus rogha a dhéanamh eatarthu nuair a thosaíonn an ríomhaire. Ní theastaíonn ó Omarchy ach spás neamhleithdháilte, a chruthaíonn tú trí Windows a chrapadh. Tá an taobh Omarchy criptithe díreach mar a bheadh suiteáil lán-tiomántáin, le LUKS, an criptiú diosca caighdeánach Linux.

Is ceithre chéim atá ann ar fad:

1. Múch [BitLocker](#bitlocker) in Windows, má tá sé ar siúl.
2. [Déan spás](#making-space-on-windows) trí dheighilt Windows a chrapadh.
3. [Suiteáil Omarchy](#installing-omarchy) sa spás saor.
4. [Roghnaigh do OS](#choosing-your-os-at-boot) ag an tosach.

Déan cúltaca de rud ar bith nach bhfuil ar do chumas a chailleadh sula dtosaíonn tú. Is gnáthrud é deighiltí a athrú méide, ach is obráid ar do thiomántán atá ann fós.

## BitLocker

Is é BitLocker criptiú diosca Windows, agus stopann suiteálaí Omarchy má tá an diosca á úsáid fós. Mar sin múch ar dtús é:

1. In Windows, múch BitLocker do gach tiomántán ar an diosca sin in **Control Panel > BitLocker Drive Encryption**, nó múch **Settings > Privacy & security > Device encryption**.
2. Fan go dtí go mbeidh an díchriptiú críochnaithe aige sula gcrapann tú an toirt.

Ní leor BitLocker a chur ar fionraí anseo. (Is é an cur ar fionraí a dhéanann tú roimh [Secure Boot a shocrú](49-security.md#windows-and-bitlocker), ar jab difriúil é sin.)

![Socruithe Windows le Device encryption múchta](images/dual-boot-7.webp)

## Spás a Dhéanamh ar Windows

1. Clóscríobh `disk management` sa roghchlár Start agus roghnaigh an rogha do **Create and format hard disk partitions**.

   ![An roghchlár tosaithe Windows á chuardach le haghaidh "disk management"](images/dual-boot-1.webp)

2. Cliceáil ar dheis ar dheighilt Windows agus roghnaigh **Shrink Volume**.

   ![Cliceáil ar dheis ar dheighilt C: i Disk Management agus Shrink Volume á roghnú](images/dual-boot-2.webp)

3. Ionchuir an méid ar mhaith leat an toirt a chrapadh faoi. Is é seo a bheidh mar mhéid do shuiteála Omarchy amach anseo, a deighilt tosaithe san áireamh.

   ![An dialóg Shrink le 51200 MB ionchurtha mar an méid atá le crapadh](images/dual-boot-3.webp)

Nuair atá tú críochnaithe, ba cheart duit rud éigin mar seo a fheiceáil, áit a bhfuil an chuid 50GB mar an áit a suiteálfar Omarchy sa sampla seo.

![Disk Management ag taispeáint 50 GB de spás neamhleithdháilte i ndiaidh dheighilt C:](images/dual-boot-4.webp)

## Omarchy a Shuiteáil

Tosaigh an bata USB Omarchy agus téigh tríd an suiteálaí mar atá in [Omarchy a Shuiteáil](02-getting-started.md). Tagann an t-aon difríocht amháin tar éis duit do dhiosca a roghnú: tugtar an rogha **Free space install** duit. Roghnaigh é chun an suiteálaí a chosc ó an diosca iomlán a scriosadh.

![An suiteálaí le "Free space install (alongside existing data)" roghnaithe](images/dual-boot-5.webp)

Deimhnigh go bhfuil cuma mhaith ar gach rud agus fan go gcríochnóidh an tsuiteáil mar is gnách.

![An suiteálaí ag iarraidh deimhniú chun Omarchy a shuiteáil sa 50 GB de spás saor](images/dual-boot-6.webp)

## Do OS a Roghnú ag an Tosach

Braitheann an chaoi a roghnaíonn tú idir Omarchy agus Windows ar do bootloader, an clár beag a thosaíonn an córas oibriúcháin. Rith `omarchy boot backend` chun a fheiceáil cé acu ceann atá agat:

| Cad a phriontálann sé | Conas teacht go Windows |
| --- | --- |
| `systemd-boot` | Feictear Windows sa roghchlár tosaithe leis féin. Mura bhfeictear an roghchlár, coinnigh `Space` agus an ríomhaire ag tosú. Mura bhfuil Windows liostaithe, roghnaigh Windows Boot Manager ó roghchlár tosaithe do ríomhaire féin ina áit. |
| `limine` | Rith `limine-scan` chun Windows a chur leis an roghchlár. Brúigh eochair ar bith a luaithe a thosaíonn Limine chun an roghchlár a oscailt. |

## BitLocker a Chasadh Ar Ais Air

Má chasann tú BitLocker ar ais air níos déanaí, tosaigh Windows ó roghchlár tosaithe do ríomhaire féin seachas ó cheann Omarchy. Má thosaítear ó roghchlár Omarchy é, iarrann Windows a eochair athshlánaithe BitLocker.

Agus má shocraíonn tú Secure Boot ina dhiaidh sin, [cuir BitLocker ar fionraí](49-security.md#windows-and-bitlocker) sula ndéanann tú é.

## Windows a Athshuiteáil

Má tháinig Windows leis an ríomhaire seo, tá a eochair táirge stóráilte sa fhirmware. Rith `omarchy windows key` chun í a phriontáil, ionas gur féidir leat Windows a ghníomhachtú arís má athshuiteálann tú ar an meaisín seo riamh é.
