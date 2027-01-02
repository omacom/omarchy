# Pag-install ng Omarchy

Sa isang Apple Silicon Mac, mag-i-install ka mula sa macOS sa halip, nang walang ISO o USB stick. Tingnan ang [Omarchy para sa Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Sa iba pang sinusuportahang makina, nag-i-install ang Omarchy mula sa isang USB stick sa loob lang ng ilang segundo sa pinakamabilis na modernong makina at hindi hihigit sa 30 segundo kahit sa mas lumang computer. Laging ganap na naka-encrypt ang pag-install, at binubura ng full-disk install ang napiling drive, kaya siguraduhing mag-backup bago gumamit ng dati nang drive!

1. [I-download ang Omarchy ISO](https://omarchy.org/) para sa makina mo (tingnan ang [aling ISO](#which-iso) sa ibaba).
2. Ilagay ito sa isang USB stick. Gamitin ang [Rufus](https://rufus.ie/) sa Windows, [balenaEtcher](https://etcher.balena.io/) sa Mac, o [caligula](https://github.com/ifd3f/caligula) sa Linux.
3. I-off ang **Secure Boot** sa mga setting ng UEFI mo (ang firmware screen na tinatawag na BIOS ng mas lumang mga PC), pero iwanang naka-on ang **TPM 2.0**. Sinusuportahan ng Omarchy ang Secure Boot, pero hindi pa makakapag-start ang USB stick mismo kapag naka-on ito, kaya [i-set up mo ito](49-security.md#secure-boot) kapag na-install na ang Omarchy.
4. Mag-boot mula sa stick.
5. Sagutin ang mga tanong sa configuration, at kumpirmahin ang mga ito nang ganito:

   ![Ang review table ng installer para sa mga sagot mo, na may Oo at "Hindi, baguhin ito" sa ibaba](images/install-config.webp)

6. Pumili ng drive para sa pag-install mo, at maupo na lang at panoorin ang palabas ng pag-install.

   ![Ang installer na nag-uulat na na-install ang Omarchy sa loob ng 2.51 segundo, na may button na I-reboot Ngayon](images/install-done.webp)

Handa ka na ngayong mag-Omarchy!

Hindi pa handang mag-install? Pindutin ang `Space` sa welcome screen ng installer para subukan ang buong Omarchy desktop nang hindi ginagalaw ang mga disk mo. Naka-set up ang hardware at mga driver ng makina mo para sa session, kaya masusubukan mo nang totohanan ang Wi-Fi, tunog, mga tema, at mga app.

### Aling ISO

May tatlong ISO, kaya piliin ang para sa makina mo:

- **x86** para sa mga PC na may Intel o AMD processor.
- **ARM** para sa NVIDIA DGX Spark, mga RTX Spark laptop mula sa ASUS at Dell, at sa Raspberry Pi 4.
- **Snapdragon** para sa mga laptop na may Qualcomm Snapdragon processor.

Sa mainland China, i-download sa halip ang mga ISO ng China edition mula sa [omarchy.cn](https://omarchy.cn/).

### Full disk o dual boot

Dalawang uri ng pag-install ang iniaalok ng installer:

- Kinukuha ng **full-disk install** ang buong drive at binubura ito.
- Inilalagay ng **free-space install** ang Omarchy sa hindi pa nakalaang espasyo sa isang drive. Ganyan ka magdu-dual boot kasabay ng Windows o ng ibang OS. Kailangan mo munang i-off ang BitLocker sa Windows. Tingnan ang [pag-install na dual-boot](04-dual-boot-install.md).

### Gumamit ng wired o 2.4ghz na keyboard!

Hindi ka hahayaan ng full-disk encryption na ilagay ang password mula sa isang Bluetooth keyboard sa startup, katulad ng hindi mo magagamit ang isang Bluetooth keyboard para pumasok sa BIOS sa isang PC. Kakailanganin mo ng keyboard na gumagamit ng 2.4ghz dongle o ng cable (na mas mainam din naman para sa latency!). Personal kong gusto ang [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Pag-install para sa ibang may-ari

Kung nagse-set up ka ng makina para sa ibang tao (isang miyembro ng pamilya, isang bagong empleyado, isang mamimili), hindi mo dapat sagutin ang mga personal na tanong para sa kanila. Pindutin ang `Ctrl + C` sa pinakaunang screen ng installer (ang pagpili ng keyboard), at iaalok ng Omarchy na ihanda sa halip ang makina para sa ibang may-ari.

Nag-i-install kaagad ang system, pero ipinagpapaliban ang lahat ng personal na setup (keyboard layout, username, password) hanggang sa unang mag-boot ang makina. Naka-encrypt pa rin ang drive, at ang password na pipiliin ng bagong may-ari sa unang boot na iyon ang magiging encryption password na rin.

Maaari ring ibigay nang walang muling pag-install ang makinang nagamit mo na. Tingnan ang [pag-reset ng computer](49-security.md).

### Mga pag-install na hindi binabantayan

Makakapag-install din nang kusa ang ISO, nang walang keyboard at walang wizard, kapag ibinigay dito ang configuration nito sa isang pangalawang drive. Iyon ang paraan para ituring ang Omarchy bilang base image para sa mga VM at fleet machine. Tingnan ang [mga pag-install na hindi binabantayan](06-unattended-installs.md).

### Pag-encrypt

Walang opsyong mag-install nang walang encryption. Ito ang ligtas at responsableng pagpipilian para sa anumang computer na posibleng mawala o manakaw. Ayaw mong makuha ng sinumang may access sa hardware mo ang data mo!

Para sa makinang kailangang mag-boot nang walang tao roon para i-type ang disk password, tulad ng remote na makina o makinang ibinigay mo sa isang agent, i-on sa halip ang [Login na walang password](49-security.md#passwordless-login).

### Tulong kung hindi ka makausad

Kung hindi ka makausad, karaniwan kang makakahanap ng taong handang tumulong sa channel na _#omarchy-help_ sa [Discord ng komunidad](https://omarchy.org/discord).
