# Pagsisimula

Ini-install ang Omarchy gamit ang isang ISO. Maaari kang pumili sa pagitan ng full-disk install, na sumasakop sa buong drive, o free-space install, na naglalagay ng Omarchy sa hindi pa nakalaang espasyo sa isang drive — ganyan ka mag-dual boot kasama ng Windows o ng isa pang OS (tingnan ang [pag-install ng dual-boot](50-dual-boot-install.md) — tandaan na kailangan mo munang i-off ang BitLocker sa Windows). Alinman ang piliin, naka-default sa full encryption ang pag-install, at buburahin ng full-disk na opsyon ang napiling drive, kaya siguraduhing mag-backup muna bago gumamit ng dati nang drive!

Sa Apple Silicon Mac, sa macOS ka mag-i-install sa halip, nang walang ISO o USB stick. Tingnan ang [Omarchy para sa Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[I-download muna ang Omarchy ISO](https://omarchy.org/), ilagay ito sa isang USB stick (gamitin ang [Rufus](https://rufus.ie/) sa Windows, [balenaEtcher](https://etcher.balena.io/) sa Mac, o [caligula](https://github.com/ifd3f/caligula) sa Linux), at mag-boot mula sa stick.

_Kailangan mong i-off ang Secure Boot at/o TPM sa BIOS. Kailangan mong i-off ang mga ito para ma-install ang Omarchy. Mga scheme ng seguridad ng Microsoft ang mga ito na ginawa para sa Windows at sa mga Linux distribution na kaakibat ng Microsoft._

Pagkatapos ay sagutin ang mga tanong sa configuration, at kumpirmahin ang mga ito nang ganito:

 ![install-config](images/install-config.webp)

Pagkatapos ay pumili ng drive para sa iyong pag-install, at maupo na lang at panoorin ang palabas ng pag-install. Maaari itong matapos nang wala pang isang minuto sa pinakamabilis na modernong mga makina, pero hindi ito dapat tumagal nang higit sa 5 minuto kahit sa mas lumang computer.

 ![install-done](images/install-done.webp)

Handa ka nang mag-Omarchy!

### Gumamit ng wired o 2.4ghz na keyboard!

Hindi ka papayagan ng full-disk encryption na ilagay ang password mula sa Bluetooth keyboard sa startup. Tulad ng hindi mo magagamit ang Bluetooth keyboard para pumasok sa BIOS sa isang PC. Kakailanganin mo ng keyboard na gumagamit ng 2.4ghz dongle o ng cable (na mas maganda rin naman para sa latency!). Personal kong gustong-gusto ang [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Pag-install para sa ibang may-ari

Kung nagse-setup ka ng makina para sa ibang tao — isang kapamilya, isang bagong empleyado, isang mamimili — hindi mo dapat sagutin ang mga personal na tanong para sa kanila. Pindutin ang `Ctrl + C` sa pinakaunang screen ng installer (ang pagpili ng keyboard), at mag-aalok ang Omarchy na ihanda ang makina para sa ibang may-ari sa halip. Agad na mai-install ang system, pero lahat ng personal na setup — layout ng keyboard, username, password — ay ipagpapaliban hanggang sa unang mag-boot ang makina. Naka-encrypt pa rin ang drive bilang default, at ang password na pipiliin ng bagong may-ari sa unang boot na iyon ang magiging encryption password din. (Ang makinang nagamit mo na ay maaari ring ibigay nang walang muling pag-install — tingnan ang [pag-reset ng computer](48-security.md).)

### Mga pag-install na hindi binabantayan

Maaari ring mag-install nang mag-isa ang ISO — walang keyboard, walang wizard — kapag ibinigay dito ang configuration nito sa pangalawang drive. Iyan ang paraan para ituring ang Omarchy bilang base image para sa mga VM at fleet machine. Tingnan ang [mga pag-install na hindi binabantayan](51-unattended-installs.md).

### Pag-encrypt

Palaging ini-install ang Omarchy nang may encryption. Ito ang ligtas at responsableng pagpipilian para sa anumang computer na maaaring mawala o manakaw. Ayaw mong makuha ng sinumang may access sa iyong hardware ang iyong data!

Para sa makinang kailangang mag-boot nang walang tao roon para mag-type ng disk password, tulad ng remote machine o ng makinang ibinigay mo sa isang agent, i-on ang [pag-login na walang password](48-security.md#passwordless-login) sa halip.

### Wika

Nagsasalita ang Omarchy ng 50 wika — ang parehong set ng omarchy.org — at English ang default. Para lumipat, buksan ang menu ng Omarchy at pumunta sa _Setup > Rehiyon > Wika_, o patakbuhin ang `omarchy language <code>` sa isang terminal (ipapakita ng `omarchy language list` ang mga code). Agad na nagbabago ng wika ang menu, desktop, at sariling mga notification ng Omarchy, at susunod din ang bawat application na bubuksan mo pagkatapos. Ang mga app na bukas na ay lilipat kapag ni-restart mo ang mga ito.

Para panatilihin ang wika pero isulat ang mga petsa, oras, numero, pera, unit at laki ng papel sa paraang ginagawa ng ibang rehiyon (English na may mga petsang European at 24-hour clock, halimbawa), pumili ng rehiyon sa ilalim ng _Setup > Rehiyon > Mga Format_, kung saan nagpapakita ng sample ang bawat pagpipilian, o patakbuhin ang `omarchy region formats <code>` (ipapakita ng `omarchy region formats list` ang mga code). Ibabalik ng _Katulad ng wika_ sa sariling formats ng wika. Tulad ng paglipat ng wika, umaabot ito sa mga app na bubuksan mo pagkatapos.

May dalawang edition ang Omarchy. Ang China edition ay may mga China mirror ng Omarchy, at mga app na gumagana sa mainland China kapalit ng mga naka-block, kasama ang kanilang mga hotkey; ang global edition ay lahat ng iba pa. Pinipili ng installer ang China edition mula sa timezone ng mainland China. Para lumipat, piliin ang _China_ o _Global_ sa ilalim ng _Setup > Rehiyon > Edisyon_, o patakbuhin ang `omarchy region set cn` o `omarchy region set global`. Agad nitong idaragdag ang mga app at hotkey ng edition at ia-update ang system mula sa mga mirror nito; susunod ang mga developer tool tulad ng npm, pip at Go pagkatapos ng susunod mong pag-restart. Sa mga ARM machine, patuloy na manggagaling ang mga system package sa mga global mirror, dahil x86 package pa lang sa ngayon ang dala ng mga mirror ng China.

### Tulong kung maipit ka

Kung maipit ka, kadalasan ay makakahanap ka ng taong handang tumulong sa _#omarchy-help_ channel sa [Discord ng komunidad](https://omarchy.org/discord).
