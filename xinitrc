#!/usr/bin/env bash
export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
export DBUS_SESSION_BUS_ADDRESS="${DBUS_SESSION_BUS_ADDRESS:-unix:path=${XDG_RUNTIME_DIR}/bus}"

# Ensure PipeWire + WirePlumber are running for this user session
systemctl --user start pipewire.service pipewire-pulse.service wireplumber.service 2>/dev/null || true

# Load xrdp PipeWire audio sink/source when running inside an xrdp session
if [ -n "${XRDP_SESSION:-}" ] && [ -x /usr/lib/pipewire-module-xrdp/load_pw_modules.sh ]; then
  /usr/lib/pipewire-module-xrdp/load_pw_modules.sh >/tmp/xrdp-pw.log 2>&1 &
fi

xset s off -dpms 2>/dev/null || true
exec i3
