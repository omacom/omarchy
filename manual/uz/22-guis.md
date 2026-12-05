# Grafik ilovalar

## Files

Files (Folio) — grafik fayl menejeri. Uni `Super + Shift + F` ochadi, `Super + Shift + Alt + F` esa terminalingiz turgan katalogda ochadi, bu esa koʻp bosishlardan qutqaradi. `Ctrl + L` yoʻlni yozish imkonini beradi, biror faylda `Space` tugmasini bosish esa uni ochmasdan toʻliq oʻlchamda oldindan koʻrsatadi.

USB fleshka yoki SD kartani ulasangiz, u avtomatik ulanadi, shuning uchun shunchaki yon panelda paydo boʻladi. Murakkabroq ishlar — diskni formatlash, SMART holatini tekshirish, boʻlimlar yaratish — uchun ilovalarni ishga tushirgichdan (`Super + Space`) _Disklar_ ni ishga tushiring.

Shifrlangan disk ulanganda uning parolini soʻraydi. U avtomatik ochilishi uchun unga `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` buyrugʻi bilan kalit fayl qoʻshing va oʻsha kalit faylni `~/.config/omarchy/drive-keys/<UUID>` manziliga, shifrlangan boʻlim uchun `lsblk -dno UUID /dev/sdX1` chiqaradigan UUID nomi bilan joylashtiring va uni faqat siz oʻqiy oladigan qiling (`chmod 600`). Agar oʻsha kalit fayl boʻlmasa yoki rad etilsa, odatdagidek parol soʻraladi.

Ikki marta bosish oqilona standartlarga amal qiladi: rasmlar, videolar va musiqa Omaview da, PDF lar Document Viewer da, Markdown Omawrite da, oddiy matn esa muharriringizda, boshqa birini _Sozlash > Standart > Muharrir_ ostida tanlamasangiz, Plain da ochiladi.

## Disktree

