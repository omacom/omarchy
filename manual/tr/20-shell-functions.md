# Kabuk Fonksiyonları

Omarchy, yaygın görevleri basitleştirmek ve karmaşık parametre çağrılarını kapsüllemek için bir dizi kabuk fonksiyonuyla birlikte gelir.

## Sıkıştırma

- `compress [file/dir]`: Dosyadan/dizinden bir tar.gz arşivi oluşturur.
- `decompress [file.tar.gz]`: Bir tar.gz dosyasını genişletir.

## Sürücüler

- `iso2sd [image.iso]`: Başvurulan iso dosyasını kullanarak ve sürücüyü etkileşimli olarak seçerek bir SD kart üzerinde önyüklenebilir bir sürücü oluşturur.
- `format-drive [device] [name]`: Tüm bir diski tek bir exFAT bölümüyle biçimlendirir (Windows ve macOS üzerinde de çalışır). Kullanılabilir sürücüleri görmek için argümansız çalıştırın. Dikkatli olun!

## Geliştirme düzenleri

tmux için anında çok bölmeli geliştirme düzenleri:

- `tdl [ai]`: Editörünüz, bir AI ajanı ve bir terminal ile bir Tmux Dev Layout oluşturur. Ajan takma adlarını kullanın, opencode için `tdl c` veya Claude Code için `tdl cx` gibi, ya da ikisini birden çalıştırmak için ikinci bir ajan belirtin, `tdl c cx` gibi. Sol bölmede elde etmek için _Setup > Defaults > Editor_ altında Neovim gibi bir terminal editörü ayarlayın; Plain kendi penceresinde açılır.
- `tds`: Neovim, diff izleme (`hunk diff --watch` aracılığıyla), terminal ve opencode ile bir Tmux Dev Square oluşturur. Önce Hunk'ı _Install > CLI_ ve OpenCode'u _Install > AI > CLI_ altından kurun.
- `tdlm [ai]`: Geçerli dizindeki her alt dizin için bir `tdl` penceresi oluşturur.
- `tsl [count] [command]`: Tümü aynı komutu çalıştıran, ızgara halinde döşenmiş bölmelerden oluşan bir sürü oluşturur (AI ajanları için harikadır).

Aynı düzenler Herdr için `hdl`, `hds`, `hdlm` ve `hsl` olarak da kullanılabilir.

## Git worktree'leri

- `ga [branch]`: Geçerli deponun yanında yeni bir worktree ve dal oluşturur ve içine geçer.
- `gd`: Geçerli worktree'yi ve dalını kaldırır (önce onay ister).

## Rsync izleyicileri

- `rsw [source] [destination]`: Herhangi bir şey değiştiğinde kaynağı hedefe rsync'leyen bir arka plan izleyicisi başlatır. Hedef, uzak bir host olabilir, `rsw ~/Work/app nyc-dev:Work/app` gibi.
- `lsw`: Tüm aktif izleyicileri listeler.
- `dsw`: Tüm aktif izleyicileri durdurur.

## SSH Port Yönlendirme

Uzak bir kutuya karşı localhost secure-context ayrıcalıklarıyla web geliştirme yapmak için idealdir.

- `fip`: Uzak bir host'tan localhost'a SSH aracılığıyla bir veya daha fazla port yönlendirir.
- `dip`: Yönlendirilen bir veya daha fazla portun bağlantısını keser.
- `lip`: Tüm aktif SSH port yönlendirmelerini listeler.

Diyelim ki `nyc-dev` olarak erişilebilen bir makinede `3000` portunda bir geliştirme sunucusu başlattınız, ardından o portu yönlendirmek için `fip nyc-dev 3000` çalıştırabilirsiniz, böylece `localhost:3000` aslında `nyc-dev:3000` adresine ulaşır, ancak web socket'larını veya benzerlerini test etmek için gereken secure context'i oluşturmaya yönelik SSL sertifikalarına ihtiyaç duyulmaz.

## SSH yeniden bağlantısı

`ssh`'nin kendisi, uzak bir tmux, Herdr veya editör terminali sahiplenmişken bir bağlantı ölürse terminali temizleyen ve ardından etkileşimli bir oturum düştüğünde otomatik olarak yeniden bağlanan bir fonksiyonla sarılmıştır (Ctrl-C yeniden deneme döngüsünü durdurur).
