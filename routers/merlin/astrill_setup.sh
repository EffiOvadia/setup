#!/bin/sh

# --- Connection & Protocol Settings ---
nvram set astrill_vpnmode="6"        # VPN Protocol mode ( 6 = StealthVPN )
nvram set astrill_protocol="3"       # Transport protocol ( 2 = UDP / 3 = TCP )
nvram set astrill_cipher="default"   # Encryption cipher suite
nvram set astrill_serverid="1173"    # Preferred Astrill server ID
nvram set astrill_sid="1173"         # Active/selected server session ID
nvram set astrill_wanmtu="1446"      # WAN MTU size ( default = 1446 )


# --- Startup & Stability ---
nvram set astrill_autostart="1"      # Automatically start Astrill VPN on router boot (1 = Enabled)
nvram set astrill_autocycle="1"      # Auto-reconnect / cycle connection if it drops (1 = Enabled)
nvram set astrill_abort="0"          # Connection abort flag (0 = Normal state)
nvram set astrill_blockinternet="0"  # Kill-switch: block internet if VPN disconnects (0 = Disabled)
nvram set astrill_accel="1"          # Enable Astrill VPN acceleration/optimization (1 = Enabled)


# --- Routing & Split Tunneling ---
nvram set astrill_routingmode="3"    # Site/IP routing mode ( 3 = Smart mode )
nvram set astrill_port="1-65535"     # Port range routed through VPN (1-65535 = All ports)
nvram set astrill_portindex="0"      # Preset port filter dropdown index (0 = Custom/All)
nvram set astrill_iplistext="0"      # Use external IP list file (0 = Disabled)


# --- Interface, Device Filtering ---
nvram set astrill_ifmode="0"         # Network interface filtering mode (0 = Exclude listed interfaces)
nvram set astrill_devmode="0"        # Device-based routing filter mode (0 = Disabled / All devices)
nvram set astrill_vlanmode="0"       # VLAN filtering mode (0 = Disabled)


# --- DNS & Ad-Blocking ---
nvram set astrill_adsblock="1"       # Built-in Astrill ad-blocker (1 = Enabled)
nvram set astrill_dnsserver="254"    # DNS handling mode (254 = Custom user DNS / Router DNS)
nvram set astrill_nosplitdns="0"     # Disable split DNS (0 = Split DNS allowed)
nvram set astrill_vpndnsallsites="0" # Force VPN DNS for non-VPN routed sites (0 = Disabled)
nvram set astrill_userdns="9.9.9.11 149.112.112.11" # Custom DNS servers (Quad9 Secured w/ ECS)


# --- Applet UI & Update Settings ---
nvram set astrill_update="true"      # Automatic applet update flag

### Favorit e server list for non-vip (comma-separated server IDs) 
cat << 'EOF' > /jffs/astrill/nvram/astrill_favlist
243:402653427:1-65535:1:6:243,353:402653537:1-65535:1:6:353,458:402653642:1-65535:1:6:458,503:402653687:1-65535:1:6:503,1063:402654247:1-65535:1:6:1063,1136:402654320:1-65535:1:6:1136,1142:402654326:1-65535:1:6:1142,1173:402654357:1-65535:1:6:1173,1260:402654444:1-65535:1:6:1260,1349:402654533:1-65535:1:6:1349,1483:402654667:1-65535:1:6:1483,1498:402654682:1-65535:1:6:1498,268436721:671089905:1-65535:1:6:268436721,268436939:671090123:1-65535:1:6:268436939
EOF

# Commit changes to non-volatile memory
nvram commit

/dev/astrill/astrillvpn start && sleep 20 /dev/astrill/astrill_getstatus