#!/bin/sh

# (c) 2026 Johannes Löhnert, loehnert.kde@gmx.de
# Use under MIT License.

echo "Dashboard viewer starting at $(date)"

source /mnt/us/extensions/dashboard_viewer/dashboard_viewer_settings.txt
echo "Downloading and displaying $url each $sleeptime seconds"
tmp_image="/tmp/image.png"

wifienable() {
    lipc-set-prop com.lab126.cmd wirelessEnable 1
}
wifidisable() {
    lipc-set-prop com.lab126.cmd wirelessEnable 0
}
sleepfor() {
    lipc-set-prop -i com.lab126.powerd rtcWakeup $1
}

wifi_is_connected() {
    lipc-get-prop com.lab126.wifid cmState | grep -q CONNECTED
}

wait_for_wifi() {
    local timeout=60  # Timeout in seconds
    local elapsed=0
    until wifi_is_connected; do
        sleep 1
        elapsed=$((elapsed + 1))
        if [ "$elapsed" -ge "$timeout" ]; then
            echo "$(date) - Could not connect to Wi-Fi within $timeout seconds"
            return 1
        fi
    done
    return 0
}

wait_for_ready_suspend() {
    powerd_test -s | grep -q Ready
}

while true; do 
    wifienable
    until wait_for_wifi; do sleep 1; done
    wget -q -O "$tmp_image" "$url"
    if [ $? -ne 0 ]; then
        echo "$(date) - Error downloading image from $url"
    else
        eips -g "$tmp_image" > /dev/null
    fi
    wifidisable
    until wait_for_ready_suspend; do sleep 1; done
    sleepfor "$sleeptime"
done 

