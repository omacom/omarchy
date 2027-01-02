# Sistem Anlık Görüntüleri

Anlık görüntü, bir şeyler bozulduğunda geri önyükleme yapabileceğiniz, kaydedilmiş bir sistem kopyasıdır. Omarchy, her güncellemeden önce otomatik olarak bir tane alır, bu yüzden kötü bir güncelleme asla geri almaya bir yeniden başlatmadan daha uzak değildir. `omarchy snapshot create` ile istediğiniz zaman kendiniz de bir tane alabilirsiniz.

Anlık görüntü sistemi kapsar, kendi dosyalarınızı değil. İşletim sisteminin ve paketlerinin yaşadığı yer olan kök dosya sistemini geri getirir, ancak `/home` dizinini getirmez. Yani bozuk bir sistem güncellemesinin çözümüdür, kayıp kişisel dosyaları kurtarmanın yolu değildir. Onlar için kendi yedeğinize ihtiyacınız var: bkz. [anlık görüntüler yedek değildir](#snapshots-are-not-backups).

## Hangi önyükleyiciye sahipsiniz?

Önyükleyici, makine açıldığında Omarchy'yi başlatan küçük programdır ve anlık görüntülerin önyükleme sırasında listelendiği yer de burasıdır. Omarchy ikisinden birini kullanır ve adımlar farklılık gösterir. Hangisine sahip olduğunuzu görmek için `omarchy boot backend` çalıştırın:

| Yazdırdığı | Sahip olduğunuz | Bulunduğu yer |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Yeni UEFI kurulumları |
| `limine` | Limine | Eski kurulumlar, BIOS makineleri ve Intel Mac'ler |

## systemd-boot ile

1. **Anlık görüntüyü önyükleyin.** Omarchy menüsünde (`Super + Space`) _System > Snapshots_ öğesini seçin ve içine önyükleme yapmak istediğiniz anlık görüntüyü seçin. Makine bir kez ona yeniden başlar. Sistem bunun için yeterince uzağa açılamıyorsa, makine başlarken `Space` tuşunu basılı tutarak önyükleme menüsünü görün; burada her anlık görüntü, Omarchy sürümü ve tarihiyle birlikte en yeniden en eskiye doğru listelenir.
2. **Deneyin.** Bir anlık görüntü, üstünde geçici bir katmanla önyüklenir, bu yüzden onu normal şekilde kullanabilirsiniz, ancak yaptığınız her değişiklik bir sonraki yeniden başlatmada kaybolur.
3. **Onu sisteminiz yapın.** Oturum açtığınızda beliren bildirime tıklayın, _System > Snapshots > Restore This Snapshot_ öğesini seçin veya `omarchy snapshot restore` çalıştırın. Geri yükleme, makine yeniden başlarken gerçekleşir.

Geri yüklemeden önceki haliyle sistem, önyükleme menüsünde _Before restore_ olarak kalır ve `omarchy snapshot restore backup` onu geri koyar.

Terminalden:

| Komut | Ne yapar |
| --- | --- |
| `omarchy snapshot list` | Önyükleyebileceğiniz anlık görüntüleri listeler |
| `omarchy snapshot boot 12` | 12 numaralı anlık görüntüye bir kez yeniden başlar |
| `omarchy snapshot restore 12` | 12 numaralı anlık görüntüyü bir sonraki yeniden başlatmada sistem yapar |
| `omarchy snapshot restore --cancel` | O yeniden başlatmadan önce fikrinizi değiştirir |

## Limine ile

1. **Önyükleme menüsünü açın.** Varsayılan olarak gizli kalır, bu yüzden onu getirmek için Limine başlar başlamaz herhangi bir tuşa basın.
2. **Anlık görüntüyü önyükleyin.** Tarih ve sürüme göre içine önyükleme yapmak istediğiniz anlık görüntüyü seçin. Anlık görüntü zamanındaki Omarchy sürümü sol alt köşede gösterilir.

   ![Omarchy altında tarihli anlık görüntülerin listesini içeren Limine önyükleme menüsü](images/snapshots-bootloader.webp)

3. **Onu sisteminiz yapın.** Oturum açtıktan sonra, önyüklenebilir bir anlık görüntüde olduğunuzu söyleyen bir bildirim açılır. Geri yüklemeyi başlatmak için ona tıklayın veya `omarchy snapshot restore` çalıştırın.

   ![Anlık görüntüde olduğunuzu ve yeniden başlatmadan önce onu geri yüklemeniz gerektiğini söyleyen bir bildirim](images/snapshots-restore.webp)

Bir Limine kurulumu, _Setup > Security > Secure Boot_ çalıştırdığınızda systemd-boot'a taşınır (bkz. [Secure Boot](49-security.md#secure-boot)). Bu taşıma geri alınamaz ve ondan önce alınan anlık görüntüleri siler, bu yüzden önce hiçbirine ihtiyacınız olmadığından emin olun.

## Geri yüklemenin dokunmadığı şeyler

`/home` geri alınmadığı için, bir geri yüklemeden sonra iki şey sizi şaşırtabilir:

- **`~/.config` dizininiz olduğu gibi korunur.** Yapılandırma dosyalarını daha yeni bir biçimde saklayan bir kütüphanenin veya uygulamanın daha eski bir sürümüne geri dönüyorsanız, bunu elle düzeltmeniz gerekecektir.
- **Omarchy'nin hangi geçişlerin çalıştığına dair kaydı da korunur.** Ev dizininizde yaşar, bu yüzden anlık görüntü alındıktan sonra çalışan geçişler, kök dosya sisteminde yaptıkları değişiklikler geri alınmış olsa bile, yapılmış olarak işaretli kalır ve bir sonraki `omarchy update` onları tekrar çalıştırmaz. Yani bir geri yüklemeden sonra tekrar güncellerseniz ve daha önceki bir güncellemenin kurduğu bir şey hâlâ eksikse, muhtemel neden budur.

## Anlık görüntüler yedek değildir

Anlık görüntüler sistemi korur, çalışmanızı değil. Ev dizininizi içermezler ve her şeyle aynı sürücüde yaşarlar, bu yüzden sildiğiniz bir dosyayı geri getiremezler ve sürücü ölürse veya dizüstü bilgisayar çalınırsa yok olurlar. Omarchy dosyalarınızı sizin için yedeklemez. Bir yol seçip kurmanız gerekir.

Saklamaya değer şeylerin hepsi ev dizininizdedir: belgeleriniz, resimleriniz ve projeleriniz, `~/.config` içindeki ayarlarınız ve `~/.ssh` içindeki anahtarlarınız. İkinci bir kopyayı saklamanın üç kolay yolu:

- **Buluta senkronize edin.** _Install > Service > Dropbox_ ile Dropbox'ı kurun ve belgelerinizi onun klasöründe tutun. Bkz. [ticari uygulamalar ve hizmetler](22-commercial-apps-services.md).
- **Harici bir sürücüye kopyalayın.** Onu takın ve Files içinde nerede göründüğünü kontrol edin. `/run/media/$USER/Backup` konumuna bağlanırsa, `rsync -a ~/ "/run/media/$USER/Backup/home/"` çalıştırın. Sonraki çalıştırmalar değişen dosyaları kopyalar ve dizüstü bilgisayardan sildiğiniz dosyaları korur. SSH anahtarları gibi hassas dosyaları kopyalıyorsanız şifreli bir sürücü kullanın.
- **Başka bir makineye kopyalayın.** Aynı `rsync`, SSH üzerinden de çalışır: `rsync -a ~/Work/ nas:Work/`. Çalışırken sürekli yansılanmasını istediğiniz bir klasör için, [kabuk işlevleri](28-shell-functions.md) içindeki `rsw` öğesine bakın.

Kod, bir git uzak sunucusuna gönderildiğinde en güvendedir. Hangi ayar dosyalarının saklaması size ait olduğunu öğrenmek için bkz. [dotfiles](44-dotfiles.md).

Hangisini seçerseniz seçin, dizüstü bilgisayarla aynı çantada duran bir yedek, yanlış gidebilecek şeylerin yalnızca yarısını kapsar.
