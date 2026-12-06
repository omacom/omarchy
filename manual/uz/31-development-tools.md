# Dasturlash vositalari

Omarchy dasturlash uchun yaratilgan. Ushbu bobda allaqachon o'rnatilgan yoki Omarchy menyusida birgina tanlov bilan o'rnatish mumkin bo'lgan muharrirlar, til muhitlari, Docker va Git vositalari ko'rib chiqiladi.

## Muqobil muharrirlar

Omarchy yangi o'rnatishlarda standart muharrir sifatida [Plain](20-guis.md#plain) bilan keladi va [Neovim](30-neovim.md) oldindan o'rnatilgan holda keladi, lekin agar siz biroz keng tarqalgan va tanishroq narsani istasangiz, Omarchy menyusini (`Super + Space`) oching va _Install > Editor_ bo'limidagi variantlarni ko'ring: VSCode, Grok Build (ilgari Cursor), Zed, Sublime Text, Helix, Vim va Emacs.

Agar qidirayotganingizni topa olmasangiz, uning uchun Arch paketi bor-yo'qligini ko'rish uchun _Install > Package_ bo'limini tekshiring, agar bo'lmasa, jamoa tomonidan yaratilgan paketlar ombori bo'lgan Arch User Repository — AUR ni tekshirish uchun _Install > AUR_ ni sinab ko'ring. [boshqa paketlar](17-other-packages.md) ga qarang.

Asl `vi` muharriri ham qutidan chiqishi bilanoq mavjud. Terminalda faylni tahrirlash uchun `vi filename` ni ishga tushiring.

Mavzuni moslashtirish `VSCode`, `Grok Build`, `VSCodium` va `Helix` uchun taklif etiladi.

Tizim bo'ylab standart muharrirni _Setup > Defaults > Editor_ bo'limida o'rnatishingiz mumkin.

## Muhit

Omarchy Omarchy menyusining (`Super + Space`) _Install > Development_ bo'limi orqali juda ko'p dasturlash muhitlarini o'rnatishni qo'llab-quvvatlaydi. Albatta, u yerda _Ruby on Rails_ ni topasiz, shuningdek JavaScript uchun uchta asosiy ishga tushirish muhitini (Node.js, Bun, Deno), shuningdek Laravel va Symfony kabi mashhur PHP freymvorklarini topasiz. Ha, yana Go, Rust, Python, Java, Elixir (Phoenix bilan), .NET, OCaml, Zig, Clojure va Scala ham bor. Bu juda keng tanlov!

Ushbu muhitlarning aksariyati [Mise](https://mise.jdx.dev/) tomonidan boshqariladi. Bu bir xil mashinada dasturlash tilining bir nechta versiyasini o'rnatish va ishga tushirish imkonini beruvchi vositadir. Bu Ruby uchun rbenv yoki rvm, Python uchun virtualenv kabi, lekin u bir qancha turli muhitlar uchun ishlaydi.

Masalan, Ruby ni o'zingiz o'rnatish uchun `mise use -g ruby` ni ishga tushirasiz, bu Ruby ni ham o'rnatadi, ham uni global standart sifatida belgilaydi. Yoki loyihangizda `.ruby-version` fayli bo'lsa, o'sha loyiha ildizida `mise i` ni ishga tushirish kifoya.

Mise faqat _Install > Development_ bo'limidan yoki o'zingiz `mise use` bilan o'rnatgan ishga tushirish muhitlarini boshqaradi; Omarchy u orqali o'zicha hech narsa o'rnatmaydi. `omarchy update` ularni Omarchy ning qolgan qismi bilan birga yangilaydi, `mup` aliasi esa faqat Mise tomonidan boshqariladigan vositalarni yangilaydi.

## Oldindan o'rnatilgan CLI vositalari

`uv`, Node.js va `playwright-cli` (agentlar o'rnatilgan Chrome dan foydalanib brauzerni boshqarishi uchun) paketlar sifatida o'rnatilgan holda keladi va `omarchy update` ularni tizimning qolgan qismi bilan birga yangilab turadi. [Hunk](https://github.com/modem-dev/hunk) hamda GitHub, Basecamp, Cloudflare va HEY CLI lari _Install > CLI_ bo'limida birgina tanlov bilan o'rnatish mumkin, [kodlash agentlari](32-ai.md) esa _Install > AI > CLI_ bo'limida.

## Docker

[Docker](https://www.docker.com/) ni deyarli tanishtirish shart emas. U izolyatsiya qilingan konteynerlarni ishga tushirish imkonini beradi va Omarchy uni yaxshi ishlashi uchun kerak bo'lgan hamma narsani, jumladan Docker ning o'zini va [Docker Compose](https://docs.docker.com/compose/) ni o'rnatadi.

Buyruq satrida siz Docker ni `sudo` bilan ishga tushirasiz: `sudo docker ps`, `sudo docker compose up`. [Windows VM](24-windows-vm.md) kabi Docker bilan ishlaydigan grafik vositalar kerak bo'lganda avtorizatsiyani so'raydi.

Buning sababi shundaki, sukut bo'yicha sizning foydalanuvchingiz `docker` guruhida *emas*. Bu guruh amalda parolsiz root dir: undagi har qanday narsa `docker run -v /:/host` ni ishga tushirib, mashinani egallab olishi mumkin, shuning uchun siz sifatida ishlayotgan bitta yovuz skript yoki bog'liqlik aks holda root dan bitta buyruq uzoqlikda bo'lardi.

Agar siz Docker ni `sudo` siz ishga tushirish qulayligini istasangiz va bu murosani tushunsangiz, uni _Setup > Security > Sudoless Docker_ bo'limidan yoqing (yoki `omarchy security sudoless docker` ni ishga tushiring), bu ogohlantirishdan keyin sizni `docker` guruhiga qo'shadi. Shundan so'ng oddiy `docker` va `d` aliasi `sudo` siz ishlaydi.

Omarchy menyusidagi _Install > Development > Docker DB_ yordamida Docker da mahalliy ishlab chiqish uchun keng tarqalgan ma'lumotlar bazalarini o'rnatishingiz mumkin.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) — bu terminaldan repozitoriyalar, issue'lar va pull request'lar bilan ishlash uchun `gh` dir. U yerda GitHub ga kirishni tanlaganingizda _Setup > Git_ uni o'rnatadi: u kompyuteringiz nomi va to'g'ri scope'lar to'ldirilgan holda GitHub ning yangi token sahifasini ochadi, shuning uchun siz faqat tokenni yaratasiz va uni qayta joylashtirasiz. Yoki uni alohida _Install > CLI > GitHub_ bo'limidan o'rnating. Shundan so'ng `gh repo clone org/repo` repozitoriyni klonlaydi; uning buyruqlarini o'rganish uchun `gh --help` ni ishga tushiring.

Git ning o'zi bilan ishlash uchun [Lazygit](29-tuis.md#lazygit) oldindan o'rnatilgan.
