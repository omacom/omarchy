# Tacaíocht do Mac

Ritheann Omarchy ar an dá chineál Mac, ach is beag cosúlacht atá idir an dá shuiteáil:

- **[Macanna Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 agus an MacBook Neo) a shuiteáiltear ó macOS, agus cónaíonn Omarchy in aice le macOS.
- **[Macanna Intel](#intel-macs)** a shuiteáiltear ó mhaide USB cosúil le PC, agus tagann Omarchy in ionad macOS.

Fuair tú fógra faoi Omarchy Mac? Téigh go [Ag teacht ó Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy do Apple Silicon

Is réiteach oifigiúil Omacom é Omarchy do Apple Silicon. Suiteáiltear in aice le macOS é, agus roghnaíonn tú idir an dá cheann nuair a thosaíonn do Mac.

Ritheann sé ar na Macanna seo:

| Mac | Chips |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Níl tacaíocht do Macanna M4 agus níos nuaí go fóill. Tá tacaíocht M4 á tástáil ar an gcainéal edge agus tiocfaidh sí ina dhiaidh sin. Seiceálann an suiteálaí do Mac sula n-athraíonn sé aon rud.

Ar aon Mac Apple Silicon, M4 agus níos nuaí san áireamh, is féidir leat Omarchy a rith i meaisín fíorúil le [Try Omarchy](https://github.com/omacom/try-omarchy).

### Cad a theastaíonn uait

- macOS 15 Sequoia nó níos déanaí, agus cuntas riarthóra
- Spás diosca saor do Omarchy. Molann an suiteálaí méid agus ligeann sé duit é a athrú.
- Cúltaca de do Mac, cumhacht, agus nasc idirlín. Íoslódálann an tsuiteáil roinnt ghigibheart.

### Suiteáil

Suiteálann tú ó macOS. Fanann macOS ar an diosca agus ní theastaíonn aon tiomántán USB.

1. Faigh Suiteálaí Omarchy. Suiteáil le [Homebrew](https://brew.sh) é:

   ```sh
   brew install omacom/mac/omarchy
   ```

   Nó íoslódáil ó [omarchy.org](https://omarchy.org/#install) é agus oscail é.

2. Rith an suiteálaí. Seiceálann sé do Mac, taispeánann sé an plean duit, agus déanann sé spás do Omarchy trí dheighilt macOS a chrapadh.
3. Nuair a bhíonn an chéad chéim déanta, críochnaigh an socrú in macOS Recovery, mar a threoraíonn an suiteálaí thú: múch, coinnigh an cnaipe cumhachta síos go dtí go dtaispeántar "Loading startup options", roghnaigh Omarchy, agus lean na céimeanna.
4. Ar an gcéad tosú, roghnaigh an pasfhocal a chriptíonn diosca Omarchy. Níl aon eochair athshlánaithe ann: má dhéanann tú dearmad ar an bpasfhocal, ní féidir do chomhaid Omarchy a athshlánú.

### Ag aistriú idir Omarchy agus macOS

Múch, ansin coinnigh an cnaipe cumhachta síos go dtí go dtaispeántar na roghanna tosaithe agus roghnaigh ceann acu.

### Maith a fhios

- Ar MacBookanna M1 agus M2, dúisigh ó chodladh tríd an gclúdach a oscailt nó an cnaipe cumhachta a bhrú.
- Tosaíonn suiteálacha nua ar an [gcainéal](47-updates.md#four-channels) edge. Tá cainéal stable ann cosúil le gach meaisín Omarchy eile: aistrigh faoi _Update > Channel_ i roghchlár Omarchy.
- Níl Hibernation agus Secure Boot ar fáil ar Macanna Apple Silicon.
- Ceisteanna nó fadhbanna: fiafraigh sa [Discord](https://discord.gg/tXFUdasqhY).

Clúdaíonn [README an tsuiteálaí](https://github.com/omacom/omarchy-mac-installer#readme) cainéil eisiúna, an suiteálaí a nuashonrú agus Omarchy a bhaint.

## Macanna Intel

I dtástáil shimplí, ghnóthaigh MacBook Pro ó 2019 ardú 36% ar fheidhmíocht trí Omarchy a shuiteáil amháin.

![An tsraith tástála chéanna ag críochnú i 396 soicind ar macOS agus 253 soicind ar Omarchy](images/macbook-omarchy.webp)

Ar Mac Intel, caithfidh Omarchy a bheith ar an **t-aon** OS atá suiteáilte. Le linn na suiteála, scriostar an tiomántán agus ní bheidh macOS intosaithe a thuilleadh. Is féidir leat macOS a athshlánú níos déanaí fós trí Internet Recovery más mian leat.

### Suiteáil ar Mac Intel

Léigh [Omarchy a Shuiteáil](02-getting-started.md) ar dtús agus bíodh do mhaide USB leis an ISO x86 réidh agat. Ansin tá dhá chuid ar leith do Mac ann: ligean don Mac tosú ó USB, agus tosú ón maide.

#### 1. Díchumasaigh Secure Boot

Caithfidh Secure Boot Apple a bheith múchta chun an maide USB agus Omarchy féin a thosú:

1. Múch do Mac.
2. Cas air é agus brúigh agus coinnigh `Cmd + R` _láithreach_ go dtí go bhfeiceann tú an scáileán lódála ag taispeáint.
3. Roghnaigh d'úsáideoir agus cuir isteach do phasfhocal má iarrtar ort.
4. Nuair a bhíonn tú ar an scáileán athshlánaithe, roghnaigh _Utilities > Startup Security Utility_ ón mbarra roghchlár.
5. Cuir isteach do phasfhocal nuair a iarrtar ort fíordheimhniú a dhéanamh.
6. Roghnaigh **No Security** ó na roghanna Secure Boot.
7. Roghnaigh **Allow booting from external or removable media** ó na roghanna External Boot.

#### 2. Tosaigh an tsuiteáil

1. Cuir isteach an maide USB.
2. Atosaigh do Mac agus brúigh agus coinnigh `Option` _láithreach_ go dtí go bhfeiceann tú scáileán de ghléasanna tosaithe.
3. Roghnaigh an gléas oráiste EFI Boot.
4. Lean ar aghaidh leis an [tsuiteáil mar is gnách](02-getting-started.md).

Aimsíonn an suiteálaí crua-earraí Mac agus cuireann sé na deisiúcháin riachtanacha i bhfeidhm go huathoibríoch:

- Tiománaithe Wi-Fi Broadcom agus firmware.
- An tiománaí ceamara FaceTime HD ar mheaisíní le Broadcom 1570. Íoslódáiltear a firmware ó Apple a luaithe a bhíonn an Mac ar líne, mar go n-oibríonn an suiteálaí as líne.
- An tiománaí méarchláir SPI ar na samhlacha MacBook a dteastaíonn sé uathu, agus deisiú fionraí NVMe do na samhlacha céanna sin.

### Cé na Macanna Intel a oibríonn, agus cé chomh maith

Braitheann an méid a oibríonn go mór ar an slis slándála Apple atá sa Mac.

| Mac | Samhail | Slis | Cad ba cheart a bheith ag súil leis |
| --- | --- | --- | --- |
| MacBook Pro 13-orlach (2011) | A1278 (MacBookPro8,1) | Dada | Socraithe go huathoibríoch |
| MacBook Pro 13-orlach (2016, dhá phort Thunderbolt 3) | A1706 | T1 | Ní oibríonn Touch Bar agus fuaim |
| MacBook Pro 13-orlach (2016, ceithre phort Thunderbolt 3) | A1708 | T1 | Ní oibríonn Touch Bar agus fuaim |
| MacBook Pro 15-orlach (2016) | A1707 | T1 | Ní oibríonn Touch Bar agus fuaim |
| iMac (Retina 5K, 27-orlach, 2017) | A1419 | Dada | Féach [thíos](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Socraithe go huathoibríoch |
| MacBook Pro 13-orlach (2018, ceithre phort Thunderbolt 3) | A1989 | T2 | Socraithe go huathoibríoch |
| MacBook Pro 15-orlach (2018) | A1990 | T2 | Socraithe go huathoibríoch |
| MacBook Air (Retina, 13-orlach, 2018) | A1932 | T2 | Socraithe go huathoibríoch |
| Mac mini (2018) | A1998 | T2 | Socraithe go huathoibríoch |
| MacBook Pro 13-orlach (2019, dhá phort Thunderbolt 3) | A2159 | T2 | Socraithe go huathoibríoch |
| MacBook Pro 13-orlach (2019, ceithre phort Thunderbolt 3) | A2178 | T2 | Socraithe go huathoibríoch |
| MacBook Pro 15-orlach (2019) | A1990 | T2 | Socraithe go huathoibríoch |
| iMac (Retina 5K, 27-orlach, 2020) | A2115 (iMac20,1 agus iMac20,2) | T2 | Socraithe go huathoibríoch |
| MacBook Pro 13-orlach (2020, dhá phort Thunderbolt 3) | A2265 | T2 | Socraithe go huathoibríoch |
| MacBook Pro 15-orlach (2020) | A1990 | T2 | Socraithe go huathoibríoch |

Níor baineadh úsáid as an slis T1 ach amháin sna samhlacha MacBook Pro den chéad ghlúin le Touch Bar, ó dheireadh 2016. Tháinig an slis T2 ina diaidh in 2017 agus mhair sí go dtí an t-aistriú go Apple Silicon in 2020.

Ar shamhlacha T2, socraíonn an suiteálaí go huathoibríoch an eithne paisteáilte `linux-t2`, an chumraíocht fuaime T2, firmware Broadcom Wi-Fi/Bluetooth Apple, agus rialú fean trí `t2fanrd`. Ritheann an Touch Bar ar thacaíocht ionsuite na heithne ar stíl Boot Camp.

Bíonn an pobal de shíor ag obair ar na bearnaí atá fágtha, mar sin má tá ceann acu ina fhadhb duit, bí páirteach in #omarchy-on-other sa [Discord](https://discord.gg/tXFUdasqhY) agus féach an bhfuil deisiú cothrom le dáta ann.

#### iMac Retina 5K (2017)

Níl aon slis T2 san iMac 27-orlach ó 2017, mar sin socraíonn an suiteálaí é cosúil leis na Macanna Intel eile. Tá na fadhbanna aitheanta seo aige:

- Ní ritheann an scáileán ag a rún dúchasach 5120×2880: dhá thíl atá sa phainéal, agus ní lasann an tiománaí stoc ach ceann amháin acu.
- Ní oibríonn fuaim.
- Níl aon éifeacht ag an rialú gile.
- Cuireann codladh an meaisín i bhfostú, agus ní athshlánaíonn ach timthriall cumhachta é.

Deisíonn paisteálaí pobail don tsamhail seo an scáileán, an fhuaim agus an ghile: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### An ceamara FaceTime HD

Dhá rud is gá a fhios a bheith agat faoin gceamara ionsuite ar Macanna Intel:

**Ní oibríonn sé ach a luaithe a bhíonn an Mac ar líne.** Íoslódáiltear firmware an cheamara ó Apple. Tosaíonn an íoslódáil ag an tosú agus déantar iarracht arís uirthi gach 15 nóiméad fad is í an líonra an fhadhb; má tá comhad Apple athraithe, stopann sé agus fanann sé le nuashonrú Omarchy. Mura dtaispeántar an ceamara:

| Ordú | Cad a dhéanann sé |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Deir sé cén fáth ar theip ar an íoslódáil |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Déanann sé iarracht ar an íoslódáil arís |

Má tá an íoslódáil críochnaithe ach nach bhfuil an ceamara ann fós, atosaigh chun an tiománaí a lódáil.

**Dún aipanna ceamara sula ndéanann tú geimhriú.** Cuireann tiománaí an cheamara an meaisín i bhfostú má bhíonn sé lódáilte nuair a dhéanann an Mac geimhriú, mar sin dílódálann Omarchy ar dtús é, agus ní féidir é a dhílódáil fad a bhíonn an ceamara ar oscailt ag aip. Sa chás sin cuirtear an geimhriú ar ceal le fógra a ainmníonn an aip: dún í agus déan geimhriú arís. Áirítear leis sin geimhriú go huathoibríoch ar chadhnra criticiúil, agus suspend-then-hibernate, a dhiúltaítear sula gcuireann sé ar fionraí é. Diúltaíonn an tiománaí féin do ghnáthfhionraí fad a bhíonn an ceamara ar oscailt, gan aon fhógra.

## Ag teacht ó Omarchy Mac

Tá Omarchy Mac, an Omarchy níos luaithe do Macanna Apple Silicon, mar chuid de Omarchy do Apple Silicon anois, agus tacaítear le gach Mac a rith é. Leanann do shuiteáil reatha ag rith, agus nuashonraítear a pacáistí córais fós, ach ní fhaigheann sé aon nuashonruithe Omarchy a thuilleadh.

Níl aon spriocdháta agus aon uasghrádú in-áit ann: déanann tú cúltaca, baineann tú an sean-suiteáil, suiteálann tú as an nua, agus athshlánaíonn tú. Tarlaíonn céimeanna 2 go 5 in macOS, mar sin oscail an leathanach seo ar do ghuthán sula n-atosaíonn tú.

1. **Déan cúltaca ó Omarchy, amach ón Mac.** Scriosann baint na sean-suiteála í, agus ní féidir le macOS diosca Omarchy a léamh. Cóipeáil d'fhillteán baile chuig tiomántán seachtrach nó ríomhaire eile, eochracha SSH agus GPG, próifílí brabhsálaí agus obair nár bhrúigh tú ar aghaidh san áireamh. Sábháil do liosta pacáistí le `pacman -Qqe > ~/packages.txt`. Déan cúltaca de macOS freisin, mar go n-athraíonn an bhaint agus an tsuiteáil araon méid a dhiosca.
2. **Tosaigh do Mac in macOS.** Múch, coinnigh an cnaipe cumhachta síos go dtí go dtaispeántar na roghanna tosaithe, agus roghnaigh macOS.
3. **Suiteáil Suiteálaí Omarchy** mar a thaispeántar in [Suiteáil](#installing).
4. **Bain an sean-suiteáil.** Oscail Suiteálaí Omarchy agus roghnaigh _Installation > Remove Omarchy_. Taispeánann sé cad a scriosfaidh sé agus tugann sé an spás ar ais do macOS. Mura n-aithníonn sé do shuiteáil, stopann sé gan an diosca a athrú. Iarr cabhair sa [Discord](https://discord.gg/tXFUdasqhY) seachas deighiltí a scriosadh de láimh, rud a d'fhéadfadh macOS a scriosadh.
5. **Suiteáil Omarchy do Apple Silicon** leis an suiteálaí.
6. **Athshlánaigh do chomhaid.** Tabhair do shocruithe ar ais píosa i ndiaidh píosa seachas `~/.config` ar fad a chóipeáil thar na socruithe réamhshocraithe nua, mar is féidir le sean-socruithe iad a shárú.
