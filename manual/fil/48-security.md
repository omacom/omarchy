# Seguridad

Seryosong-seryoso ang Omarchy pagdating sa seguridad. Ito ay ginawa para maging isang operating system na magagamit mo para gumawa ng _Real Work_ sa _Real World_. Kung saan ang pagkawala ng laptop ay hindi maaaring humantong sa isang emergency sa seguridad. Kaya narito ang ginagawa namin:

1. *Palaging naka-on ang full-disk encryption*: Ito ang pinakamahalagang hakbang para masiguro ang pisikal na proteksyon ng data mo. Kung mawala o manakaw ang computer mo, ganap na naka-encrypt ang data gamit ang karaniwang LUKS (Linux Unified Key Setup).
2. *Naka-enable ang firewall bilang default*: Naka-block ang lahat ng papasok na traffic bilang default, maliban sa iilan: port 53317 para sa [LocalSend](https://localsend.org/); mga DNS query papunta sa sariling resolver ng computer sa Docker bridge address (172.17.0.1), na tinatanggap mula sa mga private address range na ibinibigay ng Docker sa mga container nito; at multicast DNS (port 5353), na hinahayaan ang mga printer at iba pang device sa network mo na mahanap ang isa't isa at ipinapahayag din doon ang pangalan ng computer mo. Bukod pa roon, pinapanatili ng firewall ang mga karaniwang allowance ng UFW para sa ping, pagkuha ng address mula sa router mo (DHCP), at UPnP discovery. Kahit ang ssh ay naka-off hanggang i-on mo ito sa pamamagitan ng _Setup > Security > SSHD_, na nag-o-authorize sa SSH key mo, nag-o-off ng mga password login, at saka pa lang binubuksan ang port 22 (naka-rate limit laban sa brute force). Ni-lock down pa namin ang access sa Docker gamit ang [ufw-docker](https://github.com/chaifeng/ufw-docker) setup para maiwasang aksidenteng ma-expose sa mundo ang mga container mo.
3. *Palaging may pinakabagong mga update ang Arch*: Ang Arch, ang pinagbabatayang distro na pinagtayuan ng Omarchy, ay isang rolling distribution. Ibig sabihin, ang anumang kahinaan sa seguridad na matuklasan at ma-patch sa anumang package ay mabilis na makukuha para ma-install gamit ang `omarchy-update`. Sa ganoong paraan, palagi mong pinapatakbo ang pinakabago at pinakaligtas na mga bersyon ng lahat.
4. *Ang Omarchy ang nagpapanatili ng sarili nitong mga package at mirror*: Umaasa lang ang Omarchy bilang default sa mga package mula sa sariling core/extra/multilib repository ng Arch (Arch Linux ARM sa mga ARM machine, pati Asahi ALARM sa Apple Silicon) at sa sarili nitong Omarchy Package Repository. Maaari kang mag-install ng software nang direkta mula sa AUR, pero hindi iyon ginagawa ng base install — iilang opsyonal na install lang, tulad ng mga third-party browser, ang kumukuha mula sa AUR.
5. *Pinoprotektahan kami ng Cloudflare laban sa DDoS*: Ang imprastraktura ng pamamahagi ng Omarchy — ang mga ISO, ang mga Omarchy package, ang Arch mirror — ay protektado sa likod ng mabigat na DDoS shield ng Cloudflare at naka-host sa kanilang CDN. Nagbibigay ito ng napakahusay na availability.

## Pagpapalit ng mga password mo

May dalawa kang password sa isang naka-encrypt na install: ang nag-a-unlock ng drive sa boot, at ang ginagamit mo sa pag-log in at `sudo`. Ginagawa ng Setup na pareho ang dalawa. Binabago ng _Update > Password_ sa Omarchy menu ang pareho nang sabay, kaya nananatili silang pareho: hihingin nito ang kasalukuyang password ng drive, pagkatapos ang bago, babaguhin ang sa drive at pagkatapos ay ise-set ang login password mo para tumugma. Kung walang drive encryption, ang login password mo lang ang babaguhin nito. Kung maantala ang isang pagpapalit, patakbuhin ulit ang _Update > Password_: hihingin nito ang password na nag-a-unlock ng drive ngayon, tatapusin ang pagpapalit, at ise-set ang login password mo dito. Para palitan ang password ng isa pang naka-encrypt na drive, patakbuhin ang `omarchy-drive-password` sa isang terminal.

## Pagpapasa ng makinang nagamit mo na

Kung ibibigay mo ang makina mo sa ibang tao, hindi mo kailangang i-reinstall ito. Patakbuhin ang _Remove > Factory Reset_ sa Omarchy menu, i-type ang `reset` para kumpirmahin, ilagay ang drive encryption password mo kung hingin, at mag-reboot. Buburahin niyon ang bawat user account at lahat ng nasa `/home`, itatapon ang lahat ng package at pagbabago sa system na ginawa mo mula noong installation, at lilinisin ang pagkakakilanlan ng makina — mga network connection, host key, at lahat. Ang babalik ay ang setup wizard mula sa unang boot, handa para ilagay ng bagong may-ari nito ang sarili nilang pangalan, password, at encryption password.

Gumagana ito sa pamamagitan ng pagpapanumbalik ng baseline snapshot na kinukuha ng installer, kaya available lang ito sa mga makinang na-install mula sa Omarchy ISO. At sa isang drive na na-install nang walang encryption, gaya ng pinayagan ng mas lumang mga installer, ang reset ay pagbura sa halip na secure erase, kaya kung sensitibo ang data, magsagawa na lang ng fresh install.

## Sudo na walang password

Minsan gusto mong tumigil na sa pagtatanong ang `sudo`, kadalasan kapag isang AI agent ang gumagawa ng mahabang trabaho sa system para sa iyo. Tatanungin ng _Setup > Security > Passwordless Sudo_ kung gaano katagal papayagan ang access: **15 minutes**, **1 Hour**, **1 Day**, o **Permanently**. May lalabas na pulang warning icon sa tabi ng iba pang indicator sa menu bar habang aktibo ang access. I-click ito o patakbuhin ulit ang command para i-off ang access. Maaari ka ring magpasa ng sarili mong bilang ng minuto (mula 1 hanggang 1440) gamit ang `omarchy-sudo-passwordless 30`, o gamitin ang `omarchy-sudo-passwordless permanent`.

Awtomatikong nag-e-expire ang naka-time na access, kasama na kaagad pagkatapos mag-resume mula sa isang suspend na lumampas sa deadline. Tinatapos ito nang maaga ng pag-restart ng computer. Nakakaligtas ang permanenteng access sa mga reboot at nananatiling naka-enable hanggang i-disable mo ito.

Tinatapos ng pag-update o pag-alis ng settings package ng Omarchy ang anumang pansamantalang grant bago magbago ang suporta nito sa expiry. Kung mag-ulat ang command ng error sa authorization o cleanup, resolbahin ito bago subukang mag-enable ng isa pang grant; hindi ibig sabihin ng isang error na hindi aktibo ang passwordless access.

Maging malinaw ang mata mo tungkol dito: habang naka-on ito, anumang tumatakbo bilang user mo ay maaaring gumawa ng kahit ano bilang root nang hindi tinatanong. Iyan ang buong punto, at iyan din ang buong panganib.

## Login na walang password

Kailangang magsimula ang ilang makina nang walang sinuman doon para mag-type ng disk password: isang remote machine, isang home server, o isa na ibinigay mo sa isang agent. Naglalagay ang _Setup > Security > Passwordless Login_ ng isang key na nag-a-unlock ng disk sa boot image, kaya dumidiretso ang makina sa boot papunta sa desktop mo, para sa **Next boot**, sa **Next 3 boots**, o **Always**. Titigil na rin sa paghingi ng password mo ang paggising mula sa sleep. Patakbuhin ito ulit para i-off ito, na mag-aalis ng key mula sa disk.

Habang naka-on ito, hindi na pinoprotektahan ng encryption ang makina laban sa sinumang kumuha nito: kasama nitong naglalakbay ang key. I-on lang ito hangga't kailangan mo ito.

## Mga Signing Key

Ang public key para sa lahat ng ISO signature at Omarchy repo package ay `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([i-verify sa openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Nilalaman din ito ng `omarchy/omarchy-keyring` package at gagamitin para ma-roll out nang maayos ang anumang potensyal na update.

Mahahanap mo ang signature para sa anumang ISO release sa pamamagitan ng pagdaragdag ng `.sig` sa URL nito, tulad ng `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
