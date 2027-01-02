# Unattended Installs

This chapter is for people who install Omarchy on many machines or virtual machines (VMs) and don't want to answer the installer's questions each time. If you're installing your own computer, you can skip it.

The Omarchy ISO can install itself with nobody at the keyboard. You give it its answers as a few files on a small second drive. If the installer finds a second drive labeled `cidata` carrying those files, it copies them off, skips the setup wizard entirely, and reboots into the finished system on its own. There's no special ISO build and no extra boot menu entry: with no such drive attached, nothing changes and you get the normal wizard.

This makes Omarchy great as a base image for disposable dev environments: create a VM in Proxmox or with Packer, boot it, type the disk password once it restarts, SSH in. The `cidata` label isn't Omarchy's invention. It's the one cloud-init, the standard tool for configuring cloud machines, uses for its `NoCloud` drives, so all the common virtualization tooling already knows how to attach such a drive.

## The configuration files

The files are exactly what the installer's own wizard writes, so the easiest way to get a starting set is to run one interactive install (in a VM, say) and copy what it wrote into `/root`:

| File | Required | Purpose |
|------|----------|---------|
| `user_configuration.json` | Yes | Disk, hostname, timezone, keyboard |
| `user_credentials.json` | Yes, unless using `defer-provisioning` | Username and password hash, and the disk encryption password |
| `defer-provisioning` | Alternative to credentials | Empty file that defers user setup to first boot. When both files are present, the installer uses only the disk encryption password from `user_credentials.json`. |
| `authorized_keys` | No | SSH public keys, one per line |
| `tailscale_authkey` | No | Tailscale auth key for joining your tailnet (your private Tailscale network) on first boot |

A few details on filling them in:

- Generate the password hash for `user_credentials.json` with `openssl passwd -6 "yourpassword"`.
- The disk encryption password goes at the top level of `user_credentials.json` as `encryption_password`. That's where the installer reads it, not from the `disk_encryption` block in `user_configuration.json`. Without it, unless provisioning is deferred, the install stops before it touches a disk.
- The name and email for git commits aren't part of the install. Set them once the machine is up, over SSH for example, with `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Because it holds the disk password, treat the cidata drive as the secret it is.

### Installing with no owner yet

You can also drop in an empty file named `defer-provisioning` in place of `user_credentials.json`. That runs the same [prepare-for-another-owner install](02-getting-started.md) you can trigger interactively: the machine installs with no personal details, and whoever boots it first picks their keyboard and creates their user. That's the mode for imaging rigs, where the drive shouldn't carry anyone's credentials at all.

## SSH access

When `authorized_keys` is present, the install sets the keys up as the user's `~/.ssh/authorized_keys`, enables `sshd` (the service that accepts SSH logins), and opens the firewall for it. A stock Omarchy install ships with that service disabled and the port closed, so an unattended machine would otherwise be unreachable. The install only adds your keys. It doesn't loosen any of the SSH daemon's other authentication settings.

When `tailscale_authkey` is present, the machine joins your tailnet on first boot instead: Tailscale is installed from the ISO's bundled packages, the firewall allows the tailnet interface, and a background job runs the join as soon as the machine actually has network, retrying until it succeeds. Use a reusable, pre-authorized key so one drive image can serve many machines.

## Building the cidata drive

Any filesystem with the right label works. A tiny ISO is the easy way. Put `user_configuration.json`, at least one of `user_credentials.json` and `defer-provisioning`, and any optional files you want to include in your working directory.

```bash
(
  if [[ ! -f user_configuration.json || ( ! -f user_credentials.json && ! -f defer-provisioning ) ]]; then
    printf '%s\n' 'Provide user_configuration.json and at least one of user_credentials.json and defer-provisioning.' >&2
    exit 1
  fi

  files=(user_configuration.json)
  for file in user_credentials.json defer-provisioning authorized_keys tailscale_authkey; do
    if [[ -f $file ]]; then
      files+=("$file")
    fi
  done
  genisoimage -output cidata.iso -volid cidata -joliet -rock -f "${files[@]}"
)
```

Then attach it to the VM alongside the Omarchy ISO. Here's a full Proxmox example:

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

The boot order lists the disk first on purpose: the empty disk falls through to the ISO on the first boot, and the installed system boots from disk ever after.

## The disk password at boot

Every install is encrypted, so unattended installs aren't fully unattended: someone still has to type the disk password at every boot.

- A machine that must boot with nobody there can turn on [Passwordless login](49-security.md#passwordless-login) after its first boot.
- With `defer-provisioning`, the first boot unlocks itself for setup, and the password chosen there unlocks the drive from then on.
