# Seguridad

Sineseryoso nang husto ng Omarchy ang seguridad. Ito ay ginawa para maging isang operating system na magagamit mo sa paggawa ng _Tunay na Trabaho_ sa _Tunay na Mundo_. Kung saan ang pagkawala ng isang laptop ay hindi maaaring humantong sa isang emergency sa seguridad. Kaya narito ang ginagawa namin:

1. *Palaging naka-on ang full-disk encryption*: Ito ang pinakamahalagang hakbang para sa pag-secure ng pisikal na proteksyon ng iyong data. Kung mawala o manakaw ang iyong computer, ganap na naka-encrypt ang data gamit ang karaniwang LUKS (Linux Unified Key Setup).
2. *Naka-enable ang firewall bilang default*: Hinaharangan bilang default ang lahat ng papasok na traffic, na may ilang eksepsyon: port 53317 para sa [LocalSend](https://localsend.org/); mga DNS query papunta sa sariling resolver ng computer sa Docker bridge address (172.17.0.1), na tinatanggap mula sa mga private address range na ibinibigay ng Docker sa mga container nito; at multicast DNS (port 5353), na nagbibigay-daan sa mga printer at iba pang device sa iyong network na mahanap ang isa't isa at nag-aanunsyo rin ng pangalan ng iyong computer doon. Bukod sa mga iyon, pinananatili ng firewall ang mga karaniwang allowance ng UFW para sa ping, pagkuha ng address mula sa iyong router (DHCP), at UPnP discovery. Maging ang ssh ay naka-off hanggang i-on mo ito sa pamamagitan ng _Setup > Security > SSHD_, na nag-a-authorize sa iyong SSH key, nag-o-off ng mga password login, at saka pa lamang nagbubukas ng port 22 (na may rate limit laban sa brute force). Ikinakandado pa nga namin ang access sa Docker gamit ang setup na [ufw-docker](https://github.com/chaifeng/ufw-docker) para maiwasang aksidenteng malantad sa mundo ang iyong mga container.
3. *Palaging may pinakabagong mga update ang Arch*: Ang Arch, ang pinagbabatayang distro na pinagtayuan ng Omarchy, ay isang rolling distribution. Nangangahulugan ito na ang anumang kahinaan sa seguridad na matuklasan at ma-patch sa anumang package ay mabilis na magiging available para sa install gamit ang `omarchy-update`. Sa ganoong paraan, palagi mong pinapatakbo ang pinakabago at pinakaligtas na mga bersyon ng lahat.
4. *Pinapanatili ng Omarchy ang sarili nitong mga package at mirror*: Umaasa lamang ang Omarchy sa mga package mula sa sariling core/extra/multilib repository ng Arch (Arch Linux ARM's sa mga ARM machine) at sa sarili nitong Omarchy Package Repository bilang default. Maaari kang direktang mag-install ng software mula sa AUR, pero hindi ginagawa iyon ng base install — ilang opsyonal na install lamang, tulad ng mga third-party na browser, ang kumukuha mula sa AUR.
5. *Pinoprotektahan kami ng Cloudflare laban sa DDoS*: Ang imprastraktura ng distribusyon ng Omarchy — ang mga ISO, ang mga Omarchy package, ang Arch mirror — ay protektado sa likod ng mabigat na DDoS shield ng Cloudflare at naka-host sa kanilang CDN. Nagbibigay ito ng napakahusay na availability.

## Pagpapalit ng iyong mga password

Mayroon kang dalawang password sa isang naka-encrypt na install: ang nag-a-unlock ng drive sa boot, at ang ginagamit mo sa pag-log in at sa `sudo`. Ginagawa ng Setup na pareho ang mga ito. Pinapalitan ng _Update > Password_ sa Omarchy menu ang dalawa nang sabay, kaya nananatiling pareho ang mga ito: hihingin nito ang kasalukuyang password ng drive, pagkatapos ang bago, pinapalitan ang sa drive at pagkatapos ay itinatakda ang iyong login password para tumugma. Kung walang drive encryption, ang login password mo lang ang pinapalitan nito. Kung maantala ang isang pagpapalit, patakbuhin ulit ang _Update > Password_: hihingin nito ang password na nag-a-unlock ng drive ngayon, tatapusin ang pagpapalit, at itatakda roon ang iyong login password. Para palitan ang password ng ibang naka-encrypt na drive, patakbuhin ang `omarchy-drive-password` sa isang terminal.

## Pagpapasa ng makinang nagamit mo na

Kung ibibigay mo ang iyong makina sa iba, hindi mo kailangang i-reinstall ito. Patakbuhin ang _Remove > Factory Reset_ sa Omarchy menu, i-type ang `reset` para kumpirmahin, ilagay ang iyong drive encryption password kung hingin, at mag-reboot. Binubura niyon ang bawat user account at lahat ng nasa `/home`, itinatapon ang lahat ng package at pagbabago sa system na ginawa mo mula noong installation, at nililinis ang pagkakakilanlan ng makina — mga network connection, host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para ilagay ng bagong may-ari ang sarili niyang pangalan at isang password, na nag-a-unlock din ng drive kung naka-encrypt ito.

Gumagana ito sa pamamagitan ng pagpapanumbalik ng baseline snapshot na kinukuha ng installer, kaya available lang ito sa mga makinang na-install mula sa Omarchy ISO. At sa isang drive na na-install nang walang encryption, gaya ng pinayagan ng mas lumang mga installer, ang reset ay pagbura sa halip na secure erase, kaya kung sensitibo ang data, magsagawa na lang ng fresh install. Kung in-on mo ang Secure Boot, [i-off ito](#turn-off-secure-boot) bago ang reset. Ang makinang inilipat sa systemd-boot para sa Secure Boot ay bumabalik sa orihinal nitong boot loader, kaya ang susunod nitong may-ari ang magse-setup ng Secure Boot mula sa simula.

## Sudo na walang password

Minsan gusto mong tumigil ang `sudo` sa paghingi, kadalasan kapag may AI agent na gumagawa ng mahabang trabaho sa system para sa iyo. Itatanong ng _Setup > Security > Passwordless Sudo_ kung gaano katagal papayagan ang access: **15 minuto**, **1 Oras**, **1 Araw**, o **Permanente**. May pulang warning icon na lumalabas sa tabi ng iba pang indicator sa menu bar habang aktibo ang access. I-click ito o patakbuhin ulit ang command para i-off ang access. Maaari ka ring magpasa ng sarili mong bilang ng minuto (mula 1 hanggang 1440) gamit ang `omarchy-sudo-passwordless 30`, o gamitin ang `omarchy-sudo-passwordless permanent`.

Ang naka-time na access ay awtomatikong nag-e-expire, kabilang na kaagad pagkatapos mag-resume mula sa isang suspend na lumampas sa deadline. Tinatapos ito nang maaga ng pag-restart ng computer. Ang permanenteng access ay nabubuhay sa mga reboot at nananatiling naka-enable hanggang i-disable mo ito.

Tinatapos ng pag-update o pag-aalis ng settings package ng Omarchy ang anumang pansamantalang grant bago magbago ang suporta nito sa expiry. Kung mag-ulat ang command ng error sa authorization o cleanup, lutasin ito bago subukang mag-enable ng isa pang grant; hindi nangangahulugang hindi aktibo ang passwordless access dahil sa isang error.

Maging malinaw ang pananaw mo rito: habang naka-on ito, anumang tumatakbo bilang iyong user ay maaaring gumawa ng anuman bilang root nang hindi tinatanong. Iyon ang buong punto, at iyon din ang buong panganib.

## Login na walang password

May ilang makina na kailangang magsimula nang walang taong magta-type ng disk password: isang remote na makina, isang home server, o isang ibinigay mo sa isang agent. Inilalagay ng _Setup > Security > Passwordless Login_ ang isang key na nag-a-unlock ng disk sa boot image, kaya dumidiretso ang makina sa boot papunta sa iyong desktop, para sa **Susunod na boot**, sa **Susunod na 3 boot**, o **Palagi**. Titigil din ang paggising mula sa sleep sa paghingi ng iyong password. Patakbuhin ito ulit para i-off, na nag-aalis ng key mula sa disk.

Habang naka-on ito, hindi na pinoprotektahan ng encryption ang makina laban sa sinumang kumuha nito: kasama nitong naglalakbay ang key. I-on lang ito hangga't kailangan mo.

## Secure Boot

Ginagawa ng Secure Boot na suriin ng iyong computer na naka-sign ang bootloader at kernel bago nito simulan ang mga ito. Kailangan ito ng ilang laro, tulad ng [Fortnite](26-gaming.md#fortnite). Gumagana ito sa karamihan ng Intel at AMD PC. Hindi ito available sa mga ARM machine (mga RTX Spark laptop, ang DGX Spark, mga Snapdragon laptop, ang Raspberry Pi), mga Mac, ang Steam Deck, o ang HP ZBook Ultra G3a 16. Kailangan ng ZBook ng workaround sa sleep na sumasalungat sa Secure Boot.

### Bago ka magsimula

- Kung gumagamit ka rin ng Windows na may BitLocker, [isuspinde ang BitLocker](#windows-and-bitlocker) bago baguhin ang anuman sa iyong mga setting ng UEFI.
- Patakbuhin ang `omarchy update` at mag-reboot kung hilingin nito sa iyo.
- Sa iyong mga setting ng UEFI, i-on ang **TPM 2.0** (madalas tinatawag na Intel PTT o AMD fTPM) at **IOMMU** (Intel VT-d o AMD-Vi).
- Dapat hayaan ka ng iyong mga setting ng UEFI na i-clear ang mga Secure Boot key. Ang ilang laptop, tulad ng maraming Razer Blade, ay hindi, at hindi pa makakagamit ng Secure Boot.
- Ang pinakamadaling paraan ay _Setup > Security > Secure Boot_ sa Omarchy menu (`Super + Space`), na gagabay sa iyo sa lahat ng nasa ibaba at muling bubukas pagkatapos ng bawat reboot. Kung wala ang menu item na iyon, hindi available ang Secure Boot sa install na ito.
- Patakbuhin muna ang `omarchy-boot-backend`. Kung sabihin nitong `limine`, kailangan mong gamitin ang menu, dahil ililipat muna nito ang iyong computer sa systemd-boot, ang boot loader na kailangan ng Secure Boot. Tumatagal iyon ng dalawang reboot at hindi na maaaring bawiin. Binubura ng paglipat ang iyong mas lumang mga snapshot, at maaaring mawala ang Windows sa boot menu, kaya tiyaking makakapagsimula ng Windows ang sariling boot menu ng iyong computer bago ka magsimula.
- Hindi gumagana ang hibernation habang naka-on ang Secure Boot, at ang ilang mas lumang snapshot ay hindi na maibabalik.

### I-on ang Secure Boot

1. Suriin kung handa na ang iyong computer.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kung wala itong i-print, handa ka na. Kung mag-ulat ito ng problema, ayusin ito (tingnan ang [Troubleshooting](#troubleshooting)) at patakbuhin ulit ang check.

2. Kung na-setup mo na ang Omarchy Secure Boot at itinago ang mga key nito, o pinamamahalaan mo ang iyong mga key gamit ang `sbctl`, lumaktaw sa hakbang 3. Kung umaasa ka sa iba pang custom na Secure Boot key, huminto rito at makipag-ugnayan sa sinumang namamahala sa mga key na iyon. Maaaring pigilan ng pag-clear sa mga ito ang pag-boot ng ibang operating system. Kung hindi, mag-reboot papunta sa iyong mga setting ng UEFI gamit ang `systemctl reboot --firmware-setup`, i-clear ang lahat ng Secure Boot key gaya ng ipinapakita sa talahanayan sa ibaba, pagkatapos ay i-save at lumabas.

3. Bumalik sa Omarchy, i-on ang Secure Boot at mag-reboot:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Karamihan ng computer ay kusang nag-o-on ng Secure Boot pagkatapos nito. Kung hindi sa iyo, i-on ito sa iyong mga setting ng UEFI. Sa mga ASUS board, itakda rin ang **OS Type** sa **Windows UEFI Mode**.

5. Suriin kung gumagana ito. Dapat sabihin ng bawat linya na `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kung isinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on ito ulit](#windows-and-bitlocker).

### Pag-clear ng mga Secure Boot key

Piliin ang opsyong nagki-clear ng **lahat** ng key. Huwag piliin ang **Restore Factory Keys**, **Reset All Keys**, o **Reset BIOS Defaults**. Nag-iiba ang mga pangalan ng menu sa bawat modelo, kaya tingnan ang manual ng iyong computer kung hindi mo ito makita.

| Brand | Saan ito makikita |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: i-enable ang **Custom Mode**, pagkatapos ay **Delete All Keys**. Iwanang naka-on ang Custom Mode. Kung manatiling itim ang screen sa startup pagkatapos sa isang desktop na may graphics card, isaksak ang monitor sa motherboard sa halip. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Sa ilang modelo, hindi lahat nabubura ng **Reset to Setup Mode**. |
| **ASUS** | _Boot > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, i-off ang **Provision Factory Default Keys**, pagkatapos ay _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Reset to Setup Mode_. Sumagot ng hindi kung alukin itong **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, pagkatapos ay kumpirmahin kapag nag-reboot ka. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Iwanang naka-on ang **Enforce Secure Boot**. |

### Windows at BitLocker

Kung gumagamit ka rin ng Windows na may BitLocker, i-save ang iyong 48-digit na recovery key sa lugar na iba sa computer na ito. Bago baguhin ang anumang setting ng UEFI, magbukas ng terminal bilang administrator sa Windows at patakbuhin:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kapag handa ka nang i-on ulit ang BitLocker, simulan ang Windows mula sa sariling boot menu ng iyong computer at patakbuhin ito sa isang administrator terminal.

```powershell
manage-bde -protectors -enable C:
```

### I-off ang Secure Boot

1. Kung gumagamit ka ng Windows na may BitLocker, [isuspinde muna ito](#windows-and-bitlocker).
2. Mag-reboot papunta sa iyong mga setting ng UEFI gamit ang `systemctl reboot --firmware-setup` at itakda ang **Secure Boot** sa **Disabled**.
3. Bumalik sa Omarchy, patakbuhin:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kung isinuspinde mo ang BitLocker, mag-boot sa Windows at [i-on ito ulit](#windows-and-bitlocker).

### Pag-troubleshoot

| Problema | Solusyon |
|---|---|
| Binabanggit ng check ang mga DKMS module | Hindi mai-load ng Secure Boot ang mga driver na ang computer mo mismo ang bumuo. Alisin ang `-dkms` package na pinangalanan nito at ang natirang folder nito sa `/var/lib/dkms`, o palitan ito ng naka-sign na bersyon ng Omarchy, tulad ng `linux-omarchy-nvidia-open` para sa `nvidia-open-dkms`. Para sa mga Xbox controller, patakbuhin ang `omarchy install gaming xbox-controllers`. Kailangan ng mga naka-sign na driver na ang `linux-omarchy` ang iyong tanging kernel, at hindi ito pinipigilan sa mga update. |
| Nawawala ang TPM 2.0 | I-on ang **TPM 2.0** (Intel PTT o AMD fTPM) sa iyong mga setting ng UEFI. Kung may setting ng PCR bank, piliin ang **SHA-256**. |
| Hindi available ang IOMMU | I-on ang **Intel VT-d** o **AMD-Vi** sa iyong mga setting ng UEFI. |
| `iommu.passthrough=0 missing or overridden` | Patakbuhin ang `sudo omarchy-boot-rebuild` at mag-reboot. |
| Isang `immutable` key error sa panahon ng enrollment | Maaaring isang key lang ang na-clear ng iyong firmware. Kung nagse-setup ka gamit ang mga bagong key, gamitin ang opsyong nagki-clear ng **lahat** ng Secure Boot key. |
| `SecureBoot=0` pagkatapos mag-reboot | I-on ang **Secure Boot** sa iyong mga setting ng UEFI. Sa mga ASUS board, itakda rin ang **OS Type** sa **Windows UEFI Mode**. |
| Isang `extra signature` error | May ibang tool, tulad ng `sbctl sign`, na muling nag-sign sa mga boot file ng Omarchy. Patakbuhin ang `sudo omarchy boot secure status` at gamitin ang `sudo sbctl remove-file <path>` para sa bawat path na nakalista sa linyang `sbctl tracking`. Kung pangalanan ng error ang kernel, i-reinstall ito gamit ang `sudo pacman -S linux-omarchy`. Kung pangalanan nito ang loader, patakbuhin ang `sudo pacman -S systemd-boot-omarchy-signed`. Pagkatapos ay patakbuhin ang `sudo omarchy-boot-rebuild`. Huwag gamitin ang `sbctl sign` sa mga file ng Omarchy. |
| Tumangging tumakbo ang factory reset o snapshot restore | [I-off muna ang Secure Boot](#turn-off-secure-boot). |

## Mga Signing Key

Ang public key para sa lahat ng ISO signature at Omarchy repo package ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([beripikahin sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Naglalaman din ang package na `omarchy/omarchy-keyring` nito at gagamitin para ma-roll out nang maayos ang anumang posibleng update.

Makikita mo ang signature para sa anumang ISO release sa pamamagitan ng pagdaragdag ng `.sig` sa URL nito, tulad ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Ang mga ISO ng China edition ay nagsisimula sa `omarchy-cn` sa halip, tulad ng `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
