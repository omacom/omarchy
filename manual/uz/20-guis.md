# Ish stoli ilovalari

Bular Omarchy bilan birga keladigan grafik ilovalar bo‘lib, terminalda qilishni istamaydigan ishlaringiz uchun mo‘ljallangan. Aksariyati Omarchy menyusidan (`Super + Space`, keyin nomini yozing) ishga tushadi, har kuni ishlatadiganlaringizning esa o‘z tezkor tugmasi bor. Brauzerlarning [alohida bobi](18-browsers.md) bor, [veb-ilovalarning](19-web-apps.md) va [terminal ilovalarining](29-tuis.md) ham shunday.

## Fayllar va disklar

### Files

Files (Folio) — grafik fayl menejeri. `Super + Shift + F` uni ochadi, `Super + Shift + Alt + F` esa terminalingiz turgan katalogda ochadi, bu juda ko‘p bosishdan qutqaradi. `Ctrl + L` yo‘l yozish imkonini beradi, birorta fayl ustida `Space` tugmasini bosish esa uni ochmasdan to‘liq o‘lchamda oldindan ko‘rish imkonini beradi.

![Files ilovasida Rasmlar papkasi ustunlar ko‘rinishida, tanlangan rasmning oldindan ko‘rinishi va tafsilotlari bilan ko‘rsatilgan](images/guis-folio.webp)

USB fleshka yoki SD kartani ulasangiz, u avtomatik ulanadi, shuning uchun u yon panelda shunchaki paydo bo‘ladi. Murakkabroq ishlar — drayvni formatlash, SMART holatini tekshirish, bo‘limlar yaratish — uchun Omarchy menyusidan (`Super + Space`) _Disks_ ilovasini ishga tushiring. SMART — drayvning o‘z holati to‘g‘risidagi hisobot.

Shifrlangan drayv ulanganda parolini so‘raydi. Uning o‘zi ochilishi uchun:

1. Unga `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` bilan kalit fayl qo‘shing.
2. Shifrlangan bo‘limning UUID qiymatini `lsblk -dno UUID /dev/sdX1` bilan toping.
3. Kalit faylni `~/.config/omarchy/drive-keys/<UUID>` manziliga qo‘ying, u faqat siz o‘qiy oladigan bo‘lsin (`chmod 600`).

Agar o‘sha kalit fayl bo‘lmasa yoki rad etilsa, sizdan odatdagidek parol so‘raladi.

Ikki marta bosish oqilona standartlarga amal qiladi: rasmlar, videolar va musiqa Omaview dasturida, PDF fayllar Document Viewer dasturida, Markdown Omawrite dasturida, oddiy matn esa muharriringizda ochiladi — _Setup > Defaults > Editor_ ostida boshqasini tanlamasangiz, Plain dasturida.

#### Boshqa kompyuterlar, tarmoq ulashishlari va telefonlar

