# Crua-earraí Tacaithe & Meaisíní Fíorúla

Ar ríomhaire le próiseálaí Intel nó AMD, suiteálann tú Omarchy leis an ISO x86 mar a thuairiscítear in [Omarchy a Shuiteáil](02-getting-started.md). Clúdaíonn an chaibidil seo gach rud eile: na meaisíní ARM agus na Macanna a dtacaíonn Omarchy leo, conas é a thriail i meaisín fíorúil, agus na tionscadail phobail a thugann níos faide é.

## Meaisíní tacaithe

| Meaisín | Conas a shuiteáil | Nótaí |
| --- | --- | --- |
| Macanna Apple Silicon (M1, M2, M3, agus an MacBook Neo) | Ó macOS, in aice le macOS | Féach [Omarchy do Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Macanna Intel | ISO x86 | Tagann sé in áit macOS. Féach [Macanna Intel](05-mac-support.md#intel-macs) |
| Ríomhairí glúine NVIDIA RTX Spark | ISO ARM | Féach [thíos](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Féach [thíos](#nvidia-dgx-spark) |
| Ríomhairí glúine Snapdragon | ISO Snapdragon | Féach [thíos](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth agus taispeántais suas le 1440p |

### Ríomhairí glúine NVIDIA RTX Spark

Tacaítear go hiomlán leis an ASUS ProArt P14 agus leis an Dell XPS 16 Creator Edition. Suiteáil leis an ISO ARM é, mar atá in [Omarchy a Shuiteáil](02-getting-started.md).

Nuashonraigh firmware an ríomhaire ghlúine ar dtús: ar firmware réamheisiúna ní féidir leis an NVIDIA GPU tosú, agus tarraingíonn an próiseálaí an deasc ina áit.

### NVIDIA DGX Spark

Ritheann an DGX Spark deasc iomlán Omarchy, mar sin is féidir leis a bheith i do ríomhaire laethúil chomh maith le bosca do [mhúnlaí áitiúla](32-ai.md#local-models). Suiteáil leis an ISO ARM é. Tá fionraí agus codladh geimhridh múchta ar an meaisín seo, féach [cumhacht, codladh agus codladh geimhridh](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Ríomhairí glúine Snapdragon

Suiteáil leis an ISO Snapdragon é. Suiteálann Omarchy firmware fuaime, ceallra agus grafaicí do do mhúnla, mar sin oibríonn sé fiú ar mheaisín nár bhí Windows air riamh.

| Cé chomh maith | Múnlaí |
| --- | --- |
| An tacaíocht is fearr | ASUS Zenbook A14 agus Zenbook A16 |
| Díreach ina ndiaidh | Lenovo Yoga Slim 7x |
| Oibríonn siad freisin | ASUS Zenbook 14, Vivobook S 15 agus S 16, agus ProArt PZ13; Lenovo IdeaPad Slim 5x agus IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, agus Surface Pro 11; HP OmniBook X 14 agus OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Féach [Are We ARM Yet?](https://arewearmyet.com/) le haghaidh tuilleadh eolais.

### Raspberry Pi 4

Ritheann an Raspberry Pi 4 Model B Omarchy ón ISO ARM, le Bluetooth agus taispeántais suas le 1440p.

## Meaisíní fíorúla

Ligeann meaisín fíorúil (VM) duit Omarchy a thriail taobh istigh den chóras oibriúcháin atá in úsáid agat cheana, gan aon rud a shuiteáil ar do dhiosca.

| Cá háit | Conas |
| --- | --- |
| Mac Apple Silicon | [Bain triail as Omarchy](https://github.com/omacom/try-omarchy) a ritheann Omarchy i meaisín fíorúil ar aon Mac Apple Silicon le macOS 15 nó níos nuaí, gan aon rud le deighilt ná le suiteáil taobh le macOS |
| VirtualBox | [Is féidir leat Omarchy a rith taobh istigh de sin freisin](https://github.com/omacom/omarchy/discussions/176), ach is dócha nach mbeidh an fheidhmíocht iontach |
| VMware Workstation ar Windows 11 | [Cuireadh Omarchy ar bun taobh istigh de sin freisin](https://github.com/omacom/omarchy/discussions/572) |

Is féidir leat Omarchy a thriail ar fhíor-ríomhaire freisin gan é a shuiteáil: brúigh `Space` ar scáileán fáilte an tsuiteálaí, mar a thuairiscítear in [Omarchy a Shuiteáil](02-getting-started.md).

## Tionscadail phobail

Baill den phobal a dhéanann iad seo, ní Omarchy féin.

### Steam Deck

Ritheann an Steam Deck ar Arch, rud a chiallaíonn gur féidir leat Omarchy a rith ar do Steam Deck. Tá [script iomlán socraithe agus míniú ar conas é a dhéanamh](https://github.com/aorumbayev/deckarchy) ag Altynbek Orumbayev. Nach iontach an rud é sin!

### NixOS

Is é Omarchy i ndáiríre Arch + Hyprland, ach tá [croílár an tsocraithe aistrithe go NixOS](https://github.com/henrysipp/omarchy-nix) ag Henry Sipp. Mar sin má tá tú nix-pilled, seo pointe tosaigh maith. B'fhéidir go bhfanfaidh sé cothrom le dáta leis na hathruithe is déanaí in Omarchy nó nach bhfanfaidh, ach tá sé sách fionnuar mar sin féin!

## Rud éigin eile!

Má tá tú ag iarraidh Omarchy a chur ag rith ar chumraíocht nach gclúdaítear anseo, bí páirteach sa chainéal #omarchy-on-other ar [Discord an phobail](https://discord.gg/tXFUdasqhY).
