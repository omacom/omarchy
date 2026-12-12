# Vifaa Vinavyotumika na Mashine Pepe

Kwenye PC yenye kichakataji cha Intel au AMD, unasakinisha Omarchy kwa ISO ya x86 kama ilivyoelezwa katika [Kusakinisha Omarchy](02-getting-started.md). Sura hii inashughulikia kila kitu kingine: mashine za ARM na Mac ambazo Omarchy inazitumia, jinsi ya kuijaribu katika mashine pepe, na miradi ya jamii inayoendeleza zaidi.

## Mashine zinazotumika

| Mashine | Jinsi ya kusakinisha | Maelezo |
| --- | --- | --- |
| Mac za Apple Silicon (M1, M2, M3, na MacBook Neo) | Kutoka macOS, kando ya macOS | Tazama [Omarchy kwa Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Mac za Intel | ISO ya x86 | Inachukua nafasi ya macOS. Tazama [Mac za Intel](05-mac-support.md#intel-macs) |
| Kompyuta mpakato za NVIDIA RTX Spark | ISO ya ARM | Tazama [hapa chini](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ya ARM | Tazama [hapa chini](#nvidia-dgx-spark) |
| Kompyuta mpakato za Snapdragon | ISO ya Snapdragon | Tazama [hapa chini](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ya ARM | Bluetooth na skrini hadi 1440p |

### Kompyuta mpakato za NVIDIA RTX Spark

ASUS ProArt P14 na Dell XPS 16 Creator Edition zinatumika kikamilifu. Sakinisha kwa ISO ya ARM, kama ilivyo katika [Kusakinisha Omarchy](02-getting-started.md).

Kwanza sasisha programu dhibiti ya kompyuta mpakato: kwenye programu dhibiti ya kabla ya kutolewa rasmi, GPU ya NVIDIA haiwezi kuwaka, na eneo-kazi huchorwa na kichakataji badala yake.

### NVIDIA DGX Spark

DGX Spark inaendesha eneo-kazi kamili la Omarchy, kwa hiyo inaweza kuwa kompyuta yako ya kila siku na pia kifaa cha [miundo ya ndani](32-ai.md#local-models). Sakinisha kwa ISO ya ARM. Kusitisha na kulaza vimezimwa kwenye mashine hii, tazama [nishati, usingizi na kulaza](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Kompyuta mpakato za Snapdragon

Sakinisha kwa ISO ya Snapdragon. Omarchy inasakinisha programu dhibiti ya sauti, betri, na michoro kwa muundo wako, kwa hiyo inafanya kazi hata kwenye mashine ambayo haijawahi kuwa na Windows.

| Inatumika kwa kiwango gani | Miundo |
| --- | --- |
| Zinazotumika vizuri zaidi | ASUS Zenbook A14 na Zenbook A16 |
| Zinazofuata kwa karibu | Lenovo Yoga Slim 7x |
| Pia zinafanya kazi | ASUS Zenbook 14, Vivobook S 15 na S 16, na ProArt PZ13; Lenovo IdeaPad Slim 5x na IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, na Surface Pro 11; HP OmniBook X 14 na OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Tazama [Are We ARM Yet?](https://arewearmyet.com/) kwa maelezo zaidi.

### Raspberry Pi 4

Raspberry Pi 4 Model B inaendesha Omarchy kutoka ISO ya ARM, ikiwa na Bluetooth na skrini hadi 1440p.

## Mashine pepe

Mashine pepe (VM) inakuwezesha kujaribu Omarchy ndani ya mfumo wa uendeshaji ambao tayari unautumia, bila kusakinisha chochote kwenye diski yako.

| Wapi | Jinsi gani |
| --- | --- |
| Mac ya Apple Silicon | [Try Omarchy](https://github.com/omacom/try-omarchy) inaendesha Omarchy katika mashine pepe kwenye Mac yoyote ya Apple Silicon yenye macOS 15 au mpya zaidi, bila chochote cha kugawanya au kusakinisha kando ya macOS |
| VirtualBox | [Unaweza pia kuendesha Omarchy ndani yake](https://github.com/omacom/omarchy/discussions/176), lakini huenda utendaji usiwe mzuri sana |
| VMware Workstation kwenye Windows 11 | [Omarchy pia imewekwa ndani yake](https://github.com/omacom/omarchy/discussions/572) |

Unaweza pia kujaribu Omarchy kwenye PC halisi bila kuisakinisha: bonyeza `Space` kwenye skrini ya kukaribisha ya kisakinishaji, kama ilivyoelezwa katika [Kusakinisha Omarchy](02-getting-started.md).

## Miradi ya jamii

Hii imetengenezwa na wanajamii, si na Omarchy yenyewe.

### Steam Deck

Steam Deck inaendeshwa kwenye Arch, maana yake unaweza kuendesha Omarchy kwenye Steam Deck yako. Altynbek Orumbayev ana [hati kamili ya usanidi na maelezo kuhusu jinsi ya kufanya hivyo](https://github.com/aorumbayev/deckarchy). Ni poa sana!

### NixOS

Omarchy kwa kweli ni Arch + Hyprland, lakini Henry Sipp [amehamisha kiini cha usanidi huo hadi NixOS](https://github.com/henrysipp/omarchy-nix). Kwa hiyo kama umemezeshwa nix, hapa ni mahali pazuri pa kuanzia. Huenda ikaendelea au isiendelee kusasishwa kulingana na mabadiliko ya hivi punde ya Omarchy, lakini bado ni poa sana hata hivyo!

## Kitu kingine!

Kama unajaribu kufanya Omarchy ifanye kazi kwenye usanidi ambao haujashughulikiwa hapa, jiunge na chaneli ya #omarchy-on-other kwenye [Discord ya jamii](https://discord.gg/tXFUdasqhY).
