# Tacaíocht Mac

## Omarchy do Apple Silicon

Is réiteach oifigiúil Omacom é Omarchy do Apple Silicon, a eisíodh den chéad uair le Omarchy 4.5. Suiteálann sé in aice le macOS, agus roghnaíonn tú idir an dá cheann nuair a thosaíonn do Mac.

Fuair tú fógra faoi Omarchy Mac? Téigh go dtí [Ag teacht ó Omarchy Mac](#coming-from-omarchy-mac).

Ritheann sé ar na Macanna seo:

| Mac | Sliseanna |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Ní thacaítear le Macanna M4 agus níos nuaí fós. Tá tacaíocht M4 á tástáil ar an gcainéal edge agus tiocfaidh sí ina dhiaidh sin. Seiceálann an suiteálaí do Mac sula n-athraíonn sé aon rud.

Ar aon Mac Apple Silicon, M4 agus níos nuaí san áireamh, is féidir leat Omarchy a rith i meaisín fíorúil le [Try Omarchy](https://github.com/omacom/try-omarchy).

### Cad atá uait

- macOS 15 Sequoia nó níos déanaí, agus cuntas riarthóra
- Spás diosca saor do Omarchy. Molann an suiteálaí méid agus ligeann sé duit é a athrú.
- Cúltaca de do Mac, cumhacht, agus nasc idirlín. Íoslódálann an tsuiteáil roinnt gigibheart.

### Suiteáil

Suiteálann tú ó macOS. Suiteáil an Omarchy Installer le [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

Nó íoslódáil an Omarchy Installer ó [omarchy.org](https://omarchy.org/#install) agus oscail é.

Seiceálann an suiteálaí do Mac, taispeánann sé an plean duit, agus déanann sé spás do Omarchy tríd an deighilt macOS a chrapadh. Fanann macOS ar an diosca agus ní gá tiomántán USB. Nuair a bhíonn an chéad chéim déanta, treoraíonn sé tú tríd an socrú a chríochnú i macOS Recovery: múch, coinnigh an cnaipe cumhachta síos go dtí go dtaispeántar "Loading startup options", roghnaigh Omarchy, agus lean na céimeanna.

Ar an gcéad tosú, iarrann Omarchy pasfhocal a chriptíonn a dhiosca. Níl aon eochair aisghabhála ann: má dhéanann tú dearmad ar an bpasfhocal, ní féidir do chomhaid Omarchy a aisghabháil.

Chun malartú idir Omarchy agus macOS níos déanaí, múch, ansin coinnigh an cnaipe cumhachta síos go dtí go dtaispeántar na roghanna tosaithe agus roghnaigh ceann acu.

### Ag teacht ó Omarchy Mac

Tá Omarchy Mac anois mar chuid de Omarchy do Apple Silicon, agus tacaítear le gach Mac a rith é. Leanann do shuiteáil reatha ag rith, agus nuashonraíonn a pacáistí córais fós, ach ní bhfaigheann sí níos mó nuashonruithe Omarchy. Níl aon spriocdháta agus aon uasghrádú in-áit: déanann tú cúltaca, baineann tú an sean-suiteáil, suiteálann tú as an nua, agus aisghabhann tú. Tarlaíonn céimeanna 2 go 5 in macOS, mar sin oscail an leathanach seo ar do ghuthán sula n-atosaíonn tú.

1. **Déan cúltaca ó Omarchy, den Mac.** Scriosann baint na sean-suiteála í, agus ní féidir le macOS an diosca Omarchy a léamh. Cóipeáil d'fhillteán baile go tiomántán seachtrach nó go ríomhaire eile, lena n-áirítear eochracha SSH agus GPG, próifílí brabhsála agus obair nár bhrúigh tú fós. Sábháil do liosta pacáistí le `pacman -Qqe > ~/packages.txt`. Déan cúltaca de macOS freisin, ós rud é go n-athraíonn baint agus suiteáil araon méid a dhiosca.
2. **Tosaigh do Mac in macOS.** Múch, coinnigh an cnaipe cumhachta síos go dtí go dtaispeántar na roghanna tosaithe, agus roghnaigh macOS.
3. **Suiteáil an Omarchy Installer** mar a thaispeántar in [Suiteáil](#installing).
4. **Bain an sean-suiteáil.** Oscail an Omarchy Installer agus roghnaigh Installation > Remove Omarchy. Taispeánann sé cad a scriosfaidh sé agus tugann sé an spás ar ais go macOS. Mura n-aithníonn sé do shuiteáil, stopann sé gan an diosca a athrú. Iarr cabhair in [Discord](https://discord.gg/tXFUdasqhY) seachas deighiltí a scriosadh de láimh, rud a fhéadann macOS a scriosadh.
5. **Suiteáil Omarchy do Apple Silicon** leis an suiteálaí.
6. **Aisghabh do chomhaid.** Tabhair do shocruithe ar ais píosa ar phíosa seachas an `~/.config` ar fad a chóipeáil thar na réamhshocruithe nua, ós rud é gur féidir le sean-socruithe iad a shárú.

### Maith a fhios

- Ar MacBookanna M1 agus M2, dúisigh ó chodladh tríd an gclúdach a oscailt nó an cnaipe cumhachta a bhrú.
- Tá cainéal stable ag Omarchy do Apple Silicon mar atá ag gach meaisín Omarchy eile. Malartaigh faoi _Update > Channel_ sa roghchlár Omarchy.
- Ceisteanna nó fadhbanna: fiafraigh inár [Discord](https://discord.gg/tXFUdasqhY).

Clúdaíonn [README an tsuiteálaí](https://github.com/omacom/omarchy-mac-installer#readme) cainéil eisiúna, an suiteálaí a nuashonrú agus Omarchy a bhaint.

## Macanna Intel

I dtástáil shimplí, bhíomar in ann gnóthachain feidhmíochta 36% a bhaint amach ar MacBook Pro 2019 díreach trí Omarchy a shuiteáil.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Omarchy a shuiteáil ar Mac

Ní thacaíonn Omarchy faoi láthair ach le bheith mar an t-aon OS suiteáilte. Le linn na suiteála, scriosfar an tiomántán agus ní bheidh MacOS in ann tosú a thuilleadh.

Is féidir leat é a aisghabháil níos déanaí fós trí Internet Recovery más mian leat.

Ar mhaithe leis an gcuid seo, glacfaimid leis go ndearna tú athbhreithniú cheana ar [Getting Started](02-getting-started.md) agus go bhfuil do thiomántán USB réidh agat. Mura ndearna, déan é sin anois.

#### Díchumasaigh Secure Boot

Is gá Secure Boot Apple a dhíchumasú chun an USB intosaithe a thosú, chomh maith leis an OS. Chun é a dhíchumasú, déan an méid seo a leanas:

1. Múch do Mac
2. Cas air é agus brúigh agus coinnigh Command-R _láithreach_ go dtí go bhfeiceann tú an scáileán lódála
3. Roghnaigh d'úsáideoir agus cuir isteach do phasfhocal má iarrtar ort
4. Nuair a bhíonn tú sa scáileán aisghabhála, roghnaigh **Utilities > Startup Security Utility** ón mbarra roghchláir
5. Cuir isteach do phasfhocal nuair a iarrtar ort fíordheimhniú
6. Roghnaigh "No Security" ó na roghanna Secure Boot
7. Roghnaigh "Allow booting from external or removable media" ó na roghanna External Boot

#### Tosaigh an tSuiteáil

1. Cuir isteach an tiomántán USB
2. Atosaigh do Mac agus brúigh agus coinnigh Option _láithreach_ go dtí go bhfeiceann tú scáileán de ghléasanna tosaithe
3. Roghnaigh an gléas oráiste EFI Boot
4. Lean ar aghaidh leis an [suiteáil mar is gnách](02-getting-started.md)

Aimsíonn an suiteálaí crua-earraí Mac agus cuireann sé na deisiúcháin riachtanacha i bhfeidhm go huathoibríoch: tiománaithe agus firmware Broadcom Wi-Fi, tiománaí ceamara FaceTime HD ar mheaisíní le Broadcom 1570 (íoslódáiltear a firmware ó Apple nuair a bhíonn an Mac ar líne, ós rud é go n-oibríonn an suiteálaí as líne), tiománaí méarchláir SPI ar na samhlacha MacBook a dteastaíonn sé uathu, agus deisiú fionraí NVMe do na samhlacha céanna sin.

### Teorainneacha Aitheanta

Bíonn baill den phobal ag obair i gcónaí ar réitigh ar na dúshláin seo mar sin má chruthaíonn siad fadhbanna duit, bí páirteach in #omarchy-on-other inár [Discord](https://discord.gg/tXFUdasqhY) agus féach an bhfuil aon mhodhanna cothrom le dáta ann chun iad a réiteach.

#### Ceamara FaceTime HD

Crochann tiománaí an cheamara an meaisín má lódáiltear é nuair a dhéanann an Mac geimhriú, mar sin dílódáiltear ar dtús é. Ní féidir é a dhílódáil fad is a bhíonn an ceamara ar oscailt ag aip, mar sin cuirtear an geimhriú ar ceal le fógra a ainmníonn an aip: dún í agus déan geimhriú arís. Áirítear leis sin geimhriú go huathoibríoch ar chadhnra criticiúil, agus suspend-then-hibernate, a dhiúltaítear sula ndéanann sé fionraí. Diúltaíonn an tiománaí féin gnáthfhionraí fad is a bhíonn an ceamara ar oscailt, gan fógra.

Íoslódáiltear firmware an cheamara ó Apple, mar sin ní oibríonn an ceamara ach amháin nuair a bhíonn an Mac ar líne. Tosaíonn an íoslódáil ag tosú agus déantar iarracht arís gach 15 nóiméad fad is é an líonra an fhadhb; má tá comhad Apple athraithe, stopann sé agus fanann sé le nuashonrú Omarchy. Mura dtaispeántar an ceamara, deir `journalctl -u facetimehd-firmware-fetcher` cén fáth, déanann `sudo systemctl restart facetimehd-firmware-fetcher` iarracht arís, agus lódálann atosú an tiománaí má chríochnaigh an íoslódáil ach mura bhfuil an ceamara ann fós.

#### Gléasanna le Slis T1

Tugadh slis Apple T1 isteach go déanach in 2016 agus úsáideadh go heisiach í sna samhlacha MacBook Pro den chéad ghlúin le Touch Bar.
- MacBook Pro 13-orlach (2016, dhá phort Thunderbolt 3) – Samhail: A1706
- MacBook Pro 13-orlach (2016, ceithre phort Thunderbolt 3) – Samhail: A1708
- MacBook Pro 15-orlach (2016) – Samhail: A1707

#### Fadhbanna Aitheanta

- Níl Touch Bar ag feidhmiú
- Níl an fhuaim ag feidhmiú

#### Gléasanna le Slis T2

Tugadh Slis Slándála Apple T2 isteach in 2017. Scoireadh den slis T2 leis an aistriú go Apple silicon (sliseanna M-series) ag tosú in 2020.

- iMac Pro (2017) – Samhail: A1862
- MacBook Pro 13-orlach (2018, ceithre phort Thunderbolt 3) – Samhail: A1989
- MacBook Pro 15-orlach (2018) – Samhail: A1990
- MacBook Air (Retina, 13-orlach, 2018) – Samhail: A1932
- Mac mini (2018) – Samhail: A1998
- MacBook Pro 13-orlach (2019, dhá phort Thunderbolt 3) – Samhail: A2159
- MacBook Pro 13-orlach (2019, ceithre phort Thunderbolt 3) – Samhail: A2178
- MacBook Pro 15-orlach (2019) – Samhail: A1990
- iMac (Retina 5K, 27-orlach, 2020) – Samhail: A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13-orlach (2020, dhá phort Thunderbolt 3) – Samhail: A2265
- MacBook Pro 15-orlach (2020) – Samhail: A1990

Ar na samhlacha seo, socraíonn an suiteálaí go huathoibríoch an t-eithne `linux-t2` paisteáilte, cumraíocht fuaime T2, firmware Broadcom Wi-Fi/Bluetooth Apple, agus rialú fean trí `t2fanrd`. Ritheann an Touch Bar ar thacaíocht ionsuite stíl Boot Camp an eithne.

#### iMac Retina 5K (2017)

Níl aon slis T2 ag iMac 27-orlach 2017, mar sin socraíonn an suiteálaí é mar a dhéanann sé leis na Macanna Intel eile.

- iMac (Retina 5K, 27-orlach, 2017) – Samhail: A1419

#### Fadhbanna Aitheanta

- Ní ritheann an taispeáint ag a 5120×2880 dúchasach: tá dhá thíl sa phainéal, agus ní lasann an tiománaí stoc ach ceann amháin
- Níl an fhuaim ag feidhmiú
- Níl aon éifeacht ag an rialú gile
- Crochann codladh an meaisín; is é timthriall cumhachta amháin a aisghabhann é

Deisíonn paisteálaí pobail don tsamhail seo an taispeáint, an fhuaim agus an ghile: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
