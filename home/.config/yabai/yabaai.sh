#!/usr/bin/env bash

set -euo pipefail

label="com.asmvik.yabai"


agents_dir=$HOME/Library/LaunchAgents

domain=gui/$(id -u)

job_pid() {
    /bin/launchctl print "$domain/$1" 2>/dev/null | /usr/bin/awk '$1 == "pid" { print $3; exit }'
}

# skhd-zig < 0.1 installed a plain plist under the same label as the current
# app-bundled agent, so only unload it when that legacy plist file exists
if [[ -f $agents_dir/$label.plist ]]; then
    stale_labels+=("$label")
fi

for config in "${stale_labels[@]}"; do
    if launchctl print "$domain/$label" &>/dev/null; then
        echo "Unloading stale agent"
      #  launchctl bootout "$domain"  $agents_dir/$label.plist || true
      #  launchctl bootstrap "$domain"  $agents_dir/$label.plist || true
      #  launchctl kickstart -k "$domain/$label" || true
        launchctl unload $agents_dir/$label.plist || true
      launchctl load -w  $agents_dir/$label.plist || true
    fi
done


yabai_bin=/usr/local/bin/yabai

if [[ -z $(job_pid "$label") ]]; then
    echo "Registering $label from $yabai_bin"
    $yabai_bin -m signal --add event=dock_did_restart action="timeout 5 sudo yabai --load-sa"
    /usr/bin/sudo $yabai_bin  --load-sa
    sleep 2s
fi


pid=$(job_pid "$label")
if [[ -z $pid ]]; then
    echo "commands: $label failed to start; see /tmp/yabai__brewadmin.out.log" >&2
   echo "error: $label failed to start; see /tmp/yabai__brewadmin.err.log" >&2
    exit 1
fi

for stray in $(pgrep -x yabai); do
    if [[ $stray != "$pid" ]]; then
        echo "Killing stray yabai process: $stray"
        kill "$stray"
    fi
done

echo "yabai running (pid $pid) via $label"