Disk toʻlib qolsa va uni nima egallayotganini bilmasangiz, ilovalarni ishga tushirgichdan (`Super + Space`) [Disktree](https://github.com/tobi/disktree) ni ishga tushiring. U uy katalogingizning grafik daraxt xaritasini koʻrsatadi. Kattaroq bloklar koʻproq joy egallaydi; klaviatura yoki sichqoncha bilan kataloglar ichiga kiring, oʻchirilishi kerak boʻlganlarini belgilang va biror narsani oʻchirishdan oldin tanlaganlaringizni koʻrib chiqing. Butun diskni skanerlash uchun `disktree --disk` buyrugʻini ishga tushiring.

## Obsidian

[Obsidian](https://obsidian.md/) saqlash uchun oddiy Markdown fayllardan foydalanadigan bepul va juda kengaytiriladigan qaydlar olish ilovasidir.

Obsidian barcha maqsadlarda, jumladan shaxsiy, tijorat va notijorat foydalanish uchun bepul.

Obsidian shuningdek iOS va Android dagi mobil ilovalar bilan sinxronlash uchun [tijorat qoʻshimchasini](https://obsidian.md/sync) taklif qiladi. (https://obsidian.md/pricing).

Siz Obsidian ni `Super + Shift + O` bilan ishga tushirasiz. Mavzularni sinxronlashdan foydalanish uchun sozlamalarda `Omarchy` mavzusini tanlashingiz kerak.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) — Omarchy ning oʻta sodda Markdown yozish ilovasi. Omborlar ham, plaginlar ham yoʻq, faqat siz va soʻzlar.

Siz Omawrite ni `Super + Shift + W` bilan ishga tushirasiz.

## Plain

[Plain](https://github.com/omacom/plain) — `Ctrl + S`, `Ctrl + Z` va `Ctrl + F` kabi oddiy tugmalariga ega, konfiguratsiya fayllari uchun Omarchy ning oʻta sodda matn muharriri. U yangi oʻrnatishlarda standart muharrir, shuning uchun _Sozlash > Standart > Muharrir_ ostida boshqasini tanlamasangiz, konfiguratsiya va matn fayllarini shu ochadi.

Siz Plain ni `Super + Shift + N` bilan yoki ilovalarni ishga tushirgich (`Super + Space`) orqali _Matn muharriri_ sifatida ishga tushirasiz.

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) Omarchy ning [mahalliy modellari](17-ai.md#local-models) yordamida oʻz mashinangizda rasmlar, videokliplar va qoʻshiqlar yaratadi. Rasmni tasvirlang va uning paydo boʻlishini tomosha qiling, keyin nima oʻzgarishi kerakligini aytib, uni oʻzgartiring.

Siz Fantasi ni ilovalarni ishga tushirgich (`Super + Space`) orqali ishga tushirasiz.

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) siz tanlagan janrda cheksiz musiqa ijro etadi, u oʻz mashinangizda mahalliy musiqa modeli tomonidan yaratiladi.

Siz Flowtunes ni ilovalarni ishga tushirgich (`Super + Space`) orqali ishga tushirasiz.

## Pinta

[Pinta](https://www.pinta-project.com/) kesish, oʻlchamini oʻzgartirish va boshqa asosiy amallar uchun ajoyib asosiy rasm tahrirlash vositasidir. Faqat Photoshop muqobilini kutmang. Lekin unda baribir Magic Wand va qatlamlar bor!

Siz Pinta ni ilovalarni ishga tushirgich (`Super + Space`) orqali ishga tushirasiz.

## Aether

[Aether](https://github.com/bjarneo/aether) fon rasmdan ranglarni ajratib olib, ularni toʻliq, uygʻun mavzuga aylantira oladigan mavzulashtirish ilovasidir. Bu [oʻz mavzungizni yaratishning](43-making-your-own-theme.md) eng oson yoʻli.

Siz Aether ni ilovalarni ishga tushirgich (`Super + Space`) orqali ishga tushirasiz.

## LocalSend

[LocalSend](https://localsend.org/) Apple ning AirDrop i kabi, ilovani ishlatayotgan bir xil tarmoqdagi boshqa qurilmalarga fayllar yuborish imkonini beradi. Biroq u kross-platforma, shuning uchun Windows, macOS, Android, iOS va, albatta, Linux ga va ulardan fayllar yuborishingiz mumkin.

Ulashish menyusini `Super + Ctrl + S` bilan yoki Omarchy menyusida _Ishga tushirish > Ulashish_ ostida ochishingiz mumkin. U sizga toʻrt variant beradi:

- **Clipboard** nusxa olgan narsangizni matn fayli sifatida yuboradi. Havola yoki kod parchasini oʻzingizga elektron pochta orqali yubormasdan telefoningizga olish uchun ajoyib.
- **File** bir vaqtning oʻzida bir nechtasini tanlashingiz mumkin boʻlgan fayl tanlagichni ochadi.
- **Folder** butun katalogni yuboradi.
- **Receive** boshqa qurilma sizga biror narsa yuborishi uchun LocalSend ning oʻzini ochadi.

Xuddi shu narsa terminaldan `omarchy share clipboard`, `omarchy share file [path]` va `omarchy share folder [path]` bilan ishlaydi. Yoʻlni qoldirib ketsangiz, tanlagich chiqadi.

Fayl menejeridan ham toʻgʻridan-toʻgʻri yuborishingiz mumkin: Files da biror tanlovni sichqonchaning oʻng tugmasi bilan bosing va uni LocalSend bilan ulashing.

Omarchy xavfsizlik devori standart holatda LocalSend portidan tashqari yopiq, shuning uchun bu yangi oʻrnatishda qutidan chiqqan holda ishlaydi. [xavfsizlik](48-security.md) ga qarang.

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) matn protsessori, elektron jadval, taqdimotlar, chizish ilovasi va boshqalarni oʻz ichiga olgan toʻliq ofis paketidir. U Microsoft Office fayllari bilan mos, shuning uchun bu oʻsha Word hujjatlarini ochish imkoniga ega boʻlishning ajoyib usuli.

Siz LibreOffice ni ilovalarni ishga tushirgich (`Super + Space`) orqali ishga tushirasiz.

## Hype

[Hype](https://github.com/omacom/hype) — Omarchy ning oʻta sodda taqdimot ilovasi. Sizning taqdimotingiz bitta Markdown fayli boʻlib, uning rasmlari va videolari yonida turadi: har bir slaydni jonli oldindan koʻrish ostida yozing, slaydlarni tartibga sudrab olib boring, keyin toʻliq ekranda taqdim eting yoki PDF va PowerPoint ga eksport qiling. U hatto Omarchy mavzungizni ham oladi.

Siz Hype ni ilovalarni ishga tushirgich (`Super + Space`) orqali ishga tushirasiz. Undagi barcha klaviatura yorliqlarini koʻrish uchun ichida `?` ni bosing.

## Signed

[Signed](https://github.com/omacom/signed) — PDF larni imzolash va ularni toʻldirishning Omarchy dagi oʻta sodda usuli. Saqlangan imzoingizni, matnni va bugungi sanani sahifaning istalgan joyiga qoʻying, keyin asl nusxa yoniga imzolangan nusxani saqlang. Qanday qilishni [PDF larni toʻldirish](27-filling-out-pdfs.md) boʻlimidan koʻring.

Siz Signed ni ilovalarni ishga tushirgich (`Super + Space`) orqali ishga tushirasiz yoki fayl menejeridan u bilan PDF ochasiz.

## Game Vibes

Game Vibes, ilovalarni ishga tushirgichda (`Super + Space`), Omarchy ning kichik oʻyinlari joylashgan joy: Checkmate, doʻstingizga yoki oʻrnatilgan raqibga qarshi 3D shaxmat oʻyini; Cards, Klondike pasyansi; Death Wish, tikanlar va arralar bilan toʻla oʻnta xonadan iborat piksel aniqligidagi platformer; va Neon Swarm, arkada otishmasi. Har biri sizning mavzungizga amal qiladigan bitta veb-sahifa. Strelkalar va `Enter` bilan bittasini tanlang, oʻyinning sarlavha ekranidan `Esc` bilan yoki pauza qilinganda `Q` bilan roʻyxatga qayting. U toʻliq ekranda ochiladi: `Super + F` uni oyna qiladi, `Super + W` esa uni yopadi. Agentingiz bilan yangi oʻyin boshlash uchun roʻyxatda `N` ni bosing yoki agent suhbati yonida ochish va unda jonli ishlashda davom etish uchun oʻyinda `V` ni bosing.

Agent bilan yaratgan oʻyinlaringiz ham bu yerda chiqadi: agentlar panelida _Yaxshi biror narsa yarat → Oʻyin_ ni tanlang va bittasini tasvirlang yoki ishlashda davom etish uchun Game Vibes da allaqachon mavjud oʻyin nomini ayting. Agent uni `~/Games/vibes` ga nusxalaydi, u yerda uni oʻzgartirish sizniki boʻladi va tugagach uni ochadi. Bu nusxani oʻzingiz `omarchy games vibes copy <game>` bilan yaratishingiz mumkin. Boshqa birov ulashgan oʻyin mavzu kabi oʻrnatiladi: _Oʻrnatish > Oʻyinlar > Game Vibes_ ni tanlang va uning git manzilini joylashtiring yoki `omarchy games vibes install <git-repo-url>` buyrugʻini ishga tushiring. _Oʻchirish > Oʻyinlar_ bittasini yana olib tashlaydi, _Yangilash > Game Vibes Games_ esa yangi versiyalarni oladi. Oʻyinlar Omarchy bilan keladigan three.js nusxasidan foydalanadi, shuning uchun ular ulanishsiz oʻynaydi.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) — suzuvchi oynada ochiladigan Omarchy ning oʻta sodda kalkulyatori.

Siz Omacalc ni `Super + Shift + Q` bilan (yoki klaviaturangizda boʻlsa, kalkulyator tugmasi bilan) ishga tushirasiz.

## Signal

[Signal](https://signal.org/) — E2E shifrlangan xabar almashishning kashshofi va yirik texnologik konglomeratlardan biridan oʻtishni istamaydigan har kim uchun ajoyib aloqa varianti.

Siz Signal ni `Super + Shift + G` bilan ishga tushirasiz. U asosiy oʻrnatishga kirmaydi, shuning uchun buni birinchi marta bossangiz, Omarchy uni siz uchun oʻrnatishni taklif qiladi (u Omarchy menyusida _Oʻrnatish > Xizmat_ ostida ham bor).

## Omaview

[Omaview](https://github.com/omacom/omaview) — Omarchy ning oʻta sodda rasm koʻruvchisi va media pleeri: fotosuratlaringiz, videolaringiz va musiqangiz uchun bitta oyna. Fotosuratni oching va strelka tugmalari uning papkasidagi qolganlari boʻylab oʻtadi, `N` va `P` buni har qanday narsa uchun qiladi, `Ctrl + M` esa butun papkani panjara sifatida koʻrsatadi. U HEIC, AVIF va JPEG XL fotosuratlarini ham koʻrsatadi va uzun narsalarda toʻxtagan joyingizdan davom etadi.

Toʻliq ekran uchun `F`, rasmni Omasnap da tahrirlash yoki videoni Omacut da kesish uchun `E`, rasmni chop etish uchun `Ctrl + P` va faylni Trash ga koʻchirish uchun `Delete` ni bosing (`Ctrl + Z` uni qaytaradi). Undagi barcha klaviatura yorliqlarini koʻrish uchun ichida `?` ni bosing.

Siz Omaview ni ilovalarni ishga tushirgich (`Super + Space`) orqali _Media koʻruvchi_ sifatida ishga tushirasiz yoki shunchaki fayl menejerida rasm, video yoki qoʻshiqni ikki marta bosasiz.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) — Omarchy ning oʻta sodda video kesuvchisi. Sizga kerak boʻlgan narsa faqat klipning boshi va oxirini kesish boʻlsa, u toʻliq video muharrirni ishga tushirishdan ustun.

Siz Omacut ni ilovalarni ishga tushirgich (`Super + Space`) orqali ishga tushirasiz.

## Monologue

[Monologue](https://github.com/omacom/monologue) — Omarchy ning oʻta sodda veb-kamera yozuvchisi. Kamera va mikrofoningizni bir marta tanlang, keyin yozish uchun `Space` ni bosing va oʻsha yozuvni pauza qilish va davom ettirish uchun yana bosing. U har doim kamerangizning eng yuqori oʻlchamida yozadi, boshlashdan oldin darajangizni tekshirishingiz uchun jonli mikrofon oʻlchagichi bilan.

Yozuvni toʻxtating va u darhol oʻrnatilgan muharrirda ochiladi. Klipni boʻlish uchun uni ikki marta bosing, har bir qismni kesish uchun tutqichlarni sudrab torting va kerak boʻlmagan qismlarni olib tashlang. Keyin uni MP4 sifatida saqlang. Asl yozuvingiz uni tashlab yuborguningizcha saqlanadi, shuning uchun har doim qaytib, uni boshqacha kesishingiz mumkin.

Siz Monologue ni ilovalarni ishga tushirgich (`Super + Space`) orqali ishga tushirasiz.
