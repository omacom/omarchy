# Güç, Uyku ve Hazırda Bekletme

Bu bölüm, makinenizin nasıl güç tasarrufu yaptığını kapsar: içinde çalıştığı güç profili, askıya alma (oturumunuz bellekte tutularak uyku) ve hazırda bekletme (oturumunuz diske kaydedilir ve makine kapatılır). Askıya alma varsayılan olarak açıktır. Hazırda bekletmeyi kurmak tek bir komut sürer. İkisinden biri donanımınızda sorun çıkarırsa, onu kapatabilirsiniz.

### Güç profilleri

Bir güç profili, performansı pil ömrüyle takas eder. Bir dizüstü bilgisayarda Omarchy, profilinizi prize takılı olma ve pille çalışma durumları için ayrı ayrı hatırlar ve fişi takıp çıkardıkça ikisi arasında geçiş yapar. Kutudan çıktığı haliyle bu, AC'de performans ve pilde dengeli anlamına gelir.

Bunu değiştirmenin en hızlı yolu, üst çubuktaki (`Super + Ctrl + P`) güç panelidir; makinenizin sunduğu profilleri listeler. Desteklenen dizüstü bilgisayarlarda bir şarj sınırı da ayarlar, seyahat edeceğiniz zamanlar için %100'e tamamlama seçeneğiyle birlikte.

![Pil şarjını, sağlığını, bir günlük pil geçmişini ve üç güç profilini gösteren güç paneli](images/power-panel.webp)

Terminalden:

| Komut | Ne yapar |
| --- | --- |
| `omarchy powerprofiles list` | Makinenizin sunduğu profilleri gösterir |
| `omarchy powerprofiles set autodetect power-saver` | Şu anda içinde bulunduğunuz durum için profili ayarlar |
| `omarchy powerprofiles set battery power-saver` | Hiçbir şeyin fişini çıkarmadan, bir durum için profili adıyla ayarlar |

Ne seçerseniz, bir dahaki sefere o durumda olduğunuzda geri alacağınız şey odur.

Çok az belleği olan bir makinede ya da sahip olduğu her şeyi tek bir işe vermesi gereken bir makinede, Omarchy'yi üst çubuk, paneller ve animasyonlar olmadan da çalıştırabilirsiniz. Bkz. [Minik](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Askıya almayı açıp kapatma

Askıya alma, sistem menüsünde, Omarchy menüsündeki _System_ altında veya `Super + Esc` üzerindedir. Bir dizüstü bilgisayarın kapağını pildeyken kapatmak da askıya alır (prize takılıyken kapağın ne yaptığı için bkz. [monitörler](34-monitors.md#extending-and-mirroring-laptop-displays)).

Askıya alma makinenizde tutarlı çalışmıyorsa, seçeneği sistem menüsünden gizlemek için terminalde `omarchy toggle suspend` komutunu çalıştırın. Aynı komut onu geri getirir.

### Hazırda bekletmeyi açıp kapatma

Hazırda bekletme, siz istemeden kurulmaz:

1. Disk alanınız olduğundan emin olun. Hazırda bekletme, önyükleme sürücünüzde RAM'iniz boyutunda bir `/swap` birimi oluşturur, yani 32GB'lık bir makinede bunun için her zaman 32GB+ boş alana ihtiyacınız olacaktır.
2. Terminalde `omarchy hibernation setup` komutunu çalıştırın.
3. Sistem menüsünde (_System_ veya `Super + Esc`) hazırda bekletme seçeneğini arayın ve sisteminizde tutarlı çalışıp çalışmadığına bakın.

Çalışmıyorsa, `omarchy hibernation remove` ile tekrar kaldırın.

Hazırda bekletme her iki önyükleyiciyle de (systemd-boot veya Limine) çalışır, ancak [Secure Boot](49-security.md#secure-boot) açıkken çalışmaz ve Apple Silicon Mac'lerde kullanılamaz.

### NVIDIA DGX Spark ve diğer GB10 makineleri

DGX Spark ve ASUS Ascent GX10 gibi NVIDIA GB10 makinelerinde askıya alma ve hazırda bekletme, NVIDIA'nın DGX OS'sinde olduğu gibi kapalıdır, çünkü uykunun o donanımda çalıştığı henüz gösterilmemiştir. Askıya alma anahtarı ve hazırda bekletme kurulumu orada geçerli değildir.

Uykuyu yine de geri açmak için, `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` dosyasını `sudo rm` ile kaldırın. Askıya alma daha sonra menüye geri döner ve hazırda bekletme diğer makinelerde olduğu gibi kurulabilir. `sudo omarchy apply hardware --install-user "$USER"` komutunu çalıştırmak dosyayı geri koyar.
