# Pag-troubleshoot

### Nasira ko ang system ko dahil sa isang update!

Subukan mo muna na [i-rollback ang system mo](47-system-snapshots.md) sa bersyon bago ang kamakailan mong update. Kung hindi iyon gumana, gamitin ang `omarchy-debug` para ibahagi ang problema mo sa #omarchy-help sa Discord. At kung mabigo ang lahat ng iyon, maaari mong muling i-install ang mga default na config at package gamit ang `omarchy-reinstall`.

### Bakit ang laki ng ilang apps sa display ko?

Ipinagpapalagay ng Omarchy na mayroon kang 2x high-resolution display para sa GTK at X11 apps, kaya itinatakda nito ang `GDK_SCALE` sa 2 hanggang sa pumili ka ng scale sa display panel (`Super + Ctrl + D`). Kung nasa 1x display ka at lumalabas na napakalaki ng GTK o X11 apps, pumili ng 1x para rito sa display panel, o idagdag ang `hl.env("GDK_SCALE", "1")` sa `~/.config/hypr/monitors.lua` (at pagkatapos ay i-restart ang anumang app na napakalaki). Tingnan ang [manual tungkol sa mga monitor](33-monitors.md).

Para sa Spotify, maaari mong gamitin ang `Ctrl + Minus` para paliitin ang UI (at `Ctrl + Plus` para palakihin ito).

### Bakit huminto sa paggana ang lahat ng Super key binds ko?

Sa ilang ASUS ROG at TUF laptops, ang `Fn + Super` ay isang chord na madaling makaligtaan na nagto-toggle ng firmware Windows-key lock (ginawa para sa gaming para hindi ka aksidenteng makaalis sa isang laro). Walang lumalabas sa screen na magsasabi sa iyo na nangyari ito. Habang naka-on ang lock, wala talagang inilalabas ang Super — kaya humihinto ang bawat Omarchy bind na gumagamit ng Super, at mukhang nasira ang Hyprland.

Pindutin ang `Fn + Super` nang isang beses bago ka maghalungkat sa `~/.config/hypr/`, at kung hindi niyon maibalik ang Super, pindutin itong muli para hindi mo maiwang naka-on ang lock. Hindi ito Fn-lock, na binabago lang kung ano ang ginagawa ng hilera ng F-key.

### Huminto na lang sa paggana ang Wi-Fi, Bluetooth, audio, o trackpad ko

Bago ka mag-reboot, subukang i-restart nang mag-isa ang subsystem na may problema. Ang _Update > Hardware_ sa Omarchy menu ay may Wi-Fi, Bluetooth, Audio, at Trackpad, at inaayos ng pag-reload sa isa sa mga iyon ang karamihan ng mga sitwasyong "gumana ito limang minuto lang ang nakalipas" — isang Bluetooth headset na ayaw muling kumonekta, isang trackpad na namatay pagkatapos ng suspend, tunog na nawala nang mag-unplug ka ng monitor.

### Bakit hindi tumutugtog ang external speakers ko?

Malamang dahil hindi sila nakatakda bilang primary output. I-click ang speaker icon sa kanang bahagi ng bar, at bubuksan nito ang volume popup kung saan maaari mong piliin ang output device (at ihalo rin ang volume ng bawat app).

### Kakaiba ang tunog ng laptop speakers ko

Sa ilang laptops, awtomatikong naglalapat ang Omarchy ng speaker tuning na nagwawasto sa frequency response ng built-in speakers. Sinasabi sa iyo ng `omarchy audio tuning status` kung may aktibo nito sa machine mo, at pinapatay ito ng `omarchy audio tuning off` kung mas gusto mong marinig ang speakers nang hilaw.

### Bakit hindi ako makapag-login o makapag-sudo gamit ang password ko?

Malamang mali ang pag-type mo rito nang sampung beses at na-lock out ka. Kusang mawawala ang lockout pagkalipas ng dalawang minuto. Kung hindi ka makapaghintay, at nangyayari ito sa lock screen, maaari mong pindutin ang `CTRL + ALT + F2` para magsimula ng bagong TTY kung saan maaari kang mag-login bilang root, pagkatapos ay patakbuhin ang `faillock --reset --user [your-username]`. Ire-reset niyon ang lockout, at ayos ka na.

### Tinatanggap ang password ko, pero bumabalik ako sa login screen

Maaaring pigilan ng sirang session environment file ang desktop na magsimula kahit tama ang password mo. Lalo itong sulit tingnan pagkatapos i-edit ang `~/.config/uwsm/env.d/`.

Pindutin ang `Ctrl + Alt + F2`, mag-login gamit ang normal mong username at password, at suriin ang user journal ng kasalukuyang boot:

```bash
journalctl --user -b -t uwsm_env-preloader --no-pager
```

Maghanap ng error na nagpapangalan sa isa sa environment files mo, tulad ng `bad substitution`, bago ang isang mensahe na hindi nakita ang env output mark. Ilipat ang file na iyon palabas ng `env.d` bago subukang mag-login muli. Halimbawa, kung pinapangalanan ng error ang `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Nilalaktawan ng UWSM ang isang file na may syntax error, pero ang isang fatal error na lumalabas lang habang tumatakbo ang file, tulad ng `bad substitution`, ay maaari pa ring pigilan ang desktop na magsimula. Hindi inaayos ng system snapshot rollback ang mga file na ito, dahil hindi niro-rollback ang `/home`.

Kapag makapag-login ka na, ayusin ang na-save na kopya bago ito ibalik. Nahuhuli ng `sh -n` ang mga syntax error nang hindi pinapatakbo ang file, pero hindi nito mahuhuli ang bawat error na nangyayari kapag na-source ito. Panatilihing bukas ang isang gumaganang terminal habang sinusubukan ang mga pagbabago.

### Bakit hindi lumalabas ang mga authorization prompt ng 1Password ko para sa 1Password SSH Agent / CLI?

Maaari itong mangyari sa 2 dahilan:

Para lumabas ang rich approval prompt, kailangang naka-on ang Settings > Advanced > Use Hardware Acceleration. _Tandaan: Kailangan ng reboot para magsimulang gumana ito._

 ![troubleshooting-1password](images/troubleshooting-1password.webp)

O kung hindi mo pa nailulunsad ang 1Password mula nang mag-boot up, hindi lalabas ang prompt.
