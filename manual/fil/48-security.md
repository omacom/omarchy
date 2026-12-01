# Seguridad

Seryosong-seryoso ang Omarchy tungkol sa seguridad. Layunin nitong maging isang operating system na magagamit mo para gumawa ng _Real Work_ sa _Real World_. Kung saan hindi maaaring humantong sa isang emergency sa seguridad ang pagkawala ng laptop. Kaya narito ang ginagawa namin:

1. *Palaging naka-on ang full-disk encryption*: Ito ang pinakamahalagang hakbang para masiguro ang pisikal na proteksyon ng iyong data. Kung mawala o manakaw ang iyong computer, ganap na naka-encrypt ang data gamit ang karaniwang LUKS (Linux Unified Key Setup).
2. *Naka-enable ang firewall bilang default*: Naka-block ang lahat ng papasok na traffic bilang default, maliban sa iilan: port 53317 para sa [LocalSend](https://localsend.org/); mga DNS query sa sariling resolver ng computer sa Docker bridge address (172.17.0.1), na tinatanggap mula sa mga private address range na ibinibigay ng Docker sa mga container nito; at multicast DNS (port 5353), na nagbibigay-daan sa mga printer at iba pang device sa iyong network na mahanap ang isa't isa at nag-aanunsyo rin ng pangalan ng iyong computer doon. Bukod doon, pinapanatili ng firewall ang mga karaniwang allowance ng UFW para sa ping, pagkuha ng address mula sa iyong router (DHCP), at UPnP discovery. Naka-off pa nga ang ssh hanggang i-on mo ito sa pamamagitan ng _Setup > Security > SSHD_, na nag-o-authorize sa iyong SSH key, nag-o-off ng mga password login, at saka pa lang binubuksan ang port 22 (naka-rate limit laban sa brute force). Ina-lock down pa namin ang Docker access gamit ang [ufw-docker](https://github.com/chaifeng/ufw-docker) setup upang maiwasang aksidenteng ma-expose sa mundo ang iyong mga container.
3. *Palaging nasa Arch ang pinakabagong mga update*: Ang Arch, ang pinagbabatayang distro na pinagtayuan ng Omarchy, ay isang rolling distribution. Ibig sabihin, anumang security vulnerability na matuklasan at ma-patch sa anumang package ay mabilis na magiging available para i-install gamit ang `omarchy-update`. Sa ganoong paraan, palagi mong ginagamit ang pinakabago at pinakaligtas na mga bersyon ng lahat.
4. *Nagme-maintain ang Omarchy ng sarili nitong mga package at mirror*: Umaasa lamang ang Omarchy sa mga package mula sa sariling core/extra/multilib repository ng Arch (sa Arch Linux ARM sa mga ARM machine) at sa sarili nitong Omarchy Package Repository bilang default. Maaari kang mag-install ng software nang direkta mula sa AUR, ngunit hindi iyon ginagawa ng base install — iilang optional install lamang, tulad ng mga third-party browser, ang kumukuha mula sa AUR.
5. *Pinoprotektahan tayo ng Cloudflare laban sa DDoS*: Ang distribution infrastructure ng Omarchy — ang mga ISO, ang mga Omarchy package, ang Arch mirror — ay protektado sa likod ng mabigat na DDoS shield ng Cloudflare at naka-host sa kanilang CDN. Nagbibigay ito ng napakahusay na availability.

## Pagpapalit ng iyong mga password

Mayroon kang dalawang password sa isang encrypted install: ang nag-a-unlock sa drive sa boot, at ang ginagamit mo sa pag-log in at sa `sudo`. Ginagawa ng Setup na pareho ang mga ito. Pinapalitan ng _Update > Password_ sa Omarchy menu ang dalawa nang sabay, kaya nananatiling pareho ang mga ito: hihingin nito ang kasalukuyang password ng drive, pagkatapos ang bago, papalitan ang sa drive at pagkatapos ay itatakda ang iyong login password upang tumugma. Kung walang drive encryption, ang login password mo lang ang papalitan nito. Kung maantala ang isang pagpapalit, patakbuhin muli ang _Update > Password_: hihingin nito ang password na nag-a-unlock sa drive ngayon, tatapusin ang pagpapalit, at itatakda ang iyong login password dito. Upang palitan ang password ng isa pang encrypted drive, patakbuhin ang `omarchy-drive-password` sa isang terminal.

## Pagpapasa ng makinang nagamit mo na

Kung ibibigay mo ang iyong makina sa ibang tao, hindi mo kailangang i-reinstall ito. Patakbuhin ang _Remove > Factory Reset_ sa Omarchy menu, i-type ang `reset` upang kumpirmahin, ilagay ang iyong drive encryption password kung hingin, at mag-reboot. Buburahin niyon ang bawat user account at lahat ng nasa `/home`, itatapon ang lahat ng package at pagbabago sa system na ginawa mo mula noong installation, at lilinisin ang identity ng makina — mga network connection, host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para ilagay ng bagong may-ari ang sarili niyang pangalan, password, at encryption password.

Gumagana ito sa pamamagitan ng pag-restore sa baseline snapshot na kinukuha ng installer, kaya available lamang ito sa mga makinang na-install mula sa Omarchy ISO. At sa isang drive na na-install nang walang encryption, tulad ng pinayagan ng mga mas lumang installer, ang reset ay pagbura sa halip na secure erase, kaya kung sensitibo ang data, magsagawa na lang ng fresh install.

## Passwordless sudo

Minsan gusto mong tumigil na ang `sudo` sa pagtatanong, kadalasan kapag may AI agent na gumagawa ng mahabang trabaho sa system para sa iyo. Itatanong ng _Setup > Security > Passwordless Sudo_ kung gaano katagal papayagan ang access: **15 minutes**, **1 Hour**, **1 Day**, o **Permanently**. Lalabas ang isang pulang warning icon sa tabi ng iba pang indicator sa menu bar habang aktibo ang access. I-click ito o patakbuhin muli ang command upang i-off ang access. Maaari ka ring magpasa ng sarili mong bilang ng minuto (mula 1 hanggang 1440) gamit ang `omarchy-sudo-passwordless 30`, o gamitin ang `omarchy-sudo-passwordless permanent`.

Awtomatikong mag-e-expire ang naka-time na access, kabilang na kaagad pagkatapos mag-resume mula sa isang suspend na lumampas sa deadline. Tinatapos ito nang maaga ng pag-restart ng computer. Nabubuhay ang permanent access sa mga reboot at nananatiling naka-enable hanggang i-disable mo ito.

Tinatapos ng pag-update o pag-alis sa settings package ng Omarchy ang anumang pansamantalang grant bago magbago ang suporta nito sa expiry. Kung mag-ulat ang command ng authorization o cleanup error, ayusin ito bago subukang mag-enable ng isa pang grant; hindi nangangahulugang hindi aktibo ang passwordless access dahil may error.

Maging malinaw ang pananaw tungkol dito: habang naka-on ito, anumang tumatakbo bilang iyong user ay maaaring gumawa ng anuman bilang root nang hindi tinatanong. Iyon ang buong punto, at iyon din ang buong panganib.

## Passwordless login

Ang ilang makina ay kailangang magsimula nang walang sinumang naroon upang i-type ang disk password: isang remote machine, isang home server, o isang ibinigay mo sa isang agent. Naglalagay ang _Setup > Security > Passwordless Login_ ng key na nag-a-unlock sa disk sa boot image, kaya dumidiretso ang makina sa pag-boot sa iyong desktop, para sa **Next boot**, sa **Next 3 boots**, o **Always**. Titigil na rin ang paggising mula sa sleep sa paghingi ng iyong password. Patakbuhin itong muli upang i-off ito, na mag-aalis ng key mula sa disk.

Habang naka-on ito, hindi na pinoprotektahan ng encryption ang makina laban sa sinumang kumuha nito: kasama nitong naglalakbay ang key. I-on lamang ito hangga't kailangan mo ito.

## Mga Signing Key

Ang public key para sa lahat ng ISO signature at Omarchy repo package ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([i-verify sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Naglalaman din nito ang `omarchy/omarchy-keyring` package at gagamitin upang ma-rollout nang walang aberya ang anumang potensyal na update.

Mahahanap mo ang signature para sa anumang ISO release sa pamamagitan ng pagdaragdag ng `.sig` sa URL nito, tulad ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
