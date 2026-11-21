nvram set jffs2_enable=1
nvram set jffs2_scripts=1
nvram set jffs2_format=0
nvram commit
reboot

mkdir -p /jffs/scripts
cat << 'EOF' > /jffs/scripts/services-start
#!/bin/sh
# Wait for wireless interfaces and AiMesh daemons to finish initializing
sleep 25

# Re-align RAM NVRAM values for Web GUI & AiMesh daemons (NO nvram commit)
nvram set territory_code="US/01"
nvram set location_code="US"
nvram set wl_country_code="US"
nvram set wl0_country_code="US"
nvram set wl1_country_code="US"
nvram set wl2_country_code="US"

# Force US regulatory domain (Q1/984) on 2.4GHz (eth1), 5GHz-1 (eth2), 5GHz-2 (eth3)
for IFACE in eth1 eth2 eth3; do
    if ip link show "$IFACE" >/dev/null 2>&1; then
        wl -i "$IFACE" down
        wl -i "$IFACE" country US
        wl -i "$IFACE" country_abbrev_override US
        wl -i "$IFACE" regulatory 1
        wl -i "$IFACE" up
    fi
done

logger -t "RegionFix" "Applied US (Q1/984) regulatory domain to eth1, eth2, eth3"

EOF

chmod +x /jffs/scripts/services-start && /jffs/scripts/services-start &
nvram get jffs2_scripts && mount | grep jffs
