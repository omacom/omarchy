# Mga Update

Pinapanatiling up to date ang Omarchy at ang iyong mga package sa pamamagitan ng _Update > Omarchy_ sa menu ng Omarchy (`Super + Space`).

Naka-install mismo ang Omarchy bilang mga regular na pacman package mula sa [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs), kaya nag-i-install ang isang update ng [pinakabagong release ng Omarchy](https://github.com/omacom/omarchy/releases), pinapatakbo ang anumang nakabinbing migration para mai-sync ang iyong system sa pinakabago, at ina-update ang lahat ng system package mula sa [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) at [AUR](https://aur.archlinux.org/) (kung may na-install kang anumang AUR package).

Kapag may mga bagong release, may lalabas na icon na bilog na arrow sa kanan ng iyong orasan. I-click ito at magsisimula ang proseso ng pag-update.

![update-available](images/update-available.webp)

### Apat na channel

Ina-update ang Omarchy sa apat na channel: stable, RC, edge, at dev. Nagsisimula ang mga bagong installation sa stable channel (edge sa Apple Silicon, kung saan maaari mong piliin ang stable sa ilalim ng _Update > Channel_), na sumusubaybay sa [mga opisyal na release](https://github.com/omacom/omarchy/releases/), pati na rin sa [stable na Omarchy Arch mirror](https://github.com/omacom-io/omarchy-mirror) na isang buwang nahuhuli sa pinakabago, para mahuli namin ang anumang bagong incompatibility na nangangailangan ng mga pagbabago sa config bago pa man ito magdulot ng problema sa mga tao.

Pero kung gusto mong tumulong sa pagtukoy sa mga potensyal na isyung iyon, maaari kang gumamit ng edge channel. Panatilihin nitong sumusubaybay ang iyong mga Omarchy package sa pinakabagong development build, at hahayaan kang mag-update sa pinakabagong mga Arch package sa sandaling maging available ang mga ito. Gawin mo lang ito kung may karanasan ka na sa Linux, at marunong kang mag-recover ng system na nagkaproblema.

Bago ang anumang bagong major release, magsasagawa kami ng panghuling validation gamit ang RC channel. Kung interesado kang tumulong sa panghuling pag-polish, makisama ka sa #omarchy-release-candidates sa Discord.

Panghuli, nariyan ang dev channel, na direktang nagli-link ng Omarchy sa isang git checkout ng source code sa `~/omarchy`, kasama ang mga edge package. Gamitin mo lang ang channel na ito kung isa kang bihasang user ng Linux, direktang nagtatrabaho sa Omarchy, at handang tiisin ang pagkasira.

Maaari kang lumipat sa pagitan ng mga channel gamit ang _Update > Channel_ mula sa menu ng Omarchy (o `omarchy channel set <stable|rc|edge|dev>` sa terminal, kasama ang `omarchy channel current` para makita kung nasaan ka).

### Pagpapalit ng mga kernel

Nagbo-boot ang Omarchy gamit ang sarili nitong `linux-omarchy` kernel, pero maaari kang magpanatili ng iba pang naka-install katabi nito, tulad ng stock na Arch `linux` kernel o isang experimental build na sinusubukan mo. Kapag higit sa isa ang mga ito, inililista sila ng _Update > Kernel_ sa menu ng Omarchy na may check sa tabi ng nagbo-boot bilang default. Pumili ng iba, ilagay ang iyong password nang isang beses, at magbo-boot ito pagkatapos ng susunod na restart. Mananatili ang iba pang kernel sa boot menu, kaya maaari ka pa ring pumili nang mano-mano kung magbibigay sa iyo ng problema ang bagong default. Sa terminal, `omarchy kernel` ito para makita ang kasalukuyang default, `omarchy kernel list` para sa kung ano ang naka-install, at `omarchy kernel set <kernel>` para lumipat.

### Mga update sa firmware

Hindi lang ang iyong mga package ang naluluma. Maraming laptop at peripheral ang nagpapadala ng BIOS, SSD, at dock firmware sa pamamagitan ng Linux Vendor Firmware Service, at kukunin at i-install ng _Update > Firmware_ sa menu ng Omarchy ang anumang naghihintay para sa iyong hardware. Ini-install nito ang `fwupd` sa unang beses na patakbuhin mo ito. Maraming firmware ang maaari lang isulat habang nagre-reboot, kaya huwag magulat kung hilingin sa iyo na mag-reboot.

Kapag kailangan mong baguhin ang isang setting sa mismong BIOS, pindutin nang matagal ang `Alt` sa system menu (`Super + Escape`) at magiging _Reboot to BIOS_ ang _Reboot_, na direktang magre-restart papunta sa firmware setup nang hindi mo na kailangang abangan ang tamang key sa pag-boot. Mula sa terminal, `omarchy system firmware` ito.

### Babala tungkol sa direktang mga update gamit ang pacman/yay

Kung pamilyar ka na sa Arch, maaaring matukso kang patakbuhin na lang mismo ang `pacman -Syu` o `yay -Syu`, pero kung gagawin mo iyon, makakaligtaan mo ang snapshot, mga migration, at mga update sa configuration na pinapatakbo ng Omarchy kasama ng mga bagong package. Kaya ihihinto talaga ng Omarchy ang isang direktang system upgrade at ituturo ka sa `omarchy update` sa halip. (Kung talagang alam mo ang ginagawa mo, sasabihin sa iyo ng guard kung paano ito i-bypass para sa isang transaksyon.)

### Pag-rollback ng mga masamang update

Kung magkaproblema ka man pagkatapos mag-update, maaari mong i-rollback ang iyong system sa snapshot na kinuha bago ang update. Sa mga bagong install, piliin ang _System > Snapshots_ sa menu ng Omarchy, o pindutin nang matagal ang `Space` habang nagsisimula ang machine, at piliin ang snapshot mula bago ang update. Sa mga mas lumang install na nagbo-boot gamit ang Limine, pindutin ang anumang key habang nagsisimula ang Limine at piliin ang snapshot doon. Tingnan ang [mga snapshot ng system](47-system-snapshots.md) para gawing muli ang isang snapshot bilang iyong system.

![bootloader](images/bootloader.webp)

Kung sakaling nasira ang iyong mga configuration file, maaari ka ring magsagawa ng reinstall ng Omarchy gamit ang `omarchy reinstall` sa terminal. Muling i-install nito ang lahat ng default na Omarchy package, ilalagay ka sa stable (edge sa Apple Silicon) at ida-downgrade ang anumang package na masyadong bago, at ire-reset ang lahat ng configuration file. Tandaan na mapapatungan ang lahat ng pagbabagong ginawa mo sa user config sa mga default ng Omarchy kapag ginawa mo ito!
