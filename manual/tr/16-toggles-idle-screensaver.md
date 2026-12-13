# Anahtarlar, Boşta Kalma ve Ekran Koruyucu

Günlük olarak değiştirdiğiniz şeylerin çoğu aslında bir ayar değildir. Bir saatliğine açıp sonra tekrar kapattığınız bir moddur: geç saatlere kadar çalışırken gece ışığı, sunum yaparken rahatsız etme, bir şey izlerken uyanık kal. Omarchy bunlara anahtar der ve hepsi aynı şekilde çalışır: bir kısayol tuşu, bir menü girdisi ve bir komut, hepsi aynı anahtara basar.

Bu bölüm, uzaklaştığınızda ne olduğunu da kapsar: ekran koruyucu, boşta kalma kilidi ve kilit ekranı.

### Anahtar menüsü

`Super + Ctrl + O`, _Trigger > Toggle_ menüsünü doğrudan açar ya da Omarchy menüsünden (`Super + Space`) oraya yürüyebilirsiniz. Masaüstünün nasıl göründüğüne dair anahtarlar bunun yanında, _Appearance_ altında yer alır.

Terminalden, aynı anahtarlar `omarchy toggle <thing>` şeklindedir. Grubun tamamını görmek için `omarchy toggle` komutunu tek başına çalıştırın.

| Anahtar | Kısayol Tuşu | Komut |
| ------ | ------ | ------- |
| Gece ışığı | — | `omarchy toggle nightlight` |
| Bildirimleri sessize al | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Uyanık kal (boşta kalma kilidi yok) | `Super + Ctrl + I` | `omarchy toggle idle` |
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

Dokunmatik yüzey, dokunmatik ekran ve hibrit GPU anahtarları Toggle altında değil, _Trigger > Hardware_ (`Super + Ctrl + H`) altında yer alır, çünkü yalnızca o donanıma gerçekten sahipseniz görünürler. Kapattığınız bir dokunmatik yüzey veya dokunmatik ekran, yeniden başlatmadan sonra da kapalı kalır.

_Appearance_, üst çubuğu (_Menu Bar_ altında) ve animasyonları barındırır; ayrıca `omarchy toggle` komutu olmayan ama aynı şekilde davranan birkaç şeyi de: üst çubuktaki pil yüzdesi, varsayılan çalışma alanı düzeni ve _Windows_ altında, pencere boşlukları (`Super + Shift + Backspace`) ile 1 pencereli kare en-boy oranı (`Super + Ctrl + Backspace`).

Masaüstünün çizim yapacak bir GPU'su olmadığında ve bunun yerine CPU üzerinde çizim yapmak zorunda kaldığında; GPU'su henüz desteklenmeyen Mac'lerde, çoğu sanal makinede veya bir grafik sürücüsü yüklenemediğinde olduğu gibi, Omarchy o oturum için animasyonları, bulanıklığı ve gölgeleri kapatır ve bunu size bir kez bir bildirimle söyler. _Appearance > Animations On_ bunları geri getirir ve Omarchy bunu sonraki oturumlar için de hatırlar.

Bir anahtarı bir betikten kontrol etmek için, çıkış koduyla yanıt veren `omarchy toggle enabled` komutunu kullanın:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Çoğu anahtar, `~/.local/state/omarchy/toggles/` altında bir bayrak dosyasıdır. Bayraklar kapalı durum için adlandırılır (`screensaver-off`, `suspend-off`, `bar-off`), bu yüzden varlıkları özelliğin devre dışı olduğu anlamına gelir.

### Üst çubuktaki göstergeler

