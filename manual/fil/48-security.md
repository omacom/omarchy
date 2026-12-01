# Seguridad

Sineseryoso nang husto ng Omarchy ang seguridad. Ito ay ginawa upang maging isang operating system na magagamit mo para gumawa ng _Real Work_ sa _Real World_. Kung saan ang pagkawala ng isang laptop ay hindi maaaring humantong sa isang emergency sa seguridad. Kaya narito ang ginagawa namin:

1. *Palaging naka-on ang full-disk encryption*: Ito ang pinakamahalagang hakbang sa pag-secure ng pisikal na proteksyon ng iyong data. Kung mawala o manakaw ang computer mo, ganap na naka-encrypt ang data gamit ang karaniwang LUKS (Linux Unified Key Setup).
2. *Naka-enable ang firewall bilang default*: Naka-block ang lahat ng papasok na traffic bilang default, maliban sa iilan: port 53317 para sa [LocalSend](https://localsend.org/); mga DNS query sa sariling resolver ng computer sa Docker bridge address (172.17.0.1), tinatanggap mula sa mga private address range na ibinibigay ng Docker sa mga container nito; at multicast DNS (port 5353), na hinahayaan ang mga printer at iba pang device sa network mo na mahanap ang isa't isa at ipinapahayag din doon ang pangalan ng computer mo. Bukod sa mga iyon, pinapanatili ng firewall ang mga karaniwang allowance ng UFW para sa ping, pagkuha ng address mula sa router mo (DHCP), at UPnP discovery. Naka-off pa nga ang ssh hanggang i-on mo ito sa pamamagitan ng _Setup > Security > SSHD_, na nag-o-authorize sa SSH key mo, nag-o-off ng mga password login, at saka pa lang binubuksan ang port 22 (may rate limit laban sa brute force). Hinihigpitan pa nga namin ang access sa Docker gamit ang setup ng [ufw-docker](https://github.com/chaifeng/ufw-docker) upang pigilan ang mga container mo na aksidenteng malantad sa mundo.
3. *Palaging may pinakabagong mga update ang Arch*: Ang Arch, ang pinagbabatayang distro kung saan itinayo ang Omarchy, ay isang rolling distribution. Nangangahulugan ito na ang anumang kahinaan sa seguridad na matuklasan at ma-patch sa anumang package ay mabilis na magiging available para i-install gamit ang `omarchy-update`. Sa ganoong paraan, palagi mong pinapatakbo ang pinakabago at pinakaligtas na mga bersyon ng lahat.
4. *Pinapanatili ng Omarchy ang sarili nitong mga package at mirror*: Umaasa lang ang Omarchy sa mga package mula sa sariling core/extra/multilib repository ng Arch (ang sa Arch Linux ARM sa mga ARM na makina) at sa sarili nitong Omarchy Package Repository bilang default. Maaari kang mag-install ng software nang direkta mula sa AUR, pero hindi ginagawa iyan ng base install — iilang opsyonal na install lang, tulad ng mga third-party na browser, ang kumukuha mula sa AUR.
5. *Pinoprotektahan tayo ng Cloudflare laban sa DDoS*: Ang imprastraktura ng pamamahagi ng Omarchy — ang mga ISO, ang mga package ng Omarchy, ang Arch mirror — ay protektado sa likod ng mabigat na DDoS shield ng Cloudflare at naka-host sa kanilang CDN. Nagbibigay ito ng napakahusay na availability.

## Pagpalit ng iyong mga password

May dalawa kang password sa isang naka-encrypt na install: ang isa na nag-a-unlock ng drive sa boot, at ang isa na ginagamit mo sa pag-log in at sa `sudo`. Ginagawa ng Setup na pareho sila. Binabago ng _Update > Password_ sa menu ng Omarchy ang pareho nang sabay, kaya mananatili silang pareho: humihingi ito ng kasalukuyang password ng drive, pagkatapos ang bago, binabago ang sa drive at pagkatapos ay itinatakda ang password mo sa login para tumugma. Kung walang drive encryption, password mo lang sa login ang binabago nito. Kung maantala ang isang pagpapalit, patakbuhin ulit ang _Update > Password_: hihingin nito ang password na nag-a-unlock ng drive ngayon, tatapusin ang pagpapalit, at itatakda ang password mo sa login dito. Para palitan ang password ng isa pang naka-encrypt na drive, patakbuhin ang `omarchy-drive-password` sa isang terminal.

## Pagpasa ng makinang nagamit mo na

Kung ibibigay mo ang makina mo sa iba, hindi mo kailangang i-reinstall ito. Patakbuhin ang _Remove > Factory Reset_ sa menu ng Omarchy, i-type ang `reset` para kumpirmahin, ilagay ang password ng drive encryption kung hilingin, at mag-reboot. Binubura niyan ang bawat user account at lahat ng nasa `/home`, itinatapon lahat ng package at pagbabago sa system na ginawa mo mula noong installation, at nililinis ang identity ng makina — mga network connection, host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para ilagay ng bagong may-ari nito ang sarili niyang pangalan at isang password, na nag-a-unlock din ng drive kung naka-encrypt ito.

Gumagana ito sa pamamagitan ng pagpapanumbalik ng baseline snapshot na kinukuha ng installer, kaya available lang ito sa mga makinang na-install mula sa Omarchy ISO. At sa isang drive na na-install nang walang encryption, tulad ng pinayagan ng mas lumang mga installer, ang isang reset ay pagbura sa halip na isang secure erase, kaya kung sensitibo ang data, magsagawa na lang ng fresh install sa halip.

## Sudo na walang password

Minsan gusto mong tumigil ang `sudo` sa pagtatanong, kadalasan kapag may AI agent na gumagawa ng mahabang trabaho sa system para sa iyo. Itinatanong ng _Setup > Security > Passwordless Sudo_ kung gaano katagal papayagan ang access: **15 minuto**, **1 Oras**, **1 Araw**, o **Permanente**. May pulang warning icon na lalabas sa tabi ng iba pang indicator sa menu bar habang aktibo ang access. I-click ito o patakbuhin ulit ang command para i-off ang access. Maaari ka ring magpasa ng sarili mong bilang ng minuto (mula 1 hanggang 1440) gamit ang `omarchy-sudo-passwordless 30`, o gamitin ang `omarchy-sudo-passwordless permanent`.

Awtomatikong nag-e-expire ang may oras na access, kabilang kaagad pagkatapos mag-resume mula sa isang suspend na lumampas sa deadline. Tinatapos ito nang maaga ng pag-restart ng computer. Nabubuhay ang permanenteng access pagkalipas ng mga reboot at nananatiling naka-enable hanggang i-disable mo ito.

Ang pag-update o pag-alis sa settings package ng Omarchy ay nagtatapos ng anumang pansamantalang grant bago magbago ang suporta nito sa expiry. Kung mag-ulat ang command ng isang authorization o cleanup error, resolbahin ito bago subukang mag-enable ng isa pang grant; hindi nangangahulugan ang isang error na hindi aktibo ang passwordless na access.

Maging malinaw ang mata tungkol dito: habang naka-on ito, anumang tumatakbo bilang iyong user ay maaaring gumawa ng anuman bilang root nang hindi tinatanong. Iyan ang buong punto, at iyan din ang buong panganib.

## Login na walang password

Ang ilang makina ay kailangang magsimula nang walang sinumang naroon para mag-type ng password ng disk: isang remote na makina, isang home server, o isa na ibinigay mo sa isang agent. Naglalagay ang _Setup > Security > Passwordless Login_ ng isang key na nag-a-unlock ng disk sa boot image, kaya dumidiretso ang makina sa boot papunta sa iyong desktop, para sa **Susunod na boot**, sa **Susunod na 3 boot**, o **Palagi**. Titigil din ang paggising mula sa sleep sa paghingi ng iyong password. Patakbuhin ito ulit para i-off ito, na nag-aalis ng key mula sa disk.

Habang naka-on ito, hindi na pinoprotektahan ng encryption ang makina laban sa sinumang kumuha nito: kasama nitong naglalakbay ang key. I-on lang ito hangga't kailangan mo ito.

## Mga Signing Key

Ang public key para sa lahat ng ISO signature at package ng Omarchy repo ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([beripikahin sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Nilalaman din ito ng package na `omarchy/omarchy-keyring` at gagamitin para maayos na mai-roll out ang anumang posibleng mga update.

Mahahanap mo ang signature para sa anumang ISO release sa pamamagitan ng pagdaragdag ng `.sig` sa URL nito, tulad ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
