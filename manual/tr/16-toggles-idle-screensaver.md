# Geçişler, Boşta Kalma ve Ekran Koruyucu

Gün içinde değiştirdiğiniz pek çok şey aslında bir ayar değildir. Bir saatliğine açıp sonra tekrar kapattığınız bir moddur: gece geç saatlere kadar çalışırken gece ışığı, sunum yaparken rahatsız etme, bir şey izlerken uyanık kalma. Omarchy bunlara geçişler der ve hepsi aynı şekilde çalışır: bir kısayol tuşu, bir menü girdisi ve bir komut, hepsi aynı anahtara basar.

Bu bölüm ayrıca uzaklaştığınızda ne olduğunu da kapsar: ekran koruyucu, boşta kilidi ve kilit ekranı.

### Geçiş menüsü

`Super + Ctrl + O` doğrudan _Tetikleyici > Geçiş_ bölümünü açar ya da Omarchy menüsünden (`Super + Space`) oraya yürüyebilirsiniz. Masaüstünün nasıl göründüğüne dair anahtarlar onun yanında, _Görünüm_ altında yer alır.

Terminalden, aynı anahtarlar `omarchy toggle <thing>` şeklindedir. Grubun tamamını görmek için `omarchy toggle` komutunu tek başına çalıştırın.

| Geçiş | Kısayol Tuşu | Komut |
| ------ | ------ | ------- |
| Gece ışığı | — | `omarchy toggle nightlight` |
| Bildirimleri sessize al | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Uyanık kal (boşta kilidi yok) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Çökme yakalama | — | `omarchy toggle crash-capture` |
| Ekran koruyucu | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) tema senkronizasyonu | — | `omarchy toggle theme sync` |
| Üst çubuk | `Super + Shift + Space` | `omarchy toggle bar` |
| Tam ekran masaüstü (çubuk yok, boşluk yok) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animasyonlar, bulanıklık ve gölgeler | — | `omarchy toggle animations` |
| Dokunmatik yüzey | `Touchpad Toggle` tuşu | `omarchy device touchpad` |
| Dokunmatik ekran | — | `omarchy device touchscreen` |
| Askıya al | — | `omarchy toggle suspend` |
| Hibrit GPU | — | `omarchy device gpu hybrid` |

Dokunmatik yüzey, dokunmatik ekran ve hibrit GPU anahtarları Geçiş altında değil, _Tetikleyici > Donanım_ (`Super + Ctrl + H`) altında bulunur, çünkü yalnızca o donanıma gerçekten sahipseniz görünürler. Kapattığınız bir dokunmatik yüzey ya da dokunmatik ekran, yeniden başlatmadan sonra da kapalı kalır.

_Görünüm_, üst çubuğu (_Menü Çubuğu_ altında) ve animasyonları barındırır, ayrıca `omarchy toggle` komutu olmayan ama aynı şekilde davranan birkaç şeyi de: üst çubuktaki pil yüzdesi, varsayılan çalışma alanı düzeni ve _Pencereler_ altında, pencere boşlukları (`Super + Shift + Backspace`) ve 1 pencereli kare en boy oranı (`Super + Ctrl + Backspace`).

Masaüstünün çizecek bir GPU'su olmadığında ve bunun yerine CPU üzerinde çizmesi gerektiğinde, GPU'su henüz desteklenmeyen Mac'lerde, çoğu sanal makinede ya da bir grafik sürücüsü yüklenemediğinde olduğu gibi, Omarchy o oturum için animasyonları, bulanıklığı ve gölgeleri kapatır ve bunu size bir kez bildirimle söyler. _Görünüm > Animasyonlar Açık_ bunları geri getirir ve Omarchy bunu sonraki oturumlar için de hatırlar.

Bir geçişi bir betikten kontrol etmek için, çıkış koduyla yanıt veren `omarchy toggle enabled` komutunu kullanın:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Çoğu geçiş, `~/.local/state/omarchy/toggles/` altında bir bayrak dosyasıdır. Bayraklar kapalı durum için adlandırılır (`screensaver-off`, `suspend-off`, `bar-off`), bu yüzden varlıkları özelliğin devre dışı olduğu anlamına gelir.

### Üst çubuktaki göstergeler