Bir mod açıkken, üst çubuğun ortasında saatin yanında küçük bir simge görürsünüz. Modu tekrar kapatmak için ona tıklayın. Her birinin ne anlama geldiği ve nasıl her zaman görünür tutulacağı için bkz. [göstergeler](09-the-top-bar.md#indicators).

### Gece ışığı

Gece ışığı ekranı 4000K'ye ısıtır ve tekrar geçiş yapmak onu 6500K'ye geri getirir. Anahtar menüsünden (`Super + Ctrl + O`) veya `omarchy toggle nightlight` ile açıp kapatın. Bu, hyprsunset adlı bir program tarafından yürütülür ve zaten çalışmıyorsa anahtar onu sizin için başlatır.

Varsayılan olarak, siz sıcaklık isteyene kadar ekran dokunulmadan kalır. Saate göre geçiş yapmasını tercih ederseniz, _Setup > Config > Hyprsunset_ bölümünü açın ve profili bir zaman profiliyle değiştirin:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ardından, `~/.config/hypr/autostart.lua` dosyasına `o.launch_on_start("hyprsunset")` ekleyerek hyprsunset'i oturum açarken başlatın. Anahtarın kullandığı 4000K/6500K çifti sabittir, bu yüzden farklı bir sıcaklık istiyorsanız da gideceğiniz yer _Setup > Config > Hyprsunset_ bölümüdür.

### Rahatsız etme

`Super + Ctrl + Alt + ,` bildirimleri sessize alır ve açıkken üst çubukta üstü çizili zil göstergesi yer alır. Hiçbir şey kaybolmaz: sessize alınan bildirimler tutulur ve `Super + Shift + Alt + ,` son birkaçını ekrana geri getirir. Neyin yine de geçtiği için bkz. [bildirimleri sessize alma](12-notices.md#silencing-notifications).

### Boşta Kalma

Bilgisayarı kullanmayı bıraktığınızda, ekran koruyucu iki buçuk dakika sonra başlar ve ekran beş dakika sonra kilitlenir. Zamanlamalar, `~/.config/omarchy/shell.json` içindeki üst düzey bir `idle` bloğudur:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Her iki sayı da boşta kaldığınız andan itibaren sayılan saniyelerdir, birbirinden itibaren değil. Yani varsayılanlarla, ekran koruyucu çalışmış olsun ya da olmasın, kilit ekranı beşinci dakikada devreye girer. Dosyayı kaydedin, kabuk yeni zamanlamaları hemen alır.

Kilit son süresinden önce ekran koruyucuyu kapatırsanız, bu etkinlik olarak sayılır ve bekleyen kilit iptal edilir. Bilgisayarınıza göz attığınız için kilitlenip dışarıda kalmazsınız.

Boşta kalma durumunda kilitlemeyi tamamen durdurmak için, `Super + Ctrl + I` (veya `omarchy toggle idle`) uyanık kalmayı açar ve üst çubukta kahve fincanı göstergesi görünür. Uzun bir sunumdan veya izlemek istediğiniz bir derlemeden önce basacağınız tuş budur. Normale dönmek için tekrar basın. Bir betikten ihtiyacınız olursa, `omarchy toggle idle status` mevcut durumu JSON olarak yazdırır.

Bu, güçle değil, kilitleme ve ekran koruyucuyla ilgilidir. Askıya alma ve hazırda bekletmenin kendi kurulumu [sistem uykusu](37-system-sleep.md) bölümündedir.

### Ekran koruyucu

Omarchy'nin ekran koruyucusu, rastgele metin efektlerinden geçen ASCII sanatıdır, her monitör için bir örnek çalışır. Herhangi bir tuş, tıklama, kaydırma veya fare hareketi onu kapatır.

Onu _System > Screensaver_ bölümünden isteğe bağlı olarak başlatabilirsiniz (`Super + Esc`, System menüsünü açar); bu, boşta kalma ekran koruyucusunu kapatmış olsanız bile onu zorla açar. Varsayılan olarak kendine ait bir kısayol tuşu yoktur.

Doğrudan çalışmaktan kilitli duruma geçmeyi tercih ederseniz, boşta kalma ekran koruyucusunu kapatan şey `omarchy toggle screensaver` komutudur.

Çizdiği logo, _Appearance > Branding > Screensaver_ altında değiştirebileceğiniz şekilde sizindir. Bir png veya svg yükleyin, Omarchy onu ASCII'ye dönüştürür. Bkz. [markalama](42-branding.md).

### Kilit ekranı

`Super + Ctrl + L` bilgisayarı kilitler. Bu, Omarchy kabuğundan kilit ekranını çalıştırır, ekranı karartır, parolanızı yanlış alfabede yazmamanız için klavye düzeninizi ilkine sıfırlar ve çalıştırıyorsanız, çıkarken 1Password'ü kilitler.

Kilit ekranı bir parola kabul eder ve bir tane ayarladığınızda parmak izini de kabul eder. Bu ve kimlik doğrulamanın diğer yolları [donanım kimlik doğrulaması](38-hardware-authentication.md) bölümünde kapsanır.