[Tailscale](36-networking.md#tailscale) tarmog‘ingizdagi mashinalar Files yon panelida o‘zlari paydo bo‘ladi va SFTP orqali ochiladi. Bu o‘z kompyuterlaringizga yetishning eng oson yo‘li.

Windows ulashishi yoki NAS uchun avval terminalda bitta buyruq kerak. Omarchy ularni ulash uchun kerak bo‘lgan narsalar bilan birga keladi, lekin Files dasturida buning uchun tugma yo‘q:

```
gio mount smb://nas.local/photos
```

Ulashish talab qilsa, u foydalanuvchi nomi va parol so‘raydi. Keyin ulashish `/run/user/$UID/gvfs/` ostida papka sifatida paydo bo‘ladi, uni Files dasturida `Ctrl + L` tugmasini bosib, o‘sha yo‘lni yozib ochishingiz va keyingi safar bir marta bosishda ochish uchun `Ctrl + P` bilan mahkamlashingiz mumkin. NFS ham `nfs://server/path` bilan xuddi shunday ishlaydi. `gio mount -u smb://nas.local/photos` uni uzadi.

Android telefoni USB kabel orqali xuddi shunday ishlaydi. Telefon kabel nima uchun ishlatilishini so‘raganda uni _File transfer_ rejimiga qo‘ying, keyin uning manzilini ko‘rish uchun `gio mount -li` buyrug‘ini bajaring (u `mtp://` bilan boshlanadi), uni `gio mount` bilan ulang, shunda uning xotirasi o‘sha papkada paydo bo‘ladi.

iPhone telefonlari kabel orqali qo‘llab-quvvatlanmaydi. Buning o‘rniga [LocalSend](#localsend) dasturidan foydalaning, u bir xil Wi-Fi tarmog‘idagi har qanday telefon bilan ishlaydi va umuman kabel talab qilmaydi.

#### Faylni boshqa ilovada ochish

Bitta faylni standart ilovadan boshqasida ochish uchun uni Files dasturida sichqonchaning o‘ng tugmasi bilan bosing (yoki `Alt + Enter` tugmasini bosing) va uni boshqa ilova bilan ochishni tanlang.

Brauzeringiz, terminalingiz va muharriringiz Omarchy menyusidagi _Setup > Defaults_ ostida tanlanadi va har bir ilova o‘sha tanlovga amal qiladi.

Faylning boshqa har qanday turi uchun standartni terminaldan o‘zgartirasiz. Aytaylik, PDF fayllar Document Viewer o‘rniga Chrome dasturida ochilishini xohlaysiz:

1. Bu qanday fayl ekanini so‘rang: `xdg-mime query filetype ~/Documents/report.pdf` buyrug‘i `application/pdf` deb javob beradi.
2. Ilovaning nomini toping: `ls /usr/share/applications ~/.local/share/applications` har bir ilovani `.desktop` fayli sifatida ro‘yxatlaydi, Chrome niki esa `google-chrome.desktop`.
3. Ikkalasini birlashtiring: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` hozir nima o‘rnatilganini ko‘rsatadi.

### Disktree

Drayv to‘lib qolsa va uni nima egallayotganini bilmasangiz, Omarchy menyusidan (`Super + Space`) [Disktree](https://github.com/tobi/disktree) dasturini ishga tushiring. U uy katalogingizning grafik treemap ko‘rinishini ko‘rsatadi. Kattaroq bloklar ko‘proq joy egallaydi; klaviatura yoki sichqoncha bilan kataloglar ichiga kiring, ketishi kerak bo‘lgan narsalarni belgilang va biror narsani o‘chirishdan oldin tanlaganlaringizni ko‘rib chiqing. Butun diskni skanerlash uchun `disktree --disk` buyrug‘ini bajaring.

## Yozish va ofis

### Plain

[Plain](https://github.com/omacom/plain) — Omarchy ning konfiguratsiya fayllari uchun o‘zining o‘ta sodda matn muharriri bo‘lib, `Ctrl + S`, `Ctrl + Z` va `Ctrl + F` kabi odatiy tugmalarga ega. U yangi o‘rnatishlarda standart muharrir hisoblanadi, shuning uchun _Setup > Defaults > Editor_ ostida boshqasini tanlamasangiz, konfiguratsiya va matn fayllari shu dasturda ochiladi.

![Plain yon panelda fayllar ro‘yxati bilan Lua konfiguratsiya faylini tahrirlamoqda](images/guis-plain.webp)

Plain dasturini `Super + Shift + N` bilan yoki Omarchy menyusi (`Super + Space`) orqali _Text Editor_ sifatida ishga tushirasiz.

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) — Omarchy ning o‘zining o‘ta sodda Markdown yozuv ilovasi. Hech qanday vaultlar, hech qanday plaginlar yo‘q, faqat siz va so‘zlar.

Omawrite dasturini `Super + Shift + W` bilan ishga tushirasiz.

### Obsidian

[Obsidian](https://obsidian.md/) — saqlash uchun oddiy Markdown fayllaridan foydalanadigan bepul va yuqori darajada kengaytiriladigan qaydlar olish ilovasi.

Obsidian barcha maqsadlarda, jumladan shaxsiy, tijorat va notijorat foydalanishda bepul. U iOS va Android dagi mobil ilovalar bilan sinxronlash uchun [tijorat qo‘shimchasini](https://obsidian.md/sync) ham taklif qiladi (qarang: [pricing](https://obsidian.md/pricing)).

Obsidian dasturini `Super + Shift + O` bilan ishga tushirasiz. U Omarchy mavzuingizga amal qilishi uchun ilova ichida _Appearance > Themes_ orqali Omarchy mavzusini tanlang.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) — matn protsessori, elektron jadval, taqdimotlar, chizma ilovasi va boshqalarni o‘z ichiga olgan to‘liq ofis to‘plami. U Microsoft Office fayllari bilan mos keladi, shuning uchun bu o‘sha Word hujjatlarini ochishning ajoyib usuli.

LibreOffice dasturini Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Hype

[Hype](https://github.com/omacom/hype) — Omarchy ning o‘z taqdimot ilovasi. Taqdimotingiz bitta Markdown fayli bo‘lib, uning rasmlari va videolari yonida turadi: har bir slaydni jonli oldindan ko‘rish ostida yozing, slaydlarni tartibga tortib olib boring, keyin to‘liq ekranda taqdim eting yoki PDF va PowerPoint formatiga eksport qiling. U hatto Omarchy mavzuingizni ham qabul qiladi.

![Hype chapda slayd eskizlari va oldindan ko‘rish ostida slaydning Markdown matni bilan slaydni tahrirlamoqda](images/guis-hype.webp)

Hype dasturini Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz. Har bir tezkor tugmani ko‘rish uchun uning ichida `?` tugmasini bosing.

### Signed

[Signed](https://github.com/omacom/signed) — Omarchy ning PDF fayllarni imzolash va to‘ldirishning o‘z usuli. Saqlangan imzoingizni, matnni va bugungi sanani sahifaning istalgan joyiga qo‘ying, keyin asl nusxa yonida imzolangan nusxani saqlang. Qanday qilishni [Filling out PDFs](21-filling-out-pdfs.md) bo‘limida ko‘ring.

![Signed sanalar va imzo bilan to‘ldirilgan ijara shartnomasi bilan](images/guis-signed.webp)

Signed dasturini Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz yoki u bilan fayl menejeridan PDF faylni ochasiz.

## Rasmlar, video va musiqa

### Omaview

[Omaview](https://github.com/omacom/omaview) — Omarchy ning o‘z rasm ko‘ruvchisi va media pleyeri: fotosuratlaringiz, videolaringiz va musiqangiz uchun bitta oyna. Rasmni oching va o‘q tugmalari uning papkasidagi qolganlarini birma-bir ko‘rsatadi, `N` va `P` buni istalgan narsa uchun qiladi, `Ctrl + M` esa butun papkani panjara sifatida ko‘rsatadi. U HEIC, AVIF va JPEG XL fotosuratlarini ham ko‘rsatadi va uzun narsalarda qayerda to‘xtaganingizdan davom etadi.

![Omaview rasmlar papkasini eskizlar panjarasi sifatida ko‘rsatmoqda](images/guis-omaview.webp)

To‘liq ekran uchun `F` tugmasini, rasmni Omasnap dasturida tahrirlash yoki videoni Omacut dasturida kesish uchun `E` tugmasini, rasmni chop etish uchun `Ctrl + P` tugmasini va faylni Trash ga ko‘chirish uchun `Delete` tugmasini bosing (`Ctrl + Z` uni qaytarib olib keladi). Har bir tezkor tugmani ko‘rish uchun uning ichida `?` tugmasini bosing.

Omaview dasturini Omarchy menyusi (`Super + Space`) orqali _Media Viewer_ sifatida ishga tushirasiz yoki fayl menejerida rasm, video yoki qo‘shiqni ikki marta bosasiz.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) — Omarchy ning o‘z video kesuvchisi. Sizga faqat klipning boshi va oxirini kesish kerak bo‘lsa, u to‘liq video muharririni ishga tushirishdan ustun turadi.

Omacut dasturini Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Monologue

[Monologue](https://github.com/omacom/monologue) — Omarchy ning o‘z veb-kamera yozuvchisi. Kamera va mikrofoningizni bir marta tanlang, keyin yozish uchun `Space` tugmasini bosing, xuddi shu yozuvni pauza qilish va davom ettirish uchun yana bosing. U har doim kamerangizning eng yuqori o‘lchamida yozadi, boshlashdan oldin darajangizni tekshirishingiz uchun jonli mikrofon o‘lchagichi bilan.

Yozuvni to‘xtating va u darhol o‘rnatilgan muharrirda ochiladi. Klipni bo‘lish uchun uni ikki marta bosing, har bir bo‘lakni kesish uchun tutqichlarni torting va istamagan qismlaringizni olib tashlang. Keyin uni MP4 sifatida saqlang. Asl yozuvingiz uni tashlab yuborguningizgacha saqlanadi, shuning uchun har doim qaytib kelib, uni boshqacha kesishingiz mumkin.

Monologue dasturini Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) Omarchy ning [local models](32-ai.md#local-models) yordamida o‘z mashinangizda rasmlar, video kliplar va qo‘shiqlar yaratadi. Rasmni tasvirlang va uning paydo bo‘lishini tomosha qiling, keyin nima o‘zgarishi kerakligini aytib, uni o‘zgartiring.

![Fantasi yon tomonda avvalgi natijalar bilan yaratilgan rasmni ko‘rsatmoqda](images/guis-fantasi.webp)

Fantasi dasturini Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) siz tanlagan janrda cheksiz musiqa ijro etadi, u o‘z mashinangizda mahalliy musiqa modeli tomonidan yaratiladi.

![Flowtunes to‘lqin shakli va ijro boshqaruvlari bilan lo-fi kuyni ijro etmoqda](images/guis-flowtunes.webp)

Flowtunes dasturini Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

## Ulashish va xabar almashish

### LocalSend

[LocalSend](https://localsend.org/) ilovani ishga tushirayotgan bir xil tarmoqdagi boshqa qurilmalarga fayllar yuborish imkonini beradi, Apple ning AirDrop xizmatiga o‘xshab. Biroq u platformalararo, shuning uchun fayllarni Windows, macOS, Android, iOS va, albatta, Linux bilan o‘zaro yuborishingiz mumkin.

Share menyusini `Super + Ctrl + S` bilan yoki Omarchy menyusidagi _Trigger > Share_ ostida ochishingiz mumkin. U sizga to‘rtta variant beradi:

- **Clipboard** nusxa olgan narsangizni matn fayli sifatida yuboradi. Havola yoki parcha sizga o‘zingizga elektron pochta yubormasdan telefoningizga olish uchun ajoyib.
- **File** bir vaqtning o‘zida bir nechtasini tanlashingiz mumkin bo‘lgan fayl tanlagichni ochadi.
- **Folder** butun katalogni yuboradi.
- **Receive** boshqa qurilma sizga biror narsa yuborishi uchun LocalSend ning o‘zini ochadi.

Xuddi shu narsa terminaldan `omarchy share clipboard`, `omarchy share file [path]` va `omarchy share folder [path]` bilan ishlaydi. Yo‘lni qoldirib yuboring va tanlagichni olasiz.

Fayl menejeridan ham to‘g‘ridan-to‘g‘ri yuborishingiz mumkin: Files dasturida istalgan tanlovni sichqonchaning o‘ng tugmasi bilan bosing va uni LocalSend bilan ulashing.

Omarchy ning firewall i LocalSend portidan tashqari standart holatda yopiq, shuning uchun bu yangi o‘rnatishda qutidan chiqqan holda ishlaydi. Qarang: [security](49-security.md).

### Signal

[Signal](https://signal.org/) — oxiridan-oxirigacha shifrlangan xabar almashishning kashshofi va yirik texnologik konglomeratlardan biridan o‘tishni istamaydigan har bir kishi uchun ajoyib aloqa varianti.

Signal dasturini `Super + Shift + G` bilan ishga tushirasiz. U asosiy o‘rnatishning bir qismi emas, shuning uchun uni birinchi marta bossangiz, Omarchy uni siz uchun o‘rnatishni taklif qiladi (u Omarchy menyusidagi _Install > Service_ ostida ham bor).

## Yordamchi dasturlar va o‘yinlar

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) — Omarchy ning suzuvchi oynada ochiladigan o‘z kalkulyatori.

Omacalc dasturini `Super + Shift + Q` bilan ishga tushirasiz (yoki klaviaturangizda bo‘lsa, kalkulyator tugmasi bilan).

### Aether

[Aether](https://github.com/bjarneo/aether) — fon rasmdan ranglarni ajratib olishi va ularni to‘liq, uyg‘un mavzuga aylantirishi mumkin bo‘lgan mavzulashtirish ilovasi. Bu [o‘z mavzuingizni yaratishning](43-making-your-own-theme.md) eng oson yo‘li.

Aether dasturini Omarchy menyusi (`Super + Space`) orqali ishga tushirasiz.

### Game Vibes

Game Vibes, Omarchy menyusida (`Super + Space`), Omarchy ning kichik o‘yinlari yashaydigan joy. Har biri mavzuingizga amal qiladigan bitta veb-sahifa:

![Cards tanlangan va o‘ngda ko‘proq o‘yinlar bilan Game Vibes ishga tushiruvchisi](images/guis-game-vibes.webp)

- **Checkmate** — do‘stingizga yoki o‘rnatilgan raqibga qarshi 3D shaxmat o‘yini.
- **Cards** — Klondike solitaire.
- **Death Wish** — tikanlar va arralar bilan to‘la o‘nta xonadan iborat piksel aniqligidagi platformer.
- **Neon Swarm** — arkada otishma o‘yini.

Game Vibes to‘liq ekranda ochiladi: `Super + F` uni oynaga aylantiradi va `Super + W` uni yopadi.

| Tugma | Vazifa |
| --- | --- |
| O‘qlar va `Return` | O‘yin tanlash |
| O‘yinning sarlavha ekranidan `Esc` yoki u pauzada bo‘lganda `Q` | Ro‘yxatga qaytish |
| Ro‘yxatda `N` | [agent](32-ai.md) bilan yangi o‘yin boshlash |
| Ro‘yxatda `T` | Ishga tushiruvchining mavzusini almashtirish: Cracktro, Synthwave, Arcade yoki Terminal |
| O‘yinda `V` | Uni yonida agent suhbati bilan ochish va unda jonli ishlashda davom etish |

Agent bilan yaratgan o‘yinlaringiz ham shu yerda paydo bo‘ladi: agentlar panelida _Vibe Studios > Game_ ni tanlang va bittasini tasvirlang yoki unda ishlashda davom etish uchun Game Vibes da allaqachon bor o‘yinni nomlang. Agent uni `~/Games/vibes` ga nusxa oladi, u yerda uni o‘zgartirish sizniki bo‘ladi va tugagach uni ochadi. O‘sha nusxani o‘zingiz `omarchy games vibes copy <game>` bilan yaratishingiz mumkin.

Boshqa birov ulashgan o‘yin mavzu kabi o‘rnatiladi: _Install > Gaming > Game Vibes_ ni tanlang va uning git manzilini joylashtiring yoki `omarchy games vibes install <git-repo-url>` buyrug‘ini bajaring. _Remove > Gaming_ bittasini yana olib tashlaydi va _Update > Game Vibes Games_ yangi versiyalarni olib keladi. O‘yinlar Omarchy bilan birga keladigan three.js nusxasidan foydalanadi, shuning uchun ular ulanishsiz o‘ynaladi.
