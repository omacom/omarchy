# How the TouchPad fits into a home server

The TouchPad has three useful jobs. It can open its own Linux desktop, act as a remote for a TV or speaker, and play compatible files using the tablet’s native media player. The desktop and remote can run as separate webOS cards, so someone can leave a movie playing on the TV and use the tablet for something else.

| What you want to do | Where the application runs | Where the sound or picture comes out |
| --- | --- | --- |
| Use a Linux browser, file manager or terminal | Hyprland and the applications run under the tablet’s dedicated account on the server. OpenDisplay encodes that screen and the tablet decodes H.264. | TouchPad screen. The Linux sender used here carries desktop video only. |
| Choose a Roku channel or operate an LG TV | House Remote sends a command through the server to Home Assistant. The chosen TV opens its own app. | TV and its configured audio system |
| Control a speaker or Cast player | Home Assistant forwards the transport or volume action the player supports. | Selected player |
| Browse a Plex library and start a title | Home Assistant browses the Plex library and asks a compatible player to play the selected media item. Plex and the player negotiate playback. | Selected Plex-capable player |
| Play a compatible local video or music file | webOS opens the file with its native application. | TouchPad screen or speakers |

## What to fork

| Project | What you can reuse |
| --- | --- |
| [TouchPad Omarchy](README.md) | Dedicated virtual desktop, webOS pairing, touch controls, pinned component downloads and optional Tailscale setup. Start here for a working thin client. |
| [Omarchy T410 server work](https://github.com/smilidon/omarchy-t410/tree/quattro/poweredge-t410) | The public PowerEdge notes and systemd hardware-health collector. It reads disk SMART, chassis temperature and ECC counters every five minutes. The example Home Assistant configuration marks readings stale after fifteen minutes. This repository is a fork of [Omarchy](https://github.com/omacom/omarchy). |
| [AIMTV Plex](https://github.com/smilidon/aimtv-plex) | A separate project that uses Plex as a song source for AIMTV. A Plex server can serve ordinary libraries to the house without installing AIMTV. |
| [OpenDisplay](https://github.com/peetzweg/opendisplay/tree/main/linux) and the [TouchPad receiver](https://github.com/peetzweg/opendisplay/issues/490) | The Linux sender, display protocol and community receiver that implements Palm hardware H.264 decoding. Credit these projects when redistributing the integration. |

The public T410 checkout also contains hardware and local-model benchmark reports. The running Home Assistant instance, provider sign-ins and household pairing material belong to the installation. A fork gives you the source and examples. It does not provision the services or recreate the house. [T410 public benchmarks](https://github.com/smilidon/omarchy-t410/tree/quattro/poweredge-t410/benchmarks)

## How House Remote works

House Remote is a small webOS app packaged for the original HP tablet. Its buttons send a bounded JSON request to a Python service on the home network. The service verifies a tablet-specific pairing key and calls Home Assistant with a credential stored on the server. Home Assistant supplies the list of players, their current state, supported controls and source names. The app refreshes those readings while its card is visible.

- **Roku and LG webOS TVs.** The remote exposes navigation keys on supported TVs. Roku uses a paired Home Assistant remote entity. LG uses the Home Assistant webOS TV button action. Service shortcuts such as Netflix, Max, YouTube, Spotify and Plex appear when the selected TV reports a matching source. Sign in to the provider on the TV. A YouTube Premium or Spotify subscription continues to belong to that account. [Roku integration](https://www.home-assistant.io/integrations/roku/) · [LG webOS TV integration](https://www.home-assistant.io/integrations/webostv/)
- **Speakers and Cast.** Play, pause, track changes, mute, volume and power depend on the features reported by the selected player. A speaker can expose volume and transport while offering no TV-style channel list. [Google Cast integration](https://www.home-assistant.io/integrations/cast/)
- **Plex.** The remote opens the Plex browse root, shows the children returned for the chosen player, and offers play or open according to each entry. The bridge signs the returned media identifiers and verifies a selection before forwarding playback. Library visibility, playback and transcoding depend on the configured Plex server and target player. [Plex integration](https://www.home-assistant.io/integrations/plex/)
- **House and server status.** The deployment also shows selected Home Assistant entity states and a read-only hardware-health snapshot. An explicitly configured household switch has on/off controls. The remote can work without a PowerEdge health collector if the status view is adapted accordingly.

## Reproduce the setup for another household

1. Set up Home Assistant and pair one player through its official integration. From Home Assistant itself, verify one transport action and the list of selectable sources for that player. For Plex, also verify browsing and playing one library item on that specific client.
2. Install TouchPad Omarchy using the [desktop instructions](README.md). Check the desktop and keyboard. This path can run on its own while you bring up the media controls.
3. For the media controls, use the [portable House Remote app and bridge](house-remote/README.md). Configure your own Home Assistant entities and credentials, expose the loopback service through a trusted HTTPS endpoint, and package the webOS app with its own device key. The separate application ID allows an existing household installation to keep its settings.
4. Populate the remote from the player’s current capabilities and allow only the household actions you select. Keep the optional health snapshot read-only. The reference bridge reads Home Assistant’s local entity registry to associate Roku players with their remotes, so a containerized or remote Home Assistant installation needs its own mapping or an explicit configuration for those entities.
5. Test each output in the room. Launch a service on the TV, change volume on the intended speaker, start one Plex title on its selected client, and open a compatible test file locally on the TouchPad. Confirm the target still plays if you close the remote card. Repeat after putting the tablet to sleep and reconnecting.

The original household app has additional Plex library browsing, native local-file actions and installation-specific controls. The portable companion exposes the configured players’ transport, volume, power, advertised sources, and Roku/LG navigation. Its authorization and dispatch were tested against a mock Home Assistant service, and the SDK built a private test IPK. It still needs an end-to-end test with another household’s HTTPS endpoint and player integrations.
