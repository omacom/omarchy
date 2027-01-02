# Crua-earraí Tacaithe & Meaisíní Fíorúla

Ar PC le próiseálaí Intel nó AMD, suiteálann tú Omarchy leis an ISO x86 mar a thuairiscítear in [Omarchy a Shuiteáil](02-getting-started.md). Clúdaíonn an chaibidil seo gach rud eile: na meaisíní ARM agus na Macanna a dtacaíonn Omarchy leo, agus conas triail a bhaint as i meaisín fíorúil.

## Meaisíní tacaithe

| Meaisín | Conas a shuiteáil | Nótaí |
| --- | --- | --- |
| Macanna Apple Silicon (M1, M2, M3, agus an MacBook Neo) | Ó macOS, taobh le macOS | Féach [Omarchy do Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macanna Intel | ISO x86 | Tagann sé in áit macOS. Féach [Macanna Intel](05-mac-support.md#intel-macs) |
| Ríomhairí glúine NVIDIA RTX Spark | ISO ARM | Féach [thíos](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Féach [thíos](#nvidia-dgx-spark) |
| Ríomhairí glúine Snapdragon | ISO Snapdragon | Féach [thíos](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth agus taispeántais suas le 1440p |

### Ríomhairí glúine NVIDIA RTX Spark

Tá tacaíocht iomlán ag an ASUS ProArt P14 agus ag an Dell XPS 16 Creator Edition. Suiteáil leis an ISO ARM, mar atá in [Omarchy a Shuiteáil](02-getting-started.md). Táimid ag obair ar mheaisíní RTX Spark ó MSI, Lenovo, agus HP a dheimhniú go luath freisin.

Nuashonraigh firmware an ríomhaire glúine ar dtús: ar firmware réamheisiúna ní féidir leis an GPU NVIDIA tosú, agus tarraingíonn an próiseálaí an deasc ina ionad sin.

### NVIDIA DGX Spark

Ritheann an DGX Spark deasc iomlán Omarchy, mar sin is féidir leis a bheith mar do ríomhaire laethúil chomh maith le bosca do [samhlacha áitiúla](32-ai.md#local-models). Suiteáil leis an ISO ARM. Tá fionraí agus geimhriú múchta ar an meaisín seo, féach [cumhacht, codladh agus geimhriú](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Ríomhairí glúine Snapdragon

Suiteáil leis an ISO Snapdragon. Suiteálann Omarchy an firmware fuaime, ceallraí, agus grafaicí do do mhúnla, mar sin oibríonn sé fiú ar mheaisín nach raibh Windows riamh air.

Is iad na príomhroghanna ná an **ASUS Zenbook A14** agus an **Zenbook A16**, agus an **Lenovo Yoga Slim 7x**. Gach múnla fíoraithe:

| Glúin | Múnlaí |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) agus Zenbook A16; HP OmniBook Ultra 14 agus OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), agus IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" agus 15") agus Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, agus S 16, agus ProArt PZ13; Dell XPS 13 9345 (lena n-áirítear Googlebook) agus Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, agus OmniBook 3 (14-hz0 agus 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, agus IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" agus 15"), Surface Pro 11, agus Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" agus 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Féach [Are We ARM Yet?](https://arewearmyet.com/) le haghaidh tuilleadh eolais.

### Raspberry Pi 4

Ritheann an Raspberry Pi 4 Model B Omarchy ón ISO ARM, le Bluetooth agus taispeántais suas le 1440p.

## Meaisíní fíorúla

Ligeann meaisín fíorúil (VM) duit triail a bhaint as Omarchy taobh istigh den chóras oibriúcháin atá á rith agat cheana féin, gan aon rud a shuiteáil ar do dhiosca.

| Cá háit | Conas |
| --- | --- |
| Mac Apple Silicon | Ritheann [Try Omarchy](https://github.com/omacom/try-omarchy) Omarchy i meaisín fíorúil ar aon Mac Apple Silicon le macOS 15 nó níos nuaí, gan aon rud le deighilt nó le suiteáil taobh le macOS |
| VirtualBox | [Is féidir leat Omarchy a rith taobh istigh de sin freisin](https://github.com/omacom/omarchy/discussions/176), ach is dócha nach mbeidh an fheidhmíocht iontach |
| VMware Workstation ar Windows 11 | [Tá Omarchy curtha ar bun taobh istigh de sin freisin](https://github.com/omacom/omarchy/discussions/572) |

Ar Omarchy cheana féin? Ritheann Omamox níos mó meaisíní Omarchy taobh istigh de, rud atá áisiúil chun rud éigin a thriail nó chun ríomhaire dá chuid féin a thabhairt d'agent. Suiteáil é le `omarchy pkg add omamox`, ansin rith `omarchy vm open`.

Is féidir leat triail a bhaint as Omarchy ar PC fíor freisin gan é a shuiteáil: brúigh `Space` ar scáileán fáilte an tsuiteálaí, mar a thuairiscítear in [Omarchy a Shuiteáil](02-getting-started.md).

## Rud éigin eile!

Má tá tú ag iarraidh Omarchy a chur ag rith ar chumraíocht nach bhfuil clúdaithe anseo, bí páirteach sa chainéal #omarchy-on-other ar [Discord an phobail](https://discord.gg/tXFUdasqhY).
