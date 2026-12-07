# Pag-install ng Omarchy

Sa Apple Silicon Mac, mag-i-install ka mula sa macOS sa halip, nang walang ISO o USB stick. Tingnan ang [Omarchy para sa Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Sa iba pang sinusuportahang mga machine, nag-i-install ang Omarchy mula sa isang USB stick sa loob ng wala pang isang minuto sa pinakamabilis na modernong mga machine at hindi hihigit sa 5 minuto kahit sa mas lumang computer. Palaging fully encrypted ang pag-install, at buburahin ng full-disk install ang napiling drive, kaya siguraduhing mag-backup bago gumamit ng dati nang drive!

1. [I-download ang Omarchy ISO](https://omarchy.org/) para sa iyong machine (tingnan ang [aling ISO](#which-iso) sa ibaba).
2. Ilagay ito sa isang USB stick. Gamitin ang [Rufus](https://rufus.ie/) sa Windows, [balenaEtcher](https://etcher.balena.io/) sa Mac, o [caligula](https://github.com/ifd3f/caligula) sa Linux.
3. I-off ang **Secure Boot** sa iyong UEFI settings (ang firmware screen na tinatawag na BIOS ng mas lumang mga PC), pero iwanang naka-on ang **TPM 2.0**. Sinusuportahan ng Omarchy ang Secure Boot, pero hindi pa makakapagsimula ang USB stick mismo kapag naka-on ito, kaya [i-set up mo ito](49-security.md#secure-boot) kapag na-install na ang Omarchy.
4. Mag-boot mula sa stick.
5. Sagutin ang mga tanong sa configuration, at kumpirmahin ang mga ito nang ganito:

![Ang review table ng installer para sa iyong mga sagot, na may Yes at "No, change it" sa ibaba](images/install-config.webp)

6. Pumili ng drive para sa iyong pag-install, at maupo nang relax at panoorin ang palabas ng pag-install.

![Ang installer na nag-uulat na na-install ang Omarchy sa loob ng 2.51 segundo, na may Reboot Now na button](images/install-done.webp)

Handa ka nang mag-Omarchy!

Hindi pa handang mag-install? Pindutin ang `Space` sa welcome screen ng installer para subukan ang buong Omarchy desktop nang hindi ginagalaw ang iyong mga disk. Naka-set up ang hardware at mga driver ng iyong machine para sa session, kaya maaari mong subukan nang totoo ang Wi-Fi, tunog, mga theme, at mga app.

### Aling ISO

May tatlong ISO, kaya piliin ang isa para sa iyong machine:

- **x86** para sa mga PC na may Intel o AMD processor.
- **ARM** para sa NVIDIA DGX Spark, mga RTX Spark laptop mula sa ASUS at Dell, at Raspberry Pi 4.
- **Snapdragon** para sa mga laptop na may Qualcomm Snapdragon processor.

Sa mainland China, i-download sa halip ang mga ISO ng China edition mula sa [omarchy.cn](https://omarchy.cn/).

### Buong disk o dual boot

Nag-aalok ang installer ng dalawang uri ng pag-install:

- Kinukuha ng **full-disk install** ang buong drive at binubura ito.
- Inilalagay ng **free-space install** ang Omarchy sa unallocated space sa isang drive. Ganyan ka mag-dual boot kasama ng Windows o ibang OS. Kailangan mo munang i-off ang BitLocker sa Windows. Tingnan ang [pag-install ng dual-boot](04-dual-boot-install.md).

### Gumamit ng wired o 2.4ghz na keyboard!

Hindi ka papayagan ng full-disk encryption na ilagay ang password mula sa isang Bluetooth keyboard sa startup, tulad ng hindi mo magagamit ang isang Bluetooth keyboard para pumasok sa BIOS sa isang PC. Kakailanganin mo ng keyboard na gumagamit ng 2.4ghz dongle o cable (na mas maganda rin naman para sa latency!). Personal kong gustong-gusto ang [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Pag-install para sa ibang may-ari

Kung nagse-set up ka ng machine para sa ibang tao (isang kapamilya, isang bagong empleyado, isang mamimili), hindi mo dapat sagutin ang mga personal na tanong para sa kanila. Pindutin ang `Ctrl + C` sa pinakaunang screen ng installer (ang pagpili ng keyboard), at aalukin ka ng Omarchy na ihanda sa halip ang machine para sa ibang may-ari.

Agad na nag-i-install ang system, pero lahat ng personal na setup (keyboard layout, username, password) ay ipinagpapaliban hanggang sa unang mag-boot ang machine. Encrypted pa rin ang drive, at ang password na pipiliin ng bagong may-ari sa unang boot na iyon ang magiging encryption password din.

Ang machine na nagamit mo na ay maaari ring ibigay sa iba nang walang reinstall. Tingnan ang [pag-reset ng computer](49-security.md).

### Mga unattended install

Maaari ring mag-install nang mag-isa ang ISO, nang walang keyboard at walang wizard, kapag ibinigay dito ang configuration nito sa isang pangalawang drive. Iyan ang paraan para ituring ang Omarchy bilang base image para sa mga VM at fleet machine. Tingnan ang [mga unattended install](06-unattended-installs.md).

### Pag-encrypt

Walang opsyon na mag-install nang walang encryption. Ito ang ligtas at responsableng pagpipilian para sa anumang computer na maaaring mawala o manakaw. Ayaw mong makuha ng sinumang may access sa iyong hardware ang iyong data!

Para sa machine na kailangang mag-boot nang walang tao roon para mag-type ng disk password, tulad ng isang remote machine o isa na ibinigay mo sa isang agent, i-on sa halip ang [Passwordless login](49-security.md#passwordless-login).

### Wika

Nagsasalita ang Omarchy ng 50 wika, ang parehong set ng omarchy.org, at English ang default. Para lumipat, buksan ang Omarchy menu at pumunta sa _Setup > Region > Language_, o patakbuhin ang `omarchy language <code>` sa isang terminal (`omarchy language list` ang nagpapakita ng mga code). Agad na nagbabago ng wika ang menu, desktop, at sariling mga notification ng Omarchy, at susunod din ang bawat app na bubuksan mo pagkatapos. Ang mga app na nakabukas na ay lilipat kapag ni-restart mo ang mga ito.

![Ang Omarchy menu na lumilipat sa pagitan ng English, Catalan, Greek, Polish, at Sinhala](images/language-menu.webp)

Para panatilihin ang wika pero isulat ang mga petsa, oras, numero, pera, mga unit at laki ng papel sa paraang ginagawa ng ibang region (English na may European na mga petsa at 24-hour clock, halimbawa), pumili ng region sa ilalim ng _Setup > Region > Formats_, kung saan nagpapakita ng sample ang bawat pagpipilian, o patakbuhin ang `omarchy region formats <code>` (`omarchy region formats list` ang nagpapakita ng mga code). Ibabalik ka ng _Same as language_ sa sariling formats ng wika. Tulad ng pagpapalit ng wika, umaabot ito sa mga app na bubuksan mo pagkatapos.

May dalawang edition ang Omarchy. Mayroon ang China edition ng mga China mirror ng Omarchy (ang mga server na pinagda-downloadan ng mga update), at mga app na gumagana sa mainland China bilang kapalit ng mga naka-block, kasama ang kanilang mga hotkey. Ang global edition ay lahat ng iba pa. Pinipili ng installer ang China edition mula sa isang mainland China timezone.

Para lumipat, piliin ang _China_ o _Global_ sa ilalim ng _Setup > Region > Edition_, o patakbuhin ang `omarchy region set cn` o `omarchy region set global`. Idinaragdag nito ang mga app at hotkey ng edition at ina-update agad ang system mula sa mga mirror nito; ang mga developer tool tulad ng npm, pip at Go ay susunod pagkatapos ng susunod mong restart.

### Tulong kung hindi ka maka-usad

Kung hindi ka maka-usad, karaniwan ay makakahanap ka ng taong handang tumulong sa _#omarchy-help_ channel sa [Discord ng komunidad](https://omarchy.org/discord).
