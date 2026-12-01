# Geliştirme Araçları

## Alternatif Editörler

Omarchy, yeni kurulumlarda varsayılan editör olarak Plain ile gelir ve [Neovim](https://neovim.io/) önceden kurulu olarak sunulur, ancak biraz daha yaygın ve tanıdık bir şey isterseniz, Omarchy Menu'yü (`Super + Space`) çalıştırıp _Install > Editor_ altındaki seçeneklere bakabilirsiniz. Orada VSCode, Cursor, Zed, Sublime Text, Helix, Vim ve Emacs listeleniyor. Aradığınızı bulamazsanız _Install > Package_ bölümüne bakın ve bir Arch paketinde olup olmadığını görün (ve yoksa, AUR'u kontrol etmek için _Install > AUR_ seçeneğini deneyin).

Orijinal `vi` editörü de kutudan çıktığı gibi kullanılabilir. Bir dosyayı terminalde düzenlemek için `vi filename` komutunu çalıştırın.

Tema eşleştirme `VSCode`, `Cursor`, `VSCodium` ve `Helix` için sunulur.

Sistem genelinde varsayılan editörü `Setup > Defaults > Editor` altında ayarlayabilirsiniz.

## Ortam

Omarchy, Omarchy Menu'nün (`Super + Space`) _Install > Development_ bölümünden çok sayıda geliştirme ortamı kurmayı destekler. Elbette _Ruby on Rails_ bulacaksınız, ancak JavaScript için üç büyük çalışma zamanının tamamını (Node.js, Bun, Deno) ve Laravel ve Symfony gibi popüler PHP framework'lerini de bulacaksınız. Ha, bir de Go, Rust, Python, Java, Elixir (Phoenix ile birlikte), .NET, OCaml, Zig, Clojure ve Scala da var. Çok geniş bir seçim!

Bu ortamların çoğu [Mise](https://mise.jdx.dev/) tarafından yönetilir. Bu, aynı makinede bir programlama dilinin birden çok sürümünü kurup çalıştırmanızı sağlayan bir araçtır. Ruby için rbenv veya rvm ya da Python için virtualenv gibidir, ancak bir sürü farklı ortam için çalışır.

Örneğin Ruby kurmak için `mise use -g ruby` çalıştırırsınız; bu hem Ruby'yi kurar hem de onu genel varsayılan olarak ayarlar. Ya da projenizde bir .ruby-version dosyası varsa, o projenin kök dizininde sadece `mise i` çalıştırabilirsiniz.

## Önceden Kurulu CLI Araçları

`uv`, Node.js ve `playwright-cli` (ajanların kurulu Chrome'u kullanarak bir tarayıcıyı yönetmesi için) paket olarak kurulu gelir ve `omarchy update` bunları sistemin geri kalanıyla birlikte güncel tutar. [Hunk](https://github.com/modem-dev/hunk) ile GitHub, Basecamp, Cloudflare ve HEY CLI'ları _Install > CLI_ altında bir seçim uzağınızda, [kodlama ajanları](17-ai.md) ise _Install > AI > CLI_ altında.

mise yalnızca _Install > Development_ bölümünden kurduğunuz çalışma zamanlarını yönetir; Omarchy kendi başına onun üzerinden hiçbir şey kurmaz. Bunları Omarchy'nin geri kalanıyla birlikte güncellemek için `omarchy update` çalıştırın; `mup` alias'ı yalnızca mise tarafından yönetilen araçları günceller. Kendi yapılandırmanıza başka bir araç eklemek için `mise use -g <tool>` kullanın.

## Docker

[Docker](https://www.docker.com/) pek tanıtıma ihtiyaç duymaz. Yalıtılmış container'lar çalıştırmanızı sağlar ve Omarchy, Docker'ın kendisi ve [Docker Compose](https://docs.docker.com/compose/) dahil, onu iyi çalıştırmak için gereken her şeyi kurar.

Varsayılan olarak kullanıcınız `docker` grubunda *değildir*. Bu grup fiilen parolasız root'tur — içindeki her şey `docker run -v /:/host` çalıştırıp makineyi ele geçirebilir — bu yüzden sizin adınıza çalışan tek bir kötü niyetli betik veya bağımlılık, aksi takdirde root'a bir komut uzaklıkta olurdu. Bu yüzden komut satırında Docker'ı `sudo` ile çalıştırırsınız (`sudo docker ps`, `sudo docker compose up`) ve daemon ile konuşan grafik araçlar — Windows VM — ihtiyaç duyduklarında yetkilendirme ister. Grup olmadan çalışmanın rahatlığını geri istiyorsanız ve bu ödünleşimi anlıyorsanız, bunu **Setup > Security > Sudoless Docker** bölümünden etkinleştirin (veya `omarchy-setup-security-sudoless-docker` çalıştırın); bu, bir uyarının ardından sizi `docker` grubuna ekler; ardından düz `docker` ve `d` alias'ı tekrar `sudo` olmadan çalışır.

Yerel geliştirme için yaygın veritabanlarını Docker'da Omarchy menüsündeki _Install > Development > Docker DB_ seçeneğini kullanarak kurabilirsiniz.

## GitHub CLI

[GitHub CLI](https://cli.github.com/), repository'ler, issue'lar ve pull request'lerle terminalden çalışmak için kullanılan `gh` aracıdır. _Setup > Git_, orada GitHub'da oturum açmayı seçtiğinizde bunu kurar: GitHub'ın yeni token sayfasını bilgisayarınızın adı ve doğru scope'lar doldurulmuş olarak açar, böylece yalnızca token'ı oluşturup geri yapıştırmanız gerekir. Ya da onu tek başına _Install > CLI > GitHub_ bölümünden kurun. Ardından `gh repo clone org/repo` bir repository'yi klonlar; komutlarını keşfetmek için `gh --help` çalıştırın.

[Lazygit](https://github.com/jesseduffield/lazygit), Git'in kendisiyle çalışmak için önceden kurulu olarak gelir.