Bir mod açıkken, üst çubuğun ortasında saatin yanında küçük bir simge görürsünüz. Modu tekrar kapatmak için ona tıklayın. Her birinin ne anlama geldiğini ve nasıl her zaman görünür tutulacağını görmek için [göstergeler](09-the-top-bar.md#indicators) bölümüne bakın.

### Gece ışığı

Gece ışığı ekranı 4000K'ye ısıtır ve tekrar geçiş yaptığınızda 6500K'ye geri döndürür. Geçiş menüsünden (`Super + Ctrl + O`) ya da `omarchy toggle nightlight` ile değiştirin. hyprsunset adlı bir program tarafından yürütülür ve geçiş, hâlihazırda çalışmıyorsa sizin için onu başlatır.

Varsayılan olarak, siz sıcaklık isteyene kadar ekran dokunulmadan kalır. Saate göre değişmesini tercih ederseniz, _Kurulum > Yapılandırma > Hyprsunset_ bölümünü açın ve profili bir zaman profiliyle değiştirin:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ardından `~/.config/hypr/autostart.lua` dosyasına `o.launch_on_start("hyprsunset")` ekleyerek hyprsunset'i oturum açıldığında başlatın. Geçişin kullandığı 4000K/6500K çifti sabittir, bu yüzden farklı bir sıcaklık isterseniz de gideceğiniz yer _Kurulum > Yapılandırma > Hyprsunset_ bölümüdür.

### Rahatsız etme

`Super + Ctrl + Alt + ,` bildirimleri sessize alır ve açıkken üst çubukta üstü çizili zil göstergesi durur. Hiçbir şey kaybolmaz: sessize alınan bildirimler geri tutulur ve `Super + Shift + Alt + ,` son birkaçını tekrar ekrana getirir. Nelerin hâlâ geçtiğini görmek için [bildirimleri sessize alma](12-notices.md#silencing-notifications) bölümüne bakın.

### Boşta kalma

Makineyi kullanmayı bıraktığınızda, ekran koruyucu iki buçuk dakika sonra başlar ve ekran beş dakika sonra kilitlenir. Zamanlamalar, `~/.config/omarchy/shell.json` içindeki üst düzey bir `idle` bloğudur:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Her iki sayı da boşta kalmaya başladığınız andan itibaren sayılan saniyelerdir, birbirinden itibaren değil. Yani varsayılanlarla, ekran koruyucu çalışsa da çalışmasa da kilit ekranı beş dakikada devreye girer. Dosyayı kaydedin ve kabuk yeni zamanlamaları hemen alır.

Kilit son tarihinden önce ekran koruyucuyu kapatırsanız, bu etkinlik sayılır ve bekleyen kilit iptal edilir. Makinenize göz attığınız için kilitlenmezsiniz.

Boşta kilitlemeyi tamamen durdurmak için, `Super + Ctrl + I` (ya da `omarchy toggle idle`) uyanık kalmayı açar ve üst çubukta kahve fincanı göstergesi görünür. Uzun bir sunumdan ya da izlemek istediğiniz bir derlemeden önce basacağınız tuş budur. Normale dönmek için tekrar basın. Bir betikten ihtiyacınız olursa `omarchy toggle idle status`, geçerli durumu JSON olarak yazdırır.

Bu, güçle değil, kilitleme ve ekran koruyucuyla ilgilidir. Askıya alma ve hazırda bekletmenin kendi kurulumu [sistem uykusu](37-system-sleep.md) bölümündedir.

### Ekran koruyucu

Omarchy'nin ekran koruyucusu, rastgele metin efektleriyle çalışan ASCII sanatıdır, monitör başına bir örnek. Herhangi bir tuş, tıklama, kaydırma ya da fare hareketi onu kapatır.

Onu _Sistem > Ekran Koruyucu_ bölümünden isteğe bağlı başlatabilirsiniz (`Super + Esc` Sistem menüsünü açar), bu, boşta ekran koruyucuyu kapatmış olsanız bile onu zorla açar. Varsayılan olarak kendine ait bir kısayol tuşu yoktur.

Boşta olanı kapatmak isterseniz, doğrudan çalışmaktan kilitli duruma geçmeyi tercih ederseniz, `omarchy toggle screensaver` bunu yapar.

Çizdiği logo, _Görünüm > Markalama > Ekran Koruyucu_ altında değiştirebileceğiniz şekilde sizindir. Bir png ya da svg yükleyin ve Omarchy onu ASCII'ye dönüştürür. [markalama](42-branding.md) bölümüne bakın.

Onun adı Terminal Effects'tir ve varsayılandır, ama tek seçenek değildir. Temanızın renklerinde, ışığa doğru yüzen yarı saydam denizanaları için _Görünüm > Ekran Koruyucu_ altında _Medusa_'yı seçin. Birini seçmek onu hemen gösterir.

Listenin altındaki _Kur_, bir git deposundan bir tane ekler (`omarchy screensaver install <url>`) ve kendi ekran koruyucularınızdan bazılarına sahip olduğunuzda _Güncelle_ ve _Kaldır_ görünür. Ya da aracınızın sıfırdan bir tane yapmasını sağlayın: uçan ekmek kızartma makineleri, bir yıldız alanı ya da sevgiyle hatırladığınız her neyse isteyin ve omarchy-make-screensaver becerisi oradan devam eder. Başkasının yaptığı bir ekran koruyucu, bir [eklenti](46-shell-plugins.md) gibi makinenizde çalışan koddur, bu yüzden güvendiğiniz kişilerden kurun. Çoğu sanal makine gibi çizecek GPU'su olmayan bir makinede, Omarchy ne seçerseniz seçin Terminal Effects gösterir.

### Kilit ekranı

`Super + Ctrl + L` makineyi kilitler. Bu, Omarchy kabuğundan kilit ekranını çalıştırır, ekranı karartır, şifrenizi yanlış alfabede yazmamanız için klavye düzeninizi ilkine sıfırlar ve çalıştırıyorsanız, çıkışta 1Password'ü kilitler.

Kilit ekranı bir şifre kabul eder ve bir parmak izi ayarladıktan sonra onu da kabul eder. Bu ve diğer kimlik doğrulama yolları [donanım kimlik doğrulaması](38-hardware-authentication.md) bölümünde kapsanır.
