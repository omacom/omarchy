# Yuqori panel

Ekraningizning yuqori qismidagi chiziq — yuqori panel. U ish maydonlaringizni, soatni hamda ovoz, tarmoq, batareya va qolganlarning holatini ko'rsatadi, undagi har bir belgi esa o'sha narsalarni o'zgartiradigan panelni ochadi. Bu ish stolidagi doim ekranda qoladigan yagona qism, shuning uchun o'sha kichkina belgilar nima qilishini bilib olishga arziydi.

Yuqori panel Omarchy shell dasturining bir qismi; o'sha bitta dastur shuningdek menyuni, bildirishnomalarni, ovoz va yorug'lik qalqib chiquvchi oynalarini hamda qulflash ekranini chizadi. Shuning uchun u qolgan hamma narsa bilan mukammal uyg'unlashadi va panel yangi ilovani ishga tushirmasdan, darhol ochiladi.

## Odatda unda nimalar bo'ladi

Yuqori panelda uchta qism bor:

- **Chap:** Omarchy logotipi (Omarchy menyusini ochadi) va ish maydoni indikatorlari.
- **Markaz:** holat [indikatorlari](#indicators), soat, Elsewhen (jahon soati), ob-havo va Omarchy yangilanish belgisi.
- **O'ng:** tizim treyi (ishlab turgan ilovalardan belgilar), klaviatura tartibi, agentlar, bluetooth, audio, tarmoq, displey va quvvat.

![Yuqori panelning chap qismi: Omarchy logotipi va ish maydoni raqamlari](images/top-bar-left.webp)
![Yuqori panelning markazi: holat indikatorlari, soat, jahon soati va ob-havo](images/top-bar-center.webp)

![Yuqori panelning o'ng qismi: trey, keyin agentlar, bluetooth, audio, displey, tarmoq va quvvat](images/top-bar-right.webp)

Ulardan bir nechtasi faqat aytadigan gapi bo'lganda chiqadi:

- Klaviatura tartibi faqat bittadan ortiq tartib yoki kiritish usulini sozlagan bo'lsangiz chiqadi.
- Yangilanish belgisi faqat Omarchy yangilanishi kutayotgan bo'lsa chiqadi.
- Veb-kamerangiz ishlatilayotganda o'ng tomonda kamera widgeti chiqadi, uning rasmi uchun gamma, kontrast va to'yinganlik bilan.
- Shure MV7+ widgeti o'ng tomonda o'sha mikrofon ulangan vaqtda chiqadi.

## Bosish orqali boshqarish

Deyarli har bir widget chap, o'ng va o'rta bosishga nimadir qiladi, bir nechtasi aylantirishga ham javob beradi. Odamlar aynan shu qismni o'tkazib yuboradi: yaxshi narsalarning ko'pi o'ng va o'rta tugmalarda yashiringan.

| Widget | Chap | O'ng | O'rta / aylantirish |
| --- | --- | --- | --- |
| Menyu | Omarchy menyusi | Yangi terminal | — |
| Ish maydonlari | Ushbu monitorda o'sha ish maydoniga o'tish | — | Aylantirish: keyingi/oldingi ish maydoni |
| Soat | Kalendar qalqib chiquvchi oynasi | Yorliq formatini almashtirish | O'rta: vaqt mintaqasini tanlash |
| Jahon soati | Jahon soati paneli | Yangilash | O'rta: yangilash |
| Ob-havo | Ob-havo ma'lumoti qalqib chiquvchi oynasi | To'liq ob-havoni bildirishnoma sifatida | O'rta: yangilash |
| Audio | Audio paneli | Ovozni o'chirish | O'rta: panel · aylantirish: ovoz balandligi |
| Mikrofon | Mikrofonni o'chirish | — | O'rta: audio paneli · aylantirish: kirish ovozi balandligi |
| Tarmoq | Tarmoq paneli | — | — |
| Bluetooth | Bluetooth paneli | Radioni yoqish/o'chirish | — |
| Displey | Displey paneli | — | Aylantirish: yorug'lik |
| Quvvat | Quvvat paneli | Batareya foizini yoqish/o'chirish | — |
| Media | Ijro/pauza | Muqova rasmi qalqib chiquvchi oynasi | O'rta: keyingi · aylantirish: oldingi/keyingi |
| Agentlar | Agentlar paneli | Agentingizni ishga tushirish | O'rta: foydalanishni yangilash |
| Trey | Tortmani ochish uchun ustiga olib boring | Boshqarish uchun chevron ustida o'ng tugma | — |
| Omarchy yangilanishi | Yangilanishni ishga tushirish | — | — |

O'sha jadvaldagi hamma narsa yuqori panelingizda tayyor holda bo'lavermaydi. Media widgeti (hozir nima ijro etilayotgani, aylanib turadigan trek va ijrochi bilan) va mikrofon widgeti ikkalasi ham o'rnatilgan, lekin odatda o'chirilgan. Xohlasangiz ularni qo'shing, [panelni qayta tartibga solish](#rearranging-the-bar) ostida tasvirlanganidek.

## Panellar

Yuqori paneldagi belgini bosish panelni ochadi, bu maslahat oynasi emas, slayderlar, ro'yxatlar va klaviatura navigatsiyasi bor to'laqonli qalqib chiquvchi oyna. Har birida tezkor tugma ham bor, shuning uchun hech qachon 16 pikselli belgini nishonga olishingiz shart emas:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Toggle the nth panel in the right section |

Bluetooth, Audio, Display va Power shuningdek Omarchy menyusida _Setup > Hardware_ ostida, Wi-Fi esa _Setup > Network_ ostida bor, har biri uning belgisi panelda bo'lganicha.

Panellar shunchaki ko'rsatkichlar emas. Ular ishni haqiqatan bajaradigan joy:

- **Audio** da asosiy ovoz balandligi slayderi, chiqish qurilmasini tanlash va har bir ilova uchun mikser bor, shuning uchun qolgan hamma narsaga tegmasdan o'sha bitta brauzer yorlig'ini pasaytirishingiz mumkin.
- **Network** Wi-Fi tarmoqlarini qidiradi, signal kuchini ko'rsatadi, ulanadi va DNS provayderini tanlash imkonini beradi.
- **Bluetooth** qurilmalaringizni ulanish/uzish va batareya darajalari bilan ro'yxat qiladi. Yangisini ulash [ovoz va Bluetooth](#sound-and-bluetooth) ostida yoritilgan.
- **Power** batareyangizning zaryadi, hajmi va sog'lig'ini, oxirgi uyqu qancha batareya ishlatganini ko'rsatadi. U oxirgi 24 soatdagi batareya darajasi va quvvatda bo'lgan vaqt grafigini, ekran yoniq bo'lgan vaqtingiz bilan yonma-yon chizadi (bir soat ustiga olib borsangiz, u nima ishlatganini ko'rasiz). Shuningdek u batareyani ayash uchun zaryadlashni cheklaydi (sayohat qilganingizda uchun bir martalik 100% gacha to'ldirish bilan) va quvvat profillarini almashtiradi (batareya va AC uchun alohida tanlovni eslab qoladi).
- **Display** bir vaqtda bitta displeyni ko'rsatadi, uning yorug'ligi, matn o'lchami, masshtabi, aniqligi va yangilanish chastotasi bilan. Bir nechta ekran bilan pastdagi xarita hammasini nisbiy o'lchamlari bilan ko'rsatadi: tartiblash uchun birini boshqasining yoniga sudrab olib boring, aylantirish uchun birini o'ng tugma bilan bosing, yoki butun sozlamani Extend va Mirror o'rtasida almashtiring. Ko'proq ma'lumot uchun [monitorlar](34-monitors.md) ga qarang.
- **Clock** ISO hafta raqamlari va oy bo'yicha qadam tashlash bilan oy katakchasini ochadi.
- **World clock** har bir shahar uchun bir qator saqlaydi, uning ob-havosi va kuni qanday o'tayotgani bilan. Qidiruv vaqt mintaqalarini ham, shaharchalarni ham topadi, shuning uchun Fort Lauderdale — Fort Lauderdale, New York emas. Agar tepadagi qator noto'g'ri shaharni nomlasa, uni bosing va qayerda ekaningizni ayting. Boshqa vaqt mintaqasidagi joyni tanlang va tizim soati ham o'sha yerga ko'chadi, bu sayohat qilganingizda qulay. Shahar ustiga olib boring va u yerda kim yashashini aytish uchun odam tugmasini bosing: oddiy ismlar, yoki yuzlarini ham olib kelish uchun `@` GitHub handle'lari.

Har bir panel sichqonchani ham, klaviaturani ham qabul qiladi: strelkalar harakatlanadi, `Return` faollashtiradi, `Tab` qo'shni panelga qadam tashlaydi va `Esc` yopadi.

`Super + Ctrl + 1-9` o'ng qismdagi panellarni chapdan o'ngga sanaydi, treyni o'tkazib yuboradi, chunki uning o'z paneli yo'q. Shuning uchun raqam siz ko'rsatadigan belgiga mos keladi.

### Tailscale va Dropbox

Yana ikkita widget yuqori panelda faqat mos xizmatni _Install > Service_ dan o'rnatganingizdan keyin chiqadi, ikkalasi ham holatni xabar qilishdan ko'proq ish qiladi. Xizmatlarning o'zi uchun [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md) ga qarang.

**Tailscale** paneli tailnet'ingizga (Tailscale mashinalaringizdan yasaydigan shaxsiy tarmoq) ulaydi va uzadi, hisoblar o'rtasida almashadi va exit node tanlaydi, internet trafikingiz chiqib ketadigan mashina (o'z mashinalaringiz ham, Mullvad mintaqalari ham o'sha ro'yxatda chiqadi).

U mashinalaringizni ham ko'rib chiqadi. Bittasi tanlanganida `s` unga Taildrop, ya'ni Tailscale fayl uzatishi orqali fayllarni yuboradi, bu faylni telefoningizga yoki boshqa noutbukka ko'chirishning eng tez yo'li. `c` mashinaning IP'sini, `n` uning nomini va `d` uning to'liq DNS nomini nusxalaydi. Agar bosishni afzal ko'rsangiz, har bir mashina qatorida yuborish tugmasi ham bor. Terminaldan xuddi shu narsa `omarchy tailscale send <machine> [file...]`. Ko'proq ma'lumot uchun [tarmoq](36-networking.md) ga qarang.

**Dropbox** paneli tizimga kirishni boshqaradi, qancha saqlash joyi ishlatganingizni ko'rsatadi va yaqinda sinxronlangan fayllarni ro'yxat qiladi.

Ikkala xizmatdan birini olib tashlash uning widgetini yuqori paneldan ham olib tashlaydi.

## Ovoz va Bluetooth

Ikkita panel siz eshitadigan va sizni eshitadigan hamma narsani qamrab oladi: `Super + Ctrl + A` da Audio va `Super + Ctrl + B` da Bluetooth. Ikkalasi ham yuqori paneldagi belgilaridan ochiladi.

### Bluetooth quloqchinlar, karnaylar, sichqonchalar va klaviaturalarni ulash

1. Qurilmani ulash rejimiga qo'ying. Bu odatda chiroq miltillaguncha uning quvvat yoki Bluetooth tugmasini uzoq bosishdir.
2. `Super + Ctrl + B` bilan Bluetooth panelini oching. U ochilishi bilanoq qidiradi. Agar Bluetooth o'chirilgan bo'lsa, avval panelda uni yoqing.
3. Qurilmani _AVAILABLE_ ostida toping va _Pair_ ni bosing.

Bo'ldi. Qurilma _CONNECTED_ ga ko'tariladi, shundan keyin yaqinda yoqilganda o'zi qayta ulanadi. U uzoqda bo'lganida panelda _PAIRED_ ostida qoladi, u yerda uni qo'lda _Connect_ qilishingiz, _Disconnect_ qilishingiz yoki boshidan boshlash uchun _Forget_ qilishingiz mumkin.

Agar quloqchinlar ulangandan keyin ovoz noutbukdan chiqishda davom etsa, Audio panelida ularni chiqish sifatida tanlang.

### Ovoz qayerdan chiqishi va qayerga kirishini tanlash

Audio panelida uchta qism bor:

- _OUTPUT_ da ovoz balandligi va ovoz borishi mumkin bo'lgan har bir joy bor: noutbuk karnaylari, quloqchinlar, HDMI orqali monitor, Bluetooth karnay. Hamma narsani o'sha yerga yuborish uchun birini bosing, allaqachon ijro etilayotganini ham qo'shib. Shovqinni bekor qiladigan AirPods ham bu yerda batareyasini va uchta tinglash rejimini ko'rsatadi: _Noiseless_ dunyoni to'sib qo'yadi, _Adaptive_ unga moslashadi va _Transparent_ uni ichkariga kiritadi.
- _INPUT_ mikrofonlar uchun xuddi shuni qiladi.
- _SOURCES_ hozir ovoz chiqarayotgan har bir ilovani o'z ovoz balandligi bilan ro'yxat qiladi, shuning uchun qolganlariga tegmasdan bitta brauzer yorlig'ini yoki o'yinni pasaytirishingiz mumkin. U faqat nimadir ijro etilayotganda chiqadi.

Klaviaturada ovoz balandligi va ovozni o'chirish tugmalari kutilganini qiladi, ovoz balandligi yuqoriga yoki pastga bilan `Alt` esa maydaroq qadamlar bilan harakatlanadi. `Shift + Mute` keyingi chiqishga sakraydi, bu karnaylar va quloqchinlar o'rtasida almashishning tez yo'li. Mikrofonni o'chirish tugmasi mikrofonni o'chiradi.

### Terminaldan

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth yoqilganmi va nima ulangan |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radiosi, qayta yuklashlar o'rtasida eslab qolinadi |
| `omarchy bluetooth scan` | Yaqin atrofdagi qurilmalarni qidirish |
| `omarchy bluetooth pair "AirPods Pro"` | Qurilmani nomi yoki manzili bo'yicha juftlash, ishonchli qilish va ulash |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panel tugmalari bilan bir xil |
| `omarchy audio output switch` | Keyingi chiqishga sakrash |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ovoz balandligi, yoki mayda qadamlar uchun `+1` va `-1` |
| `omarchy audio input mute` | Mikrofonni o'chirish yoki yoqish |

Agar ovoz yoki Bluetooth butunlay ishlamay qolsa, [muammolarni bartaraf etish](50-troubleshooting.md) ga qarang.

## Indikatorlar

Markazdagi kichkina to'plam — indikatorlar widgeti. Bular siz yoqqan rejimlar uchun holat belgilari: bezovta qilmaslik, tungi yorug'lik, navbatdagi [eslatma](13-reminders.md), faol ekran yozuvi va uyg'oq qolish, shuningdek parolsiz sudo yoki [parolsiz tizimga kirish](49-security.md#passwordless-login) yoqilgan vaqtda, ko'pchilik mavzularda qizil bo'lgan ogohlantirishlar. Ular rejim faol bo'lganda yonadi va aks holda chetda turadi. Faol bo'lmaganlari o'tiradigan joy yoniga olib boring, o'shanda ular xira bo'lib ko'rinadi, shuning uchun tezkor tugmasini bilmasdan birini bosib yoqishingiz mumkin. Faolini bosish uni qayta o'chiradi. Yana biri faqat holat uchun: masofaviy sessiya kimdir gliff orqali ushbu mashinaga ulangan vaqtda qizil yonadi. Rejimlarning o'zi [almashtirishlar](16-toggles-idle-screensaver.md) da yoritilgan.

[Omarchy Dictation](15-text-extraction-dictation.md) tinglayotgan vaqtda panelda mikrofon chiqadi. Yozishni to'xtatish va matnni joylashtirish uchun uni bosing.

Agar ularning doim ko'rinishini afzal ko'rsangiz, [konfiguratsiya fayli](#the-config-file) dagi `omarchy.indicators` yozuvida `alwaysShow` ni `true` ga o'rnating. Va agar faqat ba'zilari sizga qiziq bo'lsa, xohlaganlaringizni `items` da ro'yxat qiling: `["Dnd", "Reminder", "NightLight"]`. Sizda bittadan ortiq indikatorlar widgeti bo'lishi mumkin, shuning uchun turli qismlar turli to'plamlarni ko'rsatishi mumkin.

## Panelni qayta tartibga solish

Narsalarni ko'chirish uchun konfiguratsiya faylini ochishingiz shart emas. Buni sichqoncha bilan qilasiz:

- **Panelni ko'chirish.** Panel markazi atrofidagi bo'sh joyni ushlang va uni boshqa ekran chetiga sudrab olib boring, panel o'sha yerga ko'chadi. Chap, o'ng, yuqori yoki past — hammasi ishlaydi va har bir widget moslashadi (vertikal panellar ixcham, faqat belgidan iborat shakllarga qaytadi). Bosib ushlab turish ham xuddi shu sudrashni boshlaydi.
- **Uning fonini o'zgartirish.** Panel fonini tiniqdan shishasimonga, undan shaffof bo'lmaganga aylantirish uchun o'sha bo'sh joyni ikki marta chap tugma bilan bosing.
- **Widgetni ko'chirish.** Har qanday widgetni qayta tartiblash yoki boshqa qismga tashlash uchun sudrab olib boring. Boshqa widgetlar u tushadigan joyda joy ochish uchun suriladi.

Panelning o'rtasi — quti: undagi hamma narsa bitta guruh sifatida markazda qoladi va uning ikki tomonidagi widgetlar uning chetlariga osilib turadi. Widgetni sudraganingizda quti kontur sifatida ko'rinadi, yoki u bo'sh bo'lganda panel bo'ylab chiziq sifatida, va siz uning ichiga yoki yoniga tashlashingiz mumkin. Tashlash qutiga tushadigan bo'lsa, quti widgetni qabul qilish uchun o'sadi.

Har doim ko'rinishda bo'lishi shart bo'lmagan, lekin qo'l ostida bo'lishini xohlagan widget treyning tortmasiga borishi mumkin: uni trey ustiga sudrab olib boring, tortma uni qabul qilish uchun ochiladi. U ilova belgilaridan keyin o'sha yerda o'tiradi, tortma chiqqanda har safar chiqadi va paneli ochiq bo'lganicha tortmasini ochiq saqlaydi. Uni panelga qaytarish uchun tortib chiqarib panelga qo'ying.

Agar menyudan tanlashni afzal ko'rsangiz, _Appearance > Menu Bar_ da pozitsiya bor, _Background_ esa panel qanday chizilishini tanlaydi: _Opaque_, _Glassy_ (shaffof, orqasidagisi xiralashgan) yoki _Clear_.

Xuddi shu narsalarda buyruqlar ham bor, bu [dotfiles](44-dotfiles.md) sozlamasi uchun xohlagan narsangiz:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Widgetni butunlay qo'shish yoki olib tashlash uchun plugin buyruqlaridan foydalaning. `omarchy plugin list` shell biladigan har bir widgetni uning id'si bilan chop etadi, va keyin:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Vazifalar paneli yoki menyu paneli

Yana uchta widget o'rnatilgan va odatda o'chirilgan, siz kelgan kompyuterdagidek ishlaydigan panel uchun. Ular yuqori yoki pastdagi panelda ko'rinadi.

| Widget | Nima u | Uni yoqish |
| --- | --- | --- |
| Oyna ro'yxati | Ish maydonining oynalari belgisi va sarlavhasi bo'yicha. Fokuslash uchun birini bosing, yoki ichida bo'lganingizni kichraytirish uchun; o'rta bosish uni yopadi | `omarchy plugin enable omarchy.window-list` |
| Menyu paneli | Siz turgan ilova va uning oynalari uchun menyular, va Omarchy menyusi panelda bo'lmaganda tizim uchun bittasi | `omarchy plugin enable omarchy.menu-bar` |
| Ekran sarlavhasi | Omarchy versiyasi va bo'sh xotira | `omarchy plugin enable omarchy.screen-title` |

Oyna ro'yxati va menyu paneli kichraytirilgan oynalarni ham qaytaradi. Ikkalasi ham bo'lmasa, o'chirilgan dock oyna kichraytirilgan vaqtda chiqadi.

Omarchy menyusi logotipi yonida so'z olib yurishi mumkin, masalan Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menyu ekran o'rtasida ochiladi. Uni buning o'rniga tugmasiga qarshi ochilishi uchun, start menyusi qilganidek:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Panelni yashirish

`Super + Shift + Space` panelni o'chiradi va qayta yoqadi. Panellar va tezkor tugmalar ishlashda davom etadi, siz shunchaki piksellarni qaytarib olasiz. U shuningdek menyuda _Appearance > Menu Bar > Hide_ ostida.

## Konfiguratsiya fayli

Hammasi `~/.config/omarchy/shell.json` da, `bar` kaliti ostida saqlanadi. Mana qisqartirilgan versiya:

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

Har bir widget beshta tartib massivlaridan biridagi bitta yozuv va uning sozlamalari o'sha yozuvda ichki joylashgan. Alohida sozlamalar fayli yo'q va `config` pastki obyekti yo'q. Soatning `format`, `formatAlt` (o'ng bosish nimaga aylanishi) va `verticalFormat` hammasi `{ "id": "omarchy.clock" }` da o'sha yerda yashaydi.

`center` panel o'rtasidagi quti: undagi hamma narsa bitta guruh sifatida ekranda markazlashtiriladi. `centerBegin` va `centerEnd` qutining ikkala tomoniga osilib turadi, soat ob-havo va yangilanish belgisi kelib-ketganida ham aniq markazda qolishi shunday bo'ladi. `center` ga bittadan ortiq widget qo'ying va ular birgalikda markazlashtiriladi; uni bo'sh qoldiring va `centerBegin` bilan `centerEnd` panel o'rtasida uchrashadi.

Yodda tutishga arziydigan bitta qoida: **o'z `shell.json` ingiz bo'lgach, hisobga olinadigani o'sha**. Hech narsani moslashtirmaguningizcha shell Omarchy'ning odatiy faylini o'qiydi. Widgetni sudragan, `omarchy bar` ni ishga tushirgan yoki faylni o'zingiz tahrirlagan oningizda u sizniki bo'ladi. Omarchy o'z odatiylarini faylingizga aralashtirmaydi, shuning uchun kelajakdagi Omarchy nashrlaridagi yangi odatiy widgetlar panelingizda avtomatik chiqmaydi. `omarchy bar defaults` xohlagan vaqtingizda toza holat uchun jo'natilgan tartibni qaytaradi.

Xuddi shu fayl shuningdek `bar` kalitidan tashqarida, yuqori darajada harakatsizlik vaqtlaringizni saqlaydi. [harakatsizlik](16-toggles-idle-screensaver.md#idle) ga qarang.
