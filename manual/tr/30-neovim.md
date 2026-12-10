# Neovim

[Neovim](https://neovim.io/) terminalde çalışan, klavyeyle yönetilen bir metin düzenleyicisidir. Yeni kurulumlarda varsayılan düzenleyici değildir (o [Plain](20-guis.md#plain)), ama kutudan çıktığı haliyle mümkün olanın en iyisini göstermek için özenle ayarlanmış eksiksiz bir kurulumla, `omarchy-nvim` paketiyle kurulu olarak gelir. Tek bir satır yapılandırma bile yazmanıza gerek kalmadan! Neovim eklentileri ve yapılandırmalarından oluşan bir dağıtım olan [LazyVim](https://www.lazyvim.org/) üzerine inşa edilmiştir. Müthiş bir şey.

Neovim, Bill Joy tarafından ta 1976'da yaratılan [vi düzenleyicisinin](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) modern bir uygulamasıdır. Ekleme modu ile komut modunun birbirinden ayrıldığı modal bir düzenleyicidir ve inanılmaz derecede derin tuş komutu setinin yalnızca bir alt kümesini bile öğrenseniz adeta bir süper güç gibidir. Ama öğrenme eğrisi de epey diktir!

## Neovim'i Başlatma

Neovim'i terminalden yönetmek genellikle en kolayıdır: çalışmak istediğiniz dizine gidin ve `n` yazın. `n`, varsayılan olarak mevcut dizini açacak olan `nvim` komutunun takma adıdır. Tek bir dosyayı `n myfile.txt` ile açabilirsiniz.

`Super + Shift + N` varsayılan düzenleyicinizi başlatır; yeni kurulumlarda bu Plain'dir. Bunun yerine Neovim'i başlatması için _Setup > Defaults > Editor_ altında Neovim'i seçin.

## vim Öğrenme

vim tarzı düzenlemeye tamamen yeniyseniz, YouTube'da [ThePrimeagen'ın Vim As Your Editor serisine](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) göz atmanızı öneririm. Bu size temelleri öğretecektir. Şunu bilin ki daha aşina olduğunuz ana akım düzenleyicilerin aksine, vim'de temel yeterliliğe ulaşmanız daha uzun sürecektir. Ama ulaştığınızda, karşılığı da daha büyük olur.

Temel vim dilini kapmak isterseniz, [üç parçalı sözdizimi](https://world.hey.com/dhh/wonderful-vi-a1d034d3) ve o müthiş kombo hareketlerinin nasıl yapılacağı hakkında yazdım!

Neovim temelde sonsuz derecede yapılandırılabilir. Gerçekten işi çılgınlığa vurmak isterseniz, kendi Neovim yapılandırmanızı sıfırdan oluşturabilirsiniz. [Typecraft'ın Neovim'i sıfırdan kurma](https://www.youtube.com/watch?v=zHTeCSVAFNY) konusunda harika bir kursu var. [ThePrimeagen'ın da bir tane var](https://www.youtube.com/watch?v=w7i4amO_zaE).

## LazyVim Temelleri

Bu kısa girişte size vim öğretmeyeceğim, ama LazyVim'in birkaç temelini ve nasıl dolaşacağınızı gösterebilirim.

Önce, Neovim'de lider tuş fikri vardır. Bu temelde tüm komutlara açılan kapıdır. LazyVim bunu `Space` olarak ayarlamıştır. Yani sadece ona basın, bir saniye bekleyin; bir sürü seçeneğin satır içinde açıklandığını göreceksiniz.

İşte sürekli kullandığım bazı temel komutlar:

- `Space Space` - Mevcut dizindeki herhangi bir dosyayı bulanık aramayla bulun.
- `Space S G` - Önizlemeyle grep kullanarak tüm dosyalarda arama yapın.
- `Space E` - Dosya ağacını açıp kapatın.
- `Ctrl + W W` - Dosya ağacı ile düzenleyici arasında gidip gelin.
- `Shift + H` - Açık sekmeler (vim bunlara buffers der) arasında sola gidin.
- `Shift + L` - Açık sekmeler arasında sağa gidin.
- `Space B D` - Bir sekmeyi kapatın.
- `Space B O` - Geçerli sekme dışındaki tüm sekmeleri kapatın.
- `Space G G` - Mevcut dizinden kayan bir bölmede LazyGit'i başlatın.
- `Space U W` - Yumuşak kaydırmayı açıp kapatın.

Dosya ağacındayken (`Space E` ile gösterin, `Ctrl + W W` ile oraya geçin), `a` ile yeni bir dosya veya `A` ile yeni bir dizin ekleyebilirsiniz. Tüm komutları görmek için ağaçtayken `?` tuşuna basın.

Tüm olası komutları [LazyVim Tuş Atamaları sayfasında](https://www.lazyvim.org/keymaps) görebilirsiniz ve yukarıdakiler [kısayol tuşları](10-hotkeys.md#neovim-w-lazyvim) başvurusunda da var.

## sudo Düzenlemeleri için Neovim Kullanma

Yalnızca yönetici (root) olarak değiştirebileceğiniz dosyaları düzenlemeniz gerekirse, `sudoedit /etc/sudoers.d/00-sudo-only-file` komutunu çalıştırın. Varsayılan düzenleyicinizi açar, yani tüm eklentilerinizle orada da Neovim'i istiyorsanız _Setup > Defaults > Editor_ altında Neovim'i ayarlayın.
