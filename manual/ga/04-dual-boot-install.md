# Tosú Dúbailte le Windows

Is féidir leat Omarchy a shuiteáil taobh le Windows (nó CO eile) ar an diosca céanna, agus rogha a dhéanamh eatarthu nuair a thosaíonn an ríomhaire. Ní theastaíonn ó Omarchy ach spás neamhdháilte, a chruthaíonn tú trí Windows a chrapadh. Tá an taobh Omarchy criptithe díreach cosúil le suiteáil lán-diosca, le LUKS, an criptiú diosca caighdeánach Linux.

Is ceithre chéim atá ann ar fad:

1. Múch [BitLocker](#bitlocker) i Windows, má tá sé ar siúl.
2. [Déan spás](#making-space-on-windows) trí dheighilt Windows a chrapadh.
3. [Suiteáil Omarchy](#installing-omarchy) sa spás saor.
4. [Roghnaigh do CO](#choosing-your-os-at-boot) ag an tosú.

Déan cúltaca de gach rud nach bhfuil tú in acmhainn a chailleadh sula dtosaíonn tú. Is gnáthrud é deighiltí a athrú ó thaobh méide de, ach is máinliacht ar do dhiosca atá ann fós.

## BitLocker

Is é BitLocker criptiú diosca Windows, agus stopann suiteálaí Omarchy má tá an diosca fós á úsáid. Mar sin múch ar dtús é:

1. I Windows, múch BitLocker do gach tiomántán ar an diosca sin in **Control Panel > BitLocker Drive Encryption**, nó múch **Settings > Privacy & security > Device encryption**.
2. Fan go dtí go mbeidh an díchriptiú críochnaithe aige sula gcrapann tú an t-imleabhar.

Ní leor BitLocker a chur ar fionraí anseo. (Is é an cur ar fionraí a dhéanann tú sula [mbíonn Secure Boot á shocrú agat](49-security.md#windows-and-bitlocker), ar jab difriúil é sin.)

![Socruithe Windows le Device encryption múchta](images/dual-boot-7.webp)

## Spás a Dhéanamh ar Windows

1. Clóscríobh `disk management` sa roghchlár Start agus roghnaigh an rogha le haghaidh **Create and format hard disk partitions**.

![An roghchlár tosaigh Windows á chuardú le haghaidh "disk management"](images/dual-boot-1.webp)

2. Cliceáil ar dheis ar dheighilt Windows agus roghnaigh **Shrink Volume**.

![Cliceáil ar dheis ar an deighilt C: in Disk Management agus Shrink Volume á roghnú](images/dual-boot-2.webp)

3. Cuir isteach an méid ar mhaith leat an t-imleabhar a chrapadh de. Seo a bheidh mar mhéid do shuiteála Omarchy amach anseo, a dheighilt tosaithe san áireamh.

![An dialóg Shrink le 51200 MB curtha isteach mar an méid le crapadh](images/dual-boot-3.webp)

Nuair a bheidh tú críochnaithe, ba cheart duit rud éigin mar seo a fheiceáil, áit a bhfuil an chuid 50GB mar an áit a suiteálfar Omarchy sa sampla seo.

![Disk Management ag taispeáint 50 GB de spás neamhdháilte tar éis na deighilte C:](images/dual-boot-4.webp)

## Omarchy a Shuiteáil

Tosaigh an maide USB Omarchy agus téigh tríd an suiteálaí mar atá in [Omarchy a Shuiteáil](02-getting-started.md). Tagann an t-aon difríocht tar éis duit do dhiosca a roghnú: tugtar an rogha **Free space install** duit. Roghnaigh é chun an suiteálaí a choinneáil ó dhiosca iomlán a scriosadh.

![An suiteálaí le "Free space install (alongside existing data)" roghnaithe](images/dual-boot-5.webp)

Deimhnigh go bhfuil cuma mhaith ar gach rud agus fan go gcríochnóidh an tsuiteáil mar is gnách.

![An suiteálaí ag iarraidh deimhniú chun Omarchy a shuiteáil sa 50 GB de spás saor](images/dual-boot-6.webp)

## Do CO a Roghnú ag an Tosú

Braitheann an chaoi a roghnaíonn tú idir Omarchy agus Windows ar do lódálaí tosaithe, an clár beag a thosaíonn an córas oibriúcháin. Rith `omarchy boot backend` chun a fheiceáil cé acu ceann atá agat:

| Priontálann sé | Conas dul go Windows |
| --- | --- |
| `systemd-boot` | Taispeánann Windows é féin sa roghchlár tosaithe. Mura dtaispeánann an roghchlár, coinnigh `Space` síos agus an ríomhaire ag tosú. Mura bhfuil Windows liostaithe, roghnaigh Windows Boot Manager ó roghchlár tosaithe do ríomhaire féin ina ionad sin. |
| `limine` | Rith `limine-scan` chun Windows a chur leis an roghchlár. Brúigh eochair ar bith chomh luath agus a thosaíonn Limine chun an roghchlár a oscailt. |

## BitLocker a Chasadh Air Arís

Má chasann tú BitLocker air arís níos déanaí, tosaigh Windows ó roghchlár tosaithe do ríomhaire féin seachas ó roghchlár Omarchy. Má thosaítear ó roghchlár Omarchy é, iarrann Windows a eochair athshlánaithe BitLocker.

Agus má shocraíonn tú Secure Boot ina dhiaidh sin, [cuir BitLocker ar fionraí](49-security.md#windows-and-bitlocker) sula ndéanann tú é.

## Windows a Athshuiteáil

Má tháinig Windows leis an ríomhaire seo, tá a eochair táirge stóráilte sa dobhogearra. Rith `omarchy windows key` chun í a phriontáil, ionas gur féidir leat Windows a ghníomhachtú arís má athshuiteálann tú ar an meaisín seo riamh é.
