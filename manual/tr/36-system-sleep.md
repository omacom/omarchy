# Sistem uykusu

Omarchy varsayılan olarak askıya almayı, kurulduktan sonra da hazırda bekletmeyi etkinleştirir, ancak makinenizde ikisiyle de sorun yaşıyorsanız bunları kapatabilirsiniz.

DGX Spark ve ASUS Ascent GX10 gibi NVIDIA GB10 makinelerinde, NVIDIA'nın DGX OS'unda olduğu gibi askıya alma ve hazırda bekletme kapatılmıştır, çünkü uykunun bu donanımda çalıştığı henüz gösterilmemiştir. Askıya alma anahtarı ve hazırda bekletme kurulumu burada geçerli değildir. Uykuyu tekrar açmak için `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` dosyasını `sudo rm` ile kaldırın; Askıya Alma menüye geri döner ve hazırda bekletme diğer makinelerdeki gibi kurulabilir. `sudo omarchy apply hardware --install-user "$USER"` komutunu çalıştırmak dosyayı geri koyar.

### Güç profilleri

Bir dizüstü bilgisayarda Omarchy, güç profilinizi prize takılı durum ve pilde çalışma durumu için ayrı ayrı hatırlar ve fişi takıp çıkardıkça ikisi arasında geçiş yapar. Kutudan çıktığı haliyle bu, AC'de performance ve pilde balanced demektir.

Bunu değiştirmenin en hızlı yolu, üst çubuktaki güç panelidir (`Super + Ctrl + P`); makinenizin sunduğu profilleri listeler. Desteklenen dizüstü bilgisayarlarda ayrıca bir şarj limiti de ayarlar ve seyahate çıktığınız zamanlar için %100'e tamamlama seçeneği sunar.

Makinenizin neler sunduğunu `omarchy powerprofiles list` ile görebilir ve şu anda bulunduğunuz durum için istediğinizi `omarchy powerprofiles set autodetect power-saver` ile ayarlayabilirsiniz. Diğer durumu hiçbir şeyin fişini çekmeden ayarlamak için doğrudan adını verin: `omarchy powerprofiles set battery power-saver`. Ne seçerseniz, bir sonraki sefer o durumda olduğunuzda geri alacağınız şey odur.

### Askıya almayı aç/kapat

Askıya almayı terminalden `omarchy toggle suspend` komutunu çalıştırarak açıp kapatırsınız. Bu, _System_ altındaki (veya `Super + Esc`) seçeneği sadece gösterir/gizler; böylece sisteminizde tutarlı çalışıp çalışmadığını görebilirsiniz. Çalışmazsa, aynı komutla tekrar gizleyebilirsiniz.

### Hazırda bekletmeyi aç/kapat

Hazırda bekletmeyi terminalden `omarchy hibernation setup` komutunu çalıştırarak kurarsınız (Apple Silicon Mac'lerde kullanılamaz). Hazırda bekletme, önyükleme sürücünüzde fiziksel RAM tahsisinizin boyutunda bir /swap alt birimi oluşturur, bu yüzden bolca boş alanınız olduğundan emin olun. 32GB'lık bir makinede, bu birim için her zaman 32GB+ boş alana ihtiyacınız olacaktır. Hazırda bekletme hem systemd-boot hem de Limine ile çalışır, ancak [Secure Boot](48-security.md#secure-boot) açıkken çalışmaz.

Kurulduğunda, hazırda bekletme seçeneğini _System_ altında (veya `Super + Esc`) göreceksiniz; böylece sisteminizde tutarlı çalışıp çalışmadığını görebilirsiniz. Çalışmazsa, `omarchy hibernation remove` komutunu çalıştırarak tekrar kaldırabilirsiniz.
