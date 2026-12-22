# Sistem Anlık Görüntüleri

Bir anlık görüntü, bir şeyler bozulduğunda içine geri dönebileceğiniz, sisteminizin kaydedilmiş bir kopyasıdır. Omarchy her güncellemeden önce otomatik olarak bir tane alır, bu yüzden kötü bir güncelleme, geri alınmak için asla bir yeniden başlatmadan daha uzakta değildir. `omarchy snapshot create` ile istediğiniz zaman kendiniz de bir tane alabilirsiniz.

Bir anlık görüntü kendi dosyalarınızı değil, sistemi kapsar. İşletim sisteminin ve paketlerinin yaşadığı yer olan kök dosya sistemini geri getirir, ama `/home` dizinini getirmez. Yani bozuk bir sistem güncellemesinin çaresi budur; kaybolan kişisel dosyaları kurtarmanın yolu değildir. Onlar için kendi yedeğiniz gerekir: bkz. [anlık görüntüler yedek değildir](#snapshots-are-not-backups).

## Hangi önyükleyiciye sahipsiniz?

Önyükleyici, makine açıldığında Omarchy'yi başlatan küçük programdır ve anlık görüntülerin önyükleme sırasında listelendiği yer de burasıdır. Omarchy bunlardan birini kullanır ve adımlar farklılık gösterir. Hangisine sahip olduğunuzu görmek için `omarchy boot backend` çalıştırın:

| Şunu yazdırır | Sahip olduğunuz | Şurada bulunur |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Yeni UEFI kurulumları |
| `limine` | Limine | Eski kurulumlar, BIOS makineler ve Intel Mac'ler |

## systemd-boot ile

1. **Anlık görüntüyü önyükleyin.** Omarchy menüsünde (`Super + Space`) _System > Snapshots_ öğesini seçin ve içine önyüklemek istediğiniz anlık görüntüyü seçin. Makine bir kez onunla yeniden başlar. Sistem bunun yapılabilmesi için yeterince uzağa kadar başlamıyorsa, makine başlarken önyükleme menüsünü görmek için `Space` tuşunu basılı tutun; burada her anlık görüntü, Omarchy sürümü ve tarihiyle birlikte en yeniden en eskiye doğru listelenir.
2. **Deneyin.** Bir anlık görüntü, üzerinde geçici bir katmanla önyüklenir, bu yüzden onu normal şekilde kullanabilirsiniz ama yaptığınız her değişiklik bir sonraki yeniden başlatmada gider.
3. **Onu sisteminiz yapın.** Oturum açtığınızda beliren bildirime tıklayın, _System > Snapshots > Restore This Snapshot_ öğesini seçin ya da `omarchy snapshot restore` çalıştırın. Geri yükleme, makine yeniden başlarken gerçekleşir.

Geri yüklemeden önceki hâliyle sistem, önyükleme menüsünde _Before restore_ olarak kalır ve `omarchy snapshot restore backup` onu geri getirir.

Terminalden:

| Komut | Ne yapar |
| --- | --- |
| `omarchy snapshot list` | Önyükleyebileceğiniz anlık görüntüleri listeler |
| `omarchy snapshot boot 12` | Bir kez 12 numaralı anlık görüntüyle yeniden başlar |
| `omarchy snapshot restore 12` | Bir sonraki yeniden başlatmada 12 numaralı anlık görüntüyü sistem yapar |
| `omarchy snapshot restore --cancel` | O yeniden başlatmadan önce fikrinizi değiştirir |

## Limine ile

1. **Önyükleme menüsünü açın.** Varsayılan olarak gizli kalır, bu yüzden getirmek için Limine başlar başlamaz herhangi bir tuşa basın.
2. **Anlık görüntüyü önyükleyin.** Tarihe ve sürüme göre içine önyüklemek istediğiniz anlık görüntüyü seçin. Anlık görüntünün alındığı zamanki Omarchy sürümü sol alt köşede gösterilir.

![Omarchy altında tarihli anlık görüntülerin listelendiği Limine önyükleme menüsü](images/snapshots-bootloader.webp)

3. **Onu sisteminiz yapın.** Oturum açtığınızda, önyüklenebilir bir anlık görüntüde olduğunuzu söyleyen bir bildirim belirir. Geri yüklemeyi başlatmak için ona tıklayın ya da `omarchy snapshot restore` çalıştırın.

![Bir anlık görüntüde olduğunuzu ve yeniden başlatmadan önce onu geri yüklemeniz gerektiğini söyleyen bir bildirim](images/snapshots-restore.webp)

Bir Limine kurulumu, _Setup > Security > Secure Boot_ öğesini çalıştırdığınızda systemd-boot'a taşınır (bkz. [Secure Boot](49-security.md#secure-boot)). Bu taşıma geri alınamaz ve öncesinde alınan anlık görüntüleri siler, bu yüzden önce hiçbirine ihtiyacınız olmadığından emin olun.

## Bir geri yüklemenin dokunmadığı şeyler

`/home` geri alınmadığı için, bir geri yüklemeden sonra iki şey sizi şaşırtabilir:

- **`~/.config` dizininiz olduğu gibi korunur.** Yapılandırma dosyalarını daha yeni bir biçimde saklayan bir kütüphanenin veya uygulamanın daha eski bir sürümüne geri dönüyorsanız, bunu elle düzeltmeniz gerekir.
- **Omarchy'nin hangi migration'ların çalıştığına dair kaydı da korunur.** Ev dizininizde bulunur, bu yüzden anlık görüntü alındıktan sonra çalışan migration'lar, kök dosya sisteminde yaptıkları değişiklikler geri alınmış olmasına rağmen çalıştırılmış olarak işaretli kalır ve bir sonraki `omarchy update` onları yeniden çalıştırmaz. Yani bir geri yüklemeden sonra yeniden güncellerseniz ve daha önceki bir güncellemenin kurmuş olduğu bir şey hâlâ eksikse, muhtemel sebep budur.

## Anlık görüntüler yedek değildir

Anlık görüntüler işinizi değil, sistemi korur. Ev dizininizi içermezler ve her şeyle aynı sürücüde bulunurlar, bu yüzden sildiğiniz bir dosyayı geri getiremezler ve sürücü bozulursa ya da dizüstü bilgisayar çalınırsa ortadan kaybolurlar. Omarchy dosyalarınızı sizin için yedeklemez. Bir yöntem seçip onu kurmanız gerekir.

Saklamaya değer şeylerin tamamı ev dizininizdedir: belgeleriniz, resimleriniz ve projeleriniz, `~/.config` içindeki ayarlarınız ve `~/.ssh` içindeki anahtarlarınız. İkinci bir kopyayı saklamanın üç kolay yolu:

- **Buluta eşitleyin.** Dropbox'ı _Install > Service > Dropbox_ ile kurun ve belgelerinizi onun klasöründe tutun. Bkz. [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md).
- **Harici bir sürücüye kopyalayın.** Onu takın ve Files içinde nerede göründüğünü kontrol edin. `/run/media/$USER/Backup` konumuna bağlanırsa, `rsync -a ~/ "/run/media/$USER/Backup/home/"` çalıştırın. Sonraki çalıştırmalar değişen dosyaları kopyalar ve dizüstü bilgisayardan sildiğiniz dosyaları saklar. SSH anahtarları gibi hassas dosyaları kopyalıyorsanız şifreli bir sürücü kullanın.
- **Başka bir makineye kopyalayın.** Aynı `rsync`, SSH üzerinden de çalışır: `rsync -a ~/Work/ nas:Work/`. Çalışırken sürekli yansılanmasını istediğiniz bir klasör için [kabuk fonksiyonları](28-shell-functions.md) bölümündeki `rsw` öğesine bakın.

Kod, bir git remote'una pushlandığında en güvendedir. Hangi ayar dosyalarının saklamanız amacıyla size ait olduğunu öğrenmek için bkz. [dotfiles](44-dotfiles.md).

Hangisini seçerseniz seçin, dizüstü bilgisayarla aynı çantada duran bir yedek, ters gidebilecek şeylerin yalnızca yarısını kapsar.
