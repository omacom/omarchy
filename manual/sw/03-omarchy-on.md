# Vifaa Vinavyotumika na Mashine Pepe

Kwenye PC yenye kichakataji cha Intel au AMD, unasakinisha Omarchy kwa kutumia x86 ISO kama ilivyoelezwa katika [Kusakinisha Omarchy](02-getting-started.md). Sura hii inaeleza kila kitu kingine: mashine za ARM na Mac ambazo Omarchy inazitumia, na jinsi ya kuijaribu kwenye mashine pepe.

## Mashine zinazotumika

| Mashine | Jinsi ya kusakinisha | Vidokezo |
| --- | --- | --- |
| Mac za Apple Silicon (M1, M2, M3, na MacBook Neo) | Kutoka macOS, kando ya macOS | Tazama [Omarchy kwa Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac za Intel | x86 ISO | Inachukua nafasi ya macOS. Tazama [Mac za Intel](05-mac-support.md#intel-macs) |
| Laptop za NVIDIA RTX Spark | ARM ISO | Tazama [hapa chini](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Tazama [hapa chini](#nvidia-dgx-spark) |
| Laptop za Snapdragon | Snapdragon ISO | Tazama [hapa chini](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth na skrini hadi 1440p |

### Laptop za NVIDIA RTX Spark

ASUS ProArt P14 na Dell XPS 16 Creator Edition zinatumika kikamilifu. Sakinisha kwa kutumia ARM ISO, kama ilivyo katika [Kusakinisha Omarchy](02-getting-started.md). Tunafanya kazi pia ili mashine za RTX Spark kutoka MSI, Lenovo, na HP zithibitishwe hivi karibuni.

Kwanza sasisha firmware ya laptop: kwenye firmware ya kabla ya kutolewa, NVIDIA GPU haiwezi kuwaka, na eneo-kazi huchorwa na kichakataji badala yake.

### NVIDIA DGX Spark

DGX Spark inaendesha eneo-kazi kamili la Omarchy, kwa hivyo inaweza kuwa kompyuta yako ya kila siku na pia kifaa cha [modeli za ndani](32-ai.md#local-models). Sakinisha kwa kutumia ARM ISO. Kusimamisha na hibernation zimezimwa kwenye mashine hii, tazama [nishati, usingizi na hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptop za Snapdragon

Sakinisha kwa kutumia Snapdragon ISO. Omarchy husakinisha firmware ya sauti, betri, na michoro kwa modeli yako, kwa hivyo inafanya kazi hata kwenye mashine ambayo haijawahi kuwa na Windows.

Chaguo bora zaidi ni **ASUS Zenbook A14** na **Zenbook A16**, na **Lenovo Yoga Slim 7x**. Modeli zote zilizothibitishwa:

| Kizazi | Modeli |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) and Zenbook A16; HP OmniBook Ultra 14 and OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), and IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" and 15") and Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, and S 16, and ProArt PZ13; Dell XPS 13 9345 (including Googlebook) and Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, and OmniBook 3 (14-hz0 and 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, and IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" and 15"), Surface Pro 11, and Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" and 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Kwa maelezo zaidi, tazama [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

Raspberry Pi 4 Model B inaendesha Omarchy kutoka ARM ISO, ikiwa na Bluetooth na skrini hadi 1440p.

## Mashine pepe

Mashine pepe (VM) hukuwezesha kujaribu Omarchy ndani ya mfumo wa uendeshaji unaoutumia tayari, bila kusakinisha chochote kwenye diski yako.

| Wapi | Jinsi |
| --- | --- |
| Mac ya Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) inaendesha Omarchy kwenye mashine pepe kwenye Mac yoyote ya Apple Silicon yenye macOS 15 au mpya zaidi, bila chochote cha kugawa au kusakinisha kando ya macOS |
| VirtualBox | [Unaweza pia kuendesha Omarchy ndani yake](https://github.com/omacom/omarchy/discussions/176), lakini huenda utendaji usiwe mzuri sana |
| VMware Workstation kwenye Windows 11 | [Omarchy pia imewekwa ndani yake](https://github.com/omacom/omarchy/discussions/572) |

Tayari unatumia Omarchy? Omamox inaendesha mashine zaidi za Omarchy ndani yake, jambo ambalo ni muhimu kwa kujaribu kitu au kumpa agent kompyuta yake mwenyewe. Isakinishe kwa `omarchy pkg add omamox`, kisha endesha `omarchy vm open`.

Unaweza pia kujaribu Omarchy kwenye PC halisi bila kuisakinisha: bonyeza `Space` kwenye skrini ya kukaribisha ya kisakinishi, kama ilivyoelezwa katika [Kusakinisha Omarchy](02-getting-started.md).

## Kitu kingine!

Ikiwa unajaribu kufanya Omarchy ifanye kazi kwenye usanidi ambao haujaelezwa hapa, jiunge na chaneli ya #omarchy-on-other kwenye [Discord ya jamii](https://discord.gg/tXFUdasqhY).
