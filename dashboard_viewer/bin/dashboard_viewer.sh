#!/bin/sh

# (c) 2026 Johannes Löhnert, loehnert.kde@gmx.de
# Use under MIT License.

echo "Dashboard viewer starting at $(date)"

source /mnt/us/extensions/dashboard_viewer/dashboard_viewer_settings.txt || { echo "Settings file missing"; exit 1; }
echo "Downloading and displaying $url each $sleeptime seconds"
tmp_image="/tmp/image.png"

debug_echo() {
    if [ "$debugmode" = "1" ]; then
        echo "$@"
    fi
}

wifienable() {
    lipc-set-prop com.lab126.cmd wirelessEnable 1
}
wifidisable() {
    lipc-set-prop com.lab126.cmd wirelessEnable 0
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

is_state_screensaver() {
	lipc-get-prop com.lab126.powerd status | grep -q "Screen Saver"
}

is_state_suspending() {
	lipc-get-prop com.lab126.powerd status | grep -q "Ready"
}

is_state_active() {
	lipc-get-prop com.lab126.powerd status | grep -q "Active"
}

defer_suspend() {
    echo "$(date) - staying in Ready For Suspend mode"
    lipc-set-prop com.lab126.powerd deferSuspend 3000000
}

# not used anymore - did not work reliably
sleepfor() {
    lipc-set-prop -i com.lab126.powerd rtcWakeup $1
}


while true; do 
    debug_echo "$(date) - Refreshing image now"
    wifienable
    until wait_for_wifi; do sleep 1; done
    wget --timeout=30 -q -O "$tmp_image" "$url"
    if [ $? -ne 0 ]; then
        echo "$(date) - Error downloading image from $url"
    else
        debug_echo "$(date) - Image saved to $tmp_image, display it"
        eips -g "$tmp_image" > /dev/null
    fi
    wifidisable
    if is_state_suspending; then
        # this was sleepfor earlier, but did not wake up again.
        # instead, do not suspend.
        debug_echo "$(date) - we're in Ready For Suspend state. Wait for $sleeptime s"
        defer_suspend
        sleep "$sleeptime"
    else
        debug_echo "$(date) - Not yet in Ready For Suspend state. Check each second."
        elapsed=0
        until is_state_suspending || [ "$elapsed" -gt "$sleeptime" ]; do 
            sleep 1; 
            elapsed=$((elapsed + 1))
        done
        if is_state_suspending; then defer_suspend; fi
    fi
    
done 

