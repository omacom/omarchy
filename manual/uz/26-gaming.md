# O‘yinlar

Omarchy faqat _pRoDUcTiVItY_ uchun emas, u dam olish uchun ham, o‘yindan ko‘ra qiziqarliroq nima bor? Omarchy butun boshli o‘yin imkoniyatlari to‘plami bilan keladi — mahalliy va retro o‘yinlar uchun Steam va RetroArch, Steamdan tashqari do‘konlar uchun Epic Games Launcher, Battle.net, Lutris va Heroic, PC strimingi uchun Moonlight, bulutli o‘yinlar uchun Xbox Cloud Gaming + NVIDIA GeForce NOW, shuningdek hech qachon eskirmaydigan Minecraft.

Valve kompaniyasining [proton moslik qatlami](https://en.wikipedia.org/wiki/Proton_(software)) ustidagi ajoyib ishi tufayli, endi Linuxda o‘ynash mumkin bo‘lgan o‘n minglab zamonaviy o‘yinlar bor. Oh, [Steam Deck](https://store.steampowered.com/steamdeck/) aslida Archda ishlashini bilarmidingiz!

Barcha o‘yin o‘rnatuvchilari Omarchy menyusidagi _Install > Gaming_ ostida joylashgan (`Super + Space`). Agar birortasini bekor qilmoqchi bo‘lsangiz, _Remove > Gaming_ dan foydalaning. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris va Heroic faqat x86 mashinalarida taklif etiladi.

O‘yin fokusda bo‘lganda, sichqoncha kursori yo‘ldan chetlashadi: u bir necha soniya harakatsiz turgandan keyin yashirinadi va sichqonchani qimirlatganingizda qaytib keladi. Kontroller bilan o‘ynaganda qulay.

## Steam

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Steam_ ni tanlab [Steam](https://store.steampowered.com/) ni o‘rnating.

Uni o‘rnatganingizdan so‘ng, Steam ni `Super + Space` bilan ishga tushira olasiz.

Esda tuting, Steam ishga tushishi 10-20 soniya vaqt olishi mumkin va u yuklanayotgani haqida hech qanday vizual ma’lumot bermaydi.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Epic Games_ ni tanlab [Epic Games Launcher](https://launcher.epicgames.com/) ni o‘rnating. Bu Epic kompaniyasining o‘zining mahalliy Linux ishga tushirgichi, hali ham preview bosqichida va Windows o‘yini birinchi marta kerak qilganda Protonni o‘zi sozlaydi. Anti-cheatga tayanadigan o‘yinlar, masalan Fortnite, hali Linuxda ishlamaydi.

## RetroArch

Omarchy menyusidan (`Super + Space`) _Install > Gaming > RetroArch_ ni tanlab [RetroArch](https://www.retroarch.com/) ni o‘rnating. U libretro yadrolarining to‘liq to‘plami bilan keladi, shuning uchun barcha klassik tizimlar qamrab olingan.

RetroArch o‘sha mukammal retro ko‘rinish uchun chiroyli CRT Royale shaderi bilan to‘liq oldindan sozlangan.

Boshlash uchun:

1. BIOS fayllaringizni `~/Games/bios` ga va ROMlaringizni `~/Games/roms` ga tashlang.
2. RetroArch ni `Super + Space` bilan va `retro` deb yozib ishga tushiring.
3. `~/Games/roms` katalogini skanerlang va o‘ynashga tayyorsiz.

Sevimli o‘yinga ilova ishga tushirgichida alohida yozuv ham berishingiz mumkin: _Install > Gaming > RetroArch Game Launcher_ yadro va ROM tanlash imkonini beradi va `Super + Space` dan to‘g‘ridan-to‘g‘ri o‘yinga sakrash mumkin.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Xbox Cloud Gaming_ ni tanlab Xbox Cloud Gaming veb-ilovasini o‘rnating. Bu xizmat uchun "shunchaki" veb-ilova, lekin u tez ishga tushadi va 1080p da ajoyib ishlaydi.

Agar sizda allaqachon Xbox Game Pass bo‘lsa, bu Fortnite va Linuxda mahalliy tarzda ishga tushirib bo‘lmaydigan boshqa nomdagi o‘yinlarni o‘ynashning mustahkam usuli.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy menyusidan (`Super + Space`) _Install > Gaming > NVIDIA GeForce NOW_ ni tanlab bulutli o‘yin xizmati [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) ni o‘rnating. Linuxda mahalliy tarzda mavjud bo‘lmagan nomdagi o‘yinlarni o‘ynashning yana bir ajoyib usuli.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Minecraft_ ni tanlab Minecraftni o‘rnating.

Steam kabi, esda tuting, tizimga kirgandan yoki ishga tushirgandan keyin keyingi ekran paydo bo‘lguncha biroz vaqt o‘tishi mumkin va siz kutayotgan vaqtingizda hech qanday ma’lumot olmaysiz.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Xbox Controllers_ ni tanlab Bluetooth Xbox kontrollerlari uchun yordamni o‘rnating. Kontrollerlarni Bluetooth (`Super + Ctrl + B`) orqali ulang va ular barcha o‘yinlaringizda ishlaydi. Agar kontrolleringizni USB-C kabeli bilan shunchaki ulayotgan bo‘lsangiz, sizga bu kerak emas.

## Moonlight (Game streaming from a PC)

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Moonlight_ ni tanlab [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) ni o‘rnating va siz [Sunshine](https://app.lizardbyte.dev/Sunshine/) ishlayotgan Windows PC dan o‘yinlarni strim qilishingiz mumkin.

Agar Omarchy mashinangiz ham, uzoqdagi o‘yin PC ham simli ulangan bo‘lsa, tajriba mahalliy o‘ynashdan farq qilmaydi. Rezolyutsiyani mahalliy qiymatgacha ko‘taring, yangilanish tezligini 120Hz ga qo‘ying va bitrate ni maksimal darajaga yetkazing — bu Linuxda Fortnite kabi raqobatbardosh otishma o‘yinlarini o‘ynashning eng yaxshi usuli.

Shuningdek, `omarchy install service sunshine` ni ishga tushirib Omarchy mashinasini hostga aylantirishingiz mumkin, bu Sunshine ni o‘rnatadi va LAN va Tailscale uchun Moonlight striming portlarini ochadi.

## Battle.net

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Battle.net_ ni tanlab [Battle.net](https://eu.shop.battle.net/en-us) ni o‘rnating. Bu sizga Diablo, Starcraft va World of Warcraft kabi nomdagi o‘yinlarni GE-Proton ostida ishlaydigan alohida o‘rnatma sifatida beradi — Steam, Lutris yoki Heroic kerak emas.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Lutris_ ni tanlab [Lutris](https://lutris.net/) ni o‘rnating. Lutris — bu yuqorida o‘z o‘rnatuvchisi bo‘lmagan EA va Ubisoft Connect kabi do‘konlardan Windows o‘yinlarini o‘ynash usuli.

O‘rnatish biroz noqulay va ba’zida hech narsa bo‘lmayotgandek ko‘rinadi — shunchaki sabr qiling, u orqa fonda ishlayapti.

## Heroic Launcher

Omarchy menyusidan (`Super + Space`) _Install > Gaming > Heroic Launcher_ ni tanlab [Heroic Launcher](https://heroicgameslauncher.com/) ni o‘rnating. Heroic — GOG va Amazon Prime Gaming o‘yinlari uchun ochiq manbali ishga tushirgich va u Epic Games kutubxonangizni ham ishga tushira oladi.

Lutris kabi, o‘yinlarni o‘rnatish paytida u sekin va noqulay tuyulishi mumkin. Unga vaqt bering.
