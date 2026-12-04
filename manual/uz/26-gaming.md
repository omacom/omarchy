# O'yinlar

Omarchy faqat _pRoDUcTiVItY_ uchun emas, u ko'ngil ochish uchun ham, o'yin o'ynashdan ko'ra ko'proq zavq nima bor? Omarchy o'yin imkoniyatlarining butun to'plami bilan birga keladi — native va retro o'yinlar uchun Steam va RetroArch, Steam bo'lmagan do'konlar uchun Epic Games Launcher, Battle.net, Lutris va Heroic, PC strimingi uchun Moonlight, bulutli o'yinlar uchun Xbox Cloud Gaming + NVIDIA GeForce NOW, shuningdek abadiy Minecraft.

Valve'ning [proton moslik qatlami](https://en.wikipedia.org/wiki/Proton_(software)) ustidagi ajoyib ishi tufayli, hozir Linux'da o'ynash mumkin bo'lgan o'n minglab zamonaviy o'yinlar mavjud. Oh, aytgancha, [Steam Deck](https://store.steampowered.com/steamdeck/) aslida Arch'da ishlashini bilarmidingiz!

Barcha o'yin o'rnatuvchilari Omarchy menyusidagi _Install > Gaming_ ostida joylashgan (`Super + Space`). Agar ulardan birini bekor qilmoqchi bo'lsangiz, _Remove > Gaming_ dan foydalaning. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris va Heroic faqat x86 mashinalarida taklif qilinadi.

O'yin fokusda bo'lganda, sichqoncha kursori chetga chiqadi: u bir necha soniya harakatsiz turgandan keyin yashirinadi va sichqonchani harakatlantirganingizda qaytib keladi. Kontroller bilan o'ynaganingizda qulay.

## Steam

[Steam](https://store.steampowered.com/)'ni Omarchy menyusidan (`Super + Space`) _Install > Gaming > Steam_ ni tanlash orqali o'rnating.

Uni o'rnatganingizdan so'ng, Steam'ni `Super + Space` bilan ishga tushira olasiz.

Shuni yodda tutingki, Steam ishga tushishi 10-20 soniya vaqt olishi mumkin va u yuklanayotgani haqida hech qanday vizual xabar bermaydi.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/)'ni Omarchy menyusidan (`Super + Space`) _Install > Gaming > Epic Games_ ni tanlash orqali o'rnating.

### Fortnite

Fortnite Omarchy'da Epic'ning Linux beta versiyasida, Secure Boot sozlangan Intel va AMD PC'larda ishlaydi:

1. [Secure Boot](48-security.md#secure-boot)'ni sozlang.
2. Epic Games Launcher'ni o'rnating, tizimga kiring va Fortnite'ni o'rnating.
3. Fortnite'ni ishga tushiring va Easy Anti-Cheat ko'rsatmalariga amal qiling.

Turnirlar Linux beta versiyasida hali mavjud emas. [Epic'ning Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) ga qarang.

## RetroArch

[RetroArch](https://www.retroarch.com/)'ni Omarchy menyusidan (`Super + Space`) _Install > Gaming > RetroArch_ ni tanlash orqali o'rnating. U libretro yadrolarining to'liq to'plami bilan birga keladi, shuning uchun barcha klassik tizimlar qamrab olingan.

RetroArch o'sha mukammal retro ko'rinish uchun go'zal CRT Royale shader'i bilan to'liq oldindan sozlangan. Uning menyusi — joriy mavzuingiz ranglarida chizilgan neon panjara ustidagi piksel-art quyosh botishi bo'lib, ROM'laringizni skanerlaganingizdan so'ng har bir o'yin yonida quti rasmi joylashadi. Mavzularni almashtiring va RetroArch'ni keyingi safar ishga tushirganingizda menyu ham shunga ergashadi.

Boshlash uchun:

1. BIOS fayllaringizni `~/Games/bios` ga va ROM'laringizni `~/Games/roms` ga tashlang.
2. RetroArch'ni `Super + Space` bilan ishga tushiring va `retro` deb yozing.
3. `~/Games/roms` katalogini skanerlang va o'ynashga tayyorsiz.

Shuningdek, sevimli o'yinga ilova ishga tushirgichida o'z yozuvini _Install > Gaming > RetroArch Game Launcher_ bilan berishingiz mumkin, bu sizga yadro va ROM tanlash va `Super + Space` dan to'g'ridan-to'g'ri o'yinga o'tish imkonini beradi.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Xbox Cloud Gaming veb-ilovasini Omarchy menyusidan (`Super + Space`) _Install > Gaming > Xbox Cloud Gaming_ ni tanlash orqali o'rnating. Bu xizmat uchun "shunchaki" veb-ilova, lekin u tez ishga tushadi va 1080p'da ajoyib ishlaydi.

Xizmat mavjud bo'lgan joylarda Fortnite Microsoft hisobi bilan bepul strim qilinadi va bulutli o'yin imkoniyatiga ega Game Pass rejalari katalogning qolgan qismini ochadi.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Bulutli o'yin xizmati [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)'ni Omarchy menyusidan (`Super + Space`) _Install > Gaming > NVIDIA GeForce NOW_ ni tanlash orqali o'rnating. Linux'da native tarzda mavjud bo'lmagan nomlarni o'ynashning yana bir ajoyib usuli.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Minecraft'ni Omarchy menyusidan (`Super + Space`) _Install > Gaming > Minecraft_ ni tanlash orqali o'rnating.

Steam kabi, shuni yodda tutingki, tizimga kirgandan yoki ishga tushirgandan so'ng keyingi ekran paydo bo'lishi biroz vaqt olishi mumkin va kutayotganingizda hech qanday xabar olmaysiz.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox kontrollerlari shunchaki ishlaydi. Bittasini USB kabeli bilan ulang yoki uni Bluetooth orqali ulang (`Super + Ctrl + B`).

Agar simsiz kontroller ulangandan keyin yonib-o'chishda davom etsa, agar mavjud bo'lsa, Omarchy menyusidan (`Super + Space`) _Install > Gaming > Xbox Controllers_ ni ishga tushiring, keyin kontrollerni unuting va uni qaytadan ulang. Boshqa Bluetooth qurilmalarini ham qaytadan ulash kerak bo'lishi mumkin.

Agar siz boshqa yadro o'rnatgan bo'lsangiz yoki Omarchy yadrosini yangilanishlardan ushlab turgan bo'lsangiz, _Install > Gaming > Xbox Controllers_ Secure Boot o'chirilgan holda foydalanish uchun Bluetooth qo'llab-quvvatlashini qo'shadi. Imzolangan drayverga o'tish uchun, faqat Omarchy yadrosiga qayting, uning yangilanishiga ruxsat bering, keyin `omarchy install gaming xbox-controllers` ni ishga tushiring.

## Moonlight (PC'dan o'yin strimingi)

[Moonlight client](https://github.com/moonlight-stream/moonlight-qt)'ni Omarchy menyusidan (`Super + Space`) _Install > Gaming > Moonlight_ ni tanlash orqali o'rnating va siz [Sunshine](https://app.lizardbyte.dev/Sunshine/) ishlayotgan Windows PC'dan o'yinlarni strim qilishingiz mumkin.

Agar ikkala mashina ham simli ulangan bo'lsa, strim o'zini mahalliydek his qiladi. Native ruxsat, 120Hz va maksimal bitrate'ni o'rnating va siz Omarchy ish stolidan Valorant yoki Call of Duty kabi faqat Windows uchun mo'ljallangan o'yinlarni o'ynashingiz mumkin.

Shuningdek, `omarchy install service sunshine` ni ishga tushirish orqali Omarchy mashinasini host'ga aylantirishingiz mumkin, bu Sunshine'ni o'rnatadi va LAN hamda Tailscale'ingiz uchun Moonlight striming portlarini ochadi.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us)'ni Omarchy menyusidan (`Super + Space`) _Install > Gaming > Battle.net_ ni tanlash orqali o'rnating. Bu sizga Diablo, Starcraft va World of Warcraft kabi nomlarni GE-Proton ostida ishlaydigan mustaqil o'rnatish sifatida beradi — Steam, Lutris yoki Heroic kerak emas.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows o'yinlari)

[Lutris](https://lutris.net/)'ni Omarchy menyusidan (`Super + Space`) _Install > Gaming > Lutris_ ni tanlash orqali o'rnating. Lutris — yuqorida o'z o'rnatuvchisiga ega bo'lmagan EA va Ubisoft Connect kabi do'konlardan Windows o'yinlarini o'ynash usuli.

O'rnatish biroz qo'pol va ba'zida hech narsa bo'lmayotgandek ko'rinadi — shunchaki sabr qiling, u fonda ishlamoqda.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/)'ni Omarchy menyusidan (`Super + Space`) _Install > Gaming > Heroic Launcher_ ni tanlash orqali o'rnating. Heroic — GOG va Amazon Prime Gaming'dan o'yinlar uchun ochiq manbali ishga tushirgich va u sizning Epic Games kutubxonangizni ham ishlata oladi.

Lutris kabi, o'yinlarni o'rnatish paytida u sekin va qo'pol tuyulishi mumkin. Unga vaqt bering.
