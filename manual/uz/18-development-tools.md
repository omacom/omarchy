# Ishlab chiqish vositalari

## Muqobil muharrirlar

Omarchy yangi o'rnatishlarda standart muharrir sifatida Plain bilan birga keladi va [Neovim](https://neovim.io/) oldindan o'rnatilgan, lekin agar sizga biroz kengroq tarqalgan va tanishroq narsa kerak bo'lsa, Omarchy Menu (`Super + Space`) ni ishga tushirib, _Install > Editor_ ostidagi variantlarni ko'rishingiz mumkin. U yerda VSCode, Cursor, Zed, Sublime Text, Helix, Vim va Emacs ro'yxati keltirilgan. Izlaganingizni topa olmasangiz, _Install > Package_ ni tekshirib ko'ring va u Arch paketida bor-yo'qligini ko'ring (agar bo'lmasa, AUR ni tekshirish uchun _Install > AUR_ ni sinab ko'ring).

Asl `vi` muharriri ham tayyor holatda mavjud. Terminalda faylni tahrirlash uchun `vi filename` ni ishga tushiring.

Mavzuga moslashtirish `VSCode`, `Cursor`, `VSCodium` va `Helix` uchun taklif etiladi.

Tizim bo'ylab standart muharrirni `Setup > Defaults > Editor` ostida o'rnatishingiz mumkin.

## Muhit

Omarchy Omarchy Menu (`Super + Space`) ning _Install > Development_ bo'limi orqali juda ko'p turli ishlab chiqish muhitlarini sozlashni qo'llab-quvvatlaydi. U yerda, albatta, _Ruby on Rails_ ni topasiz, lekin shuningdek JavaScript uchun barcha uchta asosiy runtime — Node.js, Bun, Deno — hamda Laravel va Symfony kabi mashhur PHP freymvorklarini ham topasiz. Ha, yana Go, Rust, Python, Java, Elixir (Phoenix bilan), .NET, OCaml, Zig, Clojure va Scala ham bor. Bu juda keng tanlov!

Ushbu muhitlarning aksariyati [Mise](https://mise.jdx.dev/) orqali boshqariladi. Bu bir xil mashinada dasturlash tilining bir nechta versiyasini o'rnatish va ishga tushirish imkonini beradigan vosita. U Ruby uchun rbenv yoki rvm, Python uchun virtualenv kabi, lekin u bir qancha turli muhitlar uchun ishlaydi.

Masalan, Ruby ni o'rnatish uchun `mise use -g ruby` ni ishga tushirasiz, bu ham Ruby ni o'rnatadi, ham uni global standart sifatida belgilaydi. Yoki, agar loyihangizda .ruby-version fayli bo'lsa, shunchaki o'sha loyihaning ildizida `mise i` ni ishga tushirishingiz mumkin.

## Oldindan o'rnatilgan CLI vositalari

`uv`, Node.js va `playwright-cli` (agentlar o'rnatilgan Chrome dan foydalanib brauzerni boshqarishi uchun) paketlar sifatida o'rnatilgan holda keladi va `omarchy update` ularni tizimning qolgan qismi bilan birga dolzarb holatda saqlaydi. [Hunk](https://github.com/modem-dev/hunk) hamda GitHub, Basecamp, Cloudflare va HEY CLI lari _Install > CLI_ ostida bir tanlov uzoqlikda, [kodlash agentlari](17-ai.md) esa _Install > AI > CLI_ ostida joylashgan.

mise faqat _Install > Development_ dan o'zingiz sozlagan runtime larni boshqaradi; Omarchy u orqali o'zicha hech narsa o'rnatmaydi. Ularni Omarchy ning qolgan qismi bilan birga yangilash uchun `omarchy update` ni ishga tushiring; `mup` aliasi faqat mise orqali boshqariladigan vositalarni yangilaydi. O'z konfiguratsiyangizga boshqa vosita qo'shish uchun `mise use -g <tool>` dan foydalaning.

## Docker

[Docker](https://www.docker.com/) ni deyarli tanishtirish shart emas. U izolyatsiya qilingan konteynerlarni ishga tushirish imkonini beradi va Omarchy uni yaxshi ishlashi uchun kerak bo'lgan hamma narsani, jumladan Docker ning o'zini va [Docker Compose](https://docs.docker.com/compose/) ni o'rnatadi.

Standart holatda foydalanuvchingiz `docker` guruhida *emas*. Bu guruh amalda parolsiz root hisoblanadi — undagi har qanday narsa `docker run -v /:/host` ni ishga tushirib, mashinani egallab olishi mumkin — shuning uchun siz sifatida ishlayotgan bitta yovuz skript yoki bog'liqlik aks holda root dan bitta buyruq uzoqlikda bo'lardi. Shuning uchun buyruq satrida Docker ni `sudo` bilan ishga tushirasiz (`sudo docker ps`, `sudo docker compose up`) va daemon bilan gaplashadigan grafik vositalar — Windows VM — kerak bo'lganda avtorizatsiya so'raydi. Agar guruhsiz sozlash qulayligini qaytarishni istasangiz va murosa nimada ekanini tushunsangiz, uni **Setup > Security > Sudoless Docker** dan yoqing (yoki `omarchy-setup-security-sudoless-docker` ni ishga tushiring), bu ogohlantirishdan keyin sizni `docker` guruhiga qo'shadi; shundan keyin oddiy `docker` va `d` aliasi yana `sudo` siz ishlaydi.

Omarchy menyusidagi _Install > Development > Docker DB_ dan foydalanib, Docker da mahalliy ishlab chiqish uchun keng tarqalgan ma'lumotlar bazalarini sozlashingiz mumkin.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) — bu terminaldan repozitoriylar, issue lar va pull request lar bilan ishlash uchun `gh`. _Setup > Git_ u yerda GitHub ga kirishni tanlaganingizda uni o'rnatadi: u kompyuteringiz nomi va to'g'ri scope lar to'ldirilgan holda GitHub ning yangi token sahifasini ochadi, shuning uchun sizga faqat tokenni yaratib, uni qayta joylashtirish kifoya. Yoki uni alohida _Install > CLI > GitHub_ dan o'rnating. Keyin `gh repo clone org/repo` repozitoriyni klonlaydi; uning buyruqlarini o'rganish uchun `gh --help` ni ishga tushiring.

[Lazygit](https://github.com/jesseduffield/lazygit) Git ning o'zi bilan ishlash uchun oldindan o'rnatilgan.
