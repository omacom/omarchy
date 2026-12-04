# Seguridad

Sineseryoso nang husto ng Omarchy ang seguridad. Ito ay dinisenyo bilang isang operating system na magagamit mo para gumawa ng _Tunay na Trabaho_ sa _Tunay na Mundo_. Kung saan ang pagkawala ng laptop ay hindi maaaring humantong sa isang emergency sa seguridad. Kaya narito ang ginagawa namin:

1. *Palaging naka-on ang full-disk encryption*: Ito ang pinakamahalagang hakbang para masiguro ang pisikal na proteksyon ng iyong data. Kung mawala o manakaw ang iyong computer, ganap na naka-encrypt ang data gamit ang karaniwang LUKS (Linux Unified Key Setup).
2. *Naka-enable ang firewall bilang default*: Naka-block ang lahat ng papasok na traffic bilang default, maliban sa ilang eksepsyon: port 53317 para sa [LocalSend](https://localsend.org/); mga DNS query sa sariling resolver ng computer sa Docker bridge address (172.17.0.1), na tinatanggap mula sa mga private address range na ibinibigay ng Docker sa mga container nito; at multicast DNS (port 5353), na nagbibigay-daan sa mga printer at iba pang device sa iyong network na mahanap ang isa't isa at nag-aanunsyo rin ng pangalan ng iyong computer doon. Bukod sa mga iyon, pinapanatili ng firewall ang mga karaniwang allowance ng UFW para sa ping, pagkuha ng address mula sa iyong router (DHCP), at UPnP discovery. Maging ang ssh ay naka-off hangga't hindi mo ito binubuksan sa pamamagitan ng _Setup > Security > SSHD_, na nag-o-authorize sa iyong SSH key, nag-o-off ng mga password login, at saka pa lamang binubuksan ang port 22 (may rate limit laban sa brute force). Ni-lock down pa namin ang access sa Docker gamit ang [ufw-docker](https://github.com/chaifeng/ufw-docker) setup upang maiwasang aksidenteng ma-expose sa mundo ang iyong mga container.
3. *Palaging may pinakabagong mga update ang Arch*: Ang Arch, ang pinagbabatayang distro kung saan nakabatay ang Omarchy, ay isang rolling distribution. Ibig sabihin, anumang kahinaan sa seguridad na matuklasan at ma-patch sa anumang package ay mabilis na magiging available para i-install gamit ang `omarchy-update`. Sa ganoong paraan, palagi mong ginagamit ang pinakabago at pinakaligtas na mga bersyon ng lahat.
4. *Pinapanatili ng Omarchy ang sarili nitong mga package at mirror*: Umaasa lamang ang Omarchy sa mga package mula sa sariling core/extra/multilib repositories ng Arch (sa Arch Linux ARM sa mga ARM machine) at sa sarili nitong Omarchy Package Repository bilang default. Maaari kang mag-install ng software nang direkta mula sa AUR, ngunit hindi ito ginagawa ng base install — ilang opsyonal na install lamang, tulad ng mga third-party browser, ang kumukuha mula sa AUR.
5. *Pinoprotektahan kami ng Cloudflare mula sa DDoS*: Ang imprastraktura ng distribusyon ng Omarchy — ang mga ISO, ang mga Omarchy package, ang Arch mirror — ay protektado sa likod ng mabigat na DDoS shield ng Cloudflare at naka-host sa kanilang CDN. Nagbibigay ito ng napakahusay na availability.

## Pagpapalit ng iyong mga password

Mayroon kang dalawang password sa isang naka-encrypt na install: ang nag-a-unlock ng drive sa boot, at ang ginagamit mo sa pag-login at sa `sudo`. Ginagawa ng Setup na pareho sila. Binabago ng _Update > Password_ sa Omarchy menu ang dalawa nang sabay, kaya mananatili silang pareho: hihingin nito ang kasalukuyang password ng drive, pagkatapos ang bago, babaguhin ang sa drive at pagkatapos ay itatakda ang iyong login password upang tumugma. Kung walang drive encryption, ang login password mo lamang ang babaguhin nito. Kung maantala ang isang pagpapalit, patakbuhin muli ang _Update > Password_: hihingin nito ang password na nag-a-unlock ng drive ngayon, tatapusin ang pagpapalit, at itatakda ang iyong login password dito. Upang baguhin ang password ng isa pang naka-encrypt na drive, patakbuhin ang `omarchy-drive-password` sa isang terminal.

## Pagpapasa ng makinang nagamit mo na

Kung ibibigay mo ang iyong makina sa ibang tao, hindi mo na kailangang i-reinstall ito. Patakbuhin ang _Remove > Factory Reset_ sa Omarchy menu, i-type ang `reset` upang kumpirmahin, ilagay ang iyong drive encryption password kung hihingin, at mag-reboot. Buburahin nito ang bawat user account at lahat ng nasa `/home`, itatapon ang lahat ng package at pagbabago sa system na ginawa mo mula noong i-install, at lilinisin ang pagkakakilanlan ng makina — mga koneksyon sa network, mga host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para sa bagong may-ari nito na ilagay ang sarili nilang pangalan at isang password, na nag-a-unlock din ng drive kung ito ay naka-encrypt.

Gumagana ito sa pamamagitan ng pagpapanumbalik ng baseline snapshot na kinukuha ng installer, kaya available lamang ito sa mga makinang na-install mula sa Omarchy ISO. At sa isang drive na na-install nang walang encryption, gaya ng pinayagan ng mas lumang mga installer, ang pag-reset ay pagbura sa halip na secure erase, kaya kung sensitibo ang data, magsagawa na lang ng fresh install.

## Sudo nang walang password

Minsan gusto mong tumigil ang `sudo` sa pagtatanong, kadalasan kapag ang isang AI agent ay gumagawa ng mahabang trabaho sa system para sa iyo. Tatanungin ng _Setup > Security > Passwordless Sudo_ kung gaano katagal papayagan ang access: **15 minuto**, **1 Oras**, **1 Araw**, o **Palagian**. May lalabas na pulang warning icon sa tabi ng iba pang indicator sa menu bar habang aktibo ang access. I-click ito o patakbuhin muli ang command upang i-off ang access. Maaari ka ring magpasa ng sarili mong bilang ng minuto (mula 1 hanggang 1440) gamit ang `omarchy-sudo-passwordless 30`, o gamitin ang `omarchy-sudo-passwordless permanent`.

Awtomatikong mag-e-expire ang naka-time na access, kabilang ang kaagad pagkatapos mag-resume mula sa isang suspend na lumampas sa deadline. Ang pag-restart ng computer ay maagang nagtatapos nito. Ang permanenteng access ay mananatili kahit mag-reboot at mananatiling naka-enable hangga't hindi mo ito dini-disable.

Ang pag-update o pag-alis ng settings package ng Omarchy ay nagtatapos ng anumang pansamantalang grant bago magbago ang suporta nito sa expiry. Kung mag-ulat ang command ng error sa authorization o cleanup, ayusin ito bago subukang mag-enable ng isa pang grant; ang isang error ay hindi nangangahulugang hindi aktibo ang passwordless na access.

Maging malinaw ang pananaw tungkol dito: habang naka-on ito, anumang tumatakbo bilang iyong user ay maaaring gumawa ng kahit ano bilang root nang hindi tinatanong. Iyon ang buong punto, at iyon din ang buong panganib.

## Pag-login nang walang password

Ang ilang makina ay kailangang magsimula nang walang tao roon upang i-type ang password ng disk: isang remote na makina, isang home server, o isa na ibinigay mo sa isang agent. Ang _Setup > Security > Passwordless Login_ ay naglalagay ng key na nag-a-unlock ng disk sa boot image, kaya ang makina ay diretsong magbo-boot sa iyong desktop, para sa **Susunod na boot**, sa **Susunod na 3 boot**, o **Palagi**. Ang paggising mula sa sleep ay titigil din sa paghingi ng iyong password. Patakbuhin itong muli upang i-off ito, na mag-aalis ng key mula sa disk.

Habang naka-on ito, hindi na pinoprotektahan ng encryption ang makina laban sa sinumang kumuha nito: kasama nitong naglalakbay ang key. Buksan lamang ito hangga't kailangan mo ito.

## Secure Boot

Pinapasiyasat ng Secure Boot sa iyong computer na naka-sign ang bootloader at kernel bago nito simulan ang mga ito. Kailangan ito ng ilang laro, tulad ng [Fortnite](26-gaming.md#fortnite). Gumagana ito sa karamihan ng Intel at AMD PC. Hindi kasama ang mga Mac, ang Steam Deck, at ang HP ZBook Ultra G3a 16. Kailangan ng ZBook ng workaround para sa sleep na sumasalungat sa Secure Boot.

### Bago ka magsimula

- Kung gumagamit ka rin ng Windows na may BitLocker, [isuspinde ang BitLocker](#windows-and-bitlocker) bago baguhin ang anuman sa iyong mga UEFI setting.
- Patakbuhin ang `omarchy update` at mag-reboot kung hihilingin nito sa iyo.
- Sa iyong mga UEFI setting, buksan ang **TPM 2.0** (madalas na tinatawag na Intel PTT o AMD fTPM) at **IOMMU** (Intel VT-d o AMD-Vi).
- Dapat kang payagan ng iyong mga UEFI setting na i-clear ang mga Secure Boot key. Ang ilang laptop, tulad ng maraming Razer Blade, ay hindi, at hindi pa maaaring gumamit ng Secure Boot.
- Patakbuhin ang `omarchy-boot-backend`. Kung sabihin nitong `limine`, gamitin ang _Setup > Security > Secure Boot_ sa Omarchy menu (`Super + Space`) sa halip na ang mga hakbang sa ibaba. Ililipat muna nito ang iyong computer sa systemd-boot, ang boot loader na kailangan ng Secure Boot, na tumatagal ng dalawang reboot at hindi na maaaring bawiin, at pagkatapos ay gagabayan ka nito sa pagbukas ng Secure Boot. Binubura ng paglipat ang iyong mas lumang mga snapshot, at maaaring mawala ang Windows sa boot menu, kaya siguraduhing maaaring simulan ng sariling boot menu ng iyong computer ang Windows bago ka magsimula. Kung wala ang menu item na iyon, hindi available ang Secure Boot sa install na ito.
- Hindi gumagana ang hibernation habang naka-on ang Secure Boot, at ang ilang mas lumang snapshot ay hindi maaaring i-restore.

### Buksan ang Secure Boot

1. Suriin kung handa na ang iyong computer.

   ```bash
   sudo omarchy boot secure --check
   ```

   Kung wala itong i-print, handa ka na. Kung mag-ulat ito ng problema, ayusin ito (tingnan ang [Pag-troubleshoot](#troubleshooting)) at patakbuhin muli ang pagsusuri.

2. Kung na-setup mo na ang Omarchy Secure Boot at itinago ang mga key nito, o pinamamahalaan mo ang iyong mga key gamit ang `sbctl`, lumaktaw sa hakbang 3. Kung umaasa ka sa iba pang custom na Secure Boot key, huminto dito at makipag-ugnayan sa sinumang namamahala sa mga key na iyon. Ang pag-clear sa mga ito ay maaaring pumigil sa isa pang operating system na mag-boot. Kung hindi, mag-reboot papunta sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup`, i-clear ang lahat ng Secure Boot key gaya ng ipinapakita sa talahanayan sa ibaba, pagkatapos ay i-save at lumabas.

3. Bumalik sa Omarchy, buksan ang Secure Boot at mag-reboot:

   ```bash
   sudo omarchy boot secure enable
   ```

4. Karamihan sa mga computer ay kusang binubuksan ang Secure Boot pagkatapos nito. Kung hindi ito gawin ng sa iyo, buksan ito sa iyong mga UEFI setting. Sa mga ASUS board, itakda rin ang **OS Type** sa **Windows UEFI Mode**.

5. Suriin na gumagana ito. Dapat sabihin ng bawat linya ang `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Kung sinuspinde mo ang BitLocker, mag-boot sa Windows at [buksan itong muli](#windows-and-bitlocker).

### Pag-clear ng mga Secure Boot key

Piliin ang opsyong nagki-clear ng **lahat** ng key. Huwag piliin ang **Restore Factory Keys**, **Reset All Keys**, o **Reset BIOS Defaults**. Nag-iiba ang mga pangalan ng menu sa bawat modelo, kaya tingnan ang manual ng iyong computer kung hindi mo ito mahanap.

| Brand | Saan ito makikita |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: i-enable ang **Custom Mode**, pagkatapos ay **Delete All Keys**. Iwanang naka-on ang Custom Mode. Kung manatiling itim ang screen sa startup pagkatapos nito sa isang desktop na may graphics card, isaksak na lang ang monitor sa motherboard. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Sa ilang modelo, hindi nililinisan ng **Reset to Setup Mode** ang lahat ng ito. |
| **ASUS** | _Boot > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, i-off ang **Provision Factory Default Keys**, pagkatapos ay _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Reset to Setup Mode_. Sumagot ng hindi kung mag-alok ito ng **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: itakda ang **Secure Boot Mode** sa **Custom**, pagkatapos ay _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, pagkatapos ay kumpirmahin kapag nag-reboot ka. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Iwanang naka-on ang **Enforce Secure Boot**. |

### Windows and BitLocker

Kung gumagamit ka rin ng Windows na may BitLocker, i-save ang iyong 48-digit na recovery key sa ibang lugar maliban sa computer na ito. Bago baguhin ang anumang UEFI setting, magbukas ng terminal bilang administrator sa Windows at patakbuhin:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Kapag handa ka nang buksan muli ang BitLocker, simulan ang Windows mula sa sariling boot menu ng iyong computer at patakbuhin ito sa isang administrator terminal.

```powershell
manage-bde -protectors -enable C:
```

### I-off ang Secure Boot

1. Kung gumagamit ka ng Windows na may BitLocker, [isuspinde muna ito](#windows-and-bitlocker).
2. Mag-reboot papunta sa iyong mga UEFI setting gamit ang `systemctl reboot --firmware-setup` at itakda ang **Secure Boot** sa **Disabled**.
3. Bumalik sa Omarchy, patakbuhin:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Kung sinuspinde mo ang BitLocker, mag-boot sa Windows at [buksan itong muli](#windows-and-bitlocker).

### Pag-troubleshoot

| Problema | Solusyon |
|---|---|
| Binabanggit ng pagsusuri ang mga DKMS module | Hindi ma-load ng Secure Boot ang mga driver na ikaw mismo ang nag-build sa iyong computer. Alisin ang `-dkms` package na pinangalanan nito at ang natirang folder nito sa `/var/lib/dkms`, o palitan ito ng naka-sign na bersyon ng Omarchy, tulad ng `linux-omarchy-nvidia-open` para sa `nvidia-open-dkms`. Para sa mga Xbox controller, patakbuhin ang `omarchy install gaming xbox-controllers`. Kailangan ng mga naka-sign na driver na ang `linux-omarchy` ang iyong tanging kernel, at hindi pinipigilan sa mga update. |
| Nawawala ang TPM 2.0 | Buksan ang **TPM 2.0** (Intel PTT o AMD fTPM) sa iyong mga UEFI setting. Kung may setting para sa PCR bank, piliin ang **SHA-256**. |
| Hindi available ang IOMMU | Buksan ang **Intel VT-d** o **AMD-Vi** sa iyong mga UEFI setting. |
| `iommu.passthrough=0 missing or overridden` | Patakbuhin ang `sudo omarchy-boot-rebuild` at mag-reboot. |
| Isang `immutable` na error sa key habang nag-e-enroll | Maaaring isang key lamang ang na-clear ng iyong firmware. Kung nagse-setup ka gamit ang mga bagong key, gamitin ang opsyong nagki-clear ng **lahat** ng Secure Boot key. |
| `SecureBoot=0` pagkatapos mag-reboot | Buksan ang **Secure Boot** sa iyong mga UEFI setting. Sa mga ASUS board, itakda rin ang **OS Type** sa **Windows UEFI Mode**. |
| Isang `extra signature` na error | Ang isa pang tool, tulad ng `sbctl sign`, ay muling nag-sign ng mga boot file ng Omarchy. Patakbuhin ang `sudo omarchy boot secure status` at gamitin ang `sudo sbctl remove-file <path>` para sa bawat path na nakalista sa linyang `sbctl tracking`. Kung pinangalanan ng error ang kernel, i-reinstall ito gamit ang `sudo pacman -S linux-omarchy`. Kung pinangalanan nito ang loader, patakbuhin ang `sudo pacman -S systemd-boot-omarchy-signed`. Pagkatapos ay patakbuhin ang `sudo omarchy-boot-rebuild`. Huwag gamitin ang `sbctl sign` sa mga file ng Omarchy. |
| Tumangging tumakbo ang factory reset o snapshot restore | [I-off muna ang Secure Boot](#turn-off-secure-boot). |

## Mga Signing Key

Ang public key para sa lahat ng ISO signature at Omarchy repo package ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([i-verify sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Taglay rin ito ng `omarchy/omarchy-keyring` package at gagamitin ito upang maayos na mai-roll out ang anumang posibleng mga update.

Makikita mo ang signature para sa anumang ISO release sa pamamagitan ng pagdaragdag ng `.sig` sa URL nito, tulad ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
