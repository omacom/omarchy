# Geliştirme Araçları

Omarchy programlama için yapıldı. Bu bölüm, zaten kurulu olan ya da Omarchy menüsünde bir seçim uzağınızda bulunan düzenleyicileri, dil ortamlarını, Docker'ı ve Git araçlarını kapsıyor.

## Alternatif Düzenleyiciler

Omarchy, yeni kurulumlarda varsayılan düzenleyici olarak [Plain](20-guis.md#plain) ile gelir ve [Neovim](30-neovim.md) önceden kuruludur, ancak biraz daha yaygın ve tanıdık bir şey isterseniz Omarchy menüsünü (`Super + Space`) açın ve _Install > Editor_ altındaki seçeneklere bakın: VSCode, Grok Build (eski adıyla Cursor), Zed, Sublime Text, Helix, Vim ve Emacs.

Aradığınızı bulamazsanız, onun için bir Arch paketi olup olmadığını görmek üzere _Install > Package_ seçeneğine bakın, yoksa topluluk tarafından yapılmış paketlerin Arch User Repository'si olan AUR'da olup olmadığını kontrol etmek için _Install > AUR_ seçeneğini deneyin. Bkz. [diğer paketler](17-other-packages.md).

Orijinal `vi` düzenleyicisi de kutudan çıktığı gibi kullanılabilir. Bir dosyayı terminalde düzenlemek için `vi filename` komutunu çalıştırın.

`VSCode`, `Grok Build`, `VSCodium` ve `Helix` için tema eşleştirme sunulur.

Sistem genelindeki varsayılan düzenleyiciyi _Setup > Defaults > Editor_ altında ayarlayabilirsiniz.

## Ortam

Omarchy, Omarchy menüsünün (`Super + Space`) _Install > Development_ bölümü üzerinden çok sayıda geliştirme ortamının kurulumunu destekler. Elbette _Ruby on Rails_ bulacaksınız, ancak JavaScript için üç büyük çalışma zamanının tamamını (Node.js, Bun, Deno) ve Laravel ve Symfony gibi popüler PHP framework'lerini de bulacaksınız. Ha, bir de Go, Rust, Python, Java, Elixir (Phoenix ile birlikte), .NET, OCaml, Zig, Clojure ve Scala var. Çok geniş bir seçki!

Bu ortamların çoğunluğu [Mise](https://mise.jdx.dev/) tarafından yönetilir. Bu, aynı makinede bir programlama dilinin birden fazla sürümünü kurmanıza ve çalıştırmanıza olanak tanıyan bir araçtır. Ruby için rbenv veya rvm ya da Python için virtualenv gibidir, ancak bir sürü farklı ortam için çalışır.

Örneğin Ruby'yi kendiniz kurmak için `mise use -g ruby` komutunu çalıştırırsınız; bu hem Ruby'yi kurar hem de onu global varsayılan olarak ayarlar. Ya da projenizde bir `.ruby-version` dosyası varsa, o projenin kök dizininde `mise i` komutunu çalıştırmanız yeterlidir.

Mise yalnızca _Install > Development_ bölümünden ya da kendiniz `mise use` ile kurduğunuz çalışma zamanlarını yönetir; Omarchy kendi başına onun üzerinden hiçbir şey kurmaz. `omarchy update` bunları Omarchy'nin geri kalanıyla birlikte günceller ve `mup` alias'ı yalnızca Mise tarafından yönetilen araçları günceller.

## Önceden Kurulu CLI Araçları

`uv`, Node.js ve `playwright-cli` (ajanların kurulu Chrome'u kullanarak bir tarayıcıyı yönetmesi için), paketler olarak kurulu gelir ve `omarchy update` bunları sistemin geri kalanıyla birlikte güncel tutar. [Hunk](https://github.com/modem-dev/hunk) ile GitHub, Basecamp, Cloudflare ve HEY CLI'ları _Install > CLI_ altında bir seçim uzağınızda, [kodlama ajanları](32-ai.md) ise _Install > AI > CLI_ altındadır.

## Docker

[Docker](https://www.docker.com/) pek tanıtıma ihtiyaç duymaz. Yalıtılmış container'lar çalıştırmanıza olanak tanır ve Omarchy, Docker'ın kendisi ve [Docker Compose](https://docs.docker.com/compose/) dahil, onu iyi çalıştırmak için gereken her şeyi kurar.

Komut satırında Docker'ı `sudo` ile çalıştırırsınız: `sudo docker ps`, `sudo docker compose up`. [Windows VM](24-windows-vm.md) gibi Docker ile konuşan grafik araçlar, ihtiyaç duyduklarında yetkilendirme ister.

Bunun nedeni, varsayılan olarak kullanıcınızın `docker` grubunda *olmamasıdır*. Bu grup fiilen parolasız root'tur: içindeki her şey `docker run -v /:/host` çalıştırıp makineyi ele geçirebilir, dolayısıyla siz olarak çalışan tek bir kötü niyetli script veya bağımlılık, aksi takdirde root'a bir komut uzakta olurdu.

`sudo` olmadan Docker çalıştırma rahatlığını istiyorsanız ve bu ödünleşimi anlıyorsanız, bunu _Setup > Security > Sudoless Docker_ bölümünden etkinleştirin (ya da `omarchy setup security sudoless docker` komutunu çalıştırın); bu, bir uyarının ardından sizi `docker` grubuna ekler. Ardından düz `docker` ve `d` alias'ı `sudo` olmadan çalışır.

Yerel geliştirme için yaygın veritabanlarını Docker'da, Omarchy menüsündeki _Install > Development > Docker DB_ seçeneğini kullanarak kurabilirsiniz.

## GitHub CLI

[GitHub CLI](https://cli.github.com/), repository'ler, issue'lar ve pull request'lerle terminalden çalışmak için kullanılan `gh` aracıdır. _Setup > Git_, orada GitHub'da oturum açmayı seçtiğinizde onu kurar: bilgisayarınızın adı ve doğru scope'lar doldurulmuş olarak GitHub'ın yeni token sayfasını açar, böylece yalnızca token'ı oluşturup geri yapıştırırsınız. Ya da onu tek başına _Install > CLI > GitHub_ bölümünden kurun. Ardından `gh repo clone org/repo` bir repository'yi klonlar; komutlarını keşfetmek için `gh --help` komutunu çalıştırın.

[Lazygit](29-tuis.md#lazygit), Git'in kendisiyle çalışmak için önceden kuruludur.
