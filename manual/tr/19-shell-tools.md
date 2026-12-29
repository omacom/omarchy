# Kabuk Araçları

Standart Linux araçlarına ek olarak, Omarchy bir dizi gelişmiş kabuk aracıyla da gelir. İşte başlıcaları.

## fzf

[fzf](https://junegunn.github.io/fzf/), `ff` takma adı aracılığıyla dosyaları bulanık arama ile bulmanızı sağlar. Herhangi bir dizine gidin, `ff` yazın; sağ tarafta daralttığınız dosyaların önizlemesini görürken o ağaçtaki herhangi bir dosyaya bulanık arama ile ulaşabileceksiniz.

Komut geçmişinizde fzf ile bulanık arama yapmak için `Ctrl + R` kullanabilirsiniz.

Neovim'de de aynı türden bulanık dosya bulucu `Space Space` üzerinde yerleşik olarak bulunur.

Tam kılavuza `man fzf` ile ulaşılabilir.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide), cd'nin yerine geçer. Daha önce bulunduğunuz dizinleri hatırlar, böylece bir sonraki sefer onlara daha kolay atlayabilirsiniz. Diyelim ki bir kez `cd ~/.config/omarchy` yaptınız. Bir sonraki sefer sadece `cd omarchy` (hatta sadece `cd oma`) yapmanız yeterlidir; Zoxide sizi doğrudan oraya götürecektir.

Tam kılavuza `man zoxide` ile ulaşılabilir.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep), `rg <pattern> <path>` kullanarak dosyaların içeriğinde arama yapar; örneğin app dizinindeki tüm `Controller` geçişlerini bulmak için `rg Controller app/` gibi.

Bu araç, `Space S G` yazdığınızda Neovim tarafından da kullanılır.

Tam kılavuza `man rg` ile ulaşılabilir.

## eza

[eza](https://eza.rocks/), ls'nin yerine geçer. Size daha fazla bilgi, renk ve simge içeren dizin listeleri sunar. Varsayılan olarak eza, ls olarak takma adla tanımlanmıştır. İki seviye derinliğinde iç içe geçmiş bir liste almak için `lt` de kullanabilirsiniz. `lsa` size gizli dosyaları da içeren bir liste verir. `lta` ise gizli dosyaları içeren iç içe bir liste verir.

Tam kılavuza `man eza` ile ulaşılabilir.

## fd

[fd](https://github.com/sharkdp/fd), `find` komutunun kullanımı daha kolay bir alternatifidir. Mevcut ağaç içinde `person.rb` adlı bir dosyayı bulmak için `fd person.rb` kullanın. `fd person.rb /` tüm dosya sisteminde arama yapacaktır. `fd person.rb / -H` gizli dizinler de dahil olmak üzere tüm dosya sisteminde arama yapar.

Tam kılavuza `man fd` ile ulaşılabilir.

## bat

[bat](https://github.com/sharkdp/bat), sözdizimi vurgulama, satır numaraları ve sayfalama özelliklerine sahip `cat` komutudur. `bat somefile.rb` çalıştırın; geri dönmenin neden zor olduğunu göreceksiniz. Başka yerlerde de sessizce sizin için çalışır: man sayfalarınızı renklendiren ve `ff` içindeki önizlemeleri oluşturan odur.

Tam kılavuza `man bat` ile ulaşılabilir.

## tldr

[tldr](https://tldr.sh/), size tek bir örnek bile göstermeden önce üç ekran dolusu tarihle açılan man sayfalarının panzehiridir. `tldr tar` size gerçekten istediğiniz bir avuç kullanımı verir.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp), YouTube ve yüzlerce başka siteden video indirir. `yt-dlp <url>`, mevcut en iyi kaliteyi geçerli dizine indirir.

Tam kılavuza `man yt-dlp` ile ulaşılabilir.

## try

[try](https://github.com/tobi/try), tarih damgalı dizinlerle programlama denemelerini yönetmeyi kolaylaştırır. Tüm denemeler `~/Work/tries` içinde bulunur ve onlara `try` ile erişebilirsiniz.

Omarchy, bir projenin `bin/` dizinini otomatik olarak `PATH` değişkenine eklemez. Güvenilir projeye özgü araçları `bin/rails` veya `./bin/dev` gibi açık bir göreli yolla çalıştırın.
