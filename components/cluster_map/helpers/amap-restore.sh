#!/bin/sh
# NAC CN Wave 4 - 06 CN: when nacu06-clustermap releases the cluster after a
# CarPlay session, pan /dev/fb2 back to the buffer holding the OEM navigation
# (Amap / Eaglet) frame, like the reference CN 41.03.09.42 module does.
BASE_DIR="${1:-/opt/nac-cluster-map}"
LOG=/tmp/nacu06-clustermap.log
OUT=/tmp/nacu06-amap-restore.log
PAT="the session is over - the cluster goes back to the NAC map"

last=$(grep "$PAT" "$LOG" 2>/dev/null | tail -n 1)
echo "$(date -u +%H:%M:%S) amap-restore started (base=$BASE_DIR)" >> "$OUT"

while true; do
    cur=$(grep "$PAT" "$LOG" 2>/dev/null | tail -n 1)
    if [ -n "$cur" ] && [ "$cur" != "$last" ]; then
        last=$cur
        usleep 250000
        case "$(cat /sys/class/graphics/fb2/virtual_size 2>/dev/null)" in
            *,1440)
                echo "0,960" > /sys/class/graphics/fb2/pan 2>/dev/null
                echo "$(date -u +%H:%M:%S) CarPlay ended -> panned fb2 to 0,960 (now $(cat /sys/class/graphics/fb2/pan 2>/dev/null))" >> "$OUT"
                ;;
        esac
    fi
    sleep 1
done
