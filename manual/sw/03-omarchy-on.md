# Vifaa Vinavyotumika na Mashine Pepe

Kwenye PC yenye kichakataji cha Intel au AMD, unasakinisha Omarchy kwa ISO ya x86 kama ilivyoelezwa katika [Kusakinisha Omarchy](02-getting-started.md). Sura hii inashughulikia kila kitu kingine: mashine za ARM na Mac ambazo Omarchy inazitumia, jinsi ya kuijaribu kwenye mashine pepe, na miradi ya jamii inayoendeleza zaidi.

## Mashine zinazotumika

| Mashine | Jinsi ya kusakinisha | Maelezo |
| --- | --- | --- |
| Mac za Apple Silicon (M1, M2, M3, na MacBook Neo) | Kutoka macOS, kando ya macOS | Tazama [Omarchy kwa Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac za Intel | ISO ya x86 | Inachukua nafasi ya macOS. Tazama [Mac za Intel](05-mac-support.md#intel-macs) |
| Laptop za NVIDIA RTX Spark | ISO ya ARM | Tazama [hapo chini](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ya ARM | Tazama [hapo chini](#nvidia-dgx-spark) |
| Laptop za Snapdragon | ISO ya Snapdragon | Tazama [hapo chini](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ya ARM | Bluetooth na skrini hadi 1440p |

### Laptop za NVIDIA RTX Spark

ASUS ProArt P14 na Dell XPS 16 Creator Edition zinatumika kikamilifu. Sakinisha kwa ISO ya ARM, kama ilivyo katika [Kusakinisha Omarchy](02-getting-started.md).

Sasisha kwanza programu dhibiti ya laptop: kwenye programu dhibiti ya kabla ya kutolewa rasmi, GPU ya NVIDIA haiwezi kuwaka, na eneo-kazi huchorwa na kichakataji badala yake.

### NVIDIA DGX Spark

DGX Spark inaendesha eneo-kazi kamili la Omarchy, kwa hiyo inaweza kuwa kompyuta yako ya kila siku pamoja na kifaa cha [miundo ya ndani](32-ai.md#local-models). Sakinisha kwa ISO ya ARM. Kusimamisha kwa muda na kulaza kabisa vimezimwa kwenye mashine hii, tazama [nguvu, usingizi na kulaza kabisa](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptop za Snapdragon

Sakinisha kwa ISO ya Snapdragon. Omarchy husakinisha programu dhibiti ya sauti, betri, na michoro kwa modeli yako, kwa hiyo inafanya kazi hata kwenye mashine ambayo haijawahi kuwa na Windows.

Chaguo bora zaidi ni **ASUS Zenbook A14** na **Zenbook A16**, huku **Lenovo Yoga Slim 7x** ikifuata kwa karibu. Modeli zote zilizothibitishwa:

| Kizazi | Modeli |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) na Zenbook A16; HP OmniBook Ultra 14 na OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 na Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" na 15") na Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, na S 16, na ProArt PZ13; Dell XPS 13 9345 (ikiwemo Googlebook) na Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, na OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x, na IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" na 15"), Surface Pro 11, na Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" na 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Tazama [Are We ARM Yet?](https://arewearmyet.com/) kwa maelezo zaidi.

### Raspberry Pi 4

Raspberry Pi 4 Model B inaendesha Omarchy kutoka ISO ya ARM, ikiwa na Bluetooth na skrini hadi 1440p.

## Mashine pepe

Mashine pepe (VM) hukuruhusu kujaribu Omarchy ndani ya mfumo wa uendeshaji unaoutumia tayari, bila kusakinisha chochote kwenye diski yako.

| Wapi | Jinsi gani |
| --- | --- |
| Mac ya Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) inaendesha Omarchy kwenye mashine pepe kwenye Mac yoyote ya Apple Silicon yenye macOS 15 au mpya zaidi, bila chochote cha kugawa au kusakinisha kando ya macOS |
| VirtualBox | [Unaweza kuendesha Omarchy ndani yake pia](https://github.com/omacom/omarchy/discussions/176), lakini utendaji huenda usiwe mzuri sana |
| VMware Workstation kwenye Windows 11 | [Omarchy pia imewekwa ndani yake](https://github.com/omacom/omarchy/discussions/572) |

Unaweza pia kujaribu Omarchy kwenye PC halisi bila kuisakinisha: bonyeza `Space` kwenye skrini ya karibu ya kisakinishi, kama ilivyoelezwa katika [Kusakinisha Omarchy](02-getting-started.md).

## Miradi ya jamii

Hii imetengenezwa na wanajamii, si na Omarchy yenyewe.

### Steam Deck

Steam Deck inaendeshwa na Arch, maana yake unaweza kuendesha Omarchy kwenye Steam Deck yako. Altynbek Orumbayev ana [hati kamili ya usanidi na maelezo ya jinsi ya kufanya hivyo](https://github.com/aorumbayev/deckarchy). Hilo ni jambo zuri kiasi gani!

### NixOS

Omarchy kweli ni Arch + Hyprland, lakini Henry Sipp [amehamisha kiini cha usanidi huo hadi NixOS](https://github.com/henrysipp/omarchy-nix). Kwa hiyo kama umeshavutika na Nix, hapa ni mahali pazuri pa kuanzia. Huenda ikaendelea au isiendelee kuwa ya kisasa na mabadiliko ya hivi karibuni ya Omarchy, lakini bado ni nzuri kabisa!

## Kitu kingine!

Kama unajaribu kuifanya Omarchy ifanye kazi kwenye usanidi ambao haujashughulikiwa hapa, jiunge na chaneli ya #omarchy-on-other kwenye [Discord ya jamii](https://discord.gg/tXFUdasqhY).
