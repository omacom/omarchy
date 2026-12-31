# Studdur vélbúnaður og sýndarvélar

Á PC-tölvu með Intel- eða AMD-örgjörva setur þú Omarchy upp með x86 ISO eins og lýst er í [Að setja upp Omarchy](02-getting-started.md). Þessi kafli fjallar um allt hitt: ARM-vélarnar og Mac-tölvurnar sem Omarchy styður, hvernig á að prófa það í sýndarvél og verkefnin frá samfélaginu sem taka það lengra.

## Studdar vélar

| Vél | Hvernig á að setja upp | Athugasemdir |
| --- | --- | --- |
| Apple Silicon Mac-tölvur (M1, M2, M3 og MacBook Neo) | Úr macOS, við hliðina á macOS | Sjá [Omarchy fyrir Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| Intel Mac-tölvur | x86 ISO | Kemur í stað macOS. Sjá [Intel Mac-tölvur](05-mac-support.md#intel-macs) |
| NVIDIA RTX Spark fartölvur | ARM ISO | Sjá [hér fyrir neðan](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | Sjá [hér fyrir neðan](#nvidia-dgx-spark) |
| Snapdragon fartölvur | Snapdragon ISO | Sjá [hér fyrir neðan](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth og skjáir allt að 1440p |

### NVIDIA RTX Spark fartölvur

ASUS ProArt P14 og Dell XPS 16 Creator Edition eru með fullan stuðning. Settu upp með ARM ISO, eins og í [Að setja upp Omarchy](02-getting-started.md).

Uppfærðu fastbúnað fartölvunnar fyrst: með fastbúnaði fyrir útgáfu getur NVIDIA GPU ekki ræst og skjáborðið er teiknað af örgjörvanum í staðinn.

### NVIDIA DGX Spark

DGX Spark keyrir fullt Omarchy skjáborð, svo hún getur verið daglega tölvan þín jafnt sem vél fyrir [staðbundin líkön](32-ai.md#local-models). Settu upp með ARM ISO. Dvala og djúpdvala eru slökkt á þessari vél, sjá [afl, svefn og djúpdvala](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon fartölvur

Settu upp með Snapdragon ISO. Omarchy setur upp hljóð-, rafhlöðu- og grafíkfastbúnað fyrir gerðina þína, svo þetta virkar jafnvel á vél sem hefur aldrei haft Windows á sér.

Flaggskipin eru **ASUS Zenbook A14** og **Zenbook A16**, með **Lenovo Yoga Slim 7x** fast á hæla þeim. Allar staðfestar gerðir:

| Kynslóð | Gerðir |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) og Zenbook A16; HP OmniBook Ultra 14 og OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11) og IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" og 15") og Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15 og S 16 og ProArt PZ13; Dell XPS 13 9345 (þar á meðal Googlebook) og Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5 og OmniBook 3 (14-hz0 og 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x og IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" og 15"), Surface Pro 11 og Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" og 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

Sjá [Are We ARM Yet?](https://arewearmyet.com/) fyrir meira.

### Raspberry Pi 4

Raspberry Pi 4 Model B keyrir Omarchy af ARM ISO, með Bluetooth og skjái allt að 1440p.

## Sýndarvélar

Sýndarvél (VM) gerir þér kleift að prófa Omarchy inni í stýrikerfinu sem þú keyrir nú þegar, án þess að setja neitt upp á disknum þínum.

| Hvar | Hvernig |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) keyrir Omarchy í sýndarvél á hvaða Apple Silicon Mac sem er með macOS 15 eða nýrra, án þess að þurfa að skipta diski eða setja neitt upp við hliðina á macOS |
| VirtualBox | [Þú getur líka keyrt Omarchy inni í því](https://github.com/omacom/omarchy/discussions/176), en afköstin verða líklega ekki frábær |
| VMware Workstation á Windows 11 | [Omarchy hefur líka verið sett upp inni í því](https://github.com/omacom/omarchy/discussions/572) |

Þú getur líka prófað Omarchy á alvöru PC-tölvu án þess að setja það upp: ýttu á `Space` á velkomuskjá uppsetningarforritsins, eins og lýst er í [Að setja upp Omarchy](02-getting-started.md).

## Verkefni frá samfélaginu

Þessi eru gerð af meðlimum samfélagsins, ekki af Omarchy sjálfu.

### Steam Deck

Steam Deck keyrir Arch, sem þýðir að þú getur keyrt Omarchy á Steam Deck tölvunni þinni. Altynbek Orumbayev er með [fullt uppsetningarforskrift og útskýringu á hvernig á að gera það](https://github.com/aorumbayev/deckarchy). Hversu flott er það ekki!

### NixOS

Omarchy er í raun Arch + Hyprland, en Henry Sipp hefur [flutt kjarnann í uppsetningunni yfir á NixOS](https://github.com/henrysipp/omarchy-nix). Svo ef þú hefur tekið nix-pilluna er þetta góður byrjunarreitur. Það gæti haldist í takt við nýjustu breytingar á Omarchy eða ekki, en það er samt ansi flott!

## Eitthvað annað!

Ef þú ert að reyna að fá Omarchy til að keyra á uppsetningu sem ekki er fjallað um hér, skaltu ganga í #omarchy-on-other rásina á [Discord samfélagsins](https://discord.gg/tXFUdasqhY).
