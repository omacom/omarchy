# Yuqori panel

Ekraningizning yuqori qismidagi chiziq — bu yuqori panel. U ish maydonlaringizni, soatni hamda ovoz, tarmoq, batareya va qolganlarining holatini ko'rsatadi, undagi har bir belgi esa o'sha narsalarni o'zgartiradigan panelni ochadi. Bu ish stolining doim ekranda qoladigan yagona qismi, shuning uchun o'sha kichkina belgilarning har biri nima qilishini bilib olgan ma'qul.

Yuqori panel Omarchy shell'ning bir qismi; aynan shu yagona dastur menyuni, bildirishnomalarni, ovoz va yorug'lik qalqib chiquvchi oynalarini hamda qulflash ekranini ham chizadi. Shuning uchun u qolgan hamma narsa bilan mukammal uyg'unlashadi va panel yangi dastur ishga tushirilishini kutmasdan, darhol ochiladi.

## Odatda unda nimalar bo'ladi

Yuqori panel uchta bo'limdan iborat:

- **Chap:** Omarchy logotipi (Omarchy menyusini ochadi) va ish maydoni ko'rsatkichlari.
- **Markaz:** holat [ko'rsatkichlari](#indicators), soat, Elsewhen (jahon soati), ob-havo va Omarchy yangilanishi belgisi.
- **O'ng:** tizim paneli (ishlayotgan dasturlardan belgilar), klaviatura tartibi, agentlar, bluetooth, audio, tarmoq, displey va quvvat.

![Yuqori panelning chap qismi: Omarchy logotipi va ish maydoni raqamlari](images/top-bar-left.webp)
![Yuqori panelning markazi: holat ko'rsatkichlari, soat, jahon soati va ob-havo](images/top-bar-center.webp)

![Yuqori panelning o'ng qismi: tizim paneli, keyin agentlar, bluetooth, audio, displey, tarmoq va quvvat](images/top-bar-right.webp)

Ularning bir nechtasi faqat aytadigan gapi bo'lganda chiqadi:

- Klaviatura tartibi faqat bittadan ortiq tartib yoki kiritish usulini sozlagan bo'lsangiz chiqadi.
- Yangilanish belgisi faqat Omarchy yangilanishi kutayotgan bo'lsa chiqadi.
- Veb-kamerangiz ishlatilayotganda o'ng tomonda kamera vidjeti chiqadi, uning tasviri uchun gamma, kontrast va to'yinganlik bilan.
- Shure MV7+ vidjeti o'sha mikrofon ulangan vaqtda o'ng tomonda chiqadi.

## Atrofni bosish

Deyarli har bir vidjet chap, o'ng va o'rta bosishda nimadir qiladi, bir nechtasi aylantirishga ham javob beradi. Odamlar aynan shu qismini o'tkazib yuborishadi: yaxshi narsalarning ko'pi o'ng va o'rta tugmalarda yashiringan.

| Vidjet | Chap | O'ng | O'rta / aylantirish |
| --- | --- | --- | --- |
| Menyu | Omarchy menyusi | Yangi terminal | — |
| Ish maydonlari | Ushbu monitordagi o'sha ish maydoniga o'tish | — | Aylantirish: keyingi/oldingi ish maydoni |
| Soat | Kalendar qalqib chiquvchi oynasi | Yorliq formatini navbat bilan almashtirish | O'rta: vaqt mintaqasi tanlagichi |
| Jahon soati | Jahon soati paneli | Yangilash | O'rta: yangilash |
| Ob-havo | Prognoz qalqib chiquvchi oynasi | To'liq ob-havo bildirishnoma sifatida | O'rta: yangilash |
| Audio | Audio paneli | Ovozni o'chirish | O'rta: panel · aylantirish: ovoz balandligi |
| Mikrofon | Mikrofonni o'chirish | — | O'rta: audio paneli · aylantirish: kiritish ovozi balandligi |
| Tarmoq | Tarmoq paneli | — | — |
| Bluetooth | Bluetooth paneli | Radioni yoqish/o'chirish | — |
| Displey | Displey paneli | — | Aylantirish: yorug'lik |
| Quvvat | Quvvat paneli | Batareya foizini yoqish/o'chirish | — |
| Media | Ijro/pauza | Muqova rasmi qalqib chiquvchi oynasi | O'rta: keyingi · aylantirish: oldingi/keyingi |
| Agentlar | Agentlar paneli | Agentingizni ishga tushirish | O'rta: foydalanishni yangilash |
| Tizim paneli | Tortmani ko'rsatish uchun ustiga olib boring | Boshqarish uchun chevron'da o'ng tugma bilan bosish | — |
| Omarchy yangilanishi | Yangilanishni ishga tushirish | — | — |

O'sha jadvaldagi hamma narsa ham yuqori panelingizda dastlabki holatda bo'lavermaydi. Media vidjeti (hozir nima ijro etilayotgani, aylantiriladigan trek va ijrochi bilan) va mikrofon vidjeti — ikkalasi ham ichiga o'rnatilgan, lekin odatda o'chirilgan. Xohlasangiz ularni qo'shing, [panelni qayta tartibga solish](#rearranging-the-bar) ostida tasvirlanganidek.

## Panellar

Yuqori paneldagi belgini bosish panelni ochadi; bu maslahat oynasi emas, slayderlari, ro'yxatlari va klaviatura navigatsiyasi bor to'laqonli qalqib chiquvchi oyna. Har birida tezkor tugma ham bor, shuning uchun 16 pikselli belgini nishonga olishga hech qachon to'g'ri kelmaydi:

| Tezkor tugma | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | O'ng bo'limdagi n-panelni yoqish/o'chirish |

Bluetooth, Audio, Display va Power Omarchy menyusida _Setup > Hardware_ ostida ham bor, Wi-Fi esa _Setup > Network_ ostida, har biri uning belgisi panelda bor ekan.

Panellar shunchaki ko'rsatkichlar emas. Siz aynan ularda ishni bajarasiz:

- **Audio** da asosiy ovoz balandligi slayderi, chiqish qurilmasini tanlagich va har bir dastur uchun mikser bor, shuning uchun qolganlariga tegmasdan bitta brauzer yorlig'ining ovozini pasaytira olasiz.
- **Network** Wi-Fi'ni qidiradi, signal kuchini ko'rsatadi, ulanadi va DNS provayderini tanlash imkonini beradi.
- **Bluetooth** qurilmalaringizni ulash/uzish va batareya darajalari bilan ro'yxat qiladi. Yangisini ulash [ovoz va Bluetooth](#sound-and-bluetooth) ostida yoritilgan.
- **Power** batareyangizning quvvatini, hajmini va sog'lig'ini hamda oxirgi uyqu qancha batareya ishlatganini ko'rsatadi. U batareya darajasining oxirgi 24 soati va quvvatda bo'lgan vaqt jadvalini (bir soat ustiga olib borsangiz, nima ishlatganini ko'rasiz) ekran yoqilgan vaqtingiz bilan birga chizadi. U batareyani ayash uchun zaryadlashni ham cheklaydi (sayohat qilganingizda uchun bir martalik 100% gacha to'ldirish bilan) va quvvat profillarini almashtiradi (batareya va AC uchun alohida tanlovni eslab qoladi).
- **Display** bir vaqtda bitta displeyni, uning yorug'ligi, matn o'lchami, masshtabi, o'lchamlari va yangilanish tezligi bilan ko'rsatadi. Bittadan ortiq ekran bo'lsa, pastdagi xarita ularning hammasini nisbiy o'lchamlari bilan ko'rsatadi: tartibga solish uchun birini boshqasining yoniga sudrang, aylantirish uchun birida o'ng tugmani bosing yoki butun tuzilmani Extend va Mirror o'rtasida almashtiring. Batafsil uchun [monitorlar](34-monitors.md) ga qarang.
- **Clock** ISO hafta raqamlari va oylar bo'yicha o'tish bilan oy katakchasini ochadi.
- **World clock** har bir shahar uchun bitta qator saqlaydi, uning ob-havosi va kuni qanday o'tayotgani bilan. Qidiruv vaqt mintaqalari bilan birga shaharchalarni ham topadi, shuning uchun Fort Lauderdale — Fort Lauderdale, New York emas. Yuqoridagi qator noto'g'ri shaharni nomlasa, uni bosing va qayerda ekaningizni ayting. Boshqa vaqt mintaqasidagi joyni tanlang va tizim soati ham o'sha yerga ko'chadi, bu sayohat qilganingizda qulay. Shahar ustiga olib boring va u yerda kim yashashini aytish uchun odam tugmasini bosing: oddiy ismlar yoki ularning yuzlarini ham olib kelish uchun `@` GitHub taxalluslari.

Har bir panel sichqoncha bilan birga klaviaturani ham qabul qiladi: o'qlar harakatlanadi, `Return` faollashtiradi, `Tab` qo'shni panelga o'tadi va `Esc` yopadi.

`Super + Ctrl + 1-9` o'ng bo'limdagi panellarni chapdan o'ngga sanaydi, tizim panelini o'tkazib yuboradi, chunki uning o'z paneli yo'q. Shuning uchun raqam siz ko'rsatadigan belgiga mos keladi.

### Tailscale va Dropbox

Yana ikkita vidjet yuqori panelda faqat mos xizmatni _Install > Service_ dan o'rnatganingizdan keyingina chiqadi va ikkalasi ham shunchaki holatni xabar qilishdan ko'proq ish qiladi. Xizmatlarning o'zi uchun [tijorat dasturlari va xizmatlari](22-commercial-apps-services.md) ga qarang.

**Tailscale** paneli tailnet'ingizni (Tailscale mashinalaringizdan yasaydigan shaxsiy tarmoq) ulaydi va uzadi, hisoblar o'rtasida almashadi va chiqish tugunini, internet trafikingiz chiqib ketadigan mashinani tanlaydi (o'z mashinalaringiz ham, Mullvad hududlari ham o'sha ro'yxatda chiqadi).

U mashinalaringizni ham ko'rib chiqadi. Bittasi tanlanganida, `s` unga Taildrop, Tailscale'ning fayl uzatishi orqali fayllar yuboradi, bu faylni telefoningizga yoki boshqa noutbukka ko'chirishning eng tez yo'li. `c` mashinaning IP'sini, `n` uning nomini va `d` uning to'liq DNS nomini nusxalaydi. Har bir mashina qatorida yuborish tugmasi ham bor, bosishni afzal ko'rsangiz. Terminaldan xuddi shu narsa — `omarchy tailscale send <machine> [file...]`. Batafsil uchun [tarmoq](36-networking.md) ga qarang.

**Dropbox** paneli kirishni boshqaradi, qancha saqlash joyi ishlatganingizni ko'rsatadi va yaqinda sinxronlangan fayllarni ro'yxat qiladi.

Ikkala xizmatdan birini olib tashlash uning vidjetini yuqori paneldan ham olib tashlaydi.

## Ovoz va Bluetooth

Nima eshitishingiz va nima sizni eshitishi haqidagi hamma narsani ikkita panel qamrab oladi: `Super + Ctrl + A` dagi Audio va `Super + Ctrl + B` dagi Bluetooth. Ikkalasi ham yuqori paneldagi belgilaridan ochiladi.

### Bluetooth quloqchinlar, karnaylar, sichqonchalar va klaviaturalarni ulash

1. Qurilmani ulash rejimiga o'tkazing. Bu odatda chiroq miltillay boshlaguncha uning quvvat yoki Bluetooth tugmasini uzoq bosib turish.
2. Bluetooth panelini `Super + Ctrl + B` bilan oching. U ochilishi bilan qidiradi. Bluetooth o'chirilgan bo'lsa, avval panelda uni yoqing.
3. Qurilmani _AVAILABLE_ ostida toping va _Pair_ ni bosing.

Bo'ldi. Qurilma _CONNECTED_ ga ko'chadi va shundan keyin yaqin atrofda yoqilganida o'zi qayta ulanadi. U uzoqda bo'lganida panelda _PAIRED_ ostida qoladi, u yerda uni qo'lda _Connect_ qilishingiz, _Disconnect_ qilishingiz yoki boshidan boshlash uchun _Forget_ qilishingiz mumkin.

Quloqchinlar ulangandan keyin ham ovoz noutbukdan chiqaversa, Audio panelida ularni chiqish sifatida tanlang.

### Ovoz qayerdan chiqishi va qayerga kirishini tanlash

Audio paneli uch qismdan iborat:

- _OUTPUT_ da ovoz balandligi va ovoz borishi mumkin bo'lgan har bir joy bor: noutbuk karnaylari, quloqchinlar, HDMI orqali monitor, Bluetooth karnay. Hamma narsani, allaqachon ijro etilayotganini ham, o'sha yerga yuborish uchun birini bosing. Shovqinni bekor qiladigan AirPods bu yerda batareyasini va uchta tinglash rejimini ham ko'rsatadi: _Noiseless_ dunyoni to'sadi, _Adaptive_ unga moslashadi va _Transparent_ uni ichkariga kiritadi.
- _INPUT_ mikrofonlar uchun xuddi shuni qiladi.
- _SOURCES_ hozir ovoz chiqarayotgan har bir dasturni o'z ovoz balandligi bilan ro'yxat qiladi, shuning uchun qolganlariga tegmasdan bitta brauzer yorlig'i yoki o'yinning ovozini pasaytira olasiz. U faqat nimadir ijro etilayotganda chiqadi.

Klaviaturada ovoz balandligi va ovozni o'chirish tugmalari kutilganini qiladi, `Alt` bilan ovoz balandligini oshirish yoki pasaytirish esa kichikroq qadamlar bilan harakatlanadi. `Shift + Mute` keyingi chiqishga sakraydi, bu karnaylar va quloqchinlar o'rtasida almashishning tez yo'li. Mikrofonni o'chirish tugmasi mikrofonni o'chiradi.

### Terminaldan

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth yoqilganmi va nimalar ulangan |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radiosi, qayta yuklashlar o'rtasida eslab qolinadi |
| `omarchy bluetooth scan` | Yaqin atrofdagi qurilmalarni qidirish |
| `omarchy bluetooth pair "AirPods Pro"` | Qurilmani nomi yoki manzili bo'yicha ulash, ishonish va bog'lash |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panel tugmalari bilan bir xil |
| `omarchy audio output switch` | Keyingi chiqishga sakrash |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ovoz balandligi yoki mayda qadamlar uchun `+1` va `-1` |
| `omarchy audio input mute` | Mikrofonni o'chirish yoki yoqish |

Ovoz yoki Bluetooth butunlay ishlamay qolsa, [muammolarni bartaraf etish](50-troubleshooting.md) ga qarang.

## Ko'rsatkichlar

Markazdagi kichkina to'plam — ko'rsatkichlar vidjeti. Bular siz yoqqan rejimlar uchun holat belgilari: bezovta qilmang, tungi yorug'lik, navbatdagi [eslatma](13-reminders.md), faol ekran yozuvi va uyg'oq qolish, shuningdek parolsiz sudo yoki [parolsiz kirish](49-security.md#passwordless-login) yoqilgan vaqtdagi qizil ogohlantirishlar. Ular rejim faol bo'lganda yonadi, aks holda yo'ldan chetda turadi. Faol bo'lmaganlari o'tiradigan joy yoniga olib boring va ular xiralashib chiqadi, shuning uchun uning tezkor tugmasini bilmasdan birini bosib yoqa olasiz. Faol birini bosish uni qayta o'chiradi. Yana biri faqat holat uchun: kimdir ushbu mashinaga gliff orqali ulangan vaqtda masofaviy sessiya qizil yonadi. Rejimlarning o'zi [o'tkazgichlar](16-toggles-idle-screensaver.md) da yoritilgan.

Ular doim ko'rinib turishini afzal ko'rsangiz, [konfiguratsiya fayli](#the-config-file) dagi `omarchy.indicators` yozuvida `alwaysShow` ni `true` ga o'rnating. Va faqat ularning ba'zilari sizga muhim bo'lsa, xohlaganlaringizni `items` da ro'yxat qiling: `["Dnd", "Reminder", "NightLight"]`. Ko'rsatkichlar vidjetidan bittadan ortiq bo'lishi mumkin, shuning uchun turli bo'limlar turli to'plamlarni ko'rsatishi mumkin.

## Panelni qayta tartibga solish

Narsalarni ko'chirish uchun konfiguratsiya faylini ochishingiz shart emas. Buni sichqoncha bilan qilasiz:

- **Panelni ko'chirish.** Panelning markaz atrofdagi bo'sh joyini ushlang va uni boshqa ekran chetiga sudrab boring, panel o'sha yerga ko'chadi. Chap, o'ng, yuqori yoki past — hammasi ishlaydi va har bir vidjet moslashadi (vertikal panellar ixcham faqat-belgi shakllariga qaytadi). Bosib ushlab turish xuddi shu sudrashni boshlaydi.
- **Uning fonini o'zgartirish.** Panel fonini shaffofdan shishasimonga, undan xirasiga almashtirish uchun o'sha bo'sh joyni chap tugma bilan ikki marta bosing.
- **Vidjetni ko'chirish.** Har qanday vidjetni qayta tartiblash yoki boshqa bo'limga tashlash uchun sudrang. Boshqa vidjetlar u qo'nadigan joyga joy ochish uchun ikki tomonga suriladi.

Panelning o'rtasi — quti: undagi hamma narsa bitta guruh sifatida markazda qoladi, uning ikki tomonidagi vidjetlar esa chetlaridan osilib turadi. Vidjetni sudrayotganingizda quti kontur sifatida, bo'sh bo'lsa panel bo'ylab chiziq sifatida ko'rinadi va siz uning ichiga yoki yoniga tashlashingiz mumkin. Tashlash qutiga tushadigan bo'lsa, quti vidjetni qabul qilish uchun o'sadi.

Har doim ko'rinib turishini xohlamaydigan, lekin yonida bo'lishini xohlagan vidjet tizim panelining tortmasiga borishi mumkin: uni tizim paneliga sudrang va tortma uni qabul qilish uchun ochiladi. U u yerda dastur belgilaridan keyin o'tiradi, tortma chiqqanda har safar chiqadi va paneli ochiq bo'lganida tortmasini ochiq saqlaydi. Uni qaytarish uchun panelga qayta sudrab chiqaring.

Menyudan tanlashni afzal ko'rsangiz, _Appearance > Menu Bar_ da joylashuv bor, _Background_ esa panel qanday chizilishini tanlaydi: _Opaque_, _Glassy_ (shaffof, orqasidagi narsa xiralashtirilgan) yoki _Clear_.

Xuddi shu narsalarning buyruqlari ham bor, bu [dotfiles](44-dotfiles.md) tuzilmasi uchun xohlaganingiz:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Vidjetni butunlay qo'shish yoki olib tashlash uchun plagin buyruqlaridan foydalaning. `omarchy plugin list` shell biladigan har bir vidjetni uning id'si bilan chop etadi va keyin:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Vazifalar paneli yoki menyu paneli

Yana uchta vidjet ichiga o'rnatilgan va odatda o'chirilgan, siz kelgan kompyuterdagidek ishlaydigan panel uchun. Ular yuqori yoki pastdagi panelda chiqadi.

| Vidjet | Bu nima | Uni yoqish |
| --- | --- | --- |
| Oyna ro'yxati | Ish maydonining oynalari belgi va sarlavha bo'yicha. Biriga o'tish uchun uni bosing yoki ichida bo'lganingizni kichraytirish uchun; o'rta bosish uni yopadi | `omarchy plugin enable omarchy.window-list` |
| Menyu paneli | Siz ichida bo'lgan dastur va uning oynalari uchun menyular, Omarchy menyusi panelda bo'lmaganda tizim uchun bitta menyu | `omarchy plugin enable omarchy.menu-bar` |
| Ekran sarlavhasi | Omarchy versiyasi va bo'sh xotira | `omarchy plugin enable omarchy.screen-title` |

Oyna ro'yxati va menyu paneli kichraytirilgan oynalarni ham qaytaradi, shuning uchun ikkalasidan biri yoqilganida dokni o'chirib, baribir kichraytira olasiz.

Omarchy menyusi logotipi yonida Start kabi so'z olib yurishi mumkin:

```bash
omarchy bar set omarchy.menu label Start
```

## Panelni yashirish

`Super + Shift + Space` panelni o'chiradi va qayta yoqadi. Panellar va tezkor tugmalar ishlashda davom etadi, siz shunchaki piksellarni qaytarib olasiz. U menyuda _Appearance > Menu Bar > Hide_ ostida ham bor.

## Konfiguratsiya fayli

Bularning hammasi `~/.config/omarchy/shell.json` da, `bar` kaliti ostida saqlanadi. Mana qisqartirilgan versiyasi:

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

Har bir vidjet beshta tartib massividan biridagi bitta yozuv va uning sozlamalari o'sha yozuvning ichida o'tiradi. Alohida sozlamalar fayli ham, `config` pastki obyekti ham yo'q. Soatning `format`, `formatAlt` (o'ng bosish nimaga almashtirishi) va `verticalFormat` hammasi aynan o'sha yerda, `{ "id": "omarchy.clock" }` da yashaydi.

`center` — panel o'rtasidagi quti: undagi hamma narsa bitta guruh sifatida ekranda markazlashadi. `centerBegin` va `centerEnd` qutining ikki tomonida osilib turadi, soat ob-havo va yangilanish belgisi kelib-ketib turganida ham aynan markazda qolishi shunday bo'ladi. `center` ga bittadan ortiq vidjet qo'ying, ular birga markazlashadi; uni bo'sh qoldiring va `centerBegin` hamda `centerEnd` panel o'rtasida uchrashadi.

Yodda tutishga arziydigan bitta qoida: **o'zingizning `shell.json` ingiz bo'lishi bilan, hisobga olinadigani o'sha**. Hech narsani moslashtirmaguningizcha, shell Omarchy'ning standart faylini o'qiydi. Vidjetni sudragan, `omarchy bar` ni ishga tushirgan yoki faylni o'zingiz tahrirlagan oningizda, u sizniki bo'ladi. Omarchy standartlarini faylingizga aralashtirmaydi, shuning uchun kelajakdagi Omarchy nashrlaridagi yangi standart vidjetlar panelingizda avtomatik chiqmaydi. `omarchy bar defaults` toza holatni xohlaganingizda yetkazib berilgan tartibni qaytaradi.

Xuddi shu fayl yuqori darajada, `bar` kalitidan tashqarida, bo'sh turish vaqtlaringizni ham saqlaydi. [bo'sh turish](16-toggles-idle-screensaver.md#idle) ga qarang.
