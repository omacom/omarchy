# Yuqori panel

Ekraningizning yuqori qismidagi chiziq — Omarchy panelidir. Bu keyin bolt bilan mahkamlangan holat paneli emas, balki Omarchy qobig'ining bir qismidir: menyuni, bildirishnomalarni, OSD qalqib chiquvchi oynalarini va qulflash ekranini ham chizadigan yagona, uzoq ishlaydigan Quickshell jarayoni. Shuning uchun u qolgan hamma narsa bilan mukammal uyg'unlashadi va shuning uchun panel yangi ilovani ishga tushirmasdan, bir zumda ochiladi.

Bu, shuningdek, ish stolining doim ekranda qoladigan yagona qismi, shuning uchun o'sha kichkina gliflarning barchasi nima qilishini bilib qo'yish arziydi.

## Standart holatda unda nimalar bor

Panel uchta bo'limdan iborat. Chap tomonda Omarchy logotipi (menyu ishga tushirgichi) va ish maydonlari ko'rsatkichlari joylashgan. Markazda holat ko'rsatkichlari, soat, Elsewhen (jahon soati), ob-havo va Omarchy yangilanishi belgisi bor. O'ng tomonda: tizim treyi, klaviatura tartibi (birdan ortiq tartib yoki kiritish usuli sozlangan bo'lsa), agentlar, bluetooth, tarmoq, audio, displey va quvvat.

Ulardan bir qanchasi faqat aytadigan gapi bo'lgandagina ko'rinadi. Klaviatura tartibi faqat birdan ortiq tartib yoki kiritish usulini sozlagan bo'lsangizgina chiqadi. Yangilanish belgisi faqat Omarchy yangilanishi kutib turgandagina chiqadi.

## Atrofni bosib ko'rish

Deyarli har bir vidjet chap, o'ng va o'rta tugma bosilganda nimadir qiladi, bir nechtasi esa aylantirishga ham javob beradi. Odamlar aynan shu qismni o'tkazib yuborishadi — yaxshi narsalarning ko'pi o'ng va o'rta tugmalarda yashiringan.

| Vidjet | Chap | O'ng | O'rta / aylantirish |
| --- | --- | --- | --- |
| Menyu | Omarchy menyusi | Yangi terminal | — |
| Ish maydonlari | Ushbu monitorda o'sha ish maydoniga o'tish | — | Aylantirish: keyingi/oldingi ish maydoni |
| Soat | Kalendar qalqib chiquvchi oynasi | Yorliq formatini almashtirish | O'rta: vaqt mintaqasini tanlash |
| Jahon soati | Jahon soati paneli | Yangilash | O'rta: yangilash |
| Ob-havo | Prognoz qalqib chiquvchi oynasi | To'liq ob-havo bildirishnoma sifatida | O'rta: yangilash |
| Audio | Audio paneli | Ovozni o'chirish | O'rta: panel · aylantirish: ovoz balandligi |
| Mikrofon | Mikrofonni o'chirish | — | O'rta: audio paneli · aylantirish: kiritish ovozi balandligi |
| Tarmoq | Tarmoq paneli | — | — |
| Bluetooth | Bluetooth paneli | Radioni yoqish/o'chirish | — |
| Displey | Displey paneli | — | Aylantirish: yorqinlik |
| Quvvat | Quvvat paneli | Batareya foizini yoqish/o'chirish | — |
| Media | Ijro/pauza | Muqova rasmi qalqib chiquvchi oynasi | O'rta: keyingi · aylantirish: oldingi/keyingi |
| Agentlar | Agentlar paneli | Agentingizni ishga tushirish | O'rta: foydalanishni yangilash |
| Trey | Tortmani ochish uchun ustiga olib borish | Boshqarish uchun shevronni o'ng tugma bilan bosish | — |
| Omarchy yangilanishi | Yangilanishni ishga tushirish | — | — |

O'sha jadvaldagi hamma narsa ham panelingizda dastlabki holatda bo'lavermaydi. Media vidjeti (MPRIS hozir ijro etilayotgani, aylanib turadigan trek va ijrochi bilan) hamda mikrofon vidjeti — ikkalasi ham o'rnatilgan, lekin standart holatda o'chirilgan — istasangiz, ularni quyida tasvirlanganidek qo'shing.

## Panellar

Panel belgisini bosish panelni ochadi; bu maslahat oynasi emas, balki slayderlar, ro'yxatlar va klaviatura navigatsiyasiga ega to'laqonli qalqib chiquvchi oyna. Ularning har birida tezkor tugma ham bor, shuning uchun 16 pikselli glifni nishonga olishga hech qachon majbur bo'lmaysiz:

| Tezkor tugma | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Tarmoq |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Displey |
| `Super + Ctrl + P` | Quvvat |
| `Super + Ctrl + Alt + D` | Kalendar |
| `Super + Ctrl + Alt + E` | Jahon soati |
| `Super + Ctrl + X` | Agentlar |
| `Super + Ctrl + 1-9` | O'ng bo'limdagi n-panelni yoqish/o'chirish |

Panellar shunchaki ko'rsatkichlar emas. Ular aynan ish bajariladigan joydir:

- **Audio** da asosiy ovoz balandligi slayderi, chiqish qurilmasini tanlash va har bir ilova uchun mikser bor, shuning uchun qolgan hammasiga tegmasdan, o'sha bitta brauzer yorlig'ining ovozini pasaytirishingiz mumkin.
- **Tarmoq** Wi-Fi ni qidiradi, signal kuchini ko'rsatadi, ulanadi va DNS provayderini tanlash imkonini beradi.
- **Bluetooth** qurilmalaringizni ulanish/uzish va batareya darajalari bilan ro'yxatlaydi.
- **Quvvat** batareya statistikasini ko'rsatadi, oxirgi 24 soatdagi batareya darajasi va quvvatda bo'lgan vaqtni grafikda chizadi (bir soat ustiga olib borsangiz, u nimaga sarflaganini ko'rasiz), ekran yoniq bo'lgan vaqtingiz bilan birga, batareyani ayash uchun zaryadlashni cheklaydi, quvvat profillarini almashtiradi (batareya va AC uchun alohida tanlovni eslab qoladi) va tizim haqida ba'zi ma'lumotlarni chiqaradi.
- **Displey** da yorqinlik slayderi, matn o'lchami, monitor masshtablash andozalari va — birdan ortiq ekraningiz bo'lsa — har bir monitor uchun boshqaruvlar bor. Chuqurroq hikoya uchun [monitorlar](33-monitors.md) ga qarang.
- **Soat** ISO hafta raqamlari va oy bo'yicha o'tish bilan oylik katakchani ochadi.
- **Jahon soati** har bir shahar uchun alohida qator saqlaydi, uning ob-havosi va uning kuni qanday o'tayotgani bilan. Qidiruv vaqt mintaqalari bilan birga shaharchalarni ham topadi, shuning uchun Fort Lauderdale Nyu-York emas, aynan Fort Lauderdale bo'ladi. Agar yuqori qatorda noto'g'ri shahar nomi turgan bo'lsa, uni bosing va qayerda ekaningizni ayting; boshqa vaqt mintaqasidagi joyni tanlasangiz, tizim soati ham o'sha yerga ko'chadi, bu sayohatda qo'l keladi. Shahar ustiga olib borib, odam tugmasini bosib, u yerda kim yashashini ayting — oddiy ismlar yoki ularning yuzlarini ham olib kelish uchun `@` GitHub taxalluslari.

Har bir panel sichqoncha bilan birga klaviaturani ham qabul qiladi: o'qlar harakatlanadi, Return faollashtiradi, Tab qo'shni panelga o'tadi va Escape yopadi.

`Super + Ctrl + 1-9` o'ng bo'limdagi panellarni chapdan o'ngga sanaydi, treyni o'tkazib yuborib, chunki uning o'z paneli yo'q. Shuning uchun raqam siz ko'rsatadigan belgiga mos keladi.

### Tailscale va Dropbox

Yana ikkita vidjet panelda faqat mos xizmatni **Install → Service** dan o'rnatganingizdan keyingina paydo bo'ladi va ikkalasini ham bilib qo'yish arziydi, chunki ular shunchaki holatni xabar qilishdan ko'proq ish qiladi.

**Tailscale** paneli tailnet ga ulanadi va undan uziladi, hisoblar o'rtasida almashadi va chiqish tugunini tanlaydi (o'z mashinalaringiz ham, Mullvad hududlari ham o'sha ro'yxatda chiqadi). U mashinalaringizni ham ko'rib chiqadi — va bittasi tanlangan bo'lsa, `s` unga Taildrop orqali fayllar yuboradi, bu faylni telefoningizga yoki boshqa noutbukka ko'chirishning eng tez yo'lidir. `c` mashinaning IP manzilini, `n` uning nomini va `d` uning to'liq DNS nomini nusxalaydi. Har bir mashina qatorida yuborish tugmasi ham bor, agar bosishni afzal ko'rsangiz. Terminaldan xuddi shu narsa `omarchy tailscale send <machine> [file...]` dir.

**Dropbox** paneli kirishni boshqaradi, qancha xotiradan foydalanganingizni ko'rsatadi va yaqinda sinxronlangan fayllarni ro'yxatlaydi.

Ikkala xizmatdan birini olib tashlash uning vidjetini ham paneldan olib tashlaydi.

## Ko'rsatkichlar

Markazdagi o'sha kichkina to'plam — ko'rsatkichlar vidjetidir. Bular siz yoqqan rejimlar uchun holat gliflaridir: bezovta qilmang, tungi yorug'lik, navbatdagi [eslatma](09-reminders.md), faol ekran yozuvi va uyg'oq qolish, shuningdek, parolsiz sudo yoniq bo'lganda yoki kimdir masofaviy sessiyaga ulangan bo'lganda ogohlantirishlar. Ular rejim faol bo'lganda yonadi, bo'lmasa yo'ldan chetda turadi — o'shalarni ko'rib olish uchun faol bo'lmaganlari o'tirishi kerak bo'lgan joy yoniga olib boring. Ko'rsatkichni bosish o'sha rejimni yoqadi/o'chiradi. Yana bittasi faqat holat uchun: masofaviy sessiya kimdir gliff orqali ushbu mashinaga ulangan bo'lganda qizil yonadi.

Agar ularning doim ko'rinib turishini afzal ko'rsangiz, vidjetda `alwaysShow` ni `true` qilib qo'ying. Agar faqat ba'zilari sizga kerak bo'lsa, istaganlaringizni `items` da sanab o'ting: `["Dnd", "Reminder", "NightLight"]`. Sizda birdan ortiq ko'rsatkichlar vidjeti bo'lishi mumkin, shuning uchun turli bo'limlar turli kichik to'plamlarni ko'rsatishi mumkin.

## Panelni qayta tartiblash

Panel o'zini o'zi sozlaydi. Narsalarni ko'chirish uchun konfiguratsiya faylini ochishingiz shart emas.

Panelning markaz atrofdagi bo'sh joyidan ushlab, uni ekranning boshqa cheti tomon sudrab boring, panel o'sha yerga ko'chadi — chap, o'ng, yuqori yoki past, hammasi ishlaydi va har bir vidjet moslashadi (vertikal panellar ixcham, faqat belgidan iborat shakllarga qaytadi). Bosib ushlab turish ham xuddi shu sudrashni boshlaydi. O'sha bo'sh joyni chap tugma bilan ikki marta bosib, panel fonini shaffofdan shishasimon va shaffof bo'lmaganga aylantiring. Va istalgan vidjetni sudrab, uni qayta tartiblang yoki boshqa bo'limga tashlang; qolgan vidjetlar u tushadigan joyda o'rin bo'shatish uchun ikki tomonga siljiydi.

Panelning o'rtasi — quti: undagi hamma narsa bitta guruh sifatida markazda qoladi, uning ikki tomonidagi vidjetlar esa uning chetlariga osilib turadi. Vidjetni sudrayotganingizda quti kontur sifatida, bo'sh bo'lganda esa panel bo'ylab chiziq sifatida ko'rinadi va siz uning ichiga yoki yoniga tashlashingiz mumkin. Tashlash qutiga tushishi kerak bo'lganda, quti vidjetni qabul qilish uchun kattalashadi.

Doim ko'z oldida bo'lishi shart bo'lmagan, lekin qo'l ostida bo'lishini istagan vidjetingiz treyning tortmasiga kirishi mumkin: uni trey ustiga sudrab boring, tortma uni qabul qilish uchun ochiladi. U u yerda ilova belgilardan keyin o'tiradi, tortma qachon chiqsa, o'shanda chiqadi va uning paneli ochiq bo'lganda tortmasini ochiq ushlab turadi. Uni panelga qaytarish uchun tortmadan panelga sudrab chiqaring.

Agar menyudan tanlashni afzal ko'rsangiz, **Appearance → Menu Bar** da joylashuv bor va **Bar Background** panel qanday chizilishini tanlaydi: **Opaque Bar**, **Glassy Bar** (shaffof, orqasidagi narsa xiralashgan) yoki **Clear Bar**.

Xuddi shu narsalarning buyruqlari ham bor, [dotfiles](31-dotfiles.md) sozlamasi uchun sizga kerak bo'ladigani ham aynan shu:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Vidjetni butunlay qo'shish yoki olib tashlash uchun plagin buyruqlaridan foydalaning. `omarchy plugin list` qobiq biladigan har bir vidjetni uning id si bilan chiqaradi va keyin:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Panelni yashirish

`Super + Shift + Space` qobiqni o'ldirmasdan panelni o'chiradi va qayta yoqadi — panellar va tezkor tugmalar ishlashda davom etadi, siz shunchaki piksellarni qaytarib olasiz. Bu menyuda ham bor: **Appearance → Menu Bar → Hide Bar**.

## Konfiguratsiya fayli

Bularning barchasi `~/.config/omarchy/shell.json` da, `bar` kaliti ostida saqlanadi. Mana qisqartirilgan versiyasi:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Har bir vidjet beshta tartib massividan biridagi bitta yozuvdir va uning sozlamalari o'sha yozuvning o'zida joylashgan — alohida sozlamalar fayli ham yo'q va `config` sub-ob'ekti ham yo'q. Soatning `format`, `formatAlt` (o'ng tugma nimaga almashtirishi) va `verticalFormat` larining barchasi aynan o'sha yerda, `{ "id": "omarchy.clock" }` da yashaydi.

