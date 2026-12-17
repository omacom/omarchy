# Windows VM

Kapag may programang Windows na talagang kailangan mo, tulad ng Microsoft Office, maaari kang magpatakbo ng Windows 11 sa isang virtual machine (VM) mismo sa iyong Omarchy desktop. Para ito sa mga regular na application: walang GPU passthrough, kaya hindi ito angkop para sa paglalaro o pag-edit ng video. Available ito sa mga makinang x86_64 at aarch64 (pag-install ng Windows 11 on Arm sa aarch64, kabilang ang mga Apple Silicon Mac na nagpapatakbo ng Omarchy).

## Pag-install

Bago ka magsimula, suriin ang dalawang bagay:

- **Virtualization.** Kailangan ng iyong makina ng KVM, ang virtualization na built-in sa Linux, na sinusuportahan ng karamihan sa mga makina. Sa x86_64, minsan naka-off ito sa BIOS; sa aarch64, kailangang mag-boot ang Linux nang may access sa hypervisor mode (EL2). Sasabihin sa iyo ng installer kung hindi available ang KVM.
- **Espasyo sa disk.** Kailangan mo ang anumang ibibigay mo sa Windows, dagdag pa ang humigit-kumulang 10GB para sa mismong image.

Pagkatapos:

1. Piliin ang _Install > Windows_ sa menu ng Omarchy (`Super + Space`).
2. Sagutin kung gaano karaming RAM, ilang CPU core, at gaano karaming disk ang ibibigay (64GB o higit pa ang makatwirang pinakamababa).
3. Pumili ng username at password para sa Windows. Iwanang blangko ang mga iyon at makukuha mo ang `docker` / `admin`.
4. Hintayin ang pag-download. Normal ang 10-15 minuto, at maaari mong sundan ang progreso sa browser sa `http://127.0.0.1:8006`. Hihingin ng browser ang parehong username at password bago buksan ang console.

![Isang Windows desktop na nakabukas ang Outlook, tumatakbo sa isang window sa Omarchy](images/windows-vm.webp)

## Paggamit nito

Kapag na-install na ito, ilunsad ang _Windows_ sa menu ng Omarchy (`Super + Space`). Sinisimulan nito ang VM kung hindi pa ito tumatakbo at ikinokonekta ka rito nang full screen sa pamamagitan ng RDP, ang sariling remote desktop protocol ng Windows. Bigyan ito ng 15-30 segundo sa cold start.

Dala ng session ang tunog, ang iyong mikropono, at isang shared clipboard, kaya gumagana lang ang pagkopya ng text sa pagitan ng Linux at Windows. Sumusunod ang resolution sa iyong window, at ipinapasa ng Omarchy ang iyong display scaling, kaya hindi ito malabong kalat sa isang HiDPI screen.

Kapag isinara mo ang window, awtomatikong mag-shut down ang VM. Kung mas gusto mong iwan itong tumatakbo, sabihin nating may ginagawa ka roon, ilunsad ito gamit ang `omarchy windows vm launch --keep-alive` sa halip.

Nasa parehong command ang iba pang mga kontrol:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Pagbabahagi ng mga file

Awtomatikong ibinabahagi sa VM ang direktoryong `~/Windows` sa iyong home directory. Maglagay ng mga file roon kung gusto mong ma-access ang mga ito ng Windows. Nasa `~/.windows` ang sariling virtual disk ng VM.

Walang ibang maaabot ang Windows sa iyong file system, kaya ligtas ka mula sa anumang nakasasama sa panig ng Windows. Wala rin sa iyong network ang makakaabot sa Windows: sumasagot lamang ang mga port nito sa localhost, at humihingi ang web console sa port 8006 ng username at password ng Windows, kaya hindi mapapatakbo ng ibang local account ang VM.

Maaaring maging symlink ang dalawang folder papunta sa mga direktoryong pag-aari mo, na madaling gamitin kapag gusto mong ilagay ang virtual disk sa mas malaking drive. Sinusukat ng installer ang libreng espasyo sa file system na aktwal na naglalaman ng `~/.windows`. Panatilihing magkahiwalay na direktoryo ang dalawa, at huwag ilagay ang isa sa loob ng isa pa: binubura ng pag-alis ang laman ng direktoryo ng disk at pinananatili ang shared na direktoryo, at tumatanggi ang Omarchy na mag-alis ng anuman kung hindi nito matukoy ang pagkakaiba ng dalawa.

## Paglilisensya

Ang bersyong nai-install ay Windows 11 Pro, hindi pa activated. Kakailanganin mo ang sarili mong license key para magamit ang mga feature na nangangailangan nito.

Kung ipinadala ang computer na ito nang may Windows, nasa firmware pa rin ang OEM key kahit na-install na ang Omarchy. I-print ito gamit ang `omarchy windows key`. Nakatali ang key na iyon sa makinang ito. Ia-activate nito ang Windows na muling nai-install sa hardware na ito, ngunit karaniwang hindi nito ia-activate ang VM.

## Pagbabago o pag-alis nito

Para baguhin ang resource allocation sa ibang pagkakataon, patakbuhin ang `omarchy windows vm install` sa isang terminal, na muling isusulat ang configuration ng VM mula sa iyong mga sagot.

Nasa `/var/lib/omarchy/windows/docker-compose.yml` ang Docker Compose file ng VM at pag-aari ito ng root, kaya hindi ito muling maisusulat ng prosesong tumatakbo bilang ikaw. Kung kailangan mong i-edit ito nang mano-mano (halimbawa para mag-mount ng USB device), i-edit ito gamit ang `sudo` at tingnan ang lahat ng opsyon sa [proyektong Dockur Windows](https://github.com/dockur/windows).

Para tuluyang alisin ito, gamitin ang _Remove > Windows_ sa menu ng Omarchy. Binubura nito ang disk ng VM sa `~/.windows` at lahat ng nai-install sa loob ng Windows, kaya kopyahin muna palabas ng VM ang anumang kailangan mo. Hindi gagalawin ang iyong shared na folder na `~/Windows`.
