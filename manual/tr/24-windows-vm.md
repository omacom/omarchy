# Windows VM

Microsoft Office gibi mutlaka sahip olmanız gereken bir Windows programı varsa, Windows 11'i doğrudan Omarchy masaüstünüzde bir sanal makinede (VM) çalıştırabilirsiniz. Sıradan uygulamalar için tasarlandı: GPU passthrough yok, bu yüzden oyun oynamak veya video düzenlemek için uygun değil. Yalnızca x86_64 makinelerde kullanılabilir.

## Kurulum

Başlamadan önce iki şeyi kontrol edin:

- **Sanallaştırma.** Makinenizde, çoğu makinenin desteklediği, Linux'un içinde yerleşik olarak bulunan sanallaştırma olan KVM'ye ihtiyacınız var. Bazen BIOS'ta kapalıdır ve durum buysa kurulum programı bunu size söyler.
- **Disk alanı.** Windows'a verdiğiniz alanın yanı sıra, imajın kendisi için yaklaşık 10GB alana ihtiyacınız var.

Sonra:

1. Omarchy menüsünden (`Super + Space`) _Install > Windows_ seçeneğini seçin.
2. Ne kadar RAM, kaç CPU çekirdeği ve ne kadar disk vereceğinizi yanıtlayın (64GB veya daha fazlası mantıklı alt sınırdır).
3. Bir Windows kullanıcı adı ve parolası seçin. Bunları boş bırakırsanız `docker` / `admin` alırsınız.
4. İndirmeyi bekleyin. 10-15 dakika normaldir ve ilerlemeyi tarayıcıda `http://127.0.0.1:8006` adresinden takip edebilirsiniz. Tarayıcı, konsolu açmadan önce aynı kullanıcı adı ve parolayı sorar.

![Omarchy üzerinde bir pencerede çalışan, Outlook açık bir Windows masaüstü](images/windows-vm.webp)

## Kullanımı

Kurulduktan sonra, Omarchy menüsünden (`Super + Space`) _Windows_ uygulamasını başlatın. Bu, zaten çalışmıyorsa VM'yi başlatır ve Windows'un kendi uzak masaüstü protokolü olan RDP üzerinden size tam ekran bağlanır. Soğuk başlatmada 15-30 saniye süre tanıyın.

Oturum sesi, mikrofonunuzu ve paylaşılan bir panoyu taşır, bu yüzden Linux ve Windows arasında metin kopyalamak sorunsuz çalışır. Çözünürlük pencerenizi takip eder ve Omarchy ekran ölçeklendirmenizi iletir, bu yüzden HiDPI bir ekranda bulanık bir karmaşa olmaz.

Pencereyi kapattığınızda VM otomatik olarak kapanır. Onun yerine çalışmaya devam etmesini isterseniz, diyelim içinde çalışan bir şeyiniz var, onun yerine `omarchy windows vm launch --keep-alive` ile başlatın.

Kontrollerin geri kalanı aynı komutta:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Dosya paylaşımı

Ev dizininizdeki `~/Windows` dizini VM ile otomatik olarak paylaşılır. Windows'un erişmesini istediğiniz dosyaları oraya koyun. VM'nin kendi sanal diski `~/.windows` içinde bulunur.

Windows, dosya sisteminizdeki başka hiçbir şeye ulaşamaz, bu yüzden Windows tarafındaki herhangi bir kötü şeye karşı güvendesiniz. Ağınızdaki hiçbir şey de Windows'a ulaşamaz: portları yalnızca localhost üzerinde yanıt verir ve 8006 portundaki web konsolu Windows kullanıcı adı ve parolasını sorar, bu yüzden başka bir yerel hesap VM'yi yönetemez.

Her iki klasör de size ait dizinlere symlink olabilir; bu, sanal diski daha büyük bir sürücüde tutmak istediğinizde kullanışlıdır. Kurulum programı, boş alanı gerçekten `~/.windows` dizinini barındıran dosya sisteminde ölçer. İkisini ayrı dizinler olarak tutun ve birini diğerinin içine koymayın: kaldırma işlemi disk dizinini boşaltır ve paylaşılanı korur, Omarchy de ikisini birbirinden ayırt edemezse hiçbir şeyi kaldırmayı reddeder.

## Lisanslama

Kurulan sürüm, etkinleştirilmemiş Windows 11 Pro'dur. Kısıtlı özellikleri kullanmak için kendi lisans anahtarınıza ihtiyacınız olacak.

Bu bilgisayar Windows ile geldiyse, OEM anahtarı Omarchy kurduktan sonra bile firmware'de hâlâ durur. `omarchy windows key` ile yazdırın. Bu anahtar bu makineye bağlıdır. Bu donanıma yeniden kurulan Windows'u etkinleştirir, ancak genellikle VM'yi etkinleştirmez.

## Değiştirme veya kaldırma

Kaynak tahsisini daha sonra değiştirmek için bir terminalde `omarchy windows vm install` çalıştırın; bu, VM'nin yapılandırmasını yanıtlarınızdan yeniden yazar.

VM'nin Docker Compose dosyası `/var/lib/omarchy/windows/docker-compose.yml` konumunda bulunur ve root'a aittir, bu yüzden sizin olarak çalışan bir işlem onu yeniden yazamaz. Elle düzenlemeniz gerekirse (örneğin bir USB cihazı bağlamak için), `sudo` ile düzenleyin ve tüm seçeneklere [Dockur Windows projesinden](https://github.com/dockur/windows) bakın.

Her şeyden kurtulmak için Omarchy menüsünden _Remove > Windows_ seçeneğini kullanın. Bu, `~/.windows` içindeki VM diskini ve Windows içine kurulan her şeyi siler, bu yüzden önce ihtiyacınız olan her şeyi VM'den dışarıya kopyalayın. Paylaşılan `~/Windows` klasörünüze dokunulmaz.
