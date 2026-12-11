# Kabuk Araçları

Standart Linux araçlarına ek olarak Omarchy, terminalde yazdığınız komut satırı olan kabuk için bir dizi gelişmiş araçla da gelir. İşte en önemlileri.

| Araç | Ne yapar |
| --- | --- |
| `ff` (fzf) | Dosyaları bulanık aramayla bulma |
| `cd` (Zoxide) | Daha önce bulunduğunuz dizinlere atlama |
| `rg` (ripgrep) | Dosyaların içeriğinde arama yapma |
| `ls` (eza) | Dizinleri listeleme |
| `fd` | Dosyaları adıyla bulma |
| `bat` | Bir dosyayı sözdizimi vurgusuyla gösterme |
| `tldr` | Herhangi bir komut için kısa örnekler |
| `yt-dlp` | Video indirme |
| `try` | Programlama deneylerini düzenli tutma |

## fzf

[fzf](https://junegunn.github.io/fzf/), `ff` takma adı aracılığıyla dosyaları bulanık aramayla bulmanızı sağlar. Herhangi bir dizine gidin, `ff` yazın; o ağaçtaki herhangi bir dosyaya bulanık aramayla ulaşabilir, daralttığınız dosyaların önizlemesini de sağ tarafta görebilirsiniz.

Komut geçmişinizde fzf ile bulanık arama yapmak için `Ctrl + R` kullanabilirsiniz.

Neovim'de de `Space Space` üzerinde aynı türden yerleşik bir bulanık dosya bulucu var.

Tam kılavuza `man fzf` ile ulaşabilirsiniz.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide), cd'nin yerine geçer. Daha önce bulunduğunuz dizinleri hatırlar, böylece bir sonraki sefer onlara daha kolay atlayabilirsiniz. Diyelim bir kez `cd ~/.config/omarchy` yaptınız. Bir sonraki sefer sadece `cd omarchy` (hatta sadece `cd oma`) yapmanız yeterli; Zoxide sizi doğrudan oraya götürecektir.

Tam kılavuza `man zoxide` ile ulaşabilirsiniz.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep), `rg <pattern> <path>` kullanarak dosyaların içeriğinde arama yapar; örneğin `rg Controller app/`, app dizinindeki tüm `Controller` geçişlerini bulur.

Bu araç, `Space S G` yazdığınızda Neovim tarafından da kullanılır.

Tam kılavuza `man rg` ile ulaşabilirsiniz.

## eza

[eza](https://eza.rocks/), ls'nin yerine geçer. Size daha fazla bilgi, renk ve simge içeren dizin listeleri sunar. Varsayılan olarak eza, ls olarak takma adlanmıştır. İki seviye derinliğinde iç içe bir liste almak için `lt` de kullanabilirsiniz. `lsa` size gizli dosyaları da içeren bir liste verir. `lta` ise gizli dosyalarla birlikte iç içe bir liste verir.

Tam kılavuza `man eza` ile ulaşabilirsiniz.

## fd

[fd](https://github.com/sharkdp/fd), `find` yerine geçen, kullanımı daha kolay bir araçtır. Geçerli ağaç içinde `person.rb` adlı bir dosyayı bulmak için `fd person.rb` kullanın. `fd person.rb /` tüm dosya sisteminde arama yapar. `fd person.rb / -H` gizli dizinler de dahil olmak üzere tüm dosya sisteminde arama yapar.

Tam kılavuza `man fd` ile ulaşabilirsiniz.

## bat

[bat](https://github.com/sharkdp/bat), sözdizimi vurgusu, satır numaraları ve sayfalama içeren `cat`'tir. `bat somefile.rb` çalıştırın, geri dönmenin neden zor olduğunu göreceksiniz. Başka yerlerde de sessizce sizin için çalışıyor: man sayfalarınızı (`man` ile açtığınız kılavuzları) renklendiren ve `ff` içindeki önizlemeleri oluşturan odur.

Tam kılavuza `man bat` ile ulaşabilirsiniz.

## tldr

[tldr](https://tldr.sh/), size tek bir örnek göstermeden önce üç ekran tarihçeyle açılan man sayfalarının panzehiridir. `tldr tar`, size gerçekten istediğiniz birkaç kullanımı verir.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp), YouTube ve yüzlerce başka siteden video indirir. `yt-dlp <url>`, mevcut en iyi kaliteyi geçerli dizine alır.

Tam kılavuza `man yt-dlp` ile ulaşabilirsiniz.

## try

[try](https://github.com/tobi/try), tarih damgalı dizinlerle programlama deneylerini yönetmeyi kolaylaştırır. Tüm deneyler `~/Work/tries` içinde yaşar ve onlara `try` ile erişebilirsiniz.

## Proje bin dizinleri

Omarchy, bir projenin `bin/` dizinini `PATH`'e otomatik olarak eklemez. Güvenilir proje yerel araçlarını `bin/rails` veya `./bin/dev` gibi açık bir göreli yolla çalıştırın.
