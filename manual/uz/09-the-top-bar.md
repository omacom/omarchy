# Yuqori panel

Ekraningizning yuqori qismi bo'ylab o'tgan chiziq — yuqori paneldir. U ish joylaringizni, soatni hamda ovoz, tarmoq, batareya va qolgan narsalarning holatini ko'rsatadi, undagi har bir belgi esa o'sha narsalarni o'zgartiradigan panelni ochadi. Bu ish stolining doim ekranda turadigan yagona qismi, shuning uchun o'sha kichkina belgilarning hammasi nima qilishini bilib olgan ma'qul.

Yuqori panel Omarchy shell'ning bir qismi — menyuni, bildirishnomalarni, ovoz va yorqinlik qalqib chiquvchi oynalarini hamda qulflash ekranini ham chizadigan yagona dasturdir. Shuning uchun u qolgan hamma narsa bilan mukammal uyg'unlashadi va shuning uchun panel yangi ilovani ishga tushirmasdan, bir zumda ochiladi.

## Standart holatda unda nimalar bor

Yuqori panel uchta bo'limdan iborat:

- **Chap:** Omarchy logotipi (u Omarchy menyusini ochadi) va ish joyi ko'rsatkichlari.
- **Markaz:** holat [indikatorlari](#indicators), soat, Elsewhen (jahon soati), ob-havo va Omarchy yangilanish belgisi.
- **O'ng:** tizim treyi (ishlab turgan ilovalarning belgilari), klaviatura tartibi, agentlar, bluetooth, audio, tarmoq, displey va quvvat.

![Yuqori panelning chap qismi: Omarchy logotipi va ish joyi raqamlari](images/top-bar-left.webp)
![Yuqori panelning markazi: holat indikatorlari, soat, jahon soati va ob-havo](images/top-bar-center.webp)

![Yuqori panelning o'ng qismi: trey, keyin agentlar, bluetooth, audio, displey, tarmoq va quvvat](images/top-bar-right.webp)

Ularning bir nechtasi faqat aytadigan gapi bo'lgandagina ko'rinadi:

- Klaviatura tartibi faqat bir nechta tartib yoki kiritish usulini sozlagan bo'lsangizgina paydo bo'ladi.
- Yangilanish belgisi faqat Omarchy yangilanishi kutib turgandagina paydo bo'ladi.
- Veb-kamerangiz ishlatilayotganda o'ng tomonda kamera widgeti paydo bo'ladi, unda tasvir uchun gamma, kontrast va to'yinganlik bo'ladi.
- Shure MV7+ mikrofon ulangan vaqtda o'ng tomonda Shure MV7+ widgeti paydo bo'ladi.

## Bosishlar

Deyarli har bir widget chap, o'ng va o'rta bosishda nimadir qiladi, bir nechtasi esa aylantirishga ham javob beradi. Odamlar aynan shu qismni o'tkazib yuboradi: yaxshi narsalarning ko'pi o'ng va o'rta tugmalarda yashiringan.

| Widget | Chap | O'ng | O'rta / aylantirish |
| --- | --- | --- | --- |
| Menyu | Omarchy menyusi | Yangi terminal | — |
| Ish joylari | Ushbu monitorda o'sha ish joyiga o'tish | — | Aylantirish: keyingi/oldingi ish joyi |
| Soat | Kalendar qalqib chiquvchi oynasi | Yorliq formatini almashtirish | O'rta: vaqt mintaqasini tanlash |
| Jahon soati | Jahon soati paneli | Yangilash | O'rta: yangilash |
| Ob-havo | Prognoz qalqib chiquvchi oynasi | To'liq ob-havoni bildirishnoma sifatida ko'rsatish | O'rta: yangilash |
| Audio | Audio paneli | Ovozni o'chirish | O'rta: panel · aylantirish: ovoz balandligi |
| Mikrofon | Mikrofonni o'chirish | — | O'rta: audio paneli · aylantirish: kirish ovozi |
| Tarmoq | Tarmoq paneli | — | — |
| Bluetooth | Bluetooth paneli | Radioni yoqish/o'chirish | — |
| Displey | Displey paneli | — | Aylantirish: yorqinlik |
| Quvvat | Quvvat paneli | Batareya foizini yoqish/o'chirish | — |
| Media | Ijro/pauza | Muqova rasmi qalqib chiquvchi oynasi | O'rta: keyingi · aylantirish: oldingi/keyingi |
| Agentlar | Agentlar paneli | Agentingizni ishga tushirish | O'rta: foydalanishni yangilash |
| Trey | Tortmani ochish uchun kursorni olib boring | Boshqarish uchun shevronni o'ng tugma bilan bosing | — |
| Omarchy yangilanishi | Yangilashni ishga tushirish | — | — |

O'sha jadvaldagi hamma narsa ham yuqori panelingizda dastlabki holatda bo'lmaydi. Media widgeti (hozir nima ijro etilayotgani, aylanib turadigan trek va ijrochi bilan) ham, mikrofon widgeti ham ichiga o'rnatilgan, lekin standart holatda o'chirilgan. Xohlasangiz, ularni [panelni qayta tartiblash](#rearranging-the-bar) bo'limida tasvirlanganidek qo'shing.

## Panellar

Yuqori paneldagi belgini bosish panelni ochadi; bu maslahat oynasi emas, balki slayderlar, ro'yxatlar va klaviatura navigatsiyasi bor to'laqonli qalqib chiquvchi oyna. Ularning har birida tezkor tugma ham bor, shuning uchun hech qachon 16 pikselli belgini mo'ljallab o'tirishingiz shart emas:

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

Bluetooth, Audio, Displey va Quvvat Omarchy menyusida _Sozlash > Uskuna_ ostida, Wi-Fi esa _Sozlash > Tarmoq_ ostida ham bor, ularning belgisi panelda turganicha har biri mavjud bo'ladi.

Panellar shunchaki ko'rsatkichlar emas. Ular aynan ishni bajaradigan joy:

- **Audio**da asosiy ovoz slayderi, chiqish qurilmasini tanlash va har bir ilova uchun mikser bor, shuning uchun qolgan hamma narsaga tegmasdan o'sha bitta brauzer yorlig'ining ovozini pasaytirishingiz mumkin.
- **Tarmoq** Wi-Fi'ni qidiradi, signal kuchini ko'rsatadi, ulanadi va DNS provayderini tanlash imkonini beradi.
- **Bluetooth** qurilmalaringizni ulanish/uzish va batareya darajalari bilan ro'yxatlaydi. Yangisini ulash [ovoz va Bluetooth](#sound-and-bluetooth) bo'limida yoritilgan.
- **Quvvat** batareyangizning zaryadi, hajmi va sog'lig'ini hamda oxirgi uyqu qancha batareya sarflaganini ko'rsatadi. U oxirgi 24 soatdagi batareya darajasi va quvvatda bo'lgan vaqt grafigini (bir soat ustiga kursorni olib borsangiz, u nimaga sarflaganini ko'rasiz) ekran yoniq bo'lgan vaqtingiz bilan yonma-yon chizadi. Shuningdek, u batareyani ayash uchun zaryadlashni cheklaydi (sayohat qilganingizda uchun bir martalik 100% gacha to'ldirish bilan) va quvvat profillarini almashtiradi (batareya va AC uchun alohida tanlovni eslab qoladi).
- **Displey** bir vaqtda bitta displeyni, uning yorqinligi, matn o'lchami, masshtabi, piksellar soni va yangilanish tezligi bilan ko'rsatadi. Bir nechta ekran bo'lsa, pastdagi xarita ularning hammasini nisbiy o'lchamlari bilan ko'rsatadi: tartiblash uchun birini boshqasining yoniga sudrab boring, aylantirish uchun birini o'ng tugma bilan bosing yoki butun sozlamani Extend va Mirror o'rtasida almashtiring. Batafsil ma'lumot uchun [monitorlar](34-monitors.md)ga qarang.
- **Soat** ISO hafta raqamlari va oylar bo'ylab o'tish imkoniyati bor oylik panjarani ochadi.
- **Jahon soati** har bir shahar uchun bitta qator saqlaydi, unda uning ob-havosi va kuni qanday o'tayotgani bo'ladi. Qidiruv vaqt mintaqalarini ham, shaharchalarni ham topadi, shuning uchun Fort Lauderdale Nyu-York emas, aynan Fort Lauderdale bo'ladi. Yuqoridagi qator noto'g'ri shaharni nomlasa, uni bosing va qayerda ekanligingizni ayting. Boshqa vaqt mintaqasidagi joyni tanlang va tizim soati ham o'sha yerga ko'chadi, bu sayohat qilganingizda qulay. Shahar ustiga kursorni olib boring va u yerda kim yashashini aytish uchun odam tugmasini bosing: oddiy ismlar yoki ularning yuzlarini ham olib kelish uchun `@` GitHub taxalluslari.

Har bir panel sichqonchani ham, klaviaturani ham qabul qiladi: strelkalar harakatlanadi, `Return` faollashtiradi, `Tab` qo'shni panelga o'tadi va `Esc` yopadi.

`Super + Ctrl + 1-9` o'ng bo'limdagi panellarni chapdan o'ngga sanaydi, treyni o'tkazib yuboradi, chunki uning o'z paneli yo'q. Shunday qilib, raqam siz ko'rsatadigan belgiga mos keladi.

### Tailscale va Dropbox

Yana ikkita widget yuqori panelda faqat mos xizmatni _O'rnatish > Xizmat_ bo'limidan o'rnatganingizdan keyingina paydo bo'ladi va ikkalasi ham shunchaki holatni xabar qilishdan ko'proq ish qiladi. Xizmatlarning o'zi haqida [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md)ga qarang.

**Tailscale** paneli tailnet'ingizni (Tailscale mashinalaringizdan hosil qiladigan shaxsiy tarmoq) ulaydi va uzadi, hisoblar o'rtasida almashadi hamda chiqish tugunini tanlaydi — internet trafikingiz chiqib ketadigan mashina (o'z mashinalaringiz ham, Mullvad mintaqalari ham o'sha ro'yxatda ko'rinadi).

U mashinalaringizni ham ko'rib chiqadi. Bittasi tanlanganda, `s` unga Taildrop, Tailscale'ning fayl uzatish xizmati orqali fayllar yuboradi, bu faylni telefoningizga yoki boshqa noutbukka ko'chirishning eng tez usuli. `c` mashinaning IP manzilini, `n` uning nomini va `d` uning to'liq DNS nomini nusxalaydi. Har bir mashina qatorida yuborish tugmasi ham bor, bosishni afzal ko'rsangiz. Terminaldan xuddi shu narsa `omarchy tailscale send <machine> [file...]` dir. Batafsil ma'lumot uchun [tarmoq](36-networking.md)ga qarang.

**Dropbox** paneli kirishni boshqaradi, qancha saqlash joyi ishlatganingizni ko'rsatadi va yaqinda sinxronlangan fayllarni ro'yxatlaydi.

Ikkala xizmatdan birini olib tashlash uning widgetini yuqori paneldan ham olib tashlaydi.

## Ovoz va Bluetooth

Eshitadigan va sizni eshitadigan narsalar haqidagi hamma narsani ikkita panel qamrab oladi: `Super + Ctrl + A` dagi Audio va `Super + Ctrl + B` dagi Bluetooth. Ikkalasi ham yuqori paneldagi belgilaridan ochiladi.

### Bluetooth quloqchinlar, karnaylar, sichqonchalar va klaviaturalarni ulash

1. Qurilmani ulash rejimiga o'tkazing. Bu odatda chiroq miltillay boshlaguncha uning quvvat yoki Bluetooth tugmasini uzoq bosib turishdir.
2. Bluetooth panelini `Super + Ctrl + B` bilan oching. U ochilishi bilan qidiradi. Bluetooth o'chirilgan bo'lsa, avval panelda uni yoqing.
3. Qurilmani _MAVJUD_ ostidan toping va _Ulash_ ni bosing.

Bo'ldi. Qurilma _ULANGAN_ bo'limiga ko'chadi va shundan keyin yaqin atrofda yoqilganda o'zi qayta ulanadi. U uzoqda bo'lganida panelda _ULANGAN QURILMALAR_ ostida qoladi, u yerda uni qo'lda _Ulash_, _Uzish_ yoki boshidan boshlash uchun _Unutish_ mumkin.

Quloqchinlar ulangandan keyin ham ovoz noutbukdan kelishda davom etsa, Audio panelida ularni chiqish sifatida tanlang.

### Ovoz qayerdan chiqishi va qayerga kirishini tanlash

Audio paneli uch qismdan iborat:

- _CHIQISH_da ovoz balandligi va ovoz borishi mumkin bo'lgan har bir joy bor: noutbuk karnaylari, quloqchinlar, HDMI orqali monitor, Bluetooth karnay. Hammasini o'sha yerga yuborish uchun, jumladan allaqachon ijro etilayotganini ham, birini bosing. Shovqinni bekor qiladigan AirPods bu yerda batareyasini va uchta tinglash rejimini ham ko'rsatadi: _Shovqinsiz_ dunyoni to'sib qo'yadi, _Moslashuvchan_ unga moslashadi va _Shaffof_ uni ichkariga kiritadi.
- _KIRISH_ mikrofonlar uchun xuddi shuni qiladi.
- _MANBALAR_ hozir ovoz chiqarayotgan har bir ilovani o'z ovozi bilan ro'yxatlaydi, shuning uchun qolganlariga tegmasdan bitta brauzer yorlig'i yoki o'yinning ovozini pasaytirishingiz mumkin. U faqat nimadir ijro etilayotgandagina ko'rinadi.

Klaviaturada ovoz balandligi va ovozni o'chirish tugmalari siz kutgandek ishlaydi, `Alt` bilan ovoz balandligini oshirish yoki pasaytirish esa kichikroq qadamlar bilan harakatlanadi. `Shift + Mute` keyingi chiqishga o'tadi, bu karnaylar va quloqchinlar o'rtasida almashishning tez usuli. Mikrofonni o'chirish tugmasi mikrofonni o'chiradi.

### Terminaldan

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth yoniqmi va nima ulangan |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radiosi, qayta yuklashlardan keyin ham eslab qolinadi |
| `omarchy bluetooth scan` | Yaqin atrofdagi qurilmalarni qidirish |
| `omarchy bluetooth pair "AirPods Pro"` | Qurilmani nomi yoki manzili bo'yicha ulash, ishonish va bog'lash |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Panel tugmalari bilan bir xil |
| `omarchy audio output switch` | Keyingi chiqishga o'tish |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ovoz balandligi yoki mayda qadamlar uchun `+1` va `-1` |
| `omarchy audio input mute` | Mikrofonni o'chirish yoki yoqish |

Ovoz yoki Bluetooth butunlay ishlamay qolsa, [muammolarni bartaraf etish](50-troubleshooting.md)ga qarang.

## Indikatorlar

Markazdagi kichkina to'plam — indikatorlar widgeti. Bular siz yoqqan rejimlar uchun holat belgilaridir: bezovta qilmang, tungi yorug'lik, navbatga qo'yilgan [eslatma](13-reminders.md), faol ekran yozuvi va uyg'oq turish, shuningdek, parolsiz sudo yoki [parolsiz kirish](49-security.md#passwordless-login) yoniq bo'lganida aksariyat mavzularda qizil rangda yonadigan ogohlantirishlar. Ular rejim faol bo'lganda yonadi, aks holda yo'lda turmaydi. Ularning yoniga, faol bo'lmaganlari turadigan joyga kursorni olib boring va ular xiralashib ko'rinadi, shuning uchun tezkor tugmasini bilmasdan ham birini bosib yoqishingiz mumkin. Faolini bosish uni qayta o'chiradi. Yana bittasi faqat holat uchun: kimdir ushbu mashinaga gliff orqali ulangan vaqtda masofaviy sessiya qizil bo'lib yonadi. Rejimlarning o'zi [rejimlarni almashtirish](16-toggles-idle-screensaver.md)da yoritilgan.

[Omarchy Dictation](15-text-extraction-dictation.md) tinglayotgan vaqtda panelda mikrofon paydo bo'ladi. Yozishni to'xtatish va matnni joylashtirish uchun uni bosing.

Agar ularning doim ko'rinib turishini afzal ko'rsangiz, [konfiguratsiya fayli](#the-config-file)dagi `omarchy.indicators` yozuvida `alwaysShow` ni `true` ga o'rnating. Agar faqat ba'zilari sizga muhim bo'lsa, xohlaganlaringizni `items` da ro'yxatlang: `["Dnd", "Reminder", "NightLight"]`. Bir nechta indikatorlar widgetiga ega bo'lishingiz mumkin, shuning uchun turli bo'limlar turli kichik to'plamlarni ko'rsatishi mumkin.

## Panelni qayta tartiblash

Narsalarni ko'chirish uchun konfiguratsiya faylini ochishingiz shart emas. Buni sichqoncha bilan qilasiz:

- **Panelni ko'chirish.** Panelning markaz atrofidagi bo'sh joyidan ushlang va uni boshqa ekran chetiga sudrab boring, shunda panel o'sha yerga ko'chadi. Chap, o'ng, yuqori yoki past — hammasi ishlaydi va har bir widget moslashadi (vertikal panellar ixcham, faqat belgidan iborat shakllarga o'tadi). Bosib ushlab turish ham xuddi shu sudrashni boshlaydi.
- **Uning fonini o'zgartirish.** Panel fonini tiniqdan oynasimonga va shaffof emas holatga almashtirish uchun o'sha bo'sh joyni chap tugma bilan ikki marta bosing.
- **Widgetni ko'chirish.** Har qanday widgetni qayta tartiblash yoki boshqa bo'limga tashlash uchun sudrab boring. Boshqa widgetlar u tushadigan joyda joy ochish uchun ikki tomonga siljiydi.

Panelning o'rtasi — quti: undagi hamma narsa bitta guruh sifatida markazda qoladi, uning ikki tomonidagi widgetlar esa chetlariga osilib turadi. Widgetni sudrayotganingizda quti kontur sifatida ko'rinadi, bo'sh bo'lganida esa panel bo'ylab chiziq bo'ladi va siz uning ichiga yoki yoniga tashlashingiz mumkin. Tashlash qutiga tushadigan bo'lsa, quti widgetni qabul qilib kattalashadi.

Doim yonida bo'lishini xohlagan, lekin doim ko'rinib turishini xohlamagan widget treyning tortmasiga kirishi mumkin: uni trey ustiga sudrab boring, shunda tortma uni qabul qilib ochiladi. U u yerda ilova belgilaridan keyin turadi, tortma ko'ringanda har safar ko'rinadi va paneli ochiq turganida tortmasini ochiq ushlab turadi. Uni panelga qaytarish uchun tortmadan panelga sudrab chiqaring.

Agar menyudan tanlashni afzal ko'rsangiz, _Ko'rinish > Menyu paneli_da joylashuv, _Fon_ esa panel qanday chizilishini tanlaydi: _Shaffof emas_, _Oynasimon_ (shaffof, orqasidagi narsa xiralashgan) yoki _Tiniq_.

Xuddi shu narsalarda buyruqlar ham bor, [dotfiles](44-dotfiles.md) sozlamasi uchun aynan shular kerak bo'ladi:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Widgetni butunlay qo'shish yoki olib tashlash uchun plagin buyruqlaridan foydalaning. `omarchy plugin list` shell biladigan har bir widgetni uning id'si bilan chop etadi, keyin esa:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Vazifalar paneli yoki menyu paneli

Yana uchta widget ichiga o'rnatilgan va standart holatda o'chirilgan, ular siz kelgan kompyuterdagidek ishlaydigan panel uchun. Ular yuqori yoki pastdagi panelda ko'rinadi.

| Widget | Bu nima | Uni yoqish |
| --- | --- | --- |
| Oyna ro'yxati | Ish joyining oynalari belgi va sarlavha bo'yicha. Fokuslash uchun birini bosing yoki turgan oynangizni kichraytirish uchun; o'rta bosish uni yopadi | `omarchy plugin enable omarchy.window-list` |
| Menyu paneli | Siz turgan ilova va uning oynalari uchun menyular hamda Omarchy menyusi panelda bo'lmaganda tizim uchun bitta menyu | `omarchy plugin enable omarchy.menu-bar` |
| Ekran sarlavhasi | Omarchy versiyasi va bo'sh xotira | `omarchy plugin enable omarchy.screen-title` |

Oyna ro'yxati va menyu paneli kichraytirilgan oynalarni ham qaytarib olib keladi. Ikkalasidan biri bo'lmasa, o'chirilgan dok oyna kichraytirilgan vaqtda chiqib keladi.

Omarchy menyusi logotipi yonida so'z ham olib yurishi mumkin, masalan Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Panelni yashirish

`Super + Shift + Space` panelni o'chiradi va qayta yoqadi. Panellar va tezkor tugmalar ishlashda davom etadi, siz shunchaki piksellarni qaytarib olasiz. U menyuda _Ko'rinish > Menyu paneli > Yashirish_ ostida ham bor.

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

Har bir widget beshta tartib massividan biridagi bitta yozuvdir va uning sozlamalari o'sha yozuvning o'zida joylashgan. Alohida sozlamalar fayli ham, `config` kichik obyekti ham yo'q. Soatning `format`, `formatAlt` (o'ng bosish nimaga almashtirishi) va `verticalFormat` qiymatlarining hammasi aynan `{ "id": "omarchy.clock" }` da joylashgan.

`center` — panel o'rtasidagi quti: undagi hamma narsa bitta guruh sifatida ekranda markazlashadi. `centerBegin` va `centerEnd` qutining ikki tomoniga osilib turadi, soat shunday qilib ob-havo va yangilanish belgisi kelib-ketib turganda ham aniq markazda qoladi. `center` ga bir nechta widget qo'ying va ular birga markazlashadi; uni bo'sh qoldiring va `centerBegin` hamda `centerEnd` panelning o'rtasida uchrashadi.

Ichga singdirib olishga arziydigan bitta qoida: **o'zingizning `shell.json` faylingiz bo'lgach, aynan u hisobga olinadi**. Hech narsani moslashtirmaguningizcha, shell Omarchy'ning standart faylini o'qiydi. Widgetni sudragan, `omarchy bar` ni ishga tushirgan yoki faylni o'zingiz tahrirlagan zahotingiz, u sizniki bo'ladi. Omarchy o'z standartlarini faylingizga aralashtirmaydi, shuning uchun kelajakdagi Omarchy nashrlaridagi yangi standart widgetlar panelingizda avtomatik paydo bo'lmaydi. `omarchy bar defaults` toza holat xohlaganingizda yetkazib berilgan tartibni qaytaradi.

Xuddi shu fayl `bar` kalitidan tashqarida, yuqori darajada kutish vaqtlaringizni ham saqlaydi. [kutish rejimi](16-toggles-idle-screensaver.md#idle)ga qarang.
