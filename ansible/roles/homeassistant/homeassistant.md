Homeassistant
=============


Initial setup
-------------

Access: `<ip_address_main>:8123` with your web browser and complete the setup wizard.

To allow access via the Caddy reverse-proxy we need to configure it.
Go to: `Config` -> `System` -> `Network` -> `HTTP-Server` -> `Reverse-Proxy`
First enable `trust X-Forwarded-For`.
Then we need to add the following IP ranges of the container network as trusted proxy:

* `172.16.0.0/12`
* `10.0.0.0/8`

Now save and restart.

Next we need to install the `MQTT` integration.
Use `homeassistant-mqtt` for the server and port `1883`, with username `mqtt` and password `mqtt`.
Configure MQTT clients and sensors with the same credentials.


Notes
-----

* The port forwarded `5683` is needed for the Shellys CoIoT protocol.
  Only Gen1: https://www.home-assistant.io/integrations/shelly/#shelly-device-configuration-generation-1


My Custom Integrations
----------------------

* https://github.com/michaelarnauts/home-assistant-comfoconnect (this replaces the core integration: Comfoconnect)
* https://github.com/mk-maddin/wattpilot-HA
* https://github.com/Cook23/history-explorer-card
