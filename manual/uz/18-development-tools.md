# Rivojlantirish vositalari

## Muqobil muharrirlar

Omarchy yangi o‘rnatishlarda standart muharrir sifatida Plain bilan yetkazib beriladi va [Neovim](https://neovim.io/) oldindan o‘rnatilgan, lekin agar sizga biroz keng tarqalgan va tanishroq narsa kerak bo‘lsa, Omarchy Menu (`Super + Space`) ni ishga tushirib, _O‘rnatish > Muharrir_ ostidagi variantlarni ko‘rishingiz mumkin. U yerda VSCode, Grok Build (ilgari Cursor), Zed, Sublime Text, Helix, Vim va Emacs ro‘yxati berilgan. Agar izlaganingizni topa olmasangiz, _O‘rnatish > Paket_ bo‘limini tekshirib ko‘ring va u Arch paketida bor-yo‘qligini ko‘ring (agar bo‘lmasa, AUR ni tekshirish uchun _O‘rnatish > AUR_ ni sinab ko‘ring).

Asl `vi` muharriri ham qutidan chiqishi bilanoq mavjud. Terminalda faylni tahrirlash uchun `vi filename` ni ishga tushiring.

Mavzuga moslashtirish `VSCode`, `Grok Build`, `VSCodium` va `Helix` uchun taklif etiladi.

Tizim bo‘ylab standart muharrirni `Setup > Defaults > Editor` ostida o‘rnatishingiz mumkin.

## Muhit

Omarchy Omarchy Menu (`Super + Space`) ning _O‘rnatish > Rivojlantirish_ bo‘limi orqali rivojlantirish muhitlarining butun bir to‘plamini sozlashni qo‘llab-quvvatlaydi. U yerda, albatta, _Ruby on Rails_ ni topasiz, lekin shuningdek JavaScript uchun uchta asosiy runtime (Node.js, Bun, Deno) hamda Laravel va Symfony kabi mashhur PHP freymvorklari ham bor. Oh, shuningdek Go, Rust, Python, Java, Elixir (Phoenix bilan), .NET, OCaml, Zig, Clojure va Scala ham bor. Bu juda keng tanlov!

Bu muhitlarning aksariyati [Mise](https://mise.jdx.dev/) tomonidan boshqariladi. Bu bir xil mashinada dasturlash tilining bir nechta versiyasini o‘rnatish va ishga tushirish imkonini beradigan vosita. Bu Ruby uchun rbenv yoki rvm kabi yoki Python uchun virtualenv kabi, lekin u bir qancha turli muhitlar uchun ishlaydi.

Masalan, Ruby ni o‘rnatish uchun `mise use -g ruby` ni ishga tushirasiz, bu ham Ruby ni o‘rnatadi, ham uni global standart qilib belgilaydi. Yoki agar loyihangizda .ruby-version fayli bo‘lsa, o‘sha loyihaning ildizida shunchaki `mise i` ni ishga tushirishingiz mumkin.

## Oldindan o‘rnatilgan CLI vositalari

`uv`, Node.js va `playwright-cli` (agentlar o‘rnatilgan Chrome yordamida brauzerni boshqarishi uchun) paketlar sifatida o‘rnatilgan holda keladi va `omarchy update` ularni tizimning qolgan qismi bilan birga dolzarb holatda saqlaydi. [Hunk](https://github.com/modem-dev/hunk) hamda GitHub, Basecamp, Cloudflare va HEY CLI lari _O‘rnatish > CLI_ ostida bir tanlov uzoqligida, [kodlash agentlari](17-ai.md) esa _O‘rnatish > AI > CLI_ ostida joylashgan.

mise faqat _O‘rnatish > Rivojlantirish_ dan o‘zingiz sozlagan runtime larni boshqaradi; Omarchy uning orqali o‘zi hech narsa o‘rnatmaydi. Ularni Omarchy ning qolgan qismi bilan birga yangilash uchun `omarchy update` ni ishga tushiring; `mup` taxallusi faqat mise tomonidan boshqariladigan vositalarni yangilaydi. O‘z konfiguratsiyangizga yana bir vosita qo‘shish uchun `mise use -g <tool>` dan foydalaning.

## Docker

[Docker](https://www.docker.com/) ni tanishtirib o‘tirishga deyarli hojat yo‘q. U izolyatsiya qilingan konteynerlarni ishga tushirish imkonini beradi va Omarchy uni yaxshi ishlatish uchun kerak bo‘lgan hamma narsani, jumladan Docker ning o‘zini va [Docker Compose](https://docs.docker.com/compose/) ni o‘rnatadi.

Standart holatda foydalanuvchingiz `docker` guruhida *emas*. Bu guruh amalda parolsiz root hisoblanadi — undagi har qanday narsa `docker run -v /:/host` ni ishga tushirib, mashinani egallab olishi mumkin — shuning uchun siz sifatida ishlaydigan bitta yovuz skript yoki bog‘liqlik aks holda root ga bir buyruq qolganda yetib borishi mumkin edi. Shuning uchun buyruq satrida siz Docker ni `sudo` bilan ishga tushirasiz (`sudo docker ps`, `sudo docker compose up`) va daemon bilan gaplashadigan grafik vositalar — Windows VM — kerak bo‘lganda avtorizatsiya so‘raydi. Agar guruhsiz sozlash qulayligini qaytarishni istasangiz va bu murosani tushunsangiz, uni **Sozlash > Xavfsizlik > Sudo siz Docker** dan yoqing (yoki `omarchy-setup-security-sudoless-docker` ni ishga tushiring), bu ogohlantirishdan keyin sizni `docker` guruhiga qo‘shadi; shundan so‘ng oddiy `docker` va `d` taxallusi yana `sudo` siz ishlaydi.

Omarchy menyusidagi _O‘rnatish > Rivojlantirish > Docker DB_ yordamida mahalliy rivojlantirish uchun keng tarqalgan ma’lumotlar bazalarini Docker da sozlashingiz mumkin.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) — bu `gh`, terminaldan repozitoriylar, issue lar va pull request lar bilan ishlash uchun. _Sozlash > Git_ u yerda GitHub ga kirishni tanlaganingizda uni o‘rnatadi: u kompyuteringiz nomi va to‘g‘ri scope lar to‘ldirilgan holda GitHub ning yangi token sahifasini ochadi, shuning uchun siz faqat tokenni yaratasiz va uni qayta joylashtirasiz. Yoki uni alohida _O‘rnatish > CLI > GitHub_ dan o‘rnating. Keyin `gh repo clone org/repo` repozitoriyni klonlaydi; uning buyruqlarini o‘rganish uchun `gh --help` ni ishga tushiring.

[Lazygit](https://github.com/jesseduffield/lazygit) Git ning o‘zi bilan ishlash uchun oldindan o‘rnatilgan.
