# Sistem anlık görüntüleri

Her Omarchy güncellemesinde otomatik olarak anlık görüntüler oluştururuz, ancak kendi anlık görüntünüzü oluşturmak isterseniz `omarchy-snapshot create` komutunu kullanabilirsiniz.

Bir anlık görüntüyü nasıl başlatacağınız ve geri yükleyeceğiniz, makinenizin hangi önyükleyiciyle başladığına bağlıdır. Yeni UEFI kurulumları systemd-boot kullanır; eski kurulumlar, BIOS makineleri ve Intel Mac'ler Limine kullanır. `omarchy-boot-backend` sizde hangisinin olduğunu söyler. Eski bir kurulum, _Setup > Security > Secure Boot_ yolunu çalıştırdığınızda systemd-boot'a taşınır (bkz. [Secure Boot](48-security.md#secure-boot)). Bu taşıma geri alınamaz ve öncesinde alınan anlık görüntüleri siler, bu yüzden öncelikle hiçbirine ihtiyacınız olmadığından emin olun.

## systemd-boot ile

Omarchy menüsünde _System > Snapshots_ öğesini seçin ve başlatmak istediğiniz anlık görüntüyü seçin. Makine bir kez o anlık görüntüyle yeniden başlar. Veya önyükleme menüsünü görmek için makine başlarken Space tuşunu basılı tutun; menüde her anlık görüntü, Omarchy sürümü ve tarihiyle birlikte en yeniden en eskiye doğru listelenir.

Bir anlık görüntü, üzerinde geçici bir katmanla başlar, bu yüzden onu normal şekilde kullanabilirsiniz, ancak yaptığınız her şey bir sonraki yeniden başlatmada kaybolur. Onu korumak için sisteminiz hâline getirin: oturum açtığınızda görünen bildirime tıklayın, _System > Snapshots > Restore This Snapshot_ öğesini seçin veya `omarchy-snapshot restore` komutunu çalıştırın. Geri yükleme, makine yeniden başlarken gerçekleşir. Önceki haliyle sistem, önyükleme menüsünde _Before restore_ olarak kalır ve `omarchy-snapshot restore backup` onu geri getirir.

Terminalden:

- `omarchy-snapshot list` başlatabileceğiniz anlık görüntüleri listeler;
- `omarchy-snapshot boot 12` bir kez 12 numaralı anlık görüntüyle yeniden başlatır;
- `omarchy-snapshot restore 12` 12 numaralı anlık görüntüyü bir sonraki yeniden başlatmada sistem hâline getirir ve `omarchy-snapshot restore --cancel` o yeniden başlatmadan önce kararınızı geri alır.

## Limine ile

Bir anlık görüntüyü başlatmak ve geri yüklemek için onu Limine önyükleyicisinden seçersiniz. Önyükleme menüsü varsayılan olarak gizli kalır, bu yüzden onu açmak için Limine başlar başlamaz herhangi bir tuşa basın.

O ekrandan, tarihe ve sürüme göre başlatmak istediğiniz anlık görüntüyü seçin. Anlık görüntü alındığı sırada kullanılan Omarchy sürümü sol alt köşede görülebilir.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

İçeri girdiğinizde, başlatılabilir bir anlık görüntüde olduğunuzu bildiren bir bildirim açılır ve ona tıklarsanız geri yükleme işlemi başlar. Alternatif olarak `omarchy-snapshot restore` komutunu kullanabilirsiniz.

 ![snapshots-restore](images/snapshots-restore.webp)

## Geri yükleme neleri kapsar

Bir geri yükleme kök dosya sisteminizi geri getirir, ancak `/home` dizininizi getirmez. Bu yüzden bozuk bir sistem güncellemesini geri almak için işe yarar, ancak kaybolan kişisel dosyaları kurtarmak için yaramaz.

Bu aynı zamanda `~/.config` dizininizin olduğu gibi korunduğu anlamına gelir. Yani yapılandırma dosyalarını yeni bir biçimde saklayan bir kütüphanenin veya uygulamanın daha eski bir sürümüne geri dönüyorsanız, bunu elle halletmeniz gerekir.

Aynı durum, hangi geçişlerin zaten çalıştığına dair Omarchy'nin kendi kaydı için de geçerlidir: bu kayıt ev dizininizde bulunur, bu yüzden geri yüklemeden sağ çıkar. Anlık görüntü alındıktan sonra çalışan geçişler, kök dosya sisteminde yaptıkları değişiklikler geri alınmış olsa bile tamamlandı olarak işaretli kalır ve bir sonraki `omarchy update` onları tekrar çalıştırmaz. Bu yüzden bir geri yüklemeden sonra tekrar güncelleme yaparsanız ve daha eski bir güncellemenin kurduğu bir şey hâlâ eksikse, muhtemel nedeni budur.
