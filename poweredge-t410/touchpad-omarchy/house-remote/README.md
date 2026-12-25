# House Media Remote for HP webOS

Use a TouchPad to choose a Home Assistant media player, launch the apps or inputs that player advertises, change volume and operate playback. Roku and LG TVs can also receive directional keys, Home, Back and OK. The target TV or speaker handles playback and provider sign-in. This optional companion can run independently of the streamed desktop.

The tablet stores one device key. A small Python bridge checks that key, looks up only the players you configure, and calls a fixed set of Home Assistant actions. The Home Assistant token stays on the server. The bridge binds to localhost. Give the tablet an HTTPS endpoint on your private network or tailnet through a reverse proxy.

## Configure the server

1. Pair a TV or player with Home Assistant and confirm that its controls work there. For Roku, look up both its media-player entity and its remote entity. For LG, select the `webostv` platform. Leave the options empty for a speaker or generic player. [Roku integration](https://www.home-assistant.io/integrations/roku/) · [LG integration](https://www.home-assistant.io/integrations/webostv/)
2. Copy the example configuration, choose an unused loopback port, and replace every example entity with one you want available to this tablet. Set `ha_url` to the trusted HTTPS origin of your Home Assistant instance, or use HTTP on `localhost` when both services run on one machine. Store a Home Assistant long-lived access token in the root-readable `ha-token` file using `sudoedit`. Generate a separate random device key.

   ```sh
   sudo install -d -m 0700 /etc/touchpad-house-remote
   sudo install -m 0600 config.example.json /etc/touchpad-house-remote/config.json
   sudoedit /etc/touchpad-house-remote/config.json
   sudoedit /etc/touchpad-house-remote/ha-token
   sudo chmod 0600 /etc/touchpad-house-remote/ha-token
   sudo sh -c 'umask 077; test -s /etc/touchpad-house-remote/device-key || openssl rand -hex 32 > /etc/touchpad-house-remote/device-key'
   ```

3. Install the service on a systemd host with Python 3. Run the mock tests first if adapting any of the action mappings.

   ```sh
   python3 -m unittest -v test_bridge
   sudo install -D -m 0644 bridge.py /usr/local/lib/touchpad-house-remote/bridge.py
   sudo install -m 0644 touchpad-house-remote.service /etc/systemd/system/
   sudo systemctl daemon-reload
   sudo systemctl enable --now touchpad-house-remote.service
   ```

4. On an existing **private HTTPS** reverse proxy, forward POST and OPTIONS on `/control` to the configured loopback port. Restrict the proxy to the intended LAN or tailnet. Use a hostname and certificate chain the tablet trusts. A valid HTTPS POST with an incorrect pairing key returns HTTP 403. Check that response before provisioning the real key. The legacy webOS TLS stack must support the proxy’s certificate and TLS settings.

## Package and use the remote

Install webOS SDK Redux on the packaging computer and add its tools to PATH. Choose a private output directory. If the command runs on the bridge host, you can pass the pairing key on standard input. Replace the example hostname with your private endpoint. [webOS SDK Redux](https://github.com/webOSArchive/webOS-SDK-Redux)

```sh
sudo cat /etc/touchpad-house-remote/device-key | python3 package.py https://remote.example.org/control "$HOME/.local/share/house-remote-private"
palm-install "$HOME"/.local/share/house-remote-private/org.touchpadomarchy.houseremote_1.0.0_all.ipk
palm-launch org.touchpadomarchy.houseremote
```

The generated IPK contains the device key. Keep it private. To revoke an installation, replace the key on the server, restart the service and package a replacement for the devices you still trust. The application ID lets **House Media Remote** coexist with a locally customized remote.

Select a player, then tap one advertised control. App shortcuts for Netflix, HBO Max, YouTube, Spotify and Plex appear only when the target reports matching sources. Other available inputs appear in the selector. App availability, transport controls and awake-from-standby behavior depend on the chosen player. The public companion covers media controls. The original household deployment also has Plex library browsing, native local-file shortcuts, switches and hardware-health views. [Home server architecture and replay steps](../HOME-SERVER.md)

The HTTP tests use synthetic entities and exercise request authentication, the target allowlist, supported sources and Roku command dispatch. Pair and test this companion against your own TV before relying on a particular action.
