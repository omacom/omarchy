# Geliştirme Araçları

## Alternatif Düzenleyiciler

Omarchy, yeni kurulumlarda varsayılan düzenleyici olarak Plain ile gelir ve [Neovim](https://neovim.io/) önceden kurulu olarak sunulur, ancak daha yaygın ve tanıdık bir şey istiyorsanız Omarchy Menu'yü (`Super + Space`) çalıştırabilir ve _Install > Editor_ altındaki seçeneklere bakabilirsiniz. Orada VSCode, Grok Build (eski adıyla Cursor), Zed, Sublime Text, Helix, Vim ve Emacs listelenmiştir. Aradığınızı bulamazsanız _Install > Package_ bölümüne göz atın ve bir Arch paketinde olup olmadığına bakın (değilse, AUR'da olup olmadığını kontrol etmek için _Install > AUR_ seçeneğini deneyin).

Orijinal `vi` düzenleyicisi de kutudan çıkar çıkmaz kullanılabilir. Bir dosyayı terminalde düzenlemek için `vi filename` komutunu çalıştırın.

Tema eşleştirme `VSCode`, `Grok Build`, `VSCodium` ve `Helix` için sunulmaktadır.

Sistem genelinde varsayılan düzenleyiciyi `Setup > Defaults > Editor` altında ayarlayabilirsiniz.

## Ortam

Omarchy, Omarchy Menu'nün (`Super + Space`) _Install > Development_ bölümü üzerinden çok sayıda geliştirme ortamının kurulmasını destekler. Elbette _Ruby on Rails_'i bulacaksınız, ancak JavaScript için üç büyük çalıştırma ortamının tamamı (Node.js, Bun, Deno) ve Laravel ile Symfony gibi popüler PHP framework'leri de var. Ha, ayrıca Go, Rust, Python, Java, Elixir (Phoenix ile), .NET, OCaml, Zig, Clojure ve Scala da var. Gerçekten çok geniş bir seçim!

Bu ortamların çoğu [Mise](https://mise.jdx.dev/) tarafından yönetilir. Bir programlama dilinin birden çok sürümünü aynı makinede kurmanıza ve çalıştırmanıza olanak tanıyan bir araçtır. Ruby için rbenv veya rvm, Python için virtualenv gibidir, ancak pek çok farklı ortam için çalışır.

Örneğin Ruby'yi kurmak için `mise use -g ruby` komutunu çalıştırmak hem Ruby'yi kurar hem de onu genel varsayılan olarak ayarlar. Ya da projenizde bir .ruby-version dosyası varsa, o projenin kök dizininde `mise i` komutunu çalıştırmanız yeterlidir.

## Önceden Kurulu CLI Araçları

`uv`, Node.js ve `playwright-cli` (ajanların kurulu Chrome'u kullanarak bir tarayıcıyı kontrol etmesi için) paket olarak kurulu gelir ve `omarchy update` bunları sistemin geri kalanıyla birlikte güncel tutar. [Hunk](https://github.com/modem-dev/hunk) ile GitHub, Basecamp, Cloudflare ve HEY CLI'ları _Install > CLI_ altında bir seçim, [kodlama ajanları](17-ai.md) ise _Install > AI > CLI_ altında bir seçim uzağınızdadır.

mise yalnızca _Install > Development_ bölümünden kurduğunuz çalıştırma ortamlarını yönetir; Omarchy kendi başına onun aracılığıyla hiçbir şey kurmaz. Bunları Omarchy'nin geri kalanıyla birlikte güncellemek için `omarchy update` komutunu çalıştırın; `mup` takma adı yalnızca mise tarafından yönetilen araçları günceller. Kendi yapılandırmanıza başka bir araç eklemek için `mise use -g <tool>` komutunu kullanın.

## Docker

[Docker](https://www.docker.com/) tanıtıma pek ihtiyaç duymaz. İzole konteynerler çalıştırmanıza olanak tanır ve Omarchy, Docker'ın kendisi ile [Docker Compose](https://docs.docker.com/compose/) da dahil olmak üzere iyi çalışması için gereken her şeyi kurar.

Varsayılan olarak kullanıcınız `docker` grubunda *değildir*. Bu grup fiilen parolasız root yetkisidir — gruptaki herhangi bir şey `docker run -v /:/host` komutunu çalıştırıp makineyi ele geçirebilir — dolayısıyla sizin adınıza çalışan tek bir kötü niyetli betik veya bağımlılık, aksi halde root'a bir komut uzakta olurdu. Bu nedenle komut satırında Docker'ı `sudo` ile çalıştırırsınız (`sudo docker ps`, `sudo docker compose up`) ve daemon ile konuşan grafik araçlar — Windows VM — gerektiğinde yetkilendirme ister. Grupsuz kurulumun rahatlığını geri istiyorsanız ve bu ödünleşimi anlıyorsanız, bunu **Setup > Security > Sudoless Docker** bölümünden etkinleştirin (veya `omarchy-setup-security-sudoless-docker` komutunu çalıştırın); bu, bir uyarının ardından sizi `docker` grubuna ekler; ardından sade `docker` ve `d` takma adı yeniden `sudo` olmadan çalışır.

Yerel geliştirme için yaygın veritabanlarını Docker'da Omarchy menüsündeki _Install > Development > Docker DB_ seçeneğini kullanarak kurabilirsiniz.

## GitHub CLI

[GitHub CLI](https://cli.github.com/), depolar, issue'lar ve pull request'lerle terminalden çalışmak için kullanılan `gh` aracıdır. _Setup > Git_, orada GitHub'da oturum açmayı seçtiğinizde bunu kurar: bilgisayarınızın adı ve doğru kapsamlar doldurulmuş olarak GitHub'ın yeni token sayfasını açar, böylece yalnızca token'ı oluşturup geri yapıştırmanız gerekir. Ya da bunu tek başına _Install > CLI > GitHub_ bölümünden kurun. Ardından `gh repo clone org/repo` bir depoyu klonlar; komutlarını keşfetmek için `gh --help` komutunu çalıştırın.

[Lazygit](https://github.com/jesseduffield/lazygit), Git'in kendisiyle çalışmak için önceden kurulu olarak gelir.
