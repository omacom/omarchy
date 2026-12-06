# Windows VM

Kapag may Windows program na talagang kailangan mo, tulad ng Microsoft Office, maaari kang magpatakbo ng Windows 11 sa isang virtual machine (VM) mismo sa iyong Omarchy desktop. Para ito sa mga regular na application: walang GPU passthrough, kaya hindi ito angkop para sa gaming o video editing. Available lang ito sa mga x86_64 machine.

## Pag-install

Bago ka magsimula, tingnan ang dalawang bagay:

- **Virtualization.** Kailangan ng machine mo ng KVM, ang virtualization na built-in sa Linux, na sinusuportahan ng karamihan sa mga machine. Minsan naka-off ito sa BIOS, at sasabihin sa iyo ng installer kung ganoon ang kaso.
- **Disk space.** Kailangan mo ang anumang ibibigay mo sa Windows, dagdag pa ang humigit-kumulang 10GB para sa image mismo.

Pagkatapos:

1. Piliin ang _Install > Windows_ mula sa Omarchy menu (`Super + Space`).
2. Sagutin kung gaano karaming RAM, ilang CPU cores, at gaano karaming disk ang ibibigay (64GB o higit pa ang makatwirang minimum).
3. Pumili ng Windows username at password. Iwanang blanko ang mga iyon at makukuha mo ang `docker` / `admin`.
4. Hintayin ang download. Normal ang 10-15 minuto, at maaari mong sundan ang progress sa browser sa `http://127.0.0.1:8006`. Hihingin ng browser ang parehong username at password bago buksan ang console.

![Isang Windows desktop na may Outlook na bukas, tumatakbo sa isang window sa Omarchy](images/windows-vm.webp)

## Paggamit nito

Kapag na-install na ito, ilunsad ang _Windows_ mula sa Omarchy menu (`Super + Space`). Sinisimulan nito ang VM kung hindi pa ito tumatakbo at ikinokonekta ka rito nang full screen sa pamamagitan ng RDP, ang sariling remote desktop protocol ng Windows. Bigyan ito ng 15-30 segundo sa isang cold start.

Dala ng session ang tunog, ang mikropono mo, at isang shared clipboard, kaya gumagana lang ang pagkopya ng text sa pagitan ng Linux at Windows. Sumusunod ang resolution sa window mo, at ipinapasa ng Omarchy ang display scaling mo, kaya hindi ito malabong kalat sa isang HiDPI screen.

Kapag isinara mo ang window, awtomatikong mag-shut down ang VM. Kung mas gusto mong iwan itong tumatakbo, sabihin nating may gumagana roon, ilunsad ito gamit ang `omarchy windows vm launch --keep-alive` sa halip.

Ang iba pang mga control ay nasa parehong command:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Pagbabahagi ng mga file

Ang directory na `~/Windows` sa iyong home directory ay awtomatikong ibinabahagi sa VM. Maglagay ng mga file roon kung gusto mong ma-access ng Windows ang mga ito. Ang sariling virtual disk ng VM ay nasa `~/.windows`.

Walang ibang maaabot ang Windows sa iyong file system, kaya ligtas ka mula sa anumang masama sa panig ng Windows. Wala rin sa iyong network ang makakaabot sa Windows: sumasagot lang ang mga port nito sa localhost, at humihingi ang web console sa port 8006 ng Windows username at password, kaya hindi mamamaneho ng ibang local account ang VM.

Parehong folder ay maaaring mga symlink sa mga directory na pagmamay-ari mo, na madaling gamitin kapag gusto mo ang virtual disk sa isang mas malaking drive. Sinusukat ng installer ang free space sa filesystem na aktwal na naglalaman ng `~/.windows`. Panatilihin ang dalawa bilang magkahiwalay na mga directory, at huwag ilagay ang isa sa loob ng isa pa: binubura ng pag-alis ang laman ng disk directory at pinapanatili ang shared na isa, at tumatanggi ang Omarchy na mag-alis ng anuman kung hindi nito matukoy ang pagkakaiba ng dalawa.

## Paglilisensya

Ang bersyong naka-install ay Windows 11 Pro, hindi activated. Kakailanganin mo ng sarili mong license key para magamit ang mga gated feature.

Kung dumating ang computer na ito na may Windows, nasa firmware pa rin ang OEM key kahit pagkatapos i-install ang Omarchy. I-print ito gamit ang `omarchy windows key`. Nakagapos ang key na iyon sa machine na ito. I-activate nito ang Windows na muling na-install sa hardware na ito, ngunit karaniwan ay hindi nito i-activate ang VM.

## Pagbabago o pag-alis nito

Para baguhin ang resource allocation sa ibang pagkakataon, patakbuhin ang `omarchy windows vm install` sa isang terminal, na muling isusulat ang configuration ng VM mula sa iyong mga sagot.

Ang Docker Compose file ng VM ay nasa `/var/lib/omarchy/windows/docker-compose.yml` at pagmamay-ari ng root, kaya hindi ito muling maisusulat ng isang process na tumatakbo bilang ikaw. Kung kailangan mong i-hand-edit ito (halimbawa para mag-mount ng isang USB device), i-edit ito gamit ang `sudo` at tingnan ang lahat ng mga option sa [ang Dockur Windows project](https://github.com/dockur/windows).

Para alisin ang buong bagay, gamitin ang _Remove > Windows_ mula sa Omarchy menu. Buburahin nito ang disk ng VM sa `~/.windows` at lahat ng naka-install sa loob ng Windows, kaya kopyahin muna palabas ng VM ang anumang kailangan mo. Iiwanang mag-isa ang iyong shared na `~/Windows` folder.
