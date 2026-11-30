# Pagsisimula

Ini-install ang Omarchy gamit ang isang ISO. Maaari kang pumili sa pagitan ng full-disk install, na umaangkin sa buong drive, o ng free-space install, na naglalagay sa Omarchy sa hindi pa nakalaang espasyo sa isang drive — ganyan ka mag-dual boot kasama ng Windows o ng ibang OS (tingnan ang [install para sa dual-boot](50-dual-boot-install.md) — tandaan na kailangan mo munang i-off ang BitLocker sa Windows). Alinman dito, naka-full encryption ang installation bilang default, at buburahin ng opsyong full-disk ang napiling drive, kaya siguraduhing mag-backup muna bago gumamit ng dati nang drive!

Sa Apple Silicon Mac, mag-i-install ka mula sa macOS sa halip, nang walang ISO o USB stick. Tingnan ang [Omarchy para sa Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[I-download muna ang Omarchy ISO](https://omarchy.org/), ilagay ito sa isang USB stick (gamitin ang [Rufus](https://rufus.ie/) sa Windows, [balenaEtcher](https://etcher.balena.io/) sa Mac, o [caligula](https://github.com/ifd3f/caligula) sa Linux), at mag-boot mula sa stick.

_Kailangan mong i-off ang Secure Boot at/o TPM sa BIOS. Kailangan mong i-off ang mga ito para ma-install mo ang Omarchy. Mga scheme ng seguridad ito ng Microsoft na para sa Windows at sa mga Linux distribution na kaakibat ng Microsoft._

Pagkatapos, sagutin ang mga tanong sa configuration, at kumpirmahin ang mga ito nang ganito:

 ![install-config](images/install-config.webp)

Pagkatapos, pumili ng drive para sa iyong installation, at maupo na lang at panoorin ang palabas ng installation. Kaya itong matapos sa loob ng wala pang isang minuto sa pinakamabilis na mga modernong makina, pero hindi ito dapat tumagal nang higit sa 5 minuto kahit sa mas lumang computer.

 ![install-done](images/install-done.webp)

Handa ka nang mag-Omarchy!

### Gumamit ng wired o 2.4ghz na keyboard!

Hindi ka papayagan ng full-disk encryption na maglagay ng password mula sa Bluetooth keyboard sa startup. Katulad ng hindi mo magagamit ang Bluetooth keyboard para pumasok sa BIOS sa isang PC. Kakailanganin mo ng keyboard na gumagamit ng 2.4ghz dongle o ng cable (na mas maganda rin naman para sa latency!). Personal kong gustong-gusto ang [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Pag-install para sa ibang may-ari

Kung nagse-setup ka ng makina para sa ibang tao — isang kapamilya, isang bagong empleyado, isang mamimili — hindi mo dapat sagutin ang mga personal na tanong para sa kanila. Pindutin ang `Ctrl + C` sa pinakaunang screen ng installer (ang pagpili ng keyboard), at aalukin ka ng Omarchy na ihanda na lang ang makina para sa ibang may-ari. Agad na mai-install ang system, pero ipagpapaliban ang lahat ng personal na setup — layout ng keyboard, username, password — hanggang sa unang mag-boot ang makina. Naka-encrypt pa rin ang drive bilang default, at ang password na pipiliin ng bagong may-ari sa unang boot na iyon ang magiging password din para sa encryption. (Ang makinang nagamit mo na ay maaari ring ipasa nang hindi nagre-reinstall — tingnan ang [pag-reset ng computer](48-security.md).)

### Mga unattended install

Kaya ring mag-install ng ISO nang tuluyan sa sarili nito — walang keyboard, walang wizard — kapag binigyan ito ng configuration nito sa pangalawang drive. Iyan ang paraan para ituring ang Omarchy bilang base image para sa mga VM at mga fleet machine. Tingnan ang [mga unattended install](51-unattended-installs.md).

### Encryption

Palaging ini-install ang Omarchy nang may encryption. Ito ang ligtas at responsableng pagpipilian para sa anumang computer na posibleng mawala o manakaw. Ayaw mong makuha ang iyong data ng sinumang may access sa iyong hardware!

Para sa makinang kailangang mag-boot nang walang sinumang naroon para i-type ang password ng disk, tulad ng remote na makina o ng makinang ipinasa mo sa isang agent, i-on mo na lang sa halip ang [Login na walang password](48-security.md#passwordless-login).

### Wika

Nagsasalita ang Omarchy ng 50 wika — ang parehong set ng sa omarchy.org — at English ang default. Para lumipat, buksan ang menu ng Omarchy at pumunta sa _Setup > Rehiyon > Wika_, o patakbuhin ang `omarchy language <code>` sa isang terminal (`omarchy language list` ang nagpapakita ng mga code). Agad na nagbabago ng wika ang menu, desktop, at ang sariling mga notification ng Omarchy, at susunod din ang bawat application na bubuksan mo pagkatapos. Ang mga app na bukas na ay lilipat kapag ni-restart mo ang mga ito.

Para panatilihin ang wika pero isulat ang mga petsa, oras, numero, pera, unit at laki ng papel sa paraang ginagawa ng ibang rehiyon (halimbawa, English na may mga petsang European at 24-hour clock), pumili ng rehiyon sa ilalim ng _Setup > Rehiyon > Mga Format_, kung saan nagpapakita ng halimbawa ang bawat pagpipilian, o patakbuhin ang `omarchy region formats <code>` (`omarchy region formats list` ang nagpapakita ng mga code). Ibabalik ka ng _Pareho sa wika_ sa sariling mga format ng wika. Tulad ng pagpapalit ng wika, maaabot nito ang mga app na bubuksan mo pagkatapos.

### Tulong kung maipit ka

Kung maipit ka, karaniwan kang makakahanap ng taong handang tumulong sa channel na _#omarchy-help_ sa [Discord ng komunidad](https://omarchy.org/discord).
