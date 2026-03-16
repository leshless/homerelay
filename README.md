# HomeRelay — HAproxy whitelists negotiation solution

## Usage
If you find yourself having trouble to access proxy server from some areas of your city, this temporary solution may make your life a little bit easer by providing HAproxy setup flow to have your net traffic run through additional node located directly in your home.

## Preconditions

You should have running linux machine and a public (white) IP address (could be requested from your ISP). Alternative is DDNS record, but I haven't tested it yet.

Configure sticky LAN IP for your host and routing in your router console (usually may be accessed on 192.168.1.1).

Change your proxy client config to look to your ISP private IP address and external net iface port.


## Setup
1. Clone this repo:
```bash
git clone git@github.com:leshless/homerelay.git
```

2. Install HAproxy on your machine. For example, for Debian-like this may be:
```bash
sudo apt install haproxy
```

3. Create secrets.env file which will be later used to generate config file
```
cd homerelay
cp example.env secrets.env
```

4. Fill secrets.env with your own values
```bash
LISTEN_PORT="<your-listen-port>"
VLESS_HOST="<your-proxy-server-ip>"
VLESS_PORT="<your-proxy-server-port>"
```

5. Launch script to alter config and restart systemd unit
```bash
./configure.sh
```

If you saw the green text after performing this step the chances are everything should be nice and working


## Troubleshooting
If you still struggle to connect to your proxy (like I did), you may use tools like netcat to check if your host is L2-reachable from your clients. Also, make sure all the ports in configs are correct.

