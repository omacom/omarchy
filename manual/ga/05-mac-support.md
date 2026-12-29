# Tacaíocht Mac

Ritheann Omarchy ar an dá chineál Mac, ach níl mórán i gcoiteann ag an dá shuiteáil:

- **[Macanna Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 agus an MacBook Neo) suiteáiltear iad ó macOS, agus maireann Omarchy in aice le macOS.
- **[Macanna Intel](#intel-macs)** suiteáiltear iad ó mhaide USB mar a dhéanfaí le PC, agus tagann Omarchy in áit macOS.

Fuair tú fógra faoi Omarchy Mac? Téigh go dtí [Ag teacht ó Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy do Apple Silicon

Is réiteach oifigiúil Omacom é Omarchy do Apple Silicon. Suiteáiltear in aice le macOS é, agus roghnaíonn tú idir an dá cheann nuair a thosaíonn do Mac.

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

### A bhfuil de dhíth ort

- macOS 15 Sequoia nó níos déanaí, agus cuntas riarthóra
- Spás diosca saor le haghaidh Omarchy. Molann an suiteálaí méid agus ligeann sé duit é a athrú.
- Cúltaca de do Mac, cumhacht, agus nasc idirlín. Íoslódálann an tsuiteáil roinnt ghigibheart.

### Suiteáil

Suiteálann tú ó macOS. Fanann macOS ar an diosca agus ní gá tiomántán USB.

1. Faigh Suiteálaí Omarchy. Suiteáil le [Homebrew](https://brew.sh) é:

   ```sh
   brew install omacom/mac/omarchy
   ```

   Nó íoslódáil ó [omarchy.org](https://omarchy.org/#install) é agus oscail é.

2. Rith an suiteálaí. Seiceálann sé do Mac, taispeánann sé an plean duit, agus déanann sé spás do Omarchy trí dheighilt macOS a chrapadh.
3. Nuair a bheidh an chéad chéim déanta, críochnaigh an socrú i macOS Recovery, mar a threoraíonn an suiteálaí thú: múch, coinnigh an cnaipe cumhachta síos go dtí go bhfeictear "Loading startup options", roghnaigh Omarchy, agus lean na céimeanna.
4. Ar an gcéad tosú, roghnaigh an pasfhocal a chriptíonn diosca Omarchy. Níl aon eochair aisghabhála ann: má dhéanann tú dearmad ar an bpasfhocal, ní féidir do chomhaid Omarchy a aisghabháil.

### Ag aistriú idir Omarchy agus macOS

Múch, ansin coinnigh an cnaipe cumhachta síos go dtí go bhfeictear na roghanna tosaithe agus roghnaigh ceann acu.

### Maith a fhios

- Ar MacBookanna M1 agus M2, dúisigh ó chodladh tríd an gclúdach a oscailt nó an cnaipe cumhachta a bhrú.
- Tosaíonn suiteálacha nua ar an [gcainéal](47-updates.md#four-channels) edge. Tá cainéal stable ann mar atá ar gach meaisín Omarchy eile: aistrigh faoi _Update > Channel_ i roghchlár Omarchy.
- Níl Geimhriú agus Secure Boot ar fáil ar Macanna Apple Silicon.
- Ceisteanna nó fadhbanna: fiafraigh sa [Discord](https://discord.gg/tXFUdasqhY).

Clúdaíonn [README an tsuiteálaí](https://github.com/omacom/omarchy-mac-installer#readme) cainéil eisiúna, an suiteálaí a nuashonrú agus Omarchy a bhaint.

## Macanna Intel

I dtástáil shimplí, ghnóthaigh MacBook Pro 2019 36% i bhfeidhmíocht díreach trí Omarchy a shuiteáil.

![An tsraith tástála chéanna ag críochnú i 396 soicind ar macOS agus i 253 soicind ar Omarchy](images/macbook-omarchy.webp)

Ar Mac Intel, caithfidh Omarchy a bheith ar an **t-aon** OS atá suiteáilte. Le linn na suiteála, glantar an tiomántán agus ní bheidh macOS intosaithe a thuilleadh. Is féidir leat macOS a athchóiriú níos déanaí fós via Internet Recovery más mian leat.

### Suiteáil ar Mac Intel

Léigh [Suiteáil Omarchy](02-getting-started.md) ar dtús agus bíodh do mhaide USB leis an x86 ISO réidh agat. Ansin tá dhá chuid a bhaineann go sonrach le Mac: ligean don Mac tosú ó USB, agus tosú ón maide.

#### 1. Díchumasaigh Secure Boot

Caithfidh Secure Boot Apple a bheith múchta chun an maide USB agus Omarchy féin a thosú:

1. Múch do Mac.
2. Cas air é agus brúigh agus coinnigh `Cmd + R` _láithreach_ go dtí go bhfeicfidh tú an scáileán lódála.
3. Roghnaigh d'úsáideoir agus cuir isteach do phasfhocal má iarrtar ort.
4. Nuair atá tú sa scáileán aisghabhála, roghnaigh _Utilities > Startup Security Utility_ ón mbarra roghchláir.
5. Cuir isteach do phasfhocal nuair a iarrtar ort fíordheimhniú.
6. Roghnaigh **No Security** ó na roghanna Secure Boot.
7. Roghnaigh **Allow booting from external or removable media** ó na roghanna External Boot.

#### 2. Tosaigh an tsuiteáil

1. Cuir isteach an maide USB.
2. Atosaigh do Mac agus brúigh agus coinnigh `Option` _láithreach_ go dtí go bhfeicfidh tú scáileán de ghléasanna tosaithe.
3. Roghnaigh an gléas oráiste EFI Boot.
4. Lean ar aghaidh leis an [tsuiteáil mar is gnách](02-getting-started.md).

Aimsíonn an suiteálaí crua-earraí Mac agus cuireann sé na deisiúcháin riachtanacha i bhfeidhm go huathoibríoch:

- Tiománaithe agus firmware Broadcom Wi-Fi.
- Tiománaí ceamara FaceTime HD ar mheaisíní le Broadcom 1570. Íoslódáiltear a firmware ó Apple nuair a bheidh an Mac ar líne, ós rud é go n-oibríonn an suiteálaí as líne.
- Tiománaí méarchláir SPI ar na samhlacha MacBook a dteastaíonn sé uathu, agus deisiú fionraí NVMe do na samhlacha céanna sin.

### Cé na Macanna Intel a oibríonn, agus cé chomh maith

Braitheann a n-oibríonn den chuid is mó ar an slis slándála Apple atá sa Mac.

| Mac | Samhail | Slis | A bhfuil le bheith ag súil leis |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Ní oibríonn Touch Bar agus fuaim |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Ní oibríonn Touch Bar agus fuaim |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Ní oibríonn Touch Bar agus fuaim |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | Ceann ar bith | Féach [thíos](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Socraithe go huathoibríoch |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Socraithe go huathoibríoch |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Socraithe go huathoibríoch |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Socraithe go huathoibríoch |
| Mac mini (2018) | A1998 | T2 | Socraithe go huathoibríoch |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Socraithe go huathoibríoch |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Socraithe go huathoibríoch |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Socraithe go huathoibríoch |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Socraithe go huathoibríoch |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Socraithe go huathoibríoch |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Socraithe go huathoibríoch |

Níor úsáideadh slis T1 ach sna samhlacha MacBook Pro den chéad ghlúin le Touch Bar, ó dheireadh 2016. Lean slis T2 in 2017 agus mhair sí go dtí an t-aistriú go Apple Silicon in 2020.

Ar shamhlacha T2, socraíonn an suiteálaí go huathoibríoch an eithne `linux-t2` paisteáilte, cumraíocht fuaime T2, firmware Broadcom Wi-Fi/Bluetooth Apple, agus rialú fean via `t2fanrd`. Ritheann an Touch Bar ar thacaíocht ionsuite stíl Boot Camp na heithne.

Bíonn an pobal ag obair i gcónaí ar na bearnaí atá fágtha, mar sin má tá ceann acu ina fhadhb duit, bí páirteach in #omarchy-on-other sa [Discord](https://discord.gg/tXFUdasqhY) agus féach an bhfuil deisiú cothrom le dáta ann.

#### iMac Retina 5K (2017)

Níl slis T2 ag iMac 27-orlach 2017, mar sin socraíonn an suiteálaí é mar na Macanna Intel eile. Tá na fadhbanna aitheanta seo aige:

- Ní ritheann an taispeántas ag a rún dúchais 5120×2880: tá dhá thíl sa phainéal, agus ní lasann an tiománaí stoc ach ceann amháin.
- Ní oibríonn fuaim.
- Níl aon éifeacht ag an rialú gile.
- Cuireann codladh an meaisín i bhfostú, agus ní aisghabhann sé ach le timthriall cumhachta.

Socraíonn paisteálaí pobail don tsamhail seo an taispeántas, an fhuaim agus an gile: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### Ceamara FaceTime HD

Dhá rud is gá a fhios faoin gceamara ionsuite ar Macanna Intel:

**Ní oibríonn sé ach amháin tar éis don Mac a bheith ar líne.** Íoslódáiltear firmware an cheamara ó Apple. Tosaíonn an íoslódáil ag an tosú agus déantar iarracht eile uirthi gach 15 nóiméad fad is í an líonra an fhadhb; má tá comhad Apple athraithe, stopann sé agus fanann sé le nuashonrú Omarchy. Mura bhfeictear an ceamara:

| Ordú | A ndéanann sé |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Insíonn sé cén fáth ar theip ar an íoslódáil |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Déanann sé iarracht eile ar an íoslódáil |

Má chríochnaigh an íoslódáil ach mura bhfuil an ceamara ann fós, atosaigh chun an tiománaí a lódáil.

**Dún aipeanna ceamara sula ndéanann tú geimhriú.** Cuireann tiománaí an cheamara an meaisín i bhfostú má bhíonn sé lódáilte nuair a dhéanann an Mac geimhriú, mar sin dílódálann Omarchy ar dtús é, agus ní féidir é a dhílódáil fad is aip a bhfuil an ceamara ar oscailt aici. Sa chás sin cealaítear an geimhriú le fógra a ainmníonn an aip: dún í agus déan geimhriú arís. Áirítear leis sin geimhriú go huathoibríoch ar chadhnra criticiúil, agus fionraí-ansin-geimhriú, a dhiúltaítear sula ndéanann sé fionraí. Diúltaíonn an tiománaí féin gnáthfhionraí fad is atá an ceamara ar oscailt, gan fhógra.

## Ag teacht ó Omarchy Mac

Tá Omarchy Mac, an Omarchy ní ba luaithe do Macanna Apple Silicon, anois mar chuid de Omarchy do Apple Silicon, agus tacaítear le gach Mac a rith é. Leanann do shuiteáil reatha ag rith, agus nuashonraíonn a pacáistí córais fós, ach ní fhaigheann sé nuashonruithe Omarchy a thuilleadh.

Níl aon spriocdháta agus aon uasghrádú in-áit ann: déanann tú cúltaca, baineann tú an tseansuiteáil, suiteálann tú as an nua, agus athchóiríonn tú. Tarlaíonn céimeanna 2 go 5 i macOS, mar sin oscail an leathanach seo ar do ghuthán sula n-atosaíonn tú.

1. **Déan cúltaca ó Omarchy, amach ón Mac.** Scriosann baint na seansuiteála í, agus ní féidir le macOS diosca Omarchy a léamh. Cóipeáil d'fhillteán baile chuig tiomántán seachtrach nó ríomhaire eile, eochracha SSH agus GPG, próifílí brabhsálaí agus obair neamhbhrúite san áireamh. Sábháil do liosta pacáistí le `pacman -Qqe > ~/packages.txt`. Déan cúltaca de macOS freisin, ós rud é go n-athraíonn an bhaint agus an tsuiteáil araon méid a dhiosca.
2. **Tosaigh do Mac i macOS.** Múch, coinnigh an cnaipe cumhachta síos go dtí go bhfeictear na roghanna tosaithe, agus roghnaigh macOS.
3. **Suiteáil Suiteálaí Omarchy** mar a thaispeántar in [Suiteáil](#installing).
4. **Bain an tseansuiteáil.** Oscail Suiteálaí Omarchy agus roghnaigh _Installation > Remove Omarchy_. Taispeánann sé a bhfuil sé chun a scriosadh agus tugann sé an spás ar ais do macOS. Mura n-aithníonn sé do shuiteáil, stopann sé gan an diosca a athrú. Iarr cabhair sa [Discord](https://discord.gg/tXFUdasqhY) seachas deighiltí a scriosadh de láimh, rud a fhéadann macOS a scriosadh.
5. **Suiteáil Omarchy do Apple Silicon** leis an suiteálaí.
6. **Athchóirigh do chomhaid.** Tabhair do shocruithe ar ais píosa ar phíosa seachas an t-iomlán de `~/.config` a chóipeáil thar na réamhshocruithe nua, ós rud é go bhféadann seansocruithe iad a shárú.
