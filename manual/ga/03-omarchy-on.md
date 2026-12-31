# Crua-earraí Tacaithe & Meaisíní Fíorúla

Ar PC le próiseálaí Intel nó AMD, suiteálann tú Omarchy leis an x86 ISO mar a thuairiscítear in [Omarchy a Shuiteáil](02-getting-started.md). Clúdaíonn an chaibidil seo gach rud eile: na meaisíní ARM agus na Macanna a dtacaíonn Omarchy leo, conas é a thriail i meaisín fíorúil, agus na tionscadail phobail a thugann níos faide é.

## Meaisíní tacaithe

| Meaisín | Conas a shuiteáil | Nótaí |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, agus an MacBook Neo) | Ó macOS, in aice le macOS | Féach [Omarchy do Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | Tagann sé in áit macOS. Féach [Intel Macs](05-mac-support.md#intel-macs) |
| Ríomhairí glúine NVIDIA RTX Spark | ARM ISO | Féach [thíos](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Féach [thíos](#nvidia-dgx-spark) |
| Ríomhairí glúine Snapdragon | Snapdragon ISO | Féach [thíos](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth agus taispeántais suas go 1440p |

### NVIDIA RTX Spark laptops

Tá tacaíocht iomlán ag an ASUS ProArt P14 agus ag an Dell XPS 16 Creator Edition. Suiteáil leis an ARM ISO, mar atá in [Omarchy a Shuiteáil](02-getting-started.md).

Nuashonraigh firmware an ríomhaire glúine ar dtús: ar firmware réamhscaoilte ní féidir leis an NVIDIA GPU tosú, agus tarraingíonn an próiseálaí an deasc ina áit.

### NVIDIA DGX Spark

Ritheann an DGX Spark deasc iomlán Omarchy, mar sin is féidir leis a bheith mar do ríomhaire laethúil chomh maith le bosca do [mhúnlaí áitiúla](32-ai.md#local-models). Suiteáil leis an ARM ISO. Tá fionraí agus geimhriú múchta ar an meaisín seo, féach [cumhacht, codladh agus geimhriú](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

Suiteáil leis an Snapdragon ISO. Suiteálann Omarchy an firmware fuaime, ceallraí agus grafaicí do do mhúnla, mar sin oibríonn sé fiú ar mheaisín nach raibh Windows air riamh.

Is iad na príomhroghanna ná an **ASUS Zenbook A14** agus an **Zenbook A16**, agus an **Lenovo Yoga Slim 7x** díreach taobh thiar díobh. Gach múnla fíoraithe:

| Glúin | Múnlaí |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) agus Zenbook A16; HP OmniBook Ultra 14 agus OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), agus IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" agus 15") agus Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, agus S 16, agus ProArt PZ13; Dell XPS 13 9345 (lena n-áirítear Googlebook) agus Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, agus OmniBook 3 (14-hz0 agus 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, agus IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" agus 15"), Surface Pro 11, agus Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" agus 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Féach [Are We ARM Yet?](https://arewearmyet.com/) le haghaidh tuilleadh eolais.

### Raspberry Pi 4

Ritheann an Raspberry Pi 4 Model B Omarchy ón ARM ISO, le Bluetooth agus taispeántais suas go 1440p.

## Meaisíní fíorúla

Ligeann meaisín fíorúil (VM) duit Omarchy a thriail taobh istigh den chóras oibriúcháin atá á rith agat cheana, gan aon rud a shuiteáil ar do dhiosca.

| Cá háit | Conas |
| --- | --- |
| Apple Silicon Mac | Ritheann [Bain triail as Omarchy](https://github.com/omacom/try-omarchy) Omarchy i meaisín fíorúil ar aon Apple Silicon Mac le macOS 15 nó níos nuaí, gan aon rud le deighilt ná le suiteáil taobh le macOS |
| VirtualBox | [Is féidir leat Omarchy a rith taobh istigh de sin freisin](https://github.com/omacom/omarchy/discussions/176), ach is dócha nach mbeidh an fheidhmíocht iontach |
| VMware Workstation ar Windows 11 | [Tá Omarchy socraithe taobh istigh de sin freisin](https://github.com/omacom/omarchy/discussions/572) |

Is féidir leat Omarchy a thriail ar PC fíor freisin gan é a shuiteáil: brúigh `Space` ar scáileán fáilte an tsuiteálaí, mar a thuairiscítear in [Omarchy a Shuiteáil](02-getting-started.md).

## Tionscadail phobail

Déanann baill den phobal iad seo, ní Omarchy féin.

### Steam Deck

Ritheann an Steam Deck ar Arch, rud a chiallaíonn gur féidir leat Omarchy a rith ar do Steam Deck. Tá [script socraithe iomlán agus míniú ar conas é a dhéanamh](https://github.com/aorumbayev/deckarchy) ag Altynbek Orumbayev. Nach iontach an rud é sin!

### NixOS

Is é Omarchy i ndáiríre Arch + Hyprland, ach tá [croílár an tsocraithe aistrithe go NixOS](https://github.com/henrysipp/omarchy-nix) ag Henry Sipp. Mar sin má tá tú tar éis titim go hiomlán le Nix, is pointe tosaigh maith é seo. B'fhéidir go bhfanfaidh sé cothrom le dáta leis na hathruithe is déanaí in Omarchy nó nach bhfanfaidh, ach tá sé sách fionnuar mar sin féin!

## Rud éigin eile!

Má tá tú ag iarraidh Omarchy a chur ag rith ar chumraíocht nach bhfuil clúdaithe anseo, bí páirteach sa chainéal #omarchy-on-other ar [Discord an phobail](https://discord.gg/tXFUdasqhY).
