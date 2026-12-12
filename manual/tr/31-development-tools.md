# Geliştirme Araçları

Omarchy programlama için yapılmıştır. Bu bölüm, ya zaten kurulu olan ya da Omarchy menüsünde tek seçim uzağınızda olan editörleri, dil ortamlarını, Docker'ı ve Git araçlarını kapsar.

## Alternatif Editörler

Omarchy, yeni kurulumlarda varsayılan editör olarak [Plain](20-guis.md#plain) ile gelir ve [Neovim](30-neovim.md) önceden kurulu olarak sunulur, ancak biraz daha yaygın ve tanıdık bir şey isterseniz, Omarchy menüsünü (`Super + Space`) açın ve _Install > Editor_ altındaki seçeneklere bakın: VSCode, Grok Build (eski adıyla Cursor), Zed, Sublime Text, Helix, Vim ve Emacs.

Aradığınızı bulamazsanız, onun için bir Arch paketi olup olmadığını görmek için _Install > Package_ bölümüne bakın, yoksa da topluluk tarafından yapılmış paketlerin Arch User Repository'si olan AUR'u kontrol etmek için _Install > AUR_ seçeneğini deneyin. Bkz. [diğer paketler](17-other-packages.md).

Orijinal `vi` editörü de kutudan çıktığı gibi kullanılabilir. Bir dosyayı terminalde düzenlemek için `vi filename` komutunu çalıştırın.

Tema eşleşmesi `VSCode`, `Grok Build`, `VSCodium` ve `Helix` için sunulur.

Sistem genelindeki varsayılan editörü _Setup > Defaults > Editor_ altında ayarlayabilirsiniz.

## Ortam

Omarchy, Omarchy menüsünün (`Super + Space`) _Install > Development_ bölümünden çok sayıda geliştirme ortamı kurmayı destekler. Elbette _Ruby on Rails_ bulacaksınız, ancak JavaScript için üç büyük çalıştırma ortamının tamamını (Node.js, Bun, Deno), ayrıca Laravel ve Symfony gibi popüler PHP framework'lerini de bulacaksınız. Oh, bir de Go, Rust, Python, Java, Elixir (Phoenix ile), .NET, OCaml, Zig, Clojure ve Scala da var. Çok geniş bir seçim!

Bu ortamların çoğunluğu [Mise](https://mise.jdx.dev/) tarafından yönetilir. Aynı makinede bir programlama dilinin birden çok sürümünü kurmanıza ve çalıştırmanıza olanak tanıyan bir araçtır. Ruby için rbenv veya rvm ya da Python için virtualenv gibidir, ancak bir sürü farklı ortam için çalışır.

Örneğin Ruby'yi kendiniz kurmak için `mise use -g ruby` çalıştırırsınız; bu hem Ruby'yi kurar hem de onu genel varsayılan olarak ayarlar. Ya da projenizde bir `.ruby-version` dosyası varsa, o projenin kök dizininde sadece `mise i` çalıştırabilirsiniz.

Mise yalnızca _Install > Development_ bölümünden veya kendiniz `mise use` ile kurduğunuz çalıştırma ortamlarını yönetir; Omarchy kendi başına onun aracılığıyla hiçbir şey kurmaz. `omarchy update` onları Omarchy'nin geri kalanıyla birlikte günceller ve `mup` takma adı yalnızca Mise tarafından yönetilen araçları günceller.

## Önceden Kurulu CLI Araçları

`uv`, Node.js ve `playwright-cli` (ajanların kurulu Chrome'u kullanarak bir tarayıcıyı kontrol etmesi için) paketler olarak kurulu gelir ve `omarchy update` onları sistemin geri kalanıyla birlikte güncel tutar. [Hunk](https://github.com/modem-dev/hunk) ve GitHub, Basecamp, Cloudflare ve HEY CLI'ları _Install > CLI_ altında tek seçim uzağınızda, [kodlama ajanları](32-ai.md) ise _Install > AI > CLI_ altında.

## Docker

[Docker](https://www.docker.com/) pek tanıtıma ihtiyaç duymaz. Yalıtılmış container'lar çalıştırmanıza olanak tanır ve Omarchy, Docker'ın kendisi ve [Docker Compose](https://docs.docker.com/compose/) dahil, onu iyi çalıştırmak için gereken her şeyi kurar.

Komut satırında Docker'ı `sudo` ile çalıştırırsınız: `sudo docker ps`, `sudo docker compose up`. [Windows VM](24-windows-vm.md) gibi Docker ile konuşan grafik araçlar, ihtiyaç duyduklarında yetkilendirme ister.

Bunun nedeni, varsayılan olarak kullanıcınızın `docker` grubunda *olmamasıdır*. O grup fiilen parolasız root'tur: içindeki her şey `docker run -v /:/host` çalıştırabilir ve makineyi ele geçirebilir, bu yüzden sizin adınıza çalışan tek bir kötü niyetli betik veya bağımlılık aksi takdirde root'tan tek komut uzakta olurdu.

`sudo` olmadan Docker çalıştırma kolaylığını istiyorsanız ve bu ödünleşimi anlıyorsanız, bunu _Setup > Security > Sudoless Docker_ bölümünden etkinleştirin (veya `omarchy security sudoless docker` çalıştırın); bu, bir uyarıdan sonra sizi `docker` grubuna ekler. O zaman düz `docker` ve `d` takma adı `sudo` olmadan çalışır.

Omarchy menüsündeki _Install > Development > Docker DB_ seçeneğini kullanarak yerel geliştirme için yaygın veritabanlarını Docker'da kurabilirsiniz.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) `gh`'dir; repository'ler, issue'lar ve pull request'lerle terminalden çalışmak içindir. _Setup > Git_, orada GitHub'da oturum açmayı seçtiğinizde onu kurar: bilgisayarınızın adı ve doğru kapsamlar doldurulmuş şekilde GitHub'ın yeni token sayfasını açar, böylece yalnızca token'ı oluşturup geri yapıştırırsınız. Veya onu tek başına _Install > CLI > GitHub_ bölümünden kurun. Ardından `gh repo clone org/repo` bir repository'yi klonlar; komutlarını keşfetmek için `gh --help` çalıştırın.

[Lazygit](29-tuis.md#lazygit), Git'in kendisiyle çalışmak için önceden kurulu olarak gelir.
