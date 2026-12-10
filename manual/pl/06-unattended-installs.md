# Instalacje nienadzorowane

Ten rozdział jest dla osób, które instalują Omarchy na wielu maszynach lub maszynach wirtualnych (VM) i nie chcą za każdym razem odpowiadać na pytania instalatora. Jeśli instalujesz własny komputer, możesz go pominąć.

ISO Omarchy może zainstalować się samo, bez nikogo przy klawiaturze. Podajesz mu odpowiedzi jako kilka plików na małym drugim dysku. Jeśli instalator znajdzie drugi dysk oznaczony etykietą `cidata`, na którym znajdują się te pliki, kopiuje je, całkowicie pomija kreatora konfiguracji i samodzielnie ponownie uruchamia się do gotowego systemu. Nie ma żadnego specjalnego wydania ISO ani dodatkowej pozycji w menu rozruchowym: bez podłączonego takiego dysku nic się nie zmienia i otrzymujesz normalny kreator.

Dzięki temu Omarchy świetnie sprawdza się jako obraz bazowy dla jednorazowych środowisk deweloperskich: tworzysz VM w Proxmox lub za pomocą Packer, uruchamiasz ją, wpisujesz hasło dysku po jej ponownym uruchomieniu i łączysz się przez SSH. Etykieta `cidata` nie jest wynalazkiem Omarchy. To ta, której cloud-init, standardowe narzędzie do konfigurowania maszyn w chmurze, używa dla swoich dysków `NoCloud`, więc wszystkie powszechnie stosowane narzędzia do wirtualizacji już wiedzą, jak podłączyć taki dysk.

## Pliki konfiguracyjne

Pliki te są dokładnie tym, co zapisuje własny kreator instalatora, więc najłatwiejszym sposobem na uzyskanie zestawu startowego jest przeprowadzenie jednej interaktywnej instalacji (na przykład w VM) i skopiowanie tego, co zapisał w `/root`:

| Plik | Wymagany | Przeznaczenie |
|------|----------|---------|
| `user_configuration.json` | Tak | Dysk, nazwa hosta, strefa czasowa, klawiatura |
| `user_credentials.json` | Tak | Nazwa użytkownika i hash hasła oraz hasło szyfrowania dysku |
| `authorized_keys` | Nie | Klucze publiczne SSH, jeden w wierszu |
| `tailscale_authkey` | Nie | Klucz uwierzytelniający Tailscale umożliwiający dołączenie do Twojego tailnetu (Twojej prywatnej sieci Tailscale) przy pierwszym uruchomieniu |

Kilka szczegółów dotyczących ich wypełniania:

- Wygeneruj hash hasła dla `user_credentials.json` za pomocą `openssl passwd -6 "yourpassword"`.
- Hasło szyfrowania dysku znajduje się na najwyższym poziomie `user_credentials.json` jako `encryption_password`. To stamtąd instalator je odczytuje, a nie z bloku `disk_encryption` w `user_configuration.json`. Bez niego instalacja zatrzyma się przed dotknięciem dysku, chyba że przydzielanie właściciela jest odroczone.
- Nazwa i adres e-mail do commitów git nie są częścią instalacji. Ustaw je po uruchomieniu maszyny, na przykład przez SSH, za pomocą `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Ponieważ zawiera hasło dysku, traktuj dysk cidata jak sekret, którym jest.

### Instalacja bez właściciela na razie

Zamiast `user_credentials.json` możesz również umieścić pusty plik o nazwie `defer-provisioning`. Uruchamia to tę samą [instalację z przygotowaniem dla innego właściciela](02-getting-started.md), którą możesz wywołać interaktywnie: maszyna instaluje się bez żadnych danych osobowych, a osoba, która uruchomi ją jako pierwsza, wybiera swoją klawiaturę i tworzy swoje konto użytkownika. To tryb przeznaczony dla stanowisk do tworzenia obrazów, w których dysk nie powinien zawierać niczyich danych logowania.

## Dostęp przez SSH

Gdy obecny jest plik `authorized_keys`, instalacja konfiguruje klucze jako `~/.ssh/authorized_keys` użytkownika, włącza `sshd` (usługę przyjmującą logowania SSH) i otwiera dla niej zaporę sieciową. W standardowej instalacji Omarchy usługa ta jest domyślnie wyłączona, a port zamknięty, więc maszyna zainstalowana bez nadzoru byłaby w przeciwnym razie nieosiągalna. Instalacja jedynie dodaje Twoje klucze. Nie osłabia żadnych innych ustawień uwierzytelniania demona SSH.

Gdy obecny jest plik `tailscale_authkey`, maszyna zamiast tego dołącza do Twojego tailnetu przy pierwszym uruchomieniu: Tailscale jest instalowany z pakietów dołączonych do ISO, zapora sieciowa zezwala na interfejs tailnetu, a zadanie w tle przeprowadza dołączanie, gdy tylko maszyna faktycznie uzyska dostęp do sieci, ponawiając próby aż do skutku. Użyj klucza wielokrotnego użytku, wstępnie autoryzowanego, aby jeden obraz dysku mógł obsługiwać wiele maszyn.

## Tworzenie dysku cidata

Działa każdy system plików z właściwą etykietą. Małe ISO to łatwy sposób:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Następnie podłącz je do VM obok ISO Omarchy. Oto kompletny przykład dla Proxmox:

```bash
qm create 101 --name my-omarchy \
  --bios ovmf --machine q35 --cpu host --cores 4 --memory 8192 \
  --ostype l26 --scsihw virtio-scsi-single \
  --efidisk0 local-lvm:0,efitype=4m,pre-enrolled-keys=0 \
  --scsi0 local-lvm:40,discard=on,iothread=1 \
  --net0 virtio,bridge=vmbr0 --vga virtio --serial0 socket \
  --ide2 local:iso/omarchy.iso,media=cdrom \
  --ide3 local:iso/cidata.iso,media=cdrom \
  --boot order='scsi0;ide2'

qm start 101
```

Kolejność rozruchu celowo umieszcza dysk na pierwszym miejscu: pusty dysk przy pierwszym uruchomieniu przechodzi dalej do ISO, a zainstalowany system od tej pory zawsze uruchamia się z dysku.

## Hasło dysku przy uruchamianiu

Każda instalacja jest zaszyfrowana, więc instalacje nienadzorowane nie są w pełni nienadzorowane: ktoś nadal musi wpisywać hasło dysku przy każdym uruchomieniu.

- Maszyna, która musi uruchamiać się bez niczyjej obecności, może po pierwszym uruchomieniu włączyć [Logowanie bez hasła](49-security.md#passwordless-login).
- W przypadku `defer-provisioning` pierwsze uruchomienie odblokowuje się samo na potrzeby konfiguracji, a wybrane tam hasło od tego momentu odblokowuje dysk.
