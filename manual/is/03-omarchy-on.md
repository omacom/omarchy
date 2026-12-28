# Studdur vélbúnaður og sýndarvélar

Á PC-tölvu með Intel- eða AMD-örgjörva setur þú upp Omarchy með x86 ISO eins og lýst er í [Að setja upp Omarchy](02-getting-started.md). Þessi kafli fjallar um allt hitt: ARM-vélarnar og Mac-tölvurnar sem Omarchy styður, hvernig á að prófa það í sýndarvél og samfélagsverkefnin sem taka það lengra.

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

ASUS ProArt P14 og Dell XPS 16 Creator Edition eru studdar að fullu. Settu upp með ARM ISO, eins og í [Að setja upp Omarchy](02-getting-started.md).

Uppfærðu fastbúnað fartölvunnar fyrst: á forútgáfufastbúnaði getur NVIDIA GPU ekki ræst, og skjáborðið er teiknað af örgjörvanum í staðinn.

### NVIDIA DGX Spark

DGX Spark keyrir allt Omarchy-skjáborðið, svo hún getur verið daglega tölvan þín sem og kassi fyrir [staðbundin líkön](32-ai.md#local-models). Settu upp með ARM ISO. Slökkt er á biðstöðu og dvala á þessari vél, sjá [afl, svefn og dvali](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Snapdragon fartölvur

Settu upp með Snapdragon ISO. Omarchy setur upp hljóð-, rafhlöðu- og grafíkfastbúnað fyrir gerðina þína, svo það virkar jafnvel á vél sem hefur aldrei haft Windows á sér.

| Hversu vel | Gerðir |
| --- | --- |
| Best studdar | ASUS Zenbook A14 og Zenbook A16 |
| Rétt á eftir | Lenovo Yoga Slim 7x |
| Virka líka | ASUS Zenbook 14, Vivobook S 15 og S 16, og ProArt PZ13; Lenovo IdeaPad Slim 5x og IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, og Surface Pro 11; HP OmniBook X 14 og OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Sjá [Are We ARM Yet?](https://arewearmyet.com/) fyrir meira.

### Raspberry Pi 4

Raspberry Pi 4 Model B keyrir Omarchy úr ARM ISO, með Bluetooth og skjái allt að 1440p.

## Sýndarvélar

Sýndarvél (VM) gerir þér kleift að prófa Omarchy inni í stýrikerfinu sem þú keyrir nú þegar, án þess að setja neitt upp á disknum þínum.

| Hvar | Hvernig |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy) keyrir Omarchy í sýndarvél á hvaða Apple Silicon Mac sem er með macOS 15 eða nýrra, án þess að þurfa að skipta diski eða setja neitt upp við hliðina á macOS |
| VirtualBox | [Þú getur keyrt Omarchy inni í því líka](https://github.com/omacom/omarchy/discussions/176), en afköstin verða líklega ekki frábær |
| VMware Workstation á Windows 11 | [Omarchy hefur líka verið sett upp inni í því](https://github.com/omacom/omarchy/discussions/572) |

Þú getur líka prófað Omarchy á alvöru PC-tölvu án þess að setja það upp: ýttu á `Space` á velkomuskjá uppsetningarforritsins, eins og lýst er í [Að setja upp Omarchy](02-getting-started.md).

## Samfélagsverkefni

Þessi eru gerð af meðlimum samfélagsins, ekki af Omarchy sjálfu.

### Steam Deck

Steam Deck keyrir á Arch, sem þýðir að þú getur keyrt Omarchy á Steam Deck tækinu þínu. Altynbek Orumbayev er með [fullt uppsetningarskrift og útskýringu á því hvernig á að gera það](https://github.com/aorumbayev/deckarchy). Hversu flott er það!

### NixOS

Omarchy er í raun Arch + Hyprland, en Henry Sipp hefur [flutt kjarna uppsetningarinnar yfir í NixOS](https://github.com/henrysipp/omarchy-nix). Svo ef þú hefur verið nix-pilled, er þetta góður upphafspunktur. Það gæti haldist uppfært með nýjustu Omarchy-breytingunum eða ekki, en það er samt frekar flott!

## Eitthvað annað!

Ef þú ert að reyna að fá Omarchy til að keyra á uppsetningu sem ekki er fjallað um hér, skaltu bætast í #omarchy-on-other rásina á [Discord samfélagsins](https://discord.gg/tXFUdasqhY).
