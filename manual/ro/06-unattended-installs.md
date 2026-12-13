# Instalări nesupravegheate

Acest capitol este pentru cei care instalează Omarchy pe multe mașini sau mașini virtuale (VM) și nu vor să răspundă de fiecare dată la întrebările programului de instalare. Dacă îți instalezi propriul computer, poți să-l sari.

ISO-ul Omarchy se poate instala singur, fără nimeni la tastatură. Îi dai răspunsurile sub forma câtorva fișiere pe o a doua unitate mică. Dacă programul de instalare găsește o a doua unitate etichetată `cidata` care conține acele fișiere, le copiază de pe ea, sare complet peste asistentul de configurare și repornește singur în sistemul finit. Nu există nicio versiune specială a ISO-ului și nicio intrare suplimentară în meniul de pornire: fără o astfel de unitate atașată, nu se schimbă nimic și primești asistentul normal.

Asta face din Omarchy o imagine de bază excelentă pentru medii de dezvoltare de unică folosință: creezi un VM în Proxmox sau cu Packer, îl pornești, tastezi parola discului după ce repornește, intri prin SSH. Eticheta `cidata` nu este o invenție Omarchy. Este cea pe care o folosește cloud-init, instrumentul standard pentru configurarea mașinilor din cloud, pentru unitățile sale `NoCloud`, așa că toate instrumentele comune de virtualizare știu deja cum să atașeze o astfel de unitate.

## Fișierele de configurare

Fișierele sunt exact cele pe care le scrie asistentul programului de instalare, așa că cel mai ușor mod de a obține un set de pornire este să faci o instalare interactivă (într-un VM, de exemplu) și să copiezi ce a scris în `/root`:

| Fișier | Obligatoriu | Scop |
|------|----------|---------|
| `user_configuration.json` | Da | Disc, nume de gazdă, fus orar, tastatură |
| `user_credentials.json` | Da | Nume de utilizator și hash al parolei, plus parola de criptare a discului |
| `authorized_keys` | Nu | Chei publice SSH, câte una pe linie |
| `tailscale_authkey` | Nu | Cheie de autentificare Tailscale pentru alăturarea la tailnet-ul tău (rețeaua ta privată Tailscale) la prima pornire |

Câteva detalii despre completarea lor:

- Generează hash-ul parolei pentru `user_credentials.json` cu `openssl passwd -6 "yourpassword"`.
- Parola de criptare a discului se pune la nivelul superior al `user_credentials.json`, ca `encryption_password`. De acolo o citește programul de instalare, nu din blocul `disk_encryption` din `user_configuration.json`. Fără ea, cu excepția cazului în care aprovizionarea este amânată, instalarea se oprește înainte să atingă vreun disc.
- Numele și adresa de e-mail pentru commit-urile git nu fac parte din instalare. Setează-le după ce mașina este pornită, prin SSH de exemplu, cu `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Pentru că ține parola discului, tratează unitatea cidata ca pe secretul care este.

### Instalare fără proprietar încă

Poți pune și un fișier gol numit `defer-provisioning` în locul lui `user_credentials.json`. Asta rulează aceeași [instalare pregătită pentru alt proprietar](02-getting-started.md) pe care o poți declanșa interactiv: mașina se instalează fără detalii personale, iar cine o pornește primul își alege tastatura și își creează utilizatorul. Acesta este modul pentru echipamentele de creare a imaginilor, unde unitatea nu ar trebui să conțină credențialele nimănui.

## Acces SSH

Când `authorized_keys` este prezent, instalarea configurează cheile ca `~/.ssh/authorized_keys` al utilizatorului, activează `sshd` (serviciul care acceptă autentificările SSH) și deschide firewall-ul pentru el. O instalare Omarchy standard vine cu acel serviciu dezactivat și portul închis, așa că o mașină nesupravegheată ar fi altfel inaccesibilă. Instalarea adaugă doar cheile tale. Nu slăbește niciuna dintre celelalte setări de autentificare ale demonului SSH.

Când `tailscale_authkey` este prezent, mașina se alătură în schimb tailnet-ului tău la prima pornire: Tailscale se instalează din pachetele incluse în ISO, firewall-ul permite interfața tailnet, iar o sarcină în fundal rulează alăturarea imediat ce mașina are efectiv rețea, reîncercând până reușește. Folosește o cheie reutilizabilă și preautorizată, ca o singură imagine de unitate să poată servi multe mașini.

## Construirea unității cidata

Orice sistem de fișiere cu eticheta potrivită funcționează. Un ISO mic este calea ușoară:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Apoi atașează-l la VM alături de ISO-ul Omarchy. Iată un exemplu complet pentru Proxmox:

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

Ordinea de pornire pune discul primul intenționat: la prima pornire, discul gol cedează locul ISO-ului, iar după aceea sistemul instalat pornește mereu de pe disc.

## Parola discului la pornire

Fiecare instalare este criptată, așa că instalările nesupravegheate nu sunt complet nesupravegheate: cineva tot trebuie să tasteze parola discului la fiecare pornire.

- O mașină care trebuie să pornească fără nimeni acolo poate activa [autentificarea fără parolă](49-security.md#passwordless-login) după prima ei pornire.
- Cu `defer-provisioning`, prima pornire se deblochează singură pentru configurare, iar parola aleasă acolo deblochează unitatea de atunci înainte.
