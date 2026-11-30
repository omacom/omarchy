# Pagsisimula

Ini-install ang Omarchy gamit ang isang ISO. Maaari kang pumili sa pagitan ng full-disk install, na sasakop sa buong drive, o free-space install, na maglalagay ng Omarchy sa hindi pa nakalaang espasyo sa isang drive — ganyan ka mag-dual boot kasabay ng Windows o ng isa pang OS (tingnan ang [pag-install para sa dual-boot](50-dual-boot-install.md) — tandaan na kailangan mo munang i-off ang BitLocker sa Windows). Alinman ang piliin, naka-full encryption ang installation bilang default, at buburahin ng full-disk na opsyon ang napiling drive, kaya siguraduhing mag-backup muna bago gumamit ng dati nang drive!

Sa Apple Silicon Mac, mag-i-install ka mula sa macOS sa halip, nang walang ISO o USB stick. Tingnan ang [Omarchy for Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[I-download muna ang Omarchy ISO](https://omarchy.org/), ilagay ito sa isang USB stick (gamitin ang [Rufus](https://rufus.ie/) sa Windows, [balenaEtcher](https://etcher.balena.io/) sa Mac, o [caligula](https://github.com/ifd3f/caligula) sa Linux), at mag-boot mula sa stick.

_Kailangan mong i-off ang Secure Boot at/o TPM sa BIOS. Kailangan mong i-off ang mga ito para ma-install ang Omarchy. Mga scheme ng seguridad ito ng Microsoft na para sa Windows at sa mga Linux distribution na kaugnay ng Microsoft._

Pagkatapos ay sagutin ang mga tanong sa configuration, at kumpirmahin ang mga ito nang ganito:

 ![install-config](images/install-config.webp)

Pagkatapos ay pumili ng drive para sa iyong installation, at maupo na lang at panoorin ang palabas ng installation. Maaari itong matapos sa loob ng wala pang isang minuto sa pinakamabilis na modernong mga makina, pero hindi ito dapat tumagal nang higit sa 5 minuto kahit sa mas lumang computer.

 ![install-done](images/install-done.webp)

Handa ka na ngayong mag-Omarchy!

### Gumamit ng wired o 2.4ghz na keyboard!

Hindi ka hahayaan ng full-disk encryption na maglagay ng password mula sa isang Bluetooth keyboard sa startup. Tulad ng hindi mo magagamit ang isang Bluetooth keyboard para pumasok sa BIOS sa isang PC. Kailangan mo ng keyboard na gumagamit ng 2.4ghz dongle o ng cable (na mas mainam para sa latency kahit paano!). Personal kong gustong-gusto ang [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Pag-install para sa ibang may-ari

Kung nagse-setup ka ng makina para sa ibang tao — isang kapamilya, isang bagong empleyado, isang mamimili — hindi mo dapat sagutin ang mga personal na tanong para sa kanila. Pindutin ang `Ctrl + C` sa pinakaunang screen ng installer (ang pagpili ng keyboard), at aalukin ka ng Omarchy na ihanda ang makina para sa ibang may-ari sa halip. Agad na mai-install ang system, pero lahat ng personal na setup — layout ng keyboard, username, password — ay ipagpapaliban hanggang sa unang pag-boot ng makina. Naka-encrypt pa rin ang drive bilang default, at ang password na pipiliin ng bagong may-ari sa unang pag-boot na iyon ang magiging encryption password din. (Ang makinang nagamit mo na ay maaari ring ibigay nang walang reinstall — tingnan ang [pag-reset ng computer](48-security.md).)

### Mga unattended install

Maaari ring mag-install ang ISO nang buo nang mag-isa — walang keyboard, walang wizard — kapag ibinigay dito ang configuration nito sa isang pangalawang drive. Ganyan ituring ang Omarchy bilang base image para sa mga VM at fleet machine. Tingnan ang [mga unattended install](51-unattended-installs.md).

### Encryption

Palaging ini-install ang Omarchy nang may encryption. Ito ang ligtas at responsableng pagpipilian para sa anumang computer na posibleng mawala o manakaw. Ayaw mong makuha ang iyong data ng sinumang may access sa iyong hardware!

Para sa makinang kailangang mag-boot nang walang tao roon para mag-type ng disk password, tulad ng remote na makina o ng makinang ibinigay mo sa isang agent, i-on na lang ang [Passwordless login](48-security.md#passwordless-login).

### Wika

Nagsasalita ang Omarchy ng 50 wika — ang parehong set ng omarchy.org — at English ang default. Para lumipat, buksan ang menu ng Omarchy at pumunta sa _Pag-setup > Rehiyon > Wika_, o patakbuhin ang `omarchy language <code>` sa isang terminal (`omarchy language list` ang nagpapakita ng mga code). Agad na magpapalit ng wika ang menu, desktop, at sariling mga notification ng Omarchy, at susunod din ang bawat application na bubuksan mo pagkatapos. Ang mga app na nakabukas na ay lilipat kapag ni-restart mo ang mga ito.

Para panatilihin ang wika pero isulat ang mga petsa, oras, numero, pera, unit at laki ng papel sa paraang ginagawa ng ibang rehiyon (English na may mga petsang European at 24-hour clock, halimbawa), pumili ng rehiyon sa ilalim ng _Pag-setup > Rehiyon > Mga Format_, kung saan nagpapakita ng sample ang bawat pagpipilian, o patakbuhin ang `omarchy region formats <code>` (`omarchy region formats list` ang nagpapakita ng mga code). Ibabalik ka ng _Kapareho ng wika_ sa sariling mga format ng wika. Tulad ng pagpapalit ng wika, maaabot nito ang mga app na bubuksan mo pagkatapos.

May dalawang edisyon ang Omarchy. Ang edisyong China ay may mga China mirror ng Omarchy, at mga app na gumagana sa mainland China bilang kapalit ng mga naka-block, kasama ang kanilang mga hotkey; ang global na edisyon ay lahat ng iba pa. Pinipili ng installer ang edisyong China mula sa timezone ng mainland China. Para lumipat, piliin ang _China_ o _Global_ sa ilalim ng _Pag-setup > Rehiyon > Edisyon_, o patakbuhin ang `omarchy region set cn` o `omarchy region set global`. Agad nitong idaragdag ang mga app at hotkey ng edisyon at ia-update ang system mula sa mga mirror nito; susunod ang mga developer tool tulad ng npm, pip at Go pagkatapos ng susunod mong restart. Sa Apple Silicon, nanggagaling pa rin ang mga Asahi package sa GitHub, kaya kailangan maabot ang GitHub para mag-update roon.

### Tulong kung ma-stuck ka

Kung ma-stuck ka, karaniwan kang makakahanap ng taong handang tumulong sa channel na _#omarchy-help_ sa [community Discord](https://omarchy.org/discord).
