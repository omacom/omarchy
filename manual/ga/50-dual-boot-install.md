# Suiteáil Tosaithe Dúbailte

Tá tú in ann Omarchy a shuiteáil ar dheighilt aonair taobh le Windows nó le suiteálacha eile.

Tagann criptiú LUKS leis an modh suiteála seo don deighilt de réir réamhshocraithe fós, mar sin níl sé éagsúil go bunúsach le diosca iomlán agus ní theastaíonn uaidh ach spás saor a bheith ar fáil ar an diosca.

## Ag Déanamh Spáis ar Windows

Chun é a shuiteáil taobh le Windows, clóscríobh `disk management` sa roghchlár tosaigh agus roghnaigh an rogha le haghaidh **Cruthaigh agus formáidigh deighiltí diosca crua**.

 ![dual-boot-1](images/dual-boot-1.webp)

Má úsáideann Windows BitLocker, [múch é](#bitlocker) ar dtús. Ansin cliceáil ar dheis ar an deighilt agus roghnaigh **Laghdaigh an Toirt**.

![dual-boot-2](images/dual-boot-2.webp)

 Iontráil an méid ar mhaith leat an toirt a laghdú faoi. Tabhair faoi deara gurb é seo méid do shuiteála Omarchy amach anseo, deighilt an tosaithe san áireamh.

 ![dual-boot-3](images/dual-boot-3.webp)

Nuair a bheidh tú críochnaithe, ba chóir duit rud éigin mar seo a fheiceáil, áit ar sa chuid 50GB a shuiteálfaimid Omarchy sa sampla seo.

 ![dual-boot-4](images/dual-boot-4.webp)

## Omarchy a Shuiteáil

Tá próiseas suiteála Omarchy mar an gcéanna go bunúsach leis an ngnáthcheann. Tar éis duit do dhiosca a roghnú, tabharfar an rogha **Suiteáil i spás saor** duit. Roghnaigh an rogha sin chun an diosca iomlán a scriosadh a chosc.

 ![dual-boot-5](images/dual-boot-5.webp)

Deimhnigh go bhfuil cuma mhaith ar gach rud agus fan go mbeidh an tsuiteáil críochnaithe mar is gnách.
 ![dual-boot-6](images/dual-boot-6.webp)

## Do chóras oibriúcháin a roghnú ag am tosaithe

Rith `omarchy-boot-backend` chun a fheiceáil cén roghchlár tosaithe atá agat:

- **`systemd-boot`:** Taispeántar Windows sa roghchlár leis féin. Mura dtaispeántar an roghchlár, coinnigh `Space` síos agus an ríomhaire ag tosú. Mura liostaítear Windows, roghnaigh Windows Boot Manager ó roghchlár tosaithe do ríomhaire féin ina áit sin.
- **`limine`:** Rith `limine-scan` chun Windows a chur leis an roghchlár. Brúigh eochair ar bith chomh luath agus a thosaíonn Limine chun an roghchlár a oscailt.

## BitLocker

Stopann an suiteálaí má úsáideann an diosca BitLocker fós. I Windows, múch BitLocker do gach tiomántán ar an diosca sin in **Painéal Rialaithe > BitLocker Drive Encryption**, nó múch **Socruithe > Príobháideacht & slándáil > Criptiú gléis**. Fan go dtí go mbeidh sé críochnaithe ag díchriptiú sula laghdaíonn tú an toirt. Ní leor BitLocker a chur ar fionraí.

 ![dual-boot-7](images/dual-boot-7.webp)

Má chasann tú BitLocker ar ais ar siúl níos déanaí, [cuir ar fionraí é](48-security.md#windows-and-bitlocker) sula socraíonn tú Secure Boot.

## Windows a Athshuiteáil

Má tháinig an ríomhaire seo le Windows, tá a eochair táirge stóráilte sa bhuanearraí. Rith `omarchy windows key` chun í a phriontáil, ionas gur féidir leat Windows a ghníomhachtú arís má athshuiteálann tú ar an meaisín seo arís riamh é.