`center` — panel o'rtasidagi quti: undagi hamma narsa ekranda bitta guruh sifatida markazlashadi. `centerBegin` va `centerEnd` qutining ikki tomoniga osilib turadi, shuning uchun ob-havo va yangilanish belgisi kelib-ketib turganda ham soat aynan markazda qoladi. `center` ga birdan ortiq vidjet qo'ysangiz, ular birga markazlashadi; uni bo'sh qoldirsangiz, `centerBegin` va `centerEnd` panel o'rtasida uchrashadi.

Yodda tutishga arziydigan bitta qoida: **o'zingizning `shell.json` ingiz bo'lishi bilan u kanonikdir**. Biror narsani moslashtirmaguningizcha qobiq Omarchy ning standart faylini o'qiydi. Vidjetni sudragan, `omarchy bar` ni ishga tushirgan yoki faylni o'zingiz tahrirlagan zahotingiz, u sizniki bo'ladi — chuqur birlashtirish yo'q, shuning uchun kelajakdagi Omarchy nashrlaridagi yangi standart vidjetlar panelingizda avtomatik paydo bo'lmaydi. `omarchy bar defaults` toza holatni xohlagan vaqtingizda yetkazib berilgan tartibni qaytaradi.

Xuddi shu fayl yuqori darajada, `bar` kalitidan tashqarida, sizning harakatsizlik vaqtlaringizni ham saqlaydi: `idle.screensaver` va `idle.lock`, ikkalasi ham harakatsiz qolganingizdan beri soniyalarda. Shuning uchun standart ekran saqlovchi 150 soniyada, qulf esa 300 soniyada ishga tushadi.
