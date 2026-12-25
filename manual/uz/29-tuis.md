# Terminal ilovalari

TUI (terminal user interface) — bu terminal ichida ishlaydigan va klaviaturadan boshqariladigan toʻliq ekranli ilova. Omarchy ularga tayanadi, chunki ular tez, mavzuingizga moslashadi va SSH orqali ham xuddi shunday ishlaydi. Bular oʻrnatilgan holda keladiganlari.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) — bu GitHub Desktop kabi ilovaga ajoyib muqobil boʻlib, u terminal ichida ishlaydi.

Uni toʻgʻridan-toʻgʻri ishga tushirishingiz mumkin: Git boshqaradigan istalgan katalogga oʻting va `lazygit` buyrugʻini ishga tushiring. Yoki uni [Neovim](30-neovim.md) ichida ishga tushirishingiz mumkin, u yerda uni `Space G G` bilan boshlash mumkin.

Turli panellar orasida `Tab` yordamida oʻtasiz. Files panelida fayllarni sahnalashtirish uchun tanlashda `Space` dan foydalanasiz, soʻngra `c` yordamida yangi commit yaratishingiz mumkin. Mavjud barcha buyruqlarni `?` yordamida koʻrishingiz mumkin.

## Btop

[Btop](https://github.com/aristocratos/btop) — bu xotira, CPU, disk va tarmoqdan foydalanishni koʻrsatadigan chiroyli resurslar menejeri. U shuningdek barcha faol jarayonlarni roʻyxatga oladi va ularni boshqarish imkonini beradi.

Omarchy uni Activity Monitor deb ataydi (Windows dan kelayotgan boʻlsangiz, Task Manager), va siz uni ilovalarni ishga tushirgichdan yoki `Super + Shift + T` tugmalarini bosib ishga tushirasiz. U suzuvchi oyna sifatida ochiladi, uni `Super + T` bilan plitka qilib joylashtirishingiz mumkin.

## Herdr

[Herdr](https://herdr.dev) — bu kodlash [agentlarini](32-ai.md) ishga tushirish uchun yaratilgan terminal ish maydoni menejeri. U sizga ish maydonlari, yorliqlar va panellar beradi hamda ularning barchasini keyin uzilib, qaytib kelishingiz mumkin boʻlgan doimiy sessiyada ishlashda davom ettiradi, xuddi [Tmux](25-terminal.md#tmux) kabi.

Uni ilovalarni ishga tushirgichdan yoki `Super + Ctrl + Return` bilan ishga tushirasiz (yoki mavjud sessiyangizga qayta ulanasiz). Omarchy uning Tmux konfiguratsiyasini aks ettiradigan Herdr konfiguratsiyasi bilan keladi, shuning uchun bu yerda ham prefiks tugmasi `Ctrl + Space` hisoblanadi. Barcha tezkor tugmalarni `Super + Ctrl + K` bilan koʻrib chiqishingiz mumkin.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) tizim maʼlumotlarini, masalan, yadro versiyasi, ishlash vaqti, mavzu, CPU, xotira va boshqalarni koʻrsatadi. U mashhur neofetch vositasining vorisi hisoblanadi.

Omarchy buni Omarchy menyusida (`Super + Space`) _Tizim > Haqida_ sifatida qadoqlagan.

## Cliamp

[Cliamp](https://www.cliamp.stream/) — bu Winamp 2.x dan ilhomlangan retro terminal musiqa pleyeri boʻlib, lo-fi bitlar uchun oʻrnatilgan radio stansiyalari bilan toʻliq keladi. Uni `Super + Shift + Alt + M` bilan yoki Omarchy menyusidagi _Ilovalar_ boʻlimidan ishga tushiring. Tugmalarning toʻliq roʻyxati uchun `?` tugmasini bosing.

## Wi-Fi va Bluetooth haqida nima deyish mumkin?

Wi-Fi va Bluetooth uchun TUI larni topa olmaysiz. Bu ishlar [yuqori panel](09-the-top-bar.md#the-panels)dagi panellarga tegishli. Tarmoqlarni koʻrish va ulanish uchun yuqori paneldagi Wi-Fi belgisini bosing (yoki `Super + Ctrl + N` tugmalarini bosing), qurilmalarni juftlash va ulash uchun esa Bluetooth belgisini bosing (yoki `Super + Ctrl + B` tugmalarini bosing). Batafsil maʼlumot uchun [tarmoq](36-networking.md) boʻlimiga qarang.

## Oʻz ilovangizni qoʻshish

Har qanday terminal dasturi toʻliq ilova kabi muomalaga ega boʻlishi mumkin. Omarchy menyusida (`Super + Space`) _Oʻrnatish > TUI_ boʻlimiga oʻting, unga nom, ishga tushirish buyrugʻi, oyna uslubi va belgi bering, shunda u ilovalarni ishga tushirgichda boshqa har qanday ilova kabi paydo boʻladi. Uni yana _Olib tashlash > TUI_ boʻlimi ostida olib tashlashingiz mumkin.
