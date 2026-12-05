# Pagsisimula

Ini-install ang Omarchy gamit ang isang ISO. Maaari kang pumili sa pagitan ng full-disk install, na kukunin ang buong drive, o free-space install, na ilalagay ang Omarchy sa hindi pa nakalaang espasyo sa isang drive — ganyan ka magdu-dual boot kasama ng Windows o ng ibang OS (tingnan ang [dual-boot install](50-dual-boot-install.md) — tandaan na kailangan mo munang i-off ang BitLocker sa Windows). Alinman dito, palaging ganap na naka-encrypt ang installation, at buburahin ng full-disk na opsyon ang napiling drive, kaya siguraduhing mag-backup muna bago gumamit ng dati nang drive!

Sa Apple Silicon Mac, mag-i-install ka mula sa macOS sa halip, nang walang ISO o USB stick. Tingnan ang [Omarchy para sa Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[I-download muna ang Omarchy ISO](https://omarchy.org/), ilagay ito sa isang USB stick (gamitin ang [Rufus](https://rufus.ie/) sa Windows, [balenaEtcher](https://etcher.balena.io/) sa Mac, o [caligula](https://github.com/ifd3f/caligula) sa Linux), at mag-boot mula sa stick.

May tatlong ISO, kaya piliin ang para sa iyong machine:

- **x86** para sa mga PC na may Intel o AMD processor.
- **ARM** para sa NVIDIA DGX Spark, mga RTX Spark laptop mula sa ASUS at Dell, at sa Raspberry Pi 4.
- **Snapdragon** para sa mga laptop na may Qualcomm Snapdragon processor.

Sa mainland China, i-download sa halip ang mga ISO ng China edition mula sa [omarchy.cn](https://omarchy.cn/).

Sinusuportahan ng Omarchy ang Secure Boot, at [ise-set up mo ito](48-security.md#secure-boot) kapag na-install na ang Omarchy. Hindi pa makakapagsimula ang USB stick mismo nang naka-on ito, kaya i-off ang **Secure Boot** sa iyong UEFI settings bago i-boot ang stick, pero iwanang naka-on ang **TPM 2.0**.

Hindi pa handang mag-install? Pindutin ang `Space` sa welcome screen ng installer para subukan ang buong Omarchy desktop nang hindi ginagalaw ang iyong mga disk. Naka-set up para sa session ang hardware at mga driver ng iyong machine, kaya maaari mong subukan nang totoo ang Wi-Fi, tunog, mga tema, at mga app.

Pagkatapos ay sagutin ang mga tanong sa configuration, at kumpirmahin ang mga ito nang ganito:

 ![install-config](images/install-config.webp)

Pagkatapos ay pumili ng drive para sa iyong installation, at maupo na lang at panoorin ang palabas ng installation. Maaari itong matapos sa loob ng wala pang isang minuto sa pinakamabilis na modernong mga machine, pero hindi ito dapat tumagal ng higit sa 5 minuto kahit sa mas lumang computer.

 ![install-done](images/install-done.webp)

Handa ka na ngayong mag-Omarchy!

### Gumamit ng wired o 2.4ghz na keyboard!

Hindi ka papayagan ng full-disk encryption na ilagay ang password mula sa isang Bluetooth keyboard sa startup. Katulad ng hindi mo maaaring gamitin ang Bluetooth keyboard para pumasok sa BIOS sa isang PC. Kakailanganin mo ng keyboard na gumagamit ng 2.4ghz dongle o ng cable (na mas maganda rin naman para sa latency!). Personal kong gustong-gusto ang [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Pag-install para sa ibang may-ari

Kung nagse-set up ka ng machine para sa ibang tao — isang kapamilya, isang bagong empleyado, isang mamimili — hindi mo dapat sagutin ang mga personal na tanong para sa kanila. Pindutin ang `Ctrl + C` sa pinakaunang screen ng installer (ang pagpili ng keyboard), at aalukin ka ng Omarchy na ihanda ang machine para sa ibang may-ari sa halip. Agad na mai-install ang system, pero ang lahat ng personal na setup — layout ng keyboard, username, password — ay ipagpapaliban hanggang sa unang mag-boot ang machine. Naka-encrypt pa rin ang drive, at ang password na pipiliin ng bagong may-ari sa unang boot na iyon ang magiging encryption password na rin. (Ang machine na nagamit mo na ay maaari ring ibigay nang walang reinstall — tingnan ang [pag-reset ng computer](48-security.md).)

### Mga unattended na install

Maaari ring mag-install nang kusa ang ISO — walang keyboard, walang wizard — kapag ibinigay dito ang configuration nito sa isang pangalawang drive. Iyan ang paraan para ituring ang Omarchy bilang base image para sa mga VM at fleet machine. Tingnan ang [mga unattended na install](51-unattended-installs.md).

### Encryption

Palaging ini-install ang Omarchy nang may encryption. Ito ang ligtas at responsableng pagpipilian para sa anumang computer na maaaring mawala o manakaw. Ayaw mong makuha ng sinumang may access sa iyong hardware ang iyong data!

Para sa machine na kailangang mag-boot nang walang sinumang naroon para i-type ang disk password, tulad ng remote machine o ng ibinigay mo sa isang agent, i-on mo na lang ang [Passwordless login](48-security.md#passwordless-login).

### Wika

Nagsasalita ang Omarchy ng 50 wika — ang parehong set ng omarchy.org — at English ang default. Para lumipat, buksan ang Omarchy menu at pumunta sa _Setup > Region > Language_, o patakbuhin ang `omarchy language <code>` sa isang terminal (`omarchy language list` ang nagpapakita ng mga code). Agad na magpapalit ng wika ang menu, desktop, at sariling mga notification ng Omarchy, at susunod din ang bawat application na bubuksan mo pagkatapos. Ang mga app na bukas na ay lilipat kapag ni-restart mo ang mga ito.

Para manatili ang wika pero isulat ang mga petsa, oras, numero, pera, unit at laki ng papel sa paraang ginagawa ng ibang rehiyon (English na may European na mga petsa at 24-hour clock, halimbawa), pumili ng rehiyon sa ilalim ng _Setup > Region > Formats_, kung saan nagpapakita ng sample ang bawat pagpipilian, o patakbuhin ang `omarchy region formats <code>` (`omarchy region formats list` ang nagpapakita ng mga code). Ibabalik ka ng _Same as language_ sa sariling formats ng wika. Tulad ng pagpapalit ng wika, maaabot nito ang mga app na bubuksan mo pagkatapos.

May dalawang edition ang Omarchy. Ang China edition ay may mga China mirror ng Omarchy, at mga app na gumagana sa mainland China bilang kapalit ng mga naka-block, kasama ang kanilang mga hotkey; ang global edition ay ang lahat ng iba pa. Pinipili ng installer ang China edition mula sa timezone ng mainland China. Para lumipat, piliin ang _China_ o _Global_ sa ilalim ng _Setup > Region > Edition_, o patakbuhin ang `omarchy region set cn` o `omarchy region set global`. Agad nitong idadagdag ang mga app at hotkey ng edition at ia-update ang system mula sa mga mirror nito; susunod ang mga developer tool tulad ng npm, pip at Go pagkatapos ng susunod mong restart.

### Tulong kung ma-stuck ka

Kung ma-stuck ka, karaniwan kang makakahanap ng taong handang tumulong sa _#omarchy-help_ channel sa [community Discord](https://omarchy.org/discord).
