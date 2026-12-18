# Commercial Apps & Services

Omarchy is mostly focused on providing free, open source software, but it's not religious about it. Sometimes the best solution is a commercial offering, and that's just fine. Here are some of the options Omarchy provides an easy installation for. Most are under _Install > Service_ in the Omarchy menu (`Super + Space`).

## 1Password

Keeping your passwords in a password manager is a best practice. Doubly so if you're working with a team. And [1Password](https://1password.com/) is a great solution, which also comes with a command line tool for integrating key lookups in scripts.

You start 1Password with `Super + Shift + /`. If it isn't installed yet, that hotkey kicks off the installation first (you can also use _Install > Service > 1Password_ from the Omarchy menu). The installer also brings the 1Password command line tool and sets up the 1Password extension for Chrome and Chromium; restart your browser to load it.

## Bitwarden

[Bitwarden](https://bitwarden.com/) is the open source alternative in the password manager space, with a free tier that covers most personal use. Install it with _Install > Service > Bitwarden_ from the Omarchy menu, which brings along the Bitwarden command line tool as well.

## Spotify

[Spotify](https://spotify.com/) is the world's most popular streaming music service. Omarchy ships it as a [web app](19-web-apps.md), which gives you the full player, media keys, and Spotify Connect, but not offline downloads. Start it with `Super + Shift + M`.

## Slack

[Slack](https://slack.com/) is where a lot of teams do their chatting, both inside the company and with outside collaborators. Install it with _Install > Service > Slack_ from the Omarchy menu, and it'll open as soon as it's ready.

## Notion

[Notion](https://www.notion.com/) is a workspace for notes, docs, and projects. Install its desktop app with _Install > Service > Notion_ from the Omarchy menu.

## WeChat

[WeChat](https://www.wechat.com/) is the messaging app most of China runs on, for chatting, calls, and staying in touch with anyone who lives there. Install Tencent's official Linux client with _Install > Service > WeChat_ from the Omarchy menu, and it'll open as soon as it's ready. It's only available on x86 computers.

## Dropbox

[Dropbox](https://www.dropbox.com/) is a great way to sync files between machines while keeping a backup in the cloud. To set it up, select _Install > Service > Dropbox_ from the Omarchy menu. It adds a Dropbox icon to the top bar: click it to log in, then use the same panel to check your storage and open recently synced files.

## Tailscale

[Tailscale](https://tailscale.com/) is a mesh VPN: it joins all your computers and servers into one private network, your tailnet, so they can reach each other securely over the internet. To set it up, select _Install > Service > Tailscale_ from the Omarchy menu.

It gets a [panel in the top bar](09-the-top-bar.md#tailscale-and-dropbox), a web app for the admin console, and Taildrop for sending files between your machines. See [networking](36-networking.md).

## ONCE

[ONCE](https://once.com/) is 37signals' line of software you buy once and run on your own server, like the Campfire chat system. Select _Install > Service > ONCE_ from the Omarchy menu to install it, which enables its background service and drops you into the ONCE terminal interface to take it from there.

## Cloudmail

[Cloudmail](https://ferdousbhai.com/cloudmail) is email on your own domains, run from your own Cloudflare account with no mail server to maintain. A new sender's first email waits in its Screener until you let them in. Select _Install > Service > Cloudmail_ from the Omarchy menu, then run `cloudmail setup you@yourdomain.com`, which signs you in to Cloudflare and turns on sending and receiving for that domain. If someone already runs Cloudmail and invited you, run `cloudmail connect '<invite link>'` instead. The Cloudmail app follows your Omarchy theme, and the `cloudmail` command (or `cmail`) does everything from the terminal. Receiving is free; sending to anyone needs Cloudflare's Workers Paid plan.

## NordVPN

[NordVPN](https://nordvpn.com/) is a standard VPN service that lets your internet traffic come out in most regions around the world. To set it up, select _Install > Service > NordVPN_ from the Omarchy menu. After the reboot it asks for, run `nordvpn login` to authenticate.
