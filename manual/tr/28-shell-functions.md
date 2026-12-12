# Kabuk Fonksiyonları

Omarchy, bir dizi kabuk fonksiyonuyla birlikte gelir: terminale yazdığınız, yaygın görevleri basitleştiren ve karmaşık parametre çağrılarını sarmalayan kısa komutlar.

## Sıkıştırma

- `compress [file/dir]`: Dosyadan/dizinden bir tar.gz arşivi oluşturun.
- `decompress [file.tar.gz]`: Bir tar.gz dosyasını genişletin.

## Sürücüler

- `iso2sd [image.iso]`: Başvurulan iso dosyasını kullanarak ve sürücüyü etkileşimli olarak seçerek bir SD kartta önyüklenebilir bir sürücü oluşturun.
- `format-drive [device] [name]`: Tüm bir diski tek bir exFAT bölümüyle biçimlendirin (bu, Windows ve macOS üzerinde de çalışır). Kullanılabilir sürücüleri görmek için argümansız çalıştırın. Dikkatli olun!

## Geliştirme düzenleri

Tmux için anında çok bölmeli geliştirme düzenleri. Her birinin nasıl göründüğünü öğrenmek için [Tmux düzen işlevleri](25-terminal.md#tmux-layout-functions) bölümüne bakın.

- `tdl [ai]`: Editörünüz, bir AI aracısı ve bir terminal ile bir Tmux Dev Layout oluşturun. `tdl c` ile opencode veya `tdl cx` ile Claude Code gibi aracı takma adlarını kullanın ya da her ikisini de çalıştırmak için ikinci bir aracı geçirin, örneğin `tdl c cx`. Sol bölmede almak için _Setup > Defaults > Editor_ altında Neovim gibi bir terminal editörü ayarlayın; Plain kendi penceresinde açılır.
- `tds`: Neovim, diff izleme (`hunk diff --watch` aracılığıyla), terminal ve opencode ile bir Tmux Dev Square oluşturun. Önce Hunk'ı _Install > CLI_ altından ve OpenCode'u _Install > AI > CLI_ altından kurun.
- `tdlm [ai]`: Geçerli dizindeki her alt dizin için bir `tdl` penceresi oluşturun.
- `tsl [count] [command]`: Bir ızgara şeklinde döşenmiş, hepsi aynı komutu çalıştıran bir bölme sürüsü oluşturun (AI aracıları için harikadır).

Aynı düzenler [Herdr](29-tuis.md#herdr) için `hdl`, `hds`, `hdlm` ve `hsl` olarak da mevcuttur.

## Git worktree'leri

Bir worktree, aynı deponun kendi dizinindeki ikinci bir kopyasıdır, böylece aynı anda iki dal üzerinde çalışabilirsiniz.

- `ga [branch]`: Geçerli deponun yanında yeni bir worktree ve dal oluşturun ve içine atlayın.
- `gd`: Geçerli worktree'yi ve dalını kaldırın (önce onay ister).

## Rsync izleyicileri

- `rsw [source] [destination]`: Herhangi bir şey değiştiğinde kaynağı hedefe rsync yapan bir arka plan izleyicisi başlatın. Hedef uzak bir ana bilgisayar olabilir, örneğin `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Tüm etkin izleyicileri listeleyin.
- `dsw`: Tüm etkin izleyicileri durdurun.

## SSH port yönlendirme

Uzak bir kutuya karşı localhost güvenli bağlam ayrıcalıklarıyla web geliştirme yapmak için idealdir.

- `fip`: Uzak bir ana bilgisayardan localhost'a SSH aracılığıyla bir veya daha fazla port yönlendirin.
- `dip`: Yönlendirilen bir veya daha fazla portun bağlantısını kesin.
- `lip`: Tüm etkin SSH port yönlendirmelerini listeleyin.

Diyelim ki `nyc-dev` olarak erişilebilen bir makinede `3000` portunda bir geliştirme sunucusu başlatıyorsunuz, ardından bu portu yönlendirmek için `fip nyc-dev 3000` komutunu çalıştırabilirsiniz, böylece `localhost:3000` aslında `nyc-dev:3000` adresine ulaşır, ancak web soketlerini veya benzerlerini test etmek için gereken güvenli bağlamı oluşturmak üzere SSL sertifikalarına ihtiyaç duymadan.

## SSH yeniden bağlantısı

`ssh`'in kendisi, uzak bir Tmux, Herdr veya editör terminali sahiplenmişken bir bağlantı ölürse terminali temizleyen ve ardından etkileşimli bir oturum düştüğünde otomatik olarak yeniden bağlanan bir fonksiyonla sarmalanmıştır (`Ctrl + C` yeniden deneme döngüsünü durdurur).
