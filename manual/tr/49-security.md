# Güvenlik

Omarchy güvenliği son derece ciddiye alır. Bu, _Gerçek Dünya_'da _Gerçek İş_ yapmak için kullanabileceğin, bir dizüstü bilgisayarı kaybetmenin güvenlik acil durumuna yol açamayacağı bir işletim sistemi olacak şekilde tasarlandı. Kutusundan çıktığı haliyle, senin hiçbir şey kurmana gerek kalmadan:

- **Güncel Omarchy ISO'su sistemini ve dosyalarını şifreler.** LUKS'u, standart Linux disk şifrelemesini kullanır. Disk parolan, bilgisayarın kaybolur veya çalınırsa dosyalarını korur. Eski kurulumlar şifreleme olmadan kurulmuş olabilir.
- **Güvenlik duvarı açık.** Gelen tüm trafik, bir ev ağının ihtiyaç duyduğu az miktardaki trafik dışında engellenir. Bkz. [güvenlik duvarı](#the-firewall).
- **Güvenlik düzeltmeleri hızla ulaşır.** Omarchy'nin üzerine inşa edildiği dağıtım olan Arch, yuvarlanan bir dağıtım olduğu için, herhangi bir güvenlik açığına yönelik düzeltme paketlendiği anda kullanılabilir olur. `omarchy update` komutunu çalıştırırsın ve düzeltmeye sahip olursun.
- **Yazılımın kısa bir kaynak listesinden gelir.** Bkz. [yazılımının nereden geldiği](#where-your-software-comes-from).

Bu bölümün geri kalanı değiştirebileceklerinle ilgili: parolaların, makinenin bunları ne zaman sorduğu, bir makineyi nasıl devredeceğin ve Secure Boot. Parmak izi ve FIDO2 ile oturum açma için bkz. [donanım kimlik doğrulaması](38-hardware-authentication.md).

## Parolalarını değiştirme

Şifrelenmiş bir kurulumda iki parola vardır: biri önyükleme sırasında sürücünün kilidini açar, diğeri oturum açma ve `sudo` içindir. Kurulum bunları aynı yapar ve Omarchy menüsündeki (`Super + Space`) _Update > Password_ ikisini birlikte değiştirir, böylece aynı kalırlar. Mevcut sürücü parolasını, ardından yenisini sorar, sürücününkini değiştirir ve ardından oturum açma parolanı ona uyacak şekilde ayarlar.

- Sürücü şifrelemesi olmayan bir makinede yalnızca oturum açma parolanı değiştirir.
- Bir değişiklik yarıda kesilirse _Update > Password_ işlemini yeniden çalıştır. Sürücünün kilidini şu anda açan parolayı sorar, değişikliği tamamlar ve oturum açma parolanı ona ayarlar.
- Başka bir şifrelenmiş sürücünün parolasını değiştirmek için terminalde `omarchy drive password` komutunu çalıştır.

## Parolasız sudo

Bazen `sudo`'nun sormayı bırakmasını istersin, en sık da bir AI agent senin için uzun bir sistem işini yaparken. _Setup > Security > Passwordless Sudo_ ne kadar süreyle erişime izin verileceğini sorar: **15 dakika**, **1 Saat**, **1 Gün** veya **Kalıcı olarak**. Erişim aktifken üst çubuktaki diğer göstergelerin yanında kırmızı bir uyarı simgesi görünür. Kapatmak için ona tıkla veya komutu yeniden çalıştır. `omarchy security passwordless sudo 30` ile kendi dakika sayını (1 ila 1440 arasında) da verebilirsin veya `omarchy security passwordless sudo permanent` kullanabilirsin.

Süreli erişim, son tarihi geçen bir askıya alma işleminden devam edildikten hemen sonra da dahil olmak üzere otomatik olarak sona erer. Bilgisayarı yeniden başlatmak bunu erken bitirir. Kalıcı erişim yeniden başlatmalardan sonra da devam eder ve sen devre dışı bırakana kadar etkin kalır.

Bir Omarchy güncellemesi süreli erişimi erken bitirebilir. Ve komut bir yetkilendirme veya temizleme hatası bildirirse, tekrar denemeden önce bunu çöz: bir hata, parolasız erişimin kapalı olduğu anlamına gelmez.

Bu konuda gözün açık ol: açıkken, kullanıcın olarak çalışan her şey, sorulmadan root olarak her şeyi yapabilir. Bütün mesele bu ve bütün risk de bu.

## Parolasız oturum açma

Bazı makinelerin, disk parolasını yazacak kimse olmadan başlaması gerekir: uzak bir makine, bir ev sunucusu veya bir agent'a teslim ettiğin bir makine. _Setup > Security > Passwordless Login_, diskin kilidini açan bir anahtarı önyükleme görüntüsüne koyar, böylece makine **Sonraki önyükleme**, **Sonraki 3 önyükleme** veya **Her zaman** için doğrudan masaüstüne önyüklenir. Uykudan uyanmak da parolanı sormayı bırakır. Kapatmak için yeniden çalıştır; bu, anahtarı diskten kaldırır.

Açıkken, şifreleme artık makineyi onu alan birine karşı korumaz: anahtar onunla birlikte seyahat eder. Yalnızca ihtiyacın olduğu süre boyunca aç. (Bu tür makinelerin gözetimsiz kurulumları için bkz. [gözetimsiz kurulumlar](06-unattended-installs.md).)

## SSH anahtarları

TPM'si, 2016'dan beri çoğu dizüstü bilgisayara yerleşik güvenlik çipi, olan her bilgisayarın, o çipe bağlı kendisine ait bir SSH anahtarı olabilir. Gizli hiçbir şey bilgisayarların arasında kopyalanmaz ve bir dizüstü bilgisayarı kaybetmek, bir anahtarı kaldırmak anlamına gelir. Bu bilgisayarın genel anahtarını görmek için `omarchy security ssh key` komutunu çalıştır. İlk seferde bir tane oluşturur.

Anahtar, parola veya istem olmadan çalışır ve dosyası başka herhangi bir makinede işe yaramaz, bu yüzden kopyalanıp başka yerde kullanılamaz. Bu bilgisayarda senin adına çalışan bir program, çalışırken onu yine de kullanabilir. TPM anahtarları Ed25519 değil ECDSA'dır; GitHub ve OpenSSH bunları kabul eder.

Apple Silicon Mac gibi TPM'si olmayan bir bilgisayar Omarchy'den anahtar almaz. Parolalı kendi anahtarını getir.

Anahtarı bilgisayarların arasında kullanmak için, SSH menüsünde Publish ve Revoke seçeneklerini göstermek üzere `gh auth login` ile oturum aç.

1. Her bilgisayarda _Setup > Security > SSH > Publish SSH Key to GitHub_ seçeneğini seç veya `omarchy security ssh publish` komutunu çalıştır. Henüz yoksa anahtarı oluşturur, kopyalar ve eklemen için GitHub sayfasını açar. Bilgisayarın adıyla başlıklandır, böylece ayırt edebilirsin. SSH üzerinden `git push` yapmanı sağlayan da budur.
2. Oturum açmak istediğin bir bilgisayarda _Setup > Security > SSH > Allow SSH Logins_ seçeneğini seç ve anahtarlarını GitHub'dan almayı seç.
3. Bir bilgisayar eklediğinde veya emekliye ayırdığında, oturum açtığın bilgisayarlarda _Setup > Security > SSH > Sync SSH Keys from GitHub_ seçeneğini seç (veya `omarchy security ssh sync` komutunu çalıştır). O zamandan beri yayımlanan anahtarları ekler ve GitHub'dan sildiklerini kaldırır. Elle eklediğin anahtarlara dokunulmaz. Her hesap, GitHub hesap ID'sine sabitlenir, bu yüzden başka biri kullanıcı adını ele geçirirse sync, onun anahtarlarını içeri almak yerine reddeder. Kendi hesabını yeniden adlandırdıktan sonra yeni adı senkronize et.

Bir bilgisayarı emekliye ayırmak veya kaybettiğin birinin erişimini kesmek için _Setup > Security > SSH > Revoke SSH Key on GitHub_ seçeneğini seç (veya `omarchy security ssh revoke` komutunu çalıştır). GitHub'daki anahtarlarının sayfasını açar ve bu bilgisayarın parmak izini gösterir, böylece doğru olanı silebilirsin, ardından 3. adımdaki gibi senkronize et. GitHub hesabındaki son anahtarı silersen sync, seni dışarıda bırakmak yerine reddeder, bu yüzden `~/.ssh/authorized_keys` dosyasındaki `github:` satırını elle kaldır.

Senkronize edilen bir hesaptaki her anahtarın zaten yerel SSH kısıtlamaları varsa sync, GitHub hesap ID'sini `~/.ssh/authorized_keys` içinde bir `# omarchy-ssh-sync` yorumuna kaydeder. Kısıtlanmış anahtarlarını korurken senkronizasyonu durdurmak için o yorumu kaldır.

GitHub, kendisiyle bir yıldır kullanılmayan anahtarları kaldırır. Yalnızca diğer bilgisayarlarına oturum açan bir bilgisayar bu şekilde düşer ve bir sonraki senkronizasyon onun erişimini kaldırır.

## SSH agent

TPM'li bir bilgisayarda Omarchy, kutusundan çıktığı haliyle bir SSH agent çalıştırır: bu bilgisayarın anahtarını tutan TPM agent. `ssh-add` ile eklediğin diğer anahtarlar, onun arkasındaki OpenSSH'nin kendi agent'ına gider, böylece tek bir agent ikisine de hizmet verir ve bir anahtarın parolasını oturum başına bir kez yazarsın.

Daha önce eski gcr agent'ını kurduysan Omarchy ona dokunmadı. Taşınmak için _Setup > Security > SSH > Switch SSH to TPM_ seçeneğini seç, ardından oturumu kapatıp yeniden aç. Bu bilgisayarın anahtarını oluşturur ve `~/.ssh/config`, ssh'yi gcr'ye gönderiyorsa o satırı TPM agent'ına yönlendirir ve eski dosyayı `~/.ssh/config.bak` olarak korur. gcr'nin anahtarlığından kilidini açtığı bir anahtarın kilidini açmak için her oturum açıştan sonra `ssh-add path/to/private-key` komutunu çalıştır.

SSH için 1Password kullanıyorsan `~/.ssh/config` içindeki `IdentityAgent` satırı, ssh'yi bu bilgisayarın anahtarının ötesine gönderir ve `omarchy security ssh key` bunu söyler. TPM anahtarını kullanmak için o satırı kaldır veya ikisini de tut: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf`, TPM agent'ının 1Password anahtarlarına da nasıl ulaşacağını gösterir.

## Güvenlik duvarı

Güvenlik duvarı varsayılan olarak açıktır ve birkaç istisna dışında gelen tüm trafiği engeller:

| İzin verilen gelen | Neden |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) dosya paylaşımı |
| Multicast DNS (port 5353) | Yazıcıların ve ağındaki diğer cihazların birbirini bulmasını sağlar. Bilgisayarının adını da orada duyurur. |
| Ping, DHCP ve UPnP keşfi | Yönlendiricinden adres almak da dahil olmak üzere UFW'nin standart izinleri |
| Docker konteynerlerinden DNS sorguları | Yalnızca Docker köprü adresinde (172.17.0.1), bilgisayarın kendi çözümleyicisinde, Docker'ın konteynerlerine verdiği özel adres aralıklarından kabul edilir |

Açık olmasını bekleyebileceğin iki şey daha kilitli:

- **SSH kapalı**, sen _Setup > Security > SSH > Allow SSH Logins_ yoluyla açana kadar; bu, SSH anahtarını yetkilendirir, parolalı oturum açmaları kapatır ve ancak ondan sonra 22 numaralı portu açar (kaba kuvvete karşı hız sınırlı). Aynı menüdeki _Stop SSH Logins_, onu yeniden kapatır.
- **Docker yanlışlıkla dünyaya port açamaz.** Omarchy, konteynerlerinin açığa çıkmasını engellemek için [ufw-docker](https://github.com/chaifeng/ufw-docker) kurulumunu kullanır.

## Yazılımının nereden geldiği

Varsayılan olarak Omarchy yalnızca Arch'ın kendi core/extra/multilib depolarındaki (ARM makinelerde Arch Linux ARM'ın) ve kendi Omarchy Package Repository'sindeki paketlere güvenir. AUR'dan yazılım kurabilirsin ama temel kurulum kurmaz. Üçüncü taraf tarayıcılar gibi yalnızca birkaç isteğe bağlı kurulum, AUR'dan çeker.

Omarchy'nin dağıtım altyapısı (ISO'lar, Omarchy paketleri, Arch aynası) Cloudflare'in CDN'sinde, onun DDoS korumasının arkasında barındırılır, bu da onu kullanılabilir tutar. Her şey imzalıdır, bkz. [imzalama anahtarları](#signing-keys).

## Zaten kullandığın bir makineyi devretme

Makineni başkasına devrediyorsan yeniden kurman gerekmez. Omarchy menüsünde _Remove > Factory Reset_ işlemini çalıştır, onaylamak için `reset` yaz, istenirse sürücü şifreleme parolanı gir ve yeniden başlat.

Bu, her kullanıcı hesabını ve `/home` içindeki her şeyi siler, kurulumdan beri yaptığın tüm paketleri ve sistem değişikliklerini atar ve makinenin kimliğini temizler: ağ bağlantıları, host anahtarları ve hepsi. Geri gelen, ilk önyüklemedeki kurulum sihirbazıdır; yeni sahibinin kendi adını ve sürücü şifreliyse kilidini de açan bir parolayı girmesi için hazırdır.

Önceden bilmen gereken üç şey:

- Kurulum programının aldığı temel [anlık görüntüyü](48-system-snapshots.md) geri yükleyerek çalışır, bu yüzden yalnızca Omarchy ISO'sundan kurulan makinelerde kullanılabilir.
- Fabrika sıfırlaması güvenli bir silme değildir. Şifrelenmemiş bir sürücüde dosyalarını siler, şifrelenmiş bir sürücüde ise orada olanı yeniden şifrelemeden parolayı değiştirir. Veriler hassassa, yeniden kurup makineyi teslim etmeden önce sürücü üreticisinin güvenli silme prosedürünü kullan.
- Secure Boot'u açtıysan sıfırlamadan önce [kapat](#turn-off-secure-boot). Secure Boot için systemd-boot'a taşınmış bir makine orijinal önyükleyicisine geri döner, bu yüzden sonraki sahibi Secure Boot'u baştan kurar.

## İmzalama Anahtarları

Her Omarchy ISO'su ve paketi imzalıdır, böylece indirdiğinin Omarchy'nin yayımladığı olduğunu kontrol edebilirsin. Tüm ISO imzaları ve Omarchy depo paketleri için genel anahtar `40DFB630FF42BCFFB047046CF0134EE680CAC571` şeklindedir ([openpgp.org'da doğrula](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). `omarchy/omarchy-keyring` paketi de onu içerir ve gelecekteki bir anahtar değişikliğinin makineye ulaşma yoludur.

Herhangi bir ISO sürümünün imzasını, URL'sine `.sig` ekleyerek bulabilirsin, örneğin `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` veya `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Çin sürümünün ISO'ları bunun yerine `omarchy-cn` ile başlar, örneğin `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot, bilgisayarının önyükleyiciyi (Omarchy'yi başlatan küçük programı) ve kernel'i başlatmadan önce imzalı olduklarını kontrol etmesini sağlar, böylece kurcalanmış hiçbir şey önyükleme sırasında yüklenemez. Günlük kullanım için buna ihtiyacın yok ama bazı oyunların var, örneğin [Fortnite](23-gaming.md#fortnite).

Çoğu Intel ve AMD PC'de ve TPM 2.0, ARM SMMU ve imzalı ARM64 kernel'i (`linux-omarchy-efi-signed`, desteklenen Snapdragon dizüstü bilgisayarlar gibi) olan UEFI ARM64 makinelerde çalışır. Mac'lerde, Raspberry Pi'da, Steam Deck'te, HP ZBook Ultra G3a 16'da veya TPM 2.0 ya da UEFI Secure Boot anahtar yönetimi olmayan ARM makinelerde kullanılamaz. ZBook, Secure Boot ile çakışan bir uyku geçici çözümüne ihtiyaç duyar.

Kurmanın en kolay yolu, Omarchy menüsündeki (`Super + Space`) _Setup > Security > Secure Boot_ seçeneğidir; kurulum boyunca sana rehberlik eder ve her yeniden başlatmadan sonra yeniden açılır. O menü öğesi orada değilse, Secure Boot bu kurulumda kullanılamaz. Aşağıdaki adımlar aynı şeyin elle yapılmasıdır. MSI kartlarda ayrıca [Secure Boot'u aç](#turn-on-secure-boot) içindeki 4. adımda firmware ön ayarını kontrol et.

Birkaç adım UEFI ayarlarında, eskiden BIOS olarak adlandırılan firmware kurulum ekranında gerçekleşir. `systemctl reboot --firmware-setup` doğrudan oraya yeniden başlatır.

### Başlamadan önce

Nelerden vazgeçtiğini bil:

- Secure Boot açıkken hazırda bekletme çalışmaz.
- Bazı eski anlık görüntüler geri yüklenemez.

Ardından bunların her birini kontrol et:

- **BitLocker'lı Windows mu var?** UEFI ayarlarında herhangi bir şeyi değiştirmeden önce [BitLocker'ı askıya al](#windows-and-bitlocker).
- **Güncel misin?** `omarchy update` komutunu çalıştır ve isterse yeniden başlat.
- **TPM 2.0 ve IOMMU açık mı?** UEFI ayarlarında, bilgisayarındaki güvenlik çipi olan **TPM 2.0**'yi (genellikle Intel PTT veya AMD fTPM olarak adlandırılır) ve cihazların bellekte neye ulaşabileceğini sınırlayan **IOMMU**'yu (Intel VT-d veya AMD-Vi) aç.
- **Secure Boot anahtarlarını temizleyebilir misin?** UEFI ayarlarının buna izin vermesi gerekir. Birçok Razer Blade gibi bazı dizüstü bilgisayarlar izin vermez ve henüz Secure Boot kullanamaz.
- **MBR diskle hâlâ Limine'da mısın?** Omarchy, Secure Boot için systemd-boot'a geçmeden önce, EFI sistem bölümünü tutan disk GPT kullanmalıdır. Geçiş, MBR (`dos`) bulursa değişiklik yapmadan durur.
- **Hangi önyükleyici?** `omarchy boot backend` komutunu çalıştır. `limine` diyorsa, aşağıdaki adımlar yerine menüyü kullanman gerekir, çünkü önce bilgisayarını Secure Boot'un ihtiyaç duyduğu önyükleyici olan systemd-boot'a taşır. Bu iki yeniden başlatma alır ve geri alınamaz. Taşıma eski anlık görüntülerini siler ve Windows önyükleme menüsünden düşebilir, bu yüzden başlamadan önce bilgisayarının kendi önyükleme menüsünün Windows'u başlatabildiğinden emin ol.

### Secure Boot'u aç

1. Bilgisayarının hazır olup olmadığını kontrol et.

   ```bash
   sudo omarchy boot secure --check
   ```

   Hiçbir şey yazdırmazsa hazırsın. Bir sorun bildirirse düzelt (bkz. [Sorun giderme](#troubleshooting)) ve kontrolü yeniden çalıştır.

2. Omarchy Secure Boot'u zaten kurduysan ve anahtarlarını koruduysan veya anahtarlarını `sbctl` ile yönetiyorsan 3. adıma atla. Başka özel Secure Boot anahtarlarına güveniyorsan burada dur ve o anahtarları yöneten kişiyle kontrol et. Bunları temizlemek başka bir işletim sisteminin önyüklenmesini durdurabilir. Aksi takdirde `systemctl reboot --firmware-setup` ile UEFI ayarlarına yeniden başlat, aşağıdaki tabloda gösterildiği gibi tüm Secure Boot anahtarlarını temizle, ardından kaydet ve çık.

3. Omarchy'ye geri dönünce Secure Boot anahtarlarını kaydet:

   ```bash
   sudo omarchy boot secure enable
   ```

   Snapdragon X2 HP OmniBook Ultra 14'te, `systemctl reboot --firmware-setup` ile doğrudan UEFI ayarlarına yeniden başlat ve Omarchy'yi önyüklemeden önce **Secure Boot**'u **Enabled** olarak ayarla. **Clear All Secure Boot Keys** işleminden hemen sonraki ilk önyüklemede, HP firmware'i yeni kaydedilen anahtarları bir kez silebilir (doğrudan UEFI'ye girerken bile); UEFI hâlâ **Platform Key: Not Enrolled** gösteriyorsa, kaydetmeden çık, bir kez daha kaydet, ardından UEFI'de **Secure Boot**'u etkinleştir. Diğer modellerde normal şekilde yeniden başlat.

4. Çoğu bilgisayar Secure Boot'u bundan sonra kendiliğinden açar. Seninki açmazsa UEFI ayarlarında aç. ASUS kartlarda ayrıca **OS Type**'ı **Windows UEFI Mode** olarak ayarla.

   MSI kartlarda, UEFI ayarlarında **Secure Boot Preset** seçeneği varsa, Secure Boot otomatik olarak açılmış olsa bile **Maximum Security** olarak ayarlandığından emin ol. BitLocker'ı askıya aldıysan, devam ettirmeden önce bunu yap. **Hardware/OS Compatibility** ön ayarı, imza kontrollerinde başarısız olan önyükleme bileşenlerine izin verebilir.

5. Çalıştığını kontrol et. Her satır `PASS` demeli:

   ```bash
   sudo omarchy boot secure status
   ```

6. BitLocker'ı askıya aldıysan Windows'a önyükle ve [yeniden aç](#windows-and-bitlocker).

### Secure Boot anahtarlarını temizleme

**Tüm** anahtarları temizleyen seçeneği seç. **Restore Factory Keys**, **Reset All Keys** veya **Reset BIOS Defaults** seçeneklerini seçme. Menü adları modeller arasında değişir, bu yüzden bulamazsan bilgisayarının kılavuzuna bak.

| Marka | Nerede bulunur |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: **Custom Mode**'u etkinleştir, ardından **Delete All Keys**. Custom Mode'u açık bırak. InsydeH2O _Security_ menüsü olan modellerde (XPS 13 DX13260 gibi), **Secure Boot**'u **Enabled**, **Select Secure Mode**'u **Audit Mode** olarak ayarla, ardından _Expert Key Management_ altında **Custom Mode**'u etkinleştir ve **Delete all Keys**'i **YES** olarak ayarla; yeniden başlatmada gösterilen onay kodunu kabul et. Bkz. [Sorun giderme](#troubleshooting). Sonrasında başlangıçta ekran siyah kalırsa, grafik kartlı bir masaüstünde monitörü bunun yerine anakarta tak. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Bazı modellerde **Reset to Setup Mode** hepsini temizlemez. |
| **ASUS** | _Boot > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarla, ardından _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarla, **Provision Factory Default Keys**'i kapat, ardından _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarla, ardından _Key Management > Reset to Setup Mode_. **Reset without saving** teklif ederse hayır de. |
| **ASRock** | _Security > Secure Boot_: **Secure Boot Mode**'u **Custom** olarak ayarla, ardından _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (veya OmniBook'ta _Boot Options_): **Clear All Secure Boot Keys**, ardından yeniden başlattığında onayla. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. **Enforce Secure Boot**'u açık bırak. |

### Windows ve BitLocker

BitLocker, Windows'un disk şifrelemesidir ve önyükleme kurulumu değiştiğinde kurtarma anahtarını isteyebilir. Bu yüzden Windows'u BitLocker ile de kullanıyorsan, Secure Boot'u kurarken onu askıya al. (Burada askıya almak yeterli. Omarchy'yi Windows'un yanına kurmak farklı: onun için BitLocker'ın [tamamen kapatılması](04-dual-boot-install.md#bitlocker) gerekir.)

Önce 48 basamaklı kurtarma anahtarını bu bilgisayardan başka bir yere kaydet. Ardından, herhangi bir UEFI ayarını değiştirmeden önce, Windows'ta yönetici olarak bir terminal aç ve şunu çalıştır:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

BitLocker'ı yeniden açmaya hazır olduğunda, Windows'u bilgisayarının kendi önyükleme menüsünden başlat ve bunu bir yönetici terminalinde çalıştır.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot'u kapat

1. Windows'u BitLocker ile kullanıyorsan önce [askıya al](#windows-and-bitlocker).
2. `systemctl reboot --firmware-setup` ile UEFI ayarlarına yeniden başlat ve **Secure Boot**'u **Disabled** olarak ayarla.
3. Omarchy'ye geri dönünce şunu çalıştır:

   ```bash
   sudo omarchy boot secure disable
   ```

4. BitLocker'ı askıya aldıysan Windows'a önyükle ve [yeniden aç](#windows-and-bitlocker).

### Sorun giderme

| Sorun | Çözüm |
|---|---|
| Kontrol DKMS modüllerinden bahsediyor | DKMS modülleri bilgisayarının kendisinin derlediği sürücülerdir ve Secure Boot bunları yükleyemez. Adını verdiği `-dkms` paketini ve `/var/lib/dkms` içindeki artık klasörünü kaldır veya Omarchy'nin imzalı sürümüyle değiştir, örneğin `nvidia-open-dkms` için `linux-omarchy-nvidia-open` gibi. Xbox denetleyicileri için `omarchy install gaming xbox-controllers` komutunu çalıştır. İmzalı sürücüler, `linux-omarchy`'nin tek kernel'in olmasını ve güncellemelerden geri tutulmamasını gerektirir. |
| TPM 2.0 eksik | UEFI ayarlarında **TPM 2.0**'yi (Intel PTT veya AMD fTPM) aç. Bir PCR bank ayarı varsa **SHA-256**'yı seç. |
| IOMMU kullanılamıyor | UEFI ayarlarında **Intel VT-d** veya **AMD-Vi**'yi aç. |
| `iommu.passthrough=0 missing or overridden` | `sudo omarchy boot rebuild` komutunu çalıştır ve yeniden başlat. |
| Kaydetme sırasında `immutable` anahtar hatası | Firmware'in yalnızca bir anahtarı temizlemiş olabilir. Yeni anahtarlarla kuruyorsan, **tüm** Secure Boot anahtarlarını temizleyen seçeneği kullan. |
| Kurulum anahtarları temizlemeni istemeye devam ediyor veya UEFI yalnızca **Audit Mode** sunuyor | Etkilenen Dell firmware'inde tüm Secure Boot anahtarlarını temizle ve UEFI'de **Audit Mode**'u seç. XPS 13 DX13260 InsydeH2O firmware'inde (_Security_ sekmesi), **Secure Boot**'u **Enabled**, **Select Secure Mode**'u **Audit Mode** olarak ayarla, ardından _Expert Key Management_ altında **Custom Mode**'u **Enabled** ve **Delete all Keys**'i **YES** olarak ayarla ve yeniden başlatmada gösterilen onay kodunu kabul et. Firmware Audit Mode'dayken Secure Boot zorlaması kapalı kalır. Omarchy'yi önyükle ve _Setup > Security > Secure Boot_ seçeneğini aç. Teklif edilirse **Re-enroll Secure Boot keys** seçeneğini seç, ardından **Enable Secure Boot now?** sorusunu onayla ve sihirbazın yeniden başlatma talimatlarını izle. |
| Yeniden başlatmadan sonra `SecureBoot=0` | UEFI ayarlarında **Secure Boot**'u aç. ASUS kartlarda ayrıca **OS Type**'ı **Windows UEFI Mode** olarak ayarla. |
| `extra signature` hatası | `sbctl sign` gibi başka bir araç Omarchy'nin önyükleme dosyalarını yeniden imzaladı. `sudo omarchy boot secure status` komutunu çalıştır ve `sbctl tracking` satırında listelenen her yol için `sudo sbctl remove-file <path>` kullan. Hata kernel'i adlandırıyorsa `sudo pacman -S linux-omarchy` ile yeniden kur. Yükleyiciyi adlandırıyorsa `sudo pacman -S systemd-boot-omarchy-signed` komutunu çalıştır. Ardından `sudo omarchy boot rebuild` komutunu çalıştır. Omarchy dosyalarında `sbctl sign` kullanma. |
| Fabrika sıfırlaması veya anlık görüntü geri yükleme çalışmayı reddediyor | Önce [Secure Boot'u kapat](#turn-off-secure-boot). |
