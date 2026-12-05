# Suiteáil Tosaithe Dúbailte

Is féidir leat Omarchy a shuiteáil ar dheighilt aonair in éineacht le Windows nó le suiteálacha eile.

Criptíonn an modh suiteála seo an dheighilt le LUKS fós, mar sin níl sé éagsúil go bunúsach le suiteáil lán-tiomántáin agus ní theastaíonn uaidh ach spás saor a bheith ar fáil ar an diosca.

## Ag Déanamh Spáis ar Windows

Chun suiteáil in éineacht le Windows, clóscríobh `disk management` sa roghchlár tosaigh agus roghnaigh an rogha le haghaidh **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

Má úsáideann Windows BitLocker, [múch é](#bitlocker) ar dtús. Ansin cliceáil ar dheis ar an deighilt agus roghnaigh **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

Ionchuir an méid ar mhaith leat an t-imleabhar a chrapadh faoi. Tabhair faoi deara gurb é seo méid do shuiteála Omarchy amach anseo, an deighilt tosaithe san áireamh.

 ![dual-boot-3](images/dual-boot-3.webp)

Nuair a bheidh tú críochnaithe, ba cheart duit rud éigin mar seo a fheiceáil, áit a bhfuil an chuid 50GB mar a suiteálfaimid Omarchy sa sampla seo.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy a Shuiteáil

Tá próiseas suiteála Omarchy mar an gcéanna go bunúsach leis an ngnáthphróiseas. Tar éis duit do dhiosca a roghnú, tabharfar an rogha **Free space install** duit. Roghnaigh an rogha sin chun cosc a chur ar an diosca iomlán a ghlanadh.

 ![dual-boot-5](images/dual-boot-5.webp)

Deimhnigh go bhfuil cuma mhaith ar gach rud agus fan go mbeidh an tsuiteáil críochnaithe mar is gnách.
 ![dual-boot-6](images/dual-boot-6.webp)

## Do chóras oibriúcháin a roghnú ag am tosaithe

Rith `omarchy-boot-backend` chun a fheiceáil cén roghchlár tosaithe atá agat:

- **`systemd-boot`:** Taispeántar Windows sa roghchlár leis féin. Mura dtaispeántar an roghchlár, coinnigh `Space` síos agus an ríomhaire á thosú. Mura bhfuil Windows liostaithe, roghnaigh Windows Boot Manager ó roghchlár tosaithe do ríomhaire féin ina ionad.
- **`limine`:** Rith `limine-scan` chun Windows a chur leis an roghchlár. Brúigh eochair ar bith chomh luath agus a thosaíonn Limine chun an roghchlár a oscailt.

## BitLocker

Stopann an suiteálaí má úsáideann an diosca BitLocker fós. In Windows, múch BitLocker do gach tiomántán ar an diosca sin in **Control Panel > BitLocker Drive Encryption**, nó múch **Settings > Privacy & security > Device encryption**. Fan go mbeidh an díchriptiú críochnaithe sula gcrapann tú an t-imleabhar. Ní leor BitLocker a chur ar fionraí.

 ![dual-boot-7](images/dual-boot-7.webp)

Má chuireann tú BitLocker ar siúl arís níos déanaí, tosaigh Windows ó roghchlár tosaithe do ríomhaire féin seachas ó roghchlár Omarchy. Má thosaítear ó roghchlár Omarchy é, iarrann Windows a eochair athshlánaithe BitLocker. Agus [cuir BitLocker ar fionraí](48-security.md#windows-and-bitlocker) sula socraíonn tú Secure Boot.

## Windows a Athsuiteáil

Má tháinig Windows leis an ríomhaire seo, stóráiltear a eochair táirge sa bhuanearraí. Rith `omarchy windows key` chun í a phriontáil, ionas gur féidir leat Windows a ghníomhachtú arís má athsuiteálann tú ar an meaisín seo riamh é.
