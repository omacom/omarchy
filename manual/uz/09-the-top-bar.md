# Yuqori panel

Ekraningizning yuqori qismidagi tasma yuqori paneldir. U ish maydonlaringizni, soatni hamda ovoz, tarmoq, batareya va qolgan narsalarning holatini ko‘rsatadi, undagi har bir belgi esa o‘sha narsalarni o‘zgartiradigan panelni ochadi. Bu ish stolining doim ekranda turadigan yagona qismi, shuning uchun o‘sha kichkina belgilar nima qilishini bilib qo‘yish arziydi.

Yuqori panel Omarchy shell’ning bir qismi; bu bitta dastur menyuni, bildirishnomalarni, ovoz va yorug‘lik qalqib chiquvchi oynalarini hamda qulflash ekranini ham chizadi. Shuning uchun ham u qolgan hamma narsa bilan mukammal uyg‘unlashadi va panel yangi ilovani ishga tushirmasdan, darhol ochiladi.

## Standart holatda unda nimalar bor

Yuqori panel uchta bo‘limdan iborat:

- **Chap:** Omarchy logotipi (Omarchy menyusini ochadi) va ish maydoni ko‘rsatkichlari.
- **Markaz:** holat [ko‘rsatkichlari](#indicators), soat, Elsewhen (jahon soati), ob-havo va Omarchy yangilanish belgisi.
- **O‘ng:** tizim paneli (ishlayotgan ilovalardan belgilar), klaviatura tartibi, agentlar, bluetooth, audio, tarmoq, displey va quvvat.

![Yuqori panelning chap qismi: Omarchy logotipi va ish maydoni raqamlari](images/top-bar-left.webp)
![Yuqori panelning markazi: holat ko‘rsatkichlari, soat, jahon soati va ob-havo](images/top-bar-center.webp)

![Yuqori panelning o‘ng qismi: tizim paneli, keyin agentlar, bluetooth, audio, displey, tarmoq va quvvat](images/top-bar-right.webp)

Ulardan bir nechtasi faqat aytadigan gapi bo‘lganda chiqadi:

- Klaviatura tartibi faqat bittadan ortiq tartib yoki kiritish usulini sozlagan bo‘lsangiz chiqadi.
- Yangilanish belgisi faqat Omarchy yangilanishi kutib turgan bo‘lsa chiqadi.
- Veb-kamerangiz ishlatilayotganda o‘ng tomonda kamera vidjeti chiqadi, unda uning tasviri uchun gamma, kontrast va to‘yinganlik bor.
- Shure MV7+ vidjeti o‘sha mikrofon ulangan vaqtda o‘ng tomonda chiqadi.

## Bosib ko‘rish

Deyarli har bir vidjet chap, o‘ng va o‘rta tugma bosilganda nimadir qiladi, bir nechtasi esa aylantirishga ham javob beradi. Ko‘pchilik e’tibordan qoldiradigan qismi shu: yaxshi narsalarning ko‘pi o‘ng va o‘rta tugmalarda yashiringan.

| Vidjet | Chap | O‘ng | O‘rta / aylantirish |
| --- | --- | --- | --- |
| Menyu | Omarchy menyusi | Yangi terminal | — |
| Ish maydonlari | Ushbu monitorda o‘sha ish maydoniga o‘tish | — | Aylantirish: keyingi/oldingi ish maydoni |
| Soat | Kalendar qalqib chiquvchi oynasi | Yorliq formatini almashtirib o‘tish | O‘rta: vaqt mintaqasi tanlagichi |
| Jahon soati | Jahon soati paneli | Yangilash | O‘rta: yangilash |
| Ob-havo | Bashorat qalqib chiquvchi oynasi | To‘liq ob-havoni bildirishnoma sifatida | O‘rta: yangilash |
| Audio | Audio paneli | Ovozni o‘chirish | O‘rta: panel · aylantirish: ovoz balandligi |
| Mikrofon | Mikrofonni o‘chirish | — | O‘rta: audio paneli · aylantirish: kiritish ovozi balandligi |
| Tarmoq | Tarmoq paneli | — | — |
| Bluetooth | Bluetooth paneli | Radioni yoqish/o‘chirish | — |
| Displey | Displey paneli | — | Aylantirish: yorug‘lik |
| Quvvat | Quvvat paneli | Batareya foizini yoqish/o‘chirish | — |
| Media | Ijro/pauza | Muqova rasmi qalqib chiquvchi oynasi | O‘rta: keyingi · aylantirish: oldingi/keyingi |
| Agentlar | Agentlar paneli | Agentingizni ishga tushirish | O‘rta: foydalanishni yangilash |
| Tizim paneli | Tortmani ochish uchun ustiga olib boring | Boshqarish uchun chevron ustida o‘ng tugmani bosing | — |
| Omarchy yangilanishi | Yangilanishni ishga tushirish | — | — |

O‘sha jadvaldagi hamma narsa yuqori panelingizda dastlabki holatda bo‘lavermaydi. Media vidjeti (hozir nima ijro etilayotgani, aylanib turadigan trek va ijrochi bilan) va mikrofon vidjeti — ikkalasi ham o‘rnatilgan, lekin standart holatda o‘chiq. Xohlasangiz ularni qo‘shing, bu [panelni qayta tartiblash](#rearranging-the-bar) ostida tasvirlangan.

## Panellar

Yuqori paneldagi belgini bosish panelni ochadi; bu maslahat oynasi emas, balki slayderlar, ro‘yxatlar va klaviatura navigatsiyasi bor to‘laqonli qalqib chiquvchi oyna. Har birida tezkor tugma ham bor, shuning uchun 16 pikselli belgini nishanlab o‘tirishingiz shart emas:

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
| `Super + Ctrl + 1-9` | O‘ng bo‘limdagi n-panelni yoqish/o‘chirish |

Bluetooth, Audio, Display va Power Omarchy menyusida _Setup > Hardware_ ostida ham bor, Wi-Fi esa _Setup > Network_ ostida; har biri uning belgisi panelda bo‘lganicha turadi.

Panellar shunchaki ko‘rsatkichlar emas. Ular ishni haqiqatan bajaradigan joy:

- **Audio**’da asosiy ovoz balandligi slayderi, chiqish qurilmasi tanlagichi va har bir ilova uchun mikser bor, shuning uchun qolgan hamma narsaga tegmasdan bitta brauzer yorlig‘ining ovozini pasaytirishingiz mumkin.
- **Network** Wi-Fi tarmoqlarini skanerlaydi, signal kuchini ko‘rsatadi, ulanadi va DNS provayderini tanlash imkonini beradi.
- **Bluetooth** qurilmalaringizni ulash/uzish va batareya darajalari bilan ro‘yxatlaydi. Yangisini juftlash [ovoz va Bluetooth](#sound-and-bluetooth) ostida yoritilgan.
- **Power** batareyangizning quvvati, o‘lchami va salomatligini hamda oxirgi uyqu qancha batareya ishlatganini ko‘rsatadi. U oxirgi 24 soatdagi batareya darajasi va quvvatda bo‘lgan vaqtni, yonida ekran yoniq bo‘lgan vaqt bilan birga grafikda ko‘rsatadi (bir soat ustiga olib borsangiz, u nimani ishlatganini ko‘rasiz). U batareyani ayash uchun quvvatlashni ham cheklaydi (sayohat qilganingizda uchun bir martalik 100% gacha to‘ldirish bilan) va quvvat profillarini almashtiradi (batareya va AC uchun alohida tanlovni eslab qoladi).
- **Display** bir vaqtda bitta displeyni, uning yorug‘ligi, matn o‘lchami, masshtabi, aniqligi va yangilanish tezligi bilan ko‘rsatadi. Bittadan ortiq ekran bo‘lsa, pastdagi xarita ularning hammasini nisbiy o‘lchamlari bilan ko‘rsatadi: ularni tartiblash uchun birini boshqasining yoniga sudrab boring, aylantirish uchun birida o‘ng tugmani bosing yoki butun sozlamani Extend va Mirror o‘rtasida almashtiring. Batafsil ma’lumot uchun [monitorlar](34-monitors.md) ga qarang.
- **Clock** ISO hafta raqamlari va oylar bo‘ylab o‘tish bilan oylik panjarani ochadi.
- **World clock** har bir shahar uchun bitta qator saqlaydi, uning ob-havosi va kuni qanday o‘tayotgani bilan. Qidiruv vaqt mintaqalari bilan birga shaharchalarni ham topadi, shuning uchun Fort Lauderdale Nyu-York emas, aynan Fort Lauderdale bo‘ladi. Yuqoridagi qatorda noto‘g‘ri shahar nomlangan bo‘lsa, uni bosing va qayerdaligingizni ayting. Boshqa vaqt mintaqasidagi joyni tanlang va tizim soati ham o‘sha yerga ko‘chadi, bu sayohat qilganingizda qulay. Shahar ustiga olib boring va u yerda kim yashashini aytish uchun odam tugmasini bosing: oddiy ismlar yoki ularning yuzlarini ham olib kelish uchun `@` GitHub taxalluslari.

Har bir panel sichqoncha bilan birga klaviaturani ham qabul qiladi: strelkalar harakatlanadi, `Return` faollashtiradi, `Tab` qo‘shni panelga o‘tadi va `Esc` yopadi.

`Super + Ctrl + 1-9` o‘ng bo‘limdagi panellarni chapdan o‘ngga sanaydi, tizim panelini o‘tkazib yuboradi, chunki uning o‘z paneli yo‘q. Shunday qilib raqam siz ko‘rsatadigan belgiga mos keladi.

### Tailscale va Dropbox

Yana ikkita vidjet yuqori panelda faqat mos xizmatni _Install > Service_ dan o‘rnatganingizdan keyin chiqadi va ikkalasi ham holatni xabar qilishdan ko‘proq ish qiladi. Xizmatlarning o‘zi uchun [tijorat ilovalari va xizmatlari](22-commercial-apps-services.md) ga qarang.

**Tailscale** paneli tailnet’ingizni (Tailscale mashinalaringizdan yasaydigan xususiy tarmoq) ulaydi va uzadi, hisoblar o‘rtasida almashadi hamda exit node’ni, internet trafigingiz chiqib ketadigan mashinani tanlaydi (o‘z mashinalaringiz ham, Mullvad hududlari ham o‘sha ro‘yxatda chiqadi).

U mashinalaringizni ham ko‘rib chiqadi. Bittasi tanlanganda `s` unga Taildrop, Tailscale’ning fayl uzatishi orqali fayllar yuboradi; bu faylni telefoningizga yoki boshqa noutbukka ko‘chirishning eng tezkor usuli. `c` mashinaning IP manzilini, `n` uning nomini va `d` uning to‘liq DNS nomini nusxalaydi. Har bir mashina qatorida yuborish tugmasi ham bor, agar bosishni afzal ko‘rsangiz. Terminaldan xuddi shu narsa `omarchy tailscale send <machine> [file...]` dir. Batafsil ma’lumot uchun [tarmoq](36-networking.md) ga qarang.

**Dropbox** paneli tizimga kirishni boshqaradi, qancha saqlash joyi ishlatganingizni ko‘rsatadi va yaqinda sinxronlangan fayllarni ro‘yxatlaydi.

Ikkala xizmatdan birini o‘chirish uning vidjetini yuqori paneldan qaytarib olib tashlaydi.

## Ovoz va Bluetooth

Eshitadigan va sizni eshitadigan narsalar haqidagi hamma narsani ikkita panel qamrab oladi: `Super + Ctrl + A` dagi Audio va `Super + Ctrl + B` dagi Bluetooth. Ikkalasi ham yuqori paneldagi belgilaridan ochiladi.

### Bluetooth quloqchinlar, karnaylar, sichqonchalar va klaviaturalarni ulash

1. Qurilmani juftlash rejimiga o‘tkazing. Bu odatda chiroq miltillay boshlaguncha uning quvvat yoki Bluetooth tugmasini uzoq bosib turishdir.
2. Bluetooth panelini `Super + Ctrl + B` bilan oching. U ochilishi bilan skanerlaydi. Bluetooth o‘chiq bo‘lsa, avval uni panelda yoqing.
3. Qurilmani _AVAILABLE_ ostida toping va _Pair_ ni bosing.

Bo‘ldi. Qurilma _CONNECTED_ ga ko‘tariladi va shundan keyin yaqin atrofda yoqilganda o‘zi qayta ulanadi. U uzoqda bo‘lganda panelda _PAIRED_ ostida qoladi, u yerda uni qo‘lda _Connect_ qilishingiz, _Disconnect_ qilishingiz yoki boshidan boshlash uchun _Forget_ qilishingiz mumkin.

Quloqchinlar ulangandan keyin ham ovoz noutbukdan chiqaversa, Audio panelida ularni chiqish sifatida tanlang.

### Ovoz qayerdan chiqishi va qayerga kirishini tanlash

Audio paneli uch qismdan iborat:

- _OUTPUT_ da ovoz balandligi va ovoz borishi mumkin bo‘lgan har bir joy bor: noutbuk karnaylari, quloqchinlar, HDMI orqali monitor, Bluetooth karnay. Hamma narsani o‘sha yerga, jumladan allaqachon ijro etilayotganini ham yuborish uchun birini bosing. Shovqinni bekor qiladigan AirPods bu yerda batareyasini va uchta tinglash rejimini ham ko‘rsatadi: _Noiseless_ tashqi dunyoni to‘sadi, _Adaptive_ unga moslashadi va _Transparent_ uni ichkariga kiritadi.
- _INPUT_ mikrofonlar uchun xuddi shuni qiladi.
- _SOURCES_ hozir ovoz chiqarayotgan har bir ilovani o‘z ovoz balandligi bilan ro‘yxatlaydi, shuning uchun qolganlariga tegmasdan bitta brauzer yorlig‘i yoki o‘yinni pasaytirishingiz mumkin. U faqat nimadir ijro etilayotgan vaqtda chiqadi.

Klaviaturada ovoz balandligi va ovozni o‘chirish tugmalari siz kutgandek ishlaydi va ovoz balandligini oshirish yoki pasaytirish bilan `Alt` nozikroq qadamlar bilan harakatlanadi. `Shift + Mute` keyingi chiqishga sakraydi, bu karnaylar va quloqchinlar o‘rtasida almashishning tezkor usuli. Mikrofonni o‘chirish tugmasi mikrofonni o‘chiradi.

### Terminaldan

| Buyruq | Nima qiladi |
| --- | --- |
| `omarchy bluetooth status` | Bluetooth yoniqmi va nimalar ulangan |
| `omarchy bluetooth on`, `off`, `toggle` | Bluetooth radiosi, qayta yuklashlardan keyin eslab qolinadi |
| `omarchy bluetooth scan` | Yaqin atrofdagi qurilmalarni qidirish |
| `omarchy bluetooth pair "AirPods Pro"` | Qurilmani nomi yoki manzili bo‘yicha juftlash, ishonish va ulash |
| `omarchy bluetooth connect`, `disconnect`, `forget` | Paneldagi tugmalar bilan bir xil |
| `omarchy audio output switch` | Keyingi chiqishga sakrash |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Ovoz balandligi, yoki nozik qadamlar uchun `+1` va `-1` |
| `omarchy audio input mute` | Mikrofonni o‘chirish yoki yoqish |

Ovoz yoki Bluetooth butunlay ishlamay qolsa, [muammolarni bartaraf etish](50-troubleshooting.md) ga qarang.

## Ko‘rsatkichlar

Markazdagi kichkina to‘p ko‘rsatkichlar vidjetidir. Bular siz yoqqan rejimlar uchun holat belgilaridir: bezovta qilmang, tungi yorug‘lik, navbatga qo‘yilgan [eslatma](13-reminders.md), faol ekran yozuvi va uyg‘oq qoling, shuningdek parolsiz sudo yoki [parolsiz kirish](49-security.md#passwordless-login) yoniq bo‘lganda qizil ogohlantirishlar. Ular rejim faol bo‘lganda yonadi, aks holda yo‘lda turmaydi. Faol bo‘lmaganlari o‘tiradigan joyda, ularning yoniga olib boring va o‘shalar xira bo‘lib chiqadi, shuning uchun tezkor tugmasini bilmasdan uni yoqish uchun birini bosishingiz mumkin. Faolini bosish uni qayta o‘chiradi. Yana bittasi faqat holat uchun: kimdir gliff orqali ushbu mashinaga ulangan vaqtda masofaviy sessiya qizil yonadi. Rejimlarning o‘zi [almashtirgichlar](16-toggles-idle-screensaver.md) da yoritilgan.

Agar ular doim ko‘rinib turishini afzal ko‘rsangiz, [konfiguratsiya fayli](#the-config-file) dagi `omarchy.indicators` yozuvida `alwaysShow` ni `true` ga o‘rnating. Agar faqat ulardan ba’zilari sizga muhim bo‘lsa, xohlaganlaringizni `items` da ro‘yxatlang: `["Dnd", "Reminder", "NightLight"]`. Sizda bittadan ortiq ko‘rsatkichlar vidjeti bo‘lishi mumkin, shuning uchun turli bo‘limlar turli to‘plamlarni ko‘rsatishi mumkin.

## Panelni qayta tartiblash

Narsalarni ko‘chirish uchun konfiguratsiya faylini ochishingiz shart emas. Buni sichqoncha bilan qilasiz:

- **Panelni ko‘chirish.** Markaz atrofidagi bo‘sh joyni ushlang va uni boshqa ekran chetiga sudrab boring, panel o‘sha yerga ko‘chadi. Chap, o‘ng, yuqori yoki past — hammasi ishlaydi va har bir vidjet moslashadi (vertikal panellar ixcham, faqat belgidan iborat shakllarga qaytadi). Bosib ushlab turish ham xuddi shu sudrashni boshlaydi.
- **Uning fonini o‘zgartirish.** Panel fonini shaffofdan shishasimonga, undan xirasiga almashtirib o‘tish uchun o‘sha bo‘sh joyda chap tugmani ikki marta bosing.
- **Vidjetni ko‘chirish.** Har qanday vidjetni qayta tartiblash uchun yoki boshqa bo‘limga tashlash uchun sudrab boring. Boshqa vidjetlar u tushadigan joyga joy ochish uchun ikki tomonga suriladi.

Panelning o‘rtasi bir quti: undagi hamma narsa bitta guruh sifatida markazda qoladi va uning ikki tomonidagi vidjetlar uning chetlariga osilib turadi. Vidjetni sudraganingizda quti kontur sifatida ko‘rinadi, bo‘sh bo‘lganda esa panel bo‘ylab chiziq sifatida, siz uning ichiga yoki yoniga tashlashingiz mumkin. Tashlash qutiga tushadigan bo‘lsa, quti vidjetni qabul qilish uchun o‘sadi.

Atrofda bo‘lishini xohlagan, lekin doim ko‘rinib turishini istamagan vidjet tizim panelining tortmasiga kirishi mumkin: uni tizim paneliga sudrab boring va tortma uni qabul qilish uchun ochiladi. U u yerda ilova belgilaridan keyin o‘tiradi, tortma chiqqan har safar chiqadi va paneli ochiq bo‘lganicha tortmasini ochiq saqlaydi. Uni qayta qo‘yish uchun panelga sudrab qaytarib chiqaring.

Agar menyudan tanlashni afzal ko‘rsangiz, _Appearance > Menu Bar_ da joylashuv bor va _Background_ panel qanday chizilishini tanlaydi: _Opaque_, _Glassy_ (shaffof, orqasidagi narsa xiralashtirilgan) yoki _Clear_.

Xuddi shu narsalarda buyruqlar ham bor, bu [dotfiles](44-dotfiles.md) sozlamasi uchun siz xohlagan narsadir:

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Vidjetni butunlay qo‘shish yoki olib tashlash uchun plagin buyruqlaridan foydalaning. `omarchy plugin list` shell biladigan har bir vidjetni uning id’si bilan chop etadi, keyin esa:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Panelni yashirish

`Super + Shift + Space` panelni o‘chiradi va qayta yoqadi. Panellar va tezkor tugmalar ishlashda davom etadi, siz shunchaki piksellarni qaytarib olasiz. U menyuda _Appearance > Menu Bar > Hide_ ostida ham bor.

## Konfiguratsiya fayli

Bularning hammasi `~/.config/omarchy/shell.json` da, `bar` kaliti ostida saqlanadi. Mana uning qisqartirilgan versiyasi:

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

Har bir vidjet beshta tartib massivlaridan birida bitta yozuvdir va uning sozlamalari o‘sha yozuvning ichida turadi. Alohida sozlamalar fayli ham, `config` kichik obyekti ham yo‘q. Soatning `format`, `formatAlt` (o‘ng tugma bosilganda nimaniga almashishi) va `verticalFormat` — barchasi aynan `{ "id": "omarchy.clock" }` da turadi.

`center` panel o‘rtasidagi quti: undagi hamma narsa ekranda bitta guruh sifatida markazlashtiriladi. `centerBegin` va `centerEnd` qutining ikki tomoniga osilib turadi, shuning uchun ob-havo va yangilanish belgisi kelib-ketib turganda ham soat aynan markazda qoladi. `center` ga bittadan ortiq vidjet qo‘ying va ular birga markazlashtiriladi; uni bo‘sh qoldiring va `centerBegin` hamda `centerEnd` panelning o‘rtasida uchrashadi.

Ichga singdirib olish arziydigan bitta qoida: **o‘zingizning `shell.json` ingiz bo‘lgandan keyin, hisobga olinadigani o‘shadir**. Biror narsani moslashtirmaguningizcha shell Omarchy’ning standart faylini o‘qiydi. Vidjetni sudragan, `omarchy bar` ni ishga tushirgan yoki faylni o‘zingiz tahrirlagan oningizda u sizniki bo‘ladi. Omarchy o‘z standartlarini faylingizga aralashtirmaydi, shuning uchun kelajakdagi Omarchy nashrlaridagi yangi standart vidjetlar panelingizda avtomatik chiqmaydi. `omarchy bar defaults` toza holat xohlaganingizda yetkazib berilgan tartibni qaytarib qo‘yadi.

O‘sha faylning o‘zi `bar` kalitidan tashqarida, yuqori darajada kutish vaqtlaringizni ham saqlaydi. [idle](16-toggles-idle-screensaver.md#idle) ga qarang.
