# Pagsisimula

Ini-install ang Omarchy gamit ang isang ISO. Maaari kang pumili sa pagitan ng full-disk install, na sakop ang buong drive, o free-space install, na naglalagay ng Omarchy sa hindi pa nakalaang espasyo sa isang drive — ganyan ka mag-dual boot kasama ng Windows o ng ibang OS (tingnan ang [dual-boot install](50-dual-boot-install.md) — tandaan na kailangan mo munang i-off ang BitLocker sa Windows). Alinman dito, naka-full encryption ang installation bilang default, at buburahin ng full-disk option ang napiling drive, kaya siguraduhing mag-backup bago gumamit ng dati nang drive!

Sa Apple Silicon Mac, mag-i-install ka mula sa macOS sa halip, nang walang ISO o USB stick. Tingnan ang [Omarchy para sa Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[I-download ang Omarchy ISO](https://omarchy.org/) muna, ilagay ito sa isang USB stick (gamitin ang [Rufus](https://rufus.ie/) sa Windows, [balenaEtcher](https://etcher.balena.io/) sa Mac, o [caligula](https://github.com/ifd3f/caligula) sa Linux), at mag-boot mula sa stick.

I-off ang **Secure Boot** sa iyong UEFI settings bago i-boot ang USB stick, pero iwanang naka-on ang **TPM 2.0**. Maaari mong [i-set up ang Secure Boot](48-security.md#secure-boot) kapag na-install na ang Omarchy.

Pagkatapos, sagutin ang mga tanong sa configuration, at kumpirmahin ang mga ito nang ganito:

 ![install-config](images/install-config.webp)

Pagkatapos, pumili ng drive para sa iyong installation, at maupo at panoorin ang palabas ng installation. Matatapos ito nang wala pang isang minuto sa pinakamabilis na modernong mga makina, pero hindi ito dapat tumagal nang higit sa 5 minuto kahit sa mas lumang computer.

 ![install-done](images/install-done.webp)

Handa ka nang mag-Omarchy!

### Gumamit ng wired o 2.4ghz na keyboard!

Hindi ka papayagan ng full-disk encryption na ipasok ang password mula sa isang Bluetooth keyboard sa startup. Katulad ng hindi mo magagamit ang Bluetooth keyboard para pumasok sa BIOS sa isang PC. Kakailanganin mo ng keyboard na gumagamit ng 2.4ghz dongle o ng cable (na mas maganda rin para sa latency!). Personal kong gusto ang [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Pag-install para sa ibang may-ari

Kung nagse-set up ka ng makina para sa ibang tao — isang kapamilya, isang bagong empleyado, isang mamimili — hindi mo dapat sinasagot ang mga personal na tanong para sa kanila. Pindutin ang `Ctrl + C` sa pinakaunang screen ng installer (ang pagpili ng keyboard), at iaalok ng Omarchy na ihanda ang makina para sa ibang may-ari sa halip. Agad na mai-install ang system, pero ang lahat ng personal na setup — keyboard layout, username, password — ay ipagpapaliban hanggang sa unang pag-boot ng makina. Naka-encrypt pa rin ang drive, at ang password na pipiliin ng bagong may-ari sa unang boot na iyon ang magiging encryption password din. (Ang makinang nagamit mo na ay maaari ring ibigay nang hindi nagre-reinstall — tingnan ang [pag-reset ng computer](48-security.md).)

### Mga unattended na install

Maaari ring mag-install nang mag-isa ang ISO — walang keyboard, walang wizard — kapag ibinigay dito ang configuration nito sa pangalawang drive. Iyan ang paraan para ituring ang Omarchy bilang base image para sa mga VM at mga fleet machine. Tingnan ang [mga unattended na install](51-unattended-installs.md).

### Pag-encrypt

Palaging ini-install ang Omarchy na may encryption. Ito ang ligtas at responsableng pagpipilian para sa anumang computer na maaaring mawala o manakaw. Ayaw mong makuha ng sinumang may access sa iyong hardware ang iyong data!

Para sa makinang kailangang mag-boot nang walang sinumang naroon para i-type ang disk password, tulad ng remote na makina o makinang ibinigay mo sa isang agent, i-on ang [login na walang password](48-security.md#passwordless-login) sa halip.

### Wika

Nagsasalita ang Omarchy ng 50 wika — kaparehong set ng omarchy.org — at English ang default. Para lumipat, buksan ang Omarchy menu at pumunta sa _Setup > Region > Language_, o patakbuhin ang `omarchy language <code>` sa isang terminal (`omarchy language list` ang nagpapakita ng mga code). Agad na magpapalit ng wika ang menu, desktop, at sariling mga notification ng Omarchy, at susunod din ang bawat application na bubuksan mo pagkatapos. Ang mga app na nakabukas na ay lilipat kapag ni-restart mo ang mga ito.

Para mapanatili ang wika pero isulat ang mga petsa, oras, numero, pera, unit at laki ng papel sa paraang ginagawa ng ibang rehiyon (English na may European na mga petsa at 24-hour na clock, halimbawa), pumili ng rehiyon sa ilalim ng _Setup > Region > Formats_, kung saan nagpapakita ng sample ang bawat pagpipilian, o patakbuhin ang `omarchy region formats <code>` (`omarchy region formats list` ang nagpapakita ng mga code). Ang _Same as language_ ang magbabalik sa sariling mga format ng wika. Tulad ng pagpapalit ng wika, maaabot nito ang mga app na bubuksan mo pagkatapos.

May dalawang edition ang Omarchy. Ang China edition ay may China mirrors ng Omarchy, at mga app na gumagana sa mainland China kapalit ng mga naka-block, kasama ang kanilang mga hotkey; ang global edition ay lahat ng iba pa. Pinipili ng installer ang China edition mula sa timezone ng mainland China. Para lumipat, piliin ang _China_ o _Global_ sa ilalim ng _Setup > Region > Edition_, o patakbuhin ang `omarchy region set cn` o `omarchy region set global`. Idaragdag nito ang mga app at hotkey ng edition at agad na ia-update ang system mula sa mirrors nito; ang mga developer tool tulad ng npm, pip at Go ay susunod pagkatapos ng susunod mong pag-restart.

### Tulong kung ma-stuck ka

Kung ma-stuck ka, karaniwang makakahanap ka ng taong handang tumulong sa _#omarchy-help_ channel sa [Discord ng komunidad](https://omarchy.org/discord).
