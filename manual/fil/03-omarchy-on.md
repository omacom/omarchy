# Sinusuportahang Hardware at Mga Virtual Machine

Sa PC na may Intel o AMD processor, ini-install mo ang Omarchy gamit ang x86 ISO gaya ng inilarawan sa [Pag-install ng Omarchy](02-getting-started.md). Saklaw ng kabanatang ito ang lahat ng iba pa: ang mga ARM machine at Mac na sinusuportahan ng Omarchy, at kung paano ito subukan sa isang virtual machine.

## Mga sinusuportahang makina

| Makina | Paano i-install | Mga tala |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, at ang MacBook Neo) | Mula sa macOS, katabi ng macOS | Tingnan ang [Omarchy para sa Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Macs | x86 ISO | Pinapalitan ang macOS. Tingnan ang [Intel Macs](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark laptops | ARM ISO | Tingnan sa [ibaba](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Tingnan sa [ibaba](#nvidia-dgx-spark) |
| Snapdragon laptops | Snapdragon ISO | Tingnan sa [ibaba](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth at mga display hanggang 1440p |

### NVIDIA RTX Spark laptops

Ganap na sinusuportahan ang ASUS ProArt P14 at ang Dell XPS 16 Creator Edition. I-install gamit ang ARM ISO, gaya ng sa [Pag-install ng Omarchy](02-getting-started.md). Tinatrabaho rin namin na masertipikahan sa lalong madaling panahon ang mga RTX Spark na makina mula sa MSI, Lenovo, at HP.

I-update muna ang firmware ng laptop: sa pre-release na firmware, hindi makakapagsimula ang NVIDIA GPU, at ang processor ang gumuguhit sa desktop sa halip.

### NVIDIA DGX Spark

Pinapatakbo ng DGX Spark ang buong Omarchy desktop, kaya maaari itong maging pang-araw-araw mong computer pati na rin box para sa [mga lokal na modelo](32-ai.md#local-models). I-install gamit ang ARM ISO. Naka-off ang suspend at hibernation sa makinang ito, tingnan ang [power, pagtulog, at hibernation](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon laptops

I-install gamit ang Snapdragon ISO. Ini-install ng Omarchy ang firmware para sa tunog, baterya, at graphics ng modelo mo, kaya gagana ito kahit sa makinang hindi pa nagkaroon ng Windows.

Ang mga pangunahing pinili ay ang **ASUS Zenbook A14** at **Zenbook A16**, at ang **Lenovo Yoga Slim 7x**. Lahat ng beripikadong modelo:

| Henerasyon | Mga modelo |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) and Zenbook A16; HP OmniBook Ultra 14 and OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), and IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" and 15") and Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, and S 16, and ProArt PZ13; Dell XPS 13 9345 (including Googlebook) and Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, and OmniBook 3 (14-hz0 and 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, and IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" and 15"), Surface Pro 11, and Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" and 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Tingnan ang [Are We ARM Yet?](https://arewearmyet.com/) para sa karagdagang impormasyon.

### Raspberry Pi 4

Pinapatakbo ng Raspberry Pi 4 Model B ang Omarchy mula sa ARM ISO, na may Bluetooth at mga display hanggang 1440p.

## Mga virtual machine

Hinahayaan ka ng virtual machine (VM) na subukan ang Omarchy sa loob ng operating system na ginagamit mo na, nang hindi nag-i-install ng kahit ano sa disk mo.

| Saan | Paano |
| --- | --- |
| Apple Silicon Mac | Pinapatakbo ng [Subukan ang Omarchy](https://github.com/omacom/try-omarchy) ang Omarchy sa isang virtual machine sa anumang Apple Silicon Mac na may macOS 15 o mas bago, nang walang kailangang i-partition o i-install katabi ng macOS |
| VirtualBox | [Maaari mo ring patakbuhin ang Omarchy sa loob niyan](https://github.com/omacom/omarchy/discussions/176), pero malamang hindi magiging maganda ang performance |
| VMware Workstation on Windows 11 | [Na-setup na rin ang Omarchy sa loob niyan](https://github.com/omacom/omarchy/discussions/572) |

Nasa Omarchy ka na? Nagpapatakbo ang Omamox ng mas maraming Omarchy na makina sa loob nito, na madaling gamitin para sumubok ng isang bagay o bigyan ang isang agent ng sarili nitong computer. I-install ito gamit ang `omarchy pkg add omamox`, pagkatapos ay patakbuhin ang `omarchy vm open`.

Maaari mo ring subukan ang Omarchy sa isang totoong PC nang hindi ito ini-install: pindutin ang `Space` sa welcome screen ng installer, gaya ng inilarawan sa [Pag-install ng Omarchy](02-getting-started.md).

## May iba pa!

Kung sinusubukan mong paganahin ang Omarchy sa isang configuration na hindi saklaw dito, sumali sa #omarchy-on-other channel sa [Discord ng komunidad](https://discord.gg/tXFUdasqhY).
