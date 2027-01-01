# Güç, Uyku ve Hazırda Bekletme

Bu bölüm, makinenizin gücü nasıl tasarruflu kullandığını ele alıyor: çalıştığı güç profili, askıya alma (oturumunuz bellekte tutulurken uyku) ve hazırda bekletme (oturumunuz diske kaydedilir ve makine kapatılır). Askıya alma varsayılan olarak açıktır. Hazırda bekletmeyi kurmak tek bir komut alır. İkisinden biri donanımınızda sorun çıkarırsa kapatabilirsiniz.

### Güç profilleri

Bir güç profili, performansı pil ömrüne karşı takas eder. Bir dizüstü bilgisayarda Omarchy, profilinizi prize takılıyken ve pilde çalışırken ayrı ayrı hatırlar ve fişi takıp çıkardıkça ikisi arasında geçiş yapar. Kutudan çıktığı haliyle bu, AC'de performans ve pilde dengeli anlamına gelir.

Bunu değiştirmenin en hızlı yolu, üst çubuktaki güç panelidir (`Super + Ctrl + P`); makinenizin sunduğu profilleri listeler. Dizüstü bilgisayarınızda bir performans tuşu varsa, profiller arasında döngüsel olarak geçiş yapar. Desteklenen dizüstü bilgisayarlarda ayrıca bir şarj sınırı da ayarlar ve seyahat edeceğiniz zamanlar için %100'e tamamlama seçeneği sunar.

![Pil şarjını, sağlığını, bir günlük pil geçmişini ve üç güç profilini gösteren güç paneli](images/power-panel.webp)

Terminalden:

| Komut | Ne yapar |
| --- | --- |
| `omarchy powerprofiles list` | Makinenizin sunduğu profilleri gösterir |
| `omarchy powerprofiles set autodetect power-saver` | Şu anda içinde olduğunuz durum için profili ayarlar |
| `omarchy powerprofiles set battery power-saver` | Hiçbir şeyin fişini çekmeden, bir durumu adıyla belirterek onun profilini ayarlar |

Ne seçerseniz seçin, bir sonraki sefer o durumda olduğunuzda geri alacağınız şey odur.

Çok az belleği olan bir makinede ya da sahip olduğu her şeyi tek bir işe vermesi gereken bir makinede, Omarchy'yi üst çubuk, paneller ve animasyonlar olmadan da çalıştırabilirsiniz. Bkz. [Küçük](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Askıya almayı açıp kapatma

Askıya alma, sistem menüsünde, Omarchy menüsündeki _System_ altında veya `Super + Esc` ile bulunur. Dizüstü bilgisayarın kapağını pildeyken kapatmak da askıya alır (fişe takılıyken kapağın ne yaptığını görmek için bkz. [monitörler](34-monitors.md#extending-and-mirroring-laptop-displays)).

Askıya alma makinenizde tutarlı şekilde çalışmıyorsa, bu seçeneği sistem menüsünden gizlemek için terminalde `omarchy toggle suspend` komutunu çalıştırın. Aynı komut seçeneği geri getirir.

### Hazırda bekletmeyi açıp kapatma

Hazırda bekletme, siz istemeden kurulmaz:

1. Yeterli disk alanınız olduğundan emin olun. Hazırda bekletme, önyükleme sürücünüzde RAM'iniz boyutunda bir `/swap` birimi oluşturur; dolayısıyla 32GB'lık bir makinede bunun için her zaman 32GB+ boş alana ihtiyacınız olur.
2. Terminalde `omarchy hibernation setup` komutunu çalıştırın.
3. Sistem menüsünde (_System_ veya `Super + Esc`) hazırda bekletme seçeneğini bulun ve sisteminizde tutarlı çalışıp çalışmadığına bakın.

Çalışmıyorsa, `omarchy hibernation remove` ile tekrar kaldırın.

Hazırda bekletme her iki önyükleyiciyle de (systemd-boot veya Limine) çalışır, ancak [Secure Boot](49-security.md#secure-boot) açıkken çalışmaz ve Apple Silicon Mac'lerde kullanılamaz.

### NVIDIA DGX Spark ve diğer GB10 makineleri

DGX Spark ve ASUS Ascent GX10 gibi NVIDIA GB10 makinelerinde, NVIDIA'nın DGX OS'unda olduğu gibi askıya alma ve hazırda bekletme kapalıdır, çünkü uykunun o donanımda çalıştığı henüz gösterilmemiştir. Askıya alma açıp kapatma seçeneği ve hazırda bekletme kurulumu orada geçerli değildir.

Uykuyu yine de tekrar açmak için, `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` dosyasını `sudo rm` ile kaldırın. Askıya alma daha sonra menüye geri döner ve hazırda bekletme diğer makinelerde olduğu gibi kurulabilir. `sudo omarchy apply hardware --install-user "$USER"` komutunu çalıştırmak dosyayı geri koyar.
